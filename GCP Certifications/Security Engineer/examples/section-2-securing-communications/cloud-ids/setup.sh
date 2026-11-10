#!/bin/bash
# ============================================================
# Section 2: Securing Communications — Cloud IDS
# ============================================================
# This script provides gcloud command equivalents for the
# Cloud IDS Terraform example.
#
# Cloud IDS monitors VPC traffic for malicious activity using
# signature-based detection. Integrates with SCC for alerts.
# ============================================================

set -euo pipefail

PROJECT_ID="${1:-security-engineer-demo}"
ORG_ID="${2:?Usage: $0 <PROJECT_ID> <ORG_ID>}"
REGION="${3:-us-central1}"
ZONE="${4:-us-central1-a}"

echo "=== Cloud IDS Setup ==="
echo "Project: ${PROJECT_ID}"
echo "Region:  ${REGION}"
echo "Zone:    ${ZONE}"
echo ""

# -----------------------------------------------------------
# 1. Enable required APIs
# -----------------------------------------------------------
echo "=== Enabling required APIs ==="
gcloud services enable \
    compute.googleapis.com \
    securitycenter.googleapis.com \
    --project="${PROJECT_ID}"

# -----------------------------------------------------------
# 2. Create VPC and subnet for IDS deployment
# -----------------------------------------------------------
echo ""
echo "=== Creating VPC for IDS ==="
gcloud compute networks create "ids-vpc" \
    --project="${PROJECT_ID}" \
    --bgp-routing-mode=regional

gcloud compute networks subnets create "ids-subnet" \
    --project="${PROJECT_ID}" \
    --network="ids-vpc" \
    --region="${REGION}" \
    --ip-cidr-range="10.130.0.0/20"

# -----------------------------------------------------------
# 3. Create monitored Compute Engine instance
# -----------------------------------------------------------
echo ""
echo "=== Creating monitored instance ==="
gcloud compute instances create "monitored-server" \
    --project="${PROJECT_ID}" \
    --zone="${ZONE}" \
    --machine-type=e2-medium \
    --image-family=debian-11 \
    --image-project=debian-cloud \
    --tags=monitored \
    --subnetwork="ids-subnet" \
    --create-address

# -----------------------------------------------------------
# 4. Create Cloud IDS Endpoint
# -----------------------------------------------------------
echo ""
echo "=== Creating Cloud IDS Endpoint ==="
gcloud ids endpoints create "primary-ids-endpoint" \
    --project="${PROJECT_ID}" \
    --zone="${ZONE}" \
    --subnet="ids-subnet" \
    --severity=INFO \
    --description="Primary Cloud IDS endpoint monitoring VPC traffic"

# -----------------------------------------------------------
# 5. Create Packet Mirror to mirror traffic to IDS
# -----------------------------------------------------------
echo ""
echo "=== Creating Packet Mirror ==="
MONITORED_IP=$(gcloud compute instances describe "monitored-server" \
    --project="${PROJECT_ID}" \
    --zone="${ZONE}" \
    --format="value(networkInterfaces[0].accessConfigs[0].natIP)")

gcloud compute packet-mirrors create "ids-packet-mirror" \
    --project="${PROJECT_ID}" \
    --region="${REGION}" \
    --description="Mirror VPC traffic to Cloud IDS endpoint" \
    --collector-ilb-instance="monitored-server" \
    --collector-ilb-ip="${MONITORED_IP}" \
    --collector-ilb-port=4789 \
    --filter-direction=INCOMING \
    --filter-subnet="ids-subnet" \
    --enable-flow-logs

# -----------------------------------------------------------
# 6. (Optional) Create IDS Threat List for premium feed
# -----------------------------------------------------------
echo ""
echo "=== (Optional) Creating IDS Threat List ==="
# Threat lists require premium license
gcloud ids threat-lists create "premium-feed" \
    --project="${PROJECT_ID}" \
    --description="Premium IDS threat feed" \
    --window-start-time="2024-01-01T00:00:00Z" \
    --window-end-time="2024-12-31T23:59:59" || echo "Note: Premium threat lists require license"

# -----------------------------------------------------------
# 7. Verify Cloud IDS setup
# -----------------------------------------------------------
echo ""
echo "=== Verifying Cloud IDS ==="
gcloud ids endpoints describe "primary-ids-endpoint" \
    --project="${PROJECT_ID}" \
    --zone="${ZONE}" \
    --format="yaml(name,network,zone,subnet,severity,description)"

echo ""
echo "=== Packet Mirror ==="
gcloud compute packet-mirrors describe "ids-packet-mirror" \
    --project="${PROJECT_ID}" \
    --region="${REGION}" \
    --format="yaml(name,description,collectorIlb,filter)"

echo ""
echo "=== Done ==="
echo "Cloud IDS endpoint created in zone ${ZONE}"
echo "Packet mirror configured to mirror traffic to IDS endpoint"
echo "Severity level: INFO (change to HIGH/CRITICAL for production)"
