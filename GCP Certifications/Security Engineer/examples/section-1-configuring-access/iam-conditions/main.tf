terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "5.39.1"
    }
  }
}

# ============================================================
# Section 1: Configuring Access — IAM Conditions Examples
# ============================================================
# IAM Conditions allow you to grant access based on:
#   - Time of day / day of week
#   - IP address / CIDR range
#   - Resource attributes (name, type, tag)
#   - Request attributes (API method, access level)
#
# Always-blocked traffic (GCP default):
#   - GRE traffic
#   - Non-TCP/UDP/ICMP/IPIP
#   - TCP port 25 (SMTP egress)
#   - TCP port 465/587 (SMTP over SSL egress)
# ============================================================

locals {
  project_id  = "security-engineer-demo"
  org_id      = "123456789012"
  region      = "us-central1"
}

# -----------------------------------------------------------
# 1. Time-based access condition
#    Grant Editor role only during business hours (Mon-Fri 9am-5pm UTC)
# -----------------------------------------------------------
resource "google_project_iam_member" "dev_editor_business_hours" {
  project = local.project_id
  role    = "roles/editor"
  member  = "user:dev-team@example.com"

  condition {
    title       = "business-hours-only"
    description = "Allow access only during business hours (Mon-Fri 09:00-17:00 UTC)"
    expression  = <<-EOT
      request.time.getHours("UTC") >= 9 &&
      request.time.getHours("UTC") < 17 &&
      request.time.getDayOfWeek("UTC") >= 1 &&
      request.time.getDayOfWeek("UTC") <= 5
    EOT
  }
}

# -----------------------------------------------------------
# 2. IP-restricted access condition
#    Grant access only from corporate IP ranges
# -----------------------------------------------------------
resource "google_project_iam_member" "admin_corporate_ip" {
  project = local.project_id
  role    = "roles/compute.admin"
  member  = "group:admins@example.com"

  condition {
    title       = "corporate-ip-only"
    description = "Restrict access to corporate IP ranges"
    expression  = <<-EOT
      request.auth.claims.ip_addr in ["203.0.113.0/24", "198.51.100.0/24"]
    EOT
  }
}

# -----------------------------------------------------------
# 3. Resource-name-based condition
#    Allow access only to resources matching a prefix (e.g., prod-* deny)
# -----------------------------------------------------------
resource "google_project_iam_member" "no_prod_delete" {
  project = local.project_id
  role    = "roles/storage.objectAdmin"
  member  = "serviceAccount:backup-sa@${local.project_id}.iam.gserviceaccount.com"

  condition {
    title       = "no-prod-resources"
    description = "Deny deletion of resources with prod- prefix"
    expression  = <<-EOT
      !resource.name.startsWith("projects/${local.project_id}/buckets/prod-")
    EOT
  }
}

# -----------------------------------------------------------
# 4. Service Account impersonation with conditions
#    Allow impersonation only from specific workload identity pool
# -----------------------------------------------------------
resource "google_service_account_iam_member" "sa_impersonation_wif" {
  service_account_id = google_service_account.workload_sa.email
  role               = "roles/iam.serviceAccountTokenCreator"
  member             = "principalSet://iam.googleapis.com/locations/global/workloadIdentityPools/${google_iam_workload_identity_pool.pool.id}/*"

  condition {
    title       = "specific-identity-provider"
    description = "Only allow impersonation from GitHub Actions"
    expression  = <<-EOT
      "token.actions.githubusercontent.com" in principal.attribute["assertion.sub"]
    EOT
  }
}

# -----------------------------------------------------------
# Supporting resources for the above
# -----------------------------------------------------------
resource "google_service_account" "workload_sa" {
  account_id   = "workload-sa"
  display_name = "Workload Service Account"
}

resource "google_iam_workload_identity_pool" "pool" {
  workload_identity_pool_id = "github-actions-pool"
  display_name              = "GitHub Actions Pool"
  enabled                   = true
}
