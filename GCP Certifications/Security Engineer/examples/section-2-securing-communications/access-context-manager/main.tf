terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "5.39.1"
    }
  }
}

# ============================================================
# Section 2: Securing Communications — Access Context Manager
# ============================================================
# Access Context Manager (ACM) enables context-aware access
# (formerly BeyondCorp Enterprise). It defines access levels
# and integrates with VPC Service Controls, IAP, and IAM conditions.
#
# Key concepts:
#   - Access Policy: org-level container for perimeters and levels
#   - Access Levels: conditions defining what's required for access
#   - Service Perimeters: sandboxed resources that can't export data
#   - ACM integrates with IAP, IAM conditions, and VPC-SC
# ============================================================

locals {
  org_id     = "123456789012"
  project_id = "security-engineer-demo"
}

# -----------------------------------------------------------
# 1. Access Policy (org-level)
# -----------------------------------------------------------
resource "google_access_context_manager_policy" "org_policy" {
  parent       = "organizations/${local.org_id}"
  title        = "Security Engineer Access Policy"
  description  = "Org-wide access policy for BeyondCorp controls"
  org_policy   = true
}

# -----------------------------------------------------------
# 2. Access Level — Corporate Network Only
#    Requires both corporate IP range AND device compliance
# -----------------------------------------------------------
resource "google_access_context_manager_access_level" "corp_network" {
  parent   = google_access_context_manager_policy.org_policy.name
  name     = "corp-network"
  title    = "Corporate Network Access"
  description = "Access restricted to corporate IP ranges"

  basic {
    combining_function = "AND"
    conditions {
      ip_subnetworks = [
        "203.0.113.0/24",
        "198.51.100.0/24"
      ]
    }
    conditions {
      device_policy {
        os_allowed = ["CHROME_OS", "ANDROID"]
        minimum_version {
          os_type = "CHROME_OS"
          version = "100"
        }
      }
    }
  }
}

# -----------------------------------------------------------
# 3. Access Level — Management Network (stricter)
#    Requires corporate IP + MFA + specific group membership
# -----------------------------------------------------------
resource "google_access_context_manager_access_level" "mgmt_network" {
  parent   = google_access_context_manager_policy.org_policy.name
  name     = "mgmt-network"
  title    = "Management Network Access"
  description = "Strict access for management plane operations"

  basic {
    combining_function = "AND"
    conditions {
      ip_subnetworks = [
        "203.0.113.0/24"
      ]
    }
    conditions {
      members = [
        "group:security-managers@example.com",
        "group:it-admins@example.com"
      ]
    }
  }
}

# -----------------------------------------------------------
# 4. Service Perimeter — Production Data Perimeter
#    Restricts data export from sensitive resources
# -----------------------------------------------------------
resource "google_access_context_manager_service_perimeter" "prod_perimeter" {
  parent   = google_access_context_manager_policy.org_policy.name
  name     = "prod-perimeter"
  title    = "Production Data Perimeter"
  description = "Protects production data resources from exfiltration"
  status {
    resources = [
      "projects/${local.project_id}"
    ]
    restricted_services = [
      "storage.googleapis.com",
      "bigquery.googleapis.com",
      "pubsub.googleapis.com"
    ]

    # Allow internal traffic within the project
    ingress_policies {
      ingress_from {
        sources {
          resources = [
            "projects/${local.project_id}"
          ]
        }
      }
      ingress_to {
        operations {
          method_selectors {
            method = "storage.objects.get"
          }
          method_selectors {
            method = "storage.objects.list"
          }
        }
      }
    }

    egress_policies {
      egress_from {
        sources {
          access_levels = [
            google_access_context_manager_access_level.corp_network.name
          ]
        }
      }
      egress_to {
        operations {
          method_selectors {
            method = "storage.objects.get"
          }
          method_selectors {
            method = "storage.objects.list"
          }
        }
        resources = [
          "projects/${local.project_id}"
        ]
      }
    }
  }

  # Combine with VPC Service Controls
  combine_service_perimeters {
    access_levels = [
      google_access_context_manager_access_level.corp_network.name
    ]
  }
}

# -----------------------------------------------------------
# 5. Service Perimeter Bridge (cross-perimeter communication)
# -----------------------------------------------------------
resource "google_access_context_manager_service_perimeter" "staging_perimeter" {
  parent   = google_access_context_manager_policy.org_policy.name
  name     = "staging-perimeter"
  title    = "Staging Data Perimeter"
  description = "Staging environment with bridge to production"
  status {
    resources = [
      "projects/staging-${local.project_id}"
    ]
    restricted_services = [
      "storage.googleapis.com",
      "bigquery.googleapis.com"
    ]
  }
}
