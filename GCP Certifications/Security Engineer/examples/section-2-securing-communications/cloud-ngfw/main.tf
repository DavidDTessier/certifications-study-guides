terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "5.39.1"
    }
  }
}

# ============================================================
# Section 2: Securing Communications — Cloud NGFW
# ============================================================
# Cloud Next Generation Firewall (NGFW) provides distributed,
# stateful firewall with micro-segmentation capabilities.
#
# Key tiers:
#   - Essentials: VPC firewall rules, IAM tags, address groups
#   - Standard: + FQDN objects, geolocation, threat intelligence
#   - Enterprise: + Intrusion Prevention Service (IPS)
#
# Firewall Rule Evaluation Order:
#   1. Hierarchical firewall policy (org)
#   2. Hierarchical firewall policy (folder)
#   3. VPC firewall rules
#   4. Implied rules (allow egress, deny ingress)
# ============================================================

locals {
  org_id      = "123456789012"
  project_id  = "security-engineer-demo"
  region      = "us-central1"
  vpc_name    = "enterprise-vpc"
}

# -----------------------------------------------------------
# 1. Create VPC network
# -----------------------------------------------------------
resource "google_compute_network" "enterprise" {
  name                    = local.vpc_name
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
}

resource "google_compute_subnetwork" "main" {
  name          = "main-subnet"
  ip_cidr_range = "10.128.0.0/20"
  region        = local.region
  network       = google_compute_network.enterprise.id
}

# -----------------------------------------------------------
# 2. Cloud NGFW Firewall Policy (Organization-level)
# -----------------------------------------------------------
resource "google_compute_firewall_policy" "ngfw_policy" {
  name        = "enterprise-ngfw-policy"
  description = "Cloud NGFW policy for enterprise security controls"
  parent      = "organizations/${local.org_id}"
  region      = local.region

  rule {
    action = "allow"
    direction = "INGRESS"
    priority  = 1000
    match {
      versioned_expr = "SRC_IPS_V1"
      config {
        src_ip_ranges = ["10.128.0.0/16"]
      }
    }
    target_resources = ["all"]
    target_service_accounts = ["all"]
    description = "Allow internal traffic"
  }

  rule {
    action = "deny"
    direction = "INGRESS"
    priority  = 2000
    match {
      versioned_expr = "SRC_IPS_V1"
      config {
        src_ip_ranges = ["0.0.0.0/0"]
      }
    }
    target_resources = ["all"]
    description = "Deny all external ingress (default deny)"
  }

  rule {
    action = "allow"
    direction = "EGRESS"
    priority  = 1000
    match {
      versioned_expr = "DST_IPS_V1"
      config {
        dst_ip_ranges = ["10.0.0.0/8"]
      }
    }
    target_resources = ["all"]
    description = "Allow internal egress"
  }

  # Enable threat intelligence for Standard tier
  threat_detection {
    threat_allowlist {
      name = "allowlist-known-good"
    }
    threat_denylist {
      name = "deny-known-bad"
    }
  }
}

# -----------------------------------------------------------
# 3. FQDN Rule for application-layer filtering
# -----------------------------------------------------------
resource "google_compute_firewall_policy_rule" "fqdn_block_malicious" {
  firewall_policy = google_compute_firewall_policy.ngfw_policy.id
  priority        = 2100
  action          = "deny"
  direction       = "EGRESS"
  enabled         = true
  match {
    versioned_expr = "FQDN_V1"
    config {
      fqdn_matches = [
        "malicious-domain.example.com",
        "*.malware.example.org"
      ]
    }
  }
  target_resources = ["all"]
  description = "Block known malicious FQDNs"
}

# -----------------------------------------------------------
# 4. Hierarchical Firewall Policy (folder-level)
# -----------------------------------------------------------
resource "google_compute_firewall_policy" "folder_policy" {
  name        = "folder-ngfw-policy"
  description = "Folder-level NGFW policy"
  parent      = "folders/123456"  # Replace with actual folder ID
  region      = local.region

  rule {
    action = "deny"
    direction = "INGRESS"
    priority  = 100
    match {
      versioned_expr = "SRC_IPS_V1"
      config {
        src_ip_ranges = ["172.16.0.0/12"]
      }
      layer4_configs {
        ip_protocol = "tcp"
        ports       = ["22"]  # Block SSH from this range
      }
    }
    target_resources = ["all"]
    description = "Block SSH from 172.16.0.0/12"
  }
}

# -----------------------------------------------------------
# 5. IAM Tags for micro-segmentation
# -----------------------------------------------------------
resource "google_compute_instance" "web_server" {
  name         = "web-server"
  machine_type = "e2-medium"
  zone         = "${local.region}-a"

  tags = ["web-server", "frontend"]

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    network    = google_compute_network.enterprise.id
    subnetwork = google_compute_subnetwork.main.id
  }
}

# NGFW firewall rule targeting by tag
resource "google_compute_firewall_policy_rule" "tag_based" {
  firewall_policy = google_compute_firewall_policy.ngfw_policy.id
  priority        = 3000
  action          = "allow"
  direction       = "INGRESS"
  enabled         = true
  match {
    versioned_expr = "SRC_IPS_V1"
    config {
      src_ip_ranges = ["10.128.0.0/20"]
    }
  }
  target_tags = ["web-server"]
  description = "Allow web server traffic from VPC"
}

# -----------------------------------------------------------
# 6. Address Group for consolidated IP management
# -----------------------------------------------------------
resource "google_network_security_address_group" "threat_intel" {
  name        = "threat-intel-addresses"
  type        = "IPV4"
  capacity    = 100
  description = "Known threat IP addresses"
  location    = "global"
  parent      = "organizations/${local.org_id}"
}
