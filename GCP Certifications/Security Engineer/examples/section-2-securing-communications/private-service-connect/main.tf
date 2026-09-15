terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "5.39.1"
    }
  }
}

# ============================================================
# Section 2: Securing Communications — Private Service Connect
# ============================================================
# Private Service Connect provides private access to Google APIs
# and services without traversing the public internet.
#
# Key features:
#   - VPC Service Controls integration
#   - Private Google Access for on-premises hosts
#   - DNS-based private resolution
#   - Private Service Connect endpoints for Google services
# ============================================================

locals {
  org_id      = "123456789012"
  project_id  = "security-engineer-demo"
  region      = "us-central1"
}

# -----------------------------------------------------------
# 1. VPC with Private Google Access enabled
# -----------------------------------------------------------
resource "google_compute_network" "private_vpc" {
  name                    = "private-vpc"
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
}

resource "google_compute_subnetwork" "private_subnet" {
  name          = "private-subnet"
  ip_cidr_range = "10.132.0.0/20"
  region        = local.region
  network       = google_compute_network.private_vpc.id

  # Private Google Access for VMs without external IPs
  private_ip_google_access = true

  log_config {
    aggregation_interval = "INTERVAL_10_MIN"
    flow_sampling        = 0.5
    metadata             = "INCLUDE_ALL_METADATA"
  }
}

# -----------------------------------------------------------
# 2. Cloud DNS Private Managed Zone
#    Resolves Google APIs privately
# -----------------------------------------------------------
resource "google_dns_managed_zone" "private_google_apis" {
  name = "private-google-apis"

  dns_config {
    kind = "dns#managedZone"
    private_visibility_config {
      networks {
        network_url = google_compute_network.private_vpc.id
      }
    }
  }

  labels = {
    purpose = "private-google-apis"
  }
}

resource "google_dns_record_set" "googleapis_a" {
  name         = "googleapis.googleapis.com."
  type         = "A"
  ttl          = 300
  managed_zone = google_dns_managed_zone.private_google_apis.name

  rrdatas = ["199.36.153.4", "199.36.153.5", "199.36.153.6", "199.36.153.7"]
}

# -----------------------------------------------------------
# 3. VPC Access Connector (for Serverless VPC Access)
# -----------------------------------------------------------
resource "google_vpc_access_connector" "serverless_conn" {
  name          = "serverless-connector"
  region        = local.region
  network       = google_compute_network.private_vpc.id
  ip_cidr_range = "10.134.0.0/28"
  min_throughput  = 200
  max_throughput  = 2000
}

# -----------------------------------------------------------
# 4. Cloud SQL with private IP (uses Private Service Connect)
# -----------------------------------------------------------
resource "google_sql_database_instance" "private_db" {
  name             = "private-database"
  database_version = "POSTGRES_14"
  region           = local.region
  settings {
    tier = "db-f1-micro"
    ip_configuration {
      ipv4_enabled  = false  # Disable public IP
      private_network = google_compute_network.private_vpc.id
      authorized_networks {
        value = "10.132.0.0/20"
      }
    }
    database_flags {
      name  = "log_connections"
      value = "on"
    }
  }
}

# -----------------------------------------------------------
# 5. Private Service Connect endpoint (optional)
#    For accessing Google APIs via private endpoint
# -----------------------------------------------------------
resource "google_service_networking_connection" "psc_connection" {
  network                 = google_compute_network.private_vpc.id
  service                 = "servicenetworking.googleapis.com"
  reserved_peering_ranges = [google_compute_global_address.psc_range.name]
}

resource "google_compute_global_address" "psc_range" {
  name          = "psc-range"
  purpose       = "VPC_PEERING"
  address_type  = "INTERNAL"
  prefix_length = 16
  network       = google_compute_network.private_vpc.id
}

# -----------------------------------------------------------
# 6. Firewall rule allowing DNS to private Google Access
# -----------------------------------------------------------
resource "google_compute_firewall_rule" "allow_dns_private" {
  name    = "allow-private-dns"
  network = google_compute_network.private_vpc.id
  direction = "INGRESS"
  allow {
    protocol = "udp"
    ports    = ["53"]
  }
  source_ranges = ["10.132.0.0/20"]
  target_tags   = ["private-access"]
}
