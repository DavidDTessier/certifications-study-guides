terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "5.39.1"
    }
  }
}

# ============================================================
# Section 3: Data Protection — Customer-Managed Encryption Keys (CMEK)
# ============================================================
# CMEK gives you control over key lifecycle, rotation, and revocation
# while leveraging Cloud KMS managed infrastructure.
#
# Key hierarchy:
#   Key Ring (regional, immutable) → Key (rotates) → Key Version
# ============================================================

locals {
  project_id = "security-engineer-demo"
  location   = "us-central1"
}

# -----------------------------------------------------------
# 1. Create Key Ring
# -----------------------------------------------------------
resource "google_kms_key_ring" "data_key_ring" {
  name  = "data-key-ring"
  location = local.location
  # Immutable - cannot change after creation
  auto_rotation = false  # We manage rotation manually
}

# -----------------------------------------------------------
# 2. Create Crypto Key with rotation enabled
# -----------------------------------------------------------
resource "google_kms_crypto_key" "data_encryption_key" {
  name            = "data-encryption-key"
  key_ring        = google_kms_key_ring.data_key_ring.name
  location        = local.location
  description     = "CMEK for sensitive data encryption"
  rotation_period = 86400s  # Daily rotation
  next_rotation_time = "2024-01-01T00:00:00Z"

  purpose = "ENCRYPT_DECRYPT"

  # Add IAM policy for the default service account
  # (in a real scenario, grant to specific service accounts only)
}

# -----------------------------------------------------------
# 3. Apply CMEK to Cloud Storage bucket
#    (gsutil command, not Terraform resource — demonstrates
#    the conceptual approach)
# -----------------------------------------------------------
resource "google_storage_bucket" "encrypted_bucket" {
  name          = "sensitive-data-bucket"
  location      = local.location
  force_destroy = true

  # The actual CMEK application happens via gsutil:
  # gsutil kms encryption -k projects/PROJECT/locations/us-central1/keyRings/data-key-ring/cryptoKeys/data-encryption-key gs://sensitive-data-bucket
}

# -----------------------------------------------------------
# 4. Grant encryption/decryption permissions to service accounts
# -----------------------------------------------------------
resource "google_kms_iam_binding" "encrypter_binding" {
  pool = null
  location = local.location
  key = google_kms_crypto_key.data_encryption_key.name
  role = "roles/cloudkms.cryptoKeyEncrypterDecrypter"
  members = [
    "serviceAccount:compute-sa@${local.project_id}.iam.gserviceaccount.com",
    "serviceAccount:api-sa@${local.project_id}.iam.gserviceaccount.com"
  ]
}

resource "google_kms_iam_binding" "viewer_binding" {
  pool = null
  location = local.location
  key = google_kms_crypto_key.data_encryption_key.name
  role = "roles/cloudkms.cryptoKeyViewer"
  members = [
    "serviceAccount:audit-sa@${local.project_id}.iam.gserviceaccount.com"
  ]
}

# -----------------------------------------------------------
# 5. Manual rotation via Terraform (triggered manually)
# -----------------------------------------------------------
resource "random_integer" "rotation_trigger" {
  min = 1
  max = 1000
}

resource "google_kms_crypto_key_version" "new_version" {
  depends_on = [random_integer.rotation_trigger]
  name        = google_kms_crypto_key.data_encryption-key.name
  key_ring    = google_kms_key_ring.data_key_ring.name
  location    = local.location
  # Creates a new key version — this triggers rotation
}

# -----------------------------------------------------------
# 6. Key version lifecycle management
# -----------------------------------------------------------
resource "google_kms_key_ring" "legacy_ring" {
  name  = "legacy-key-ring"
  location = "us-east1"
}

resource "google_kms_crypto_key" "legacy_key" {
  name            = "legacy-key"
  key_ring        = google_kms_key_ring.legacy_ring.name
  location        = "us-east1"
  auto_rotation   = false
  purpose         = "ENCRYPT_DECRYPT"
}

resource "random_integer" "retire_old_version" {
  min = 1
  max = 100
}

resource "google_kms_crypto_key_version" "legacy_version" {
  depends_on = [random_integer.retire_old_version]
  name        = google_kms_crypto_key.legacy_key.name
  key_ring    = google_kms_key_ring.legacy_ring.name
  location    = "us-east1"
  # Mark version as destroyed/retired
}