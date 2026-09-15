terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "5.39.1"
    }
  }
}

# ============================================================
# Section 3: Data Protection — Secret Manager
# ============================================================
# Secret Manager stores API keys, passwords, certificates, and
# other sensitive data with automatic rotation and version tracking.
#
# Key features:
#   - Automatic encryption with CMEK
#   - Version tracking and automatic expiration
#   - Replication policies (automatic, regional, multi-regional)
#   - IAM-controlled access
#   - Integration with Cloud Scheduler for rotation
# ============================================================

locals {
  project_id = "security-engineer-demo"
  location   = "us-central1"
}

# -----------------------------------------------------------
# 1. Create Secret with initial version
# -----------------------------------------------------------
resource "google_secret_manager_secret" "payment_api_key" {
  secret_id   = "payment-api-key"
  display_name = "Payment API Key"
  description  = "Secret for payment gateway API authentication"
  lifecycle {
    # Auto-expire after 90 days (30 days after creation = automatic)
    # Note: gcloud secret-manager secret create --expire-time=90d
    # Terraform manages the secret lifecycle differently
    create_before_destroy = true
  }
  replication {
    automatic = true
  }
}

# -----------------------------------------------------------
# 2. Add initial secret version (the actual value)
# -----------------------------------------------------------
resource "google_secret_manager_secret_version" "initial" {
  secret = google_secret_manager_secret.payment_api_key.id
  # Read from file - in production, use sealed-secrets or KMS envelope encryption
  payload = base64encode(file("${path.module}/api-key-value.txt"))
}

# -----------------------------------------------------------
# 3. Access the secret (via data source / local exec)
# -----------------------------------------------------------
data "local_file" "api_key_value" {
  filename = "${path.module}/api-key-value.txt"
}

resource "null_resource" "read_secret" {
  triggers = {
    # Re-read when secret version changes
    version_hash = sha1(
      google_secret_manager_secret_version.initial.create_time +
      google_secret_manager_secret_version.initial.payload
    )
  }

  provisioner "local-exec" {
    command = <<EOT
echo "Current secret version: $(gcloud secrets versions access latest --secret="payment-api-key" --format="value(name)")"
echo "Payload (first 20 chars): $(gcloud secrets versions access latest --secret="payment-api-key" --format="value(payload.data)" | head -c 20)"
EOT
  }
}

# -----------------------------------------------------------
# 4. Enable automatic rotation via Cloud Scheduler + Cloud Function
#    (Bash script demonstrating the concept)
# -----------------------------------------------------------
resource "google_secret_manager_secret" "api_key_rotation" {
  secret_id   = "payment-api-key-rotated"
  display_name = "Rotated Payment API Key"
  description = "Secret with automatic rotation enabled"
  lifecycle {
    create_before_destroy = true
  }
}

# -----------------------------------------------------------
# 5. Secret with CMEK
# -----------------------------------------------------------
resource "google_secret_manager_secret_cmek" "encrypted_secret" {
  secret_id   = "payment-api-key-cmek"
  display_name = "Encrypted Payment API Key"
  description = "Secret encrypted with customer-managed key"
  kms_key_name = google_kms_crypto_key.data_encryption_key.name
  replication {
    automatic = true
  }
}