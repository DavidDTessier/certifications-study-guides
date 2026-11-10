#!/bin/bash
# ============================================================
# Section 3: Data Protection — Secret Manager
# ============================================================
# This script provides gcloud command equivalents for the
# Secret Manager Terraform example.
#
# Key features:
#   - Automatic encryption with CMEK (optional)
#   - Version tracking and automatic expiration
#   - Replication policies (automatic, regional, multi-regional)
#   - IAM-controlled access
#   - Integration with Cloud Scheduler for rotation
# ============================================================

set -euo pipefail

PROJECT_ID="${1:-security-engineer-demo}"
LOCATION="${2:-us-central1}"

echo "=== Secret Manager Setup ==="
echo "Project:  ${PROJECT_ID}"
echo "Location: ${LOCATION}"
echo ""

# -----------------------------------------------------------
# 1. Enable required APIs
# -----------------------------------------------------------
echo "=== Enabling required APIs ==="
gcloud services enable \
    secretmanager.googleapis.com \
    cloudkms.googleapis.com \
    cloudfunctions.googleapis.com \
    cloudscheduler.googleapis.com \
    --project="${PROJECT_ID}"

# -----------------------------------------------------------
# 2. Create Secret (auto-expire in 90 days)
# -----------------------------------------------------------
echo ""
echo "=== Creating Secret: payment-api-key ==="
gcloud secrets create "payment-api-key" \
    --project="${PROJECT_ID}" \
    --replication-policy="automatic" \
    --labels="env=production,team=payments" \
    --description="Secret for payment gateway API authentication"

# Set expiration (90 days from now)
gcloud secrets versions add "payment-api-key" \
    --project="${PROJECT_ID}" \
    --data="placeholder" \
    --expire-time="90d"

echo "Secret 'payment-api-key' created with auto-expire (90 days)"

# -----------------------------------------------------------
# 3. Add secret version with actual value
# -----------------------------------------------------------
echo ""
echo "=== Adding secret version ==="
# In production, read from secure source, not command line
echo -n "CHANGE_ME_IMMEDIATE" | gcloud secrets versions add "payment-api-key" \
    --project="${PROJECT_ID}" \
    --data-file=-

# List versions
echo ""
echo "=== Secret Versions ==="
gcloud secrets versions list "payment-api-key" \
    --project="${PROJECT_ID}" \
    --format="table(name,state,createTime,expireTime)"

# -----------------------------------------------------------
# 4. Access the secret
# -----------------------------------------------------------
echo ""
echo "=== Accessing latest secret version ==="
gcloud secrets versions access latest \
    --project="${PROJECT_ID}" \
    --secret="payment-api-key"

# Get version name
echo ""
echo "=== Current secret version ==="
gcloud secrets versions access latest \
    --project="${PROJECT_ID}" \
    --secret="payment-api-key" \
    --format="value(name)"

# -----------------------------------------------------------
# 5. Grant access to a service account
# -----------------------------------------------------------
echo ""
echo "=== Granting secret access to service account ==="
gcloud secrets add-iam-policy-binding "payment-api-key" \
    --project="${PROJECT_ID}" \
    --member="serviceAccount:api-sa@${PROJECT_ID}.iam.gserviceaccount.com" \
    --role="roles/secretmanager.secretAccessor"

# -----------------------------------------------------------
# 6. Create rotated secret
# -----------------------------------------------------------
echo ""
echo "=== Creating rotated secret: payment-api-key-rotated ==="
gcloud secrets create "payment-api-key-rotated" \
    --project="${PROJECT_ID}" \
    --replication-policy="automatic" \
    --description="Rotated Payment API Key with automatic rotation"

# Add initial version
echo -n "INITIAL_KEY" | gcloud secrets versions add "payment-api-key-rotated" \
    --project="${PROJECT_ID}" \
    --data-file=-

# -----------------------------------------------------------
# 7. Setup automatic rotation (Cloud Scheduler + Cloud Function)
# -----------------------------------------------------------
echo ""
echo "=== Setting up automatic rotation ==="

# Create rotation schedule topic
gcloud pubsub topics create "secret-rotation-topic" \
    --project="${PROJECT_ID}"

# Create rotation Pub/Sub topic for the secret
gcloud secrets add-iam-policy-binding "payment-api-key-rotated" \
    --project="${PROJECT_ID}" \
    --member="serviceAccount:service@${PROJECT_ID}.iam.gserviceaccount.com" \
    --role="roles/secretmanager.secretAccessor"

# Note: Full rotation requires Cloud Function + Scheduler setup
# This is a simplified version - in production:
# 1. Create a Cloud Function that generates new secrets
# 2. Create Cloud Scheduler job that triggers the function
# 3. Configure the function to add new secret versions
echo "Rotation topic created: secret-rotation-topic"
echo "Configure Cloud Function + Scheduler for full rotation"

# -----------------------------------------------------------
# 8. Secret with CMEK (Customer-Managed Encryption Key)
# -----------------------------------------------------------
echo ""
echo "=== Creating secret with CMEK: payment-api-key-cmek ==="
# Requires KMS key to exist first
if gcloud kms keys describe "data-encryption-key" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --keyring="data-key-ring" 2>/dev/null; then

    gcloud secrets create "payment-api-key-cmek" \
        --project="${PROJECT_ID}" \
        --replication-policy="automatic" \
        --kms-key="projects/${PROJECT_ID}/locations/${LOCATION}/keyRings/data-key-ring/cryptoKeys/data-encryption-key" \
        --description="Secret encrypted with customer-managed key"

    echo "CMEK secret created: payment-api-key-cmek"
else
    echo "Note: KMS key 'data-encryption-key' not found."
    echo "Run the CMEK setup script first, or create a CMEK secret manually."
fi

# -----------------------------------------------------------
# 9. Verify Secret Manager configuration
# -----------------------------------------------------------
echo ""
echo "=== Verifying Secrets ==="
gcloud secrets list \
    --project="${PROJECT_ID}" \
    --format="table(name,displayName,replication,createTime)"

# Describe a specific secret
echo ""
echo "=== Secret Details ==="
gcloud secrets describe "payment-api-key" \
    --project="${PROJECT_ID}" \
    --format="yaml(name,displayName,description,replication,labels)"

# -----------------------------------------------------------
# 10. IAM policy verification
# -----------------------------------------------------------
echo ""
echo "=== IAM Policies ==="
gcloud secrets get-iam-policy "payment-api-key" \
    --project="${PROJECT_ID}" \
    --format="yaml(bindings)"

echo ""
echo "=== Done ==="
echo "Secret Manager configured for project ${PROJECT_ID}"
echo "Secrets created: payment-api-key, payment-api-key-rotated"
echo "CMEK encryption available for sensitive secrets"
echo "Rotation setup: Cloud Scheduler + Cloud Function (configure separately)"
