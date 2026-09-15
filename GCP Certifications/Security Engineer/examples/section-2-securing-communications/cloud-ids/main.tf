terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "5.39.1"
    }
  }
}

# ============================================================
# Section 2: Securing Communications — Cloud IDS
# ============================================================
# Cloud Intrusion Detection System (IDS) monitors VPC traffic
# for malicious activity using signature-based detection.
#
# Key features:
#   - Threat detection network/instance/target types
#   - Integration with Security Command Center
#   - Automatic alerts on detection
#   - Multiple mitigation actions
# ============================================================

locals {
  org_id     = "123456789012"
  project_id = "security-engineer-demo"
  region     = "us-central1"
  zone       = "us-central1-a"
}

# -----------------------------------------------------------
# 1. VPC for Cloud IDS deployment
# -----------------------------------------------------------
resource "google_compute_network" "ids_network" {
  name = "ids-vpc"
}

resource "google_compute_subnetwork" "ids_subnet" {
  name          = "ids-subnet"
  ip_cidr_range = "10.130.0.0/20"
  region        = local.region
  network       = google_compute_network.ids_network.id
}

# -----------------------------------------------------------
# 2. Compute Engine instance to monitor
# -----------------------------------------------------------
resource "google_compute_instance" "monitored_instance" {
  name         = "monitored-server"
  machine_type = "e2-medium"
  zone         = "${local.region}-a"
  tags         = ["monitored"]

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-11"
    }
  }

  network_interface {
    network    = google_compute_network.ids_network.id
    subnetwork = google_compute_subnetwork.ids_subnet.id
    access_config {}
  }
}

# -----------------------------------------------------------
# 3. Cloud IDS Endpoint
# -----------------------------------------------------------
resource "google_ids_endpoint" "primary" {
  name        = "primary-ids-endpoint"
  network     = google_compute_network.ids_network.id
  zone        = local.zone
  subnet      = google_compute_subnetwork.ids_subnet.id
  severity    = "INFO"  # Options: INFO, LOW, MEDIUM, HIGH, CRITICAL
  description = "Primary Cloud IDS endpoint monitoring VPC traffic"
}

# -----------------------------------------------------------
# 4. Cloud IDS Threat List (optional premium feed)
# -----------------------------------------------------------
resource "google_ids_threat_list" "premium_feed" {
  name = "premium-feed"
  description = "Premium IDS threat feed"
  time_window {
    start_time = "2024-01-01T00:00:00Z"
    end_time   = "2024-12-31T23:59:59Z"
  }
}

# -----------------------------------------------------------
# 5. Packet Mirror (to mirror traffic to IDS)
# -----------------------------------------------------------
resource "google_compute_packet_mirror" "ids_mirror" {
  name        = "ids-packet-mirror"
  description = "Mirror VPC traffic to Cloud IDS endpoint"
  region      = local.region

  collector_ilb {
    instance_name = google_compute_instance.monitored_instance.name
    ip_address    = google_compute_instance.monitored_instance.network_interface[0].access_config[0].nat_ip
    port          = 4789
  }

  # Mirror all ingress TCP traffic from the monitored subnet
  filter {
    direction = "INCOMING"
    flow_log_options {
      enable = true
    }
  }
}
