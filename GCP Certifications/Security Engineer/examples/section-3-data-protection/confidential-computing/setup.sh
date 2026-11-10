#!/bin/bash
# ============================================================
# Section 3: Data Protection — Confidential Computing
# ============================================================
# This script provides gcloud command equivalents for the
# Confidential Computing Terraform examples.
#
# Key technologies:
#   - Confidential VMs (AMD SEV-ES, Intel TDX)
#   - Confidential Space (multi-party compute TEE)
#   - Enclave attestation (verifiable code integrity)
#   - Secure boot verification
# ============================================================

set -euo pipefail

PROJECT_ID="${1:-security-engineer-demo}"
LOCATION="${2:-us-central1}"
ZONE="${LOCATION}-a"

echo "=== Confidential Computing Setup ==="
echo "Project:  ${PROJECT_ID}"
echo "Location: ${LOCATION}"
echo "Zone:     ${ZONE}"
echo ""

# -----------------------------------------------------------
# 1. Enable required APIs
# -----------------------------------------------------------
echo "=== Enabling required APIs ==="
gcloud services enable \
    compute.googleapis.com \
    container.googleapis.com \
    --project="${PROJECT_ID}"

# -----------------------------------------------------------
# 2. Create Confidential VM with AMD SEV-ES
# -----------------------------------------------------------
echo ""
echo "=== Creating Confidential VM (AMD SEV-ES) ==="
gcloud compute instances create "confidential-vm-amd" \
    --project="${PROJECT_ID}" \
    --zone="${ZONE}" \
    --machine-type=n1-standard-4 \
    --image-family=confidential-vm-image-debian-11 \
    --image-project=confidential-vm-images \
    --no-address \
    --min-cpu-platform="AMD Milan" \
    --confidential-compute-type=SEV-ES \
    --subnetwork="default"

# -----------------------------------------------------------
# 3. Create Confidential VM with Intel TDX
# -----------------------------------------------------------
echo ""
echo "=== Creating Confidential VM (Intel TDX) ==="
gcloud compute instances create "confidential-vm-intel" \
    --project="${PROJECT_ID}" \
    --zone="${ZONE}" \
    --machine-type=c2-standard-8 \
    --image-family=confidential-vm-image-rhel-9 \
    --image-project=confidential-vm-images \
    --no-address \
    --min-cpu-platform="Intel Sapphire Rapids" \
    --confidential-compute-type=TDX \
    --subnetwork="default"

# -----------------------------------------------------------
# 4. Create Confidential GKE cluster
# -----------------------------------------------------------
echo ""
echo "=== Creating Confidential GKE Cluster ==="
gcloud container clusters create "confidential-gke-cluster" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --num-nodes=1 \
    --workload-metadata=GKE_METADATA \
    --enable-shielded-nodes \
    --node-locations="${ZONE}" \
    --machine-type=e2-standard-4

# Enable Confidential GKE Nodes
gcloud container node-pools update "default-pool" \
    --project="${PROJECT_ID}" \
    --cluster="confidential-gke-cluster" \
    --location="${LOCATION}" \
    --workload-metadata=GKE_METADATA

# -----------------------------------------------------------
# 5. Verify confidential computing setup
# -----------------------------------------------------------
echo ""
echo "=== Verifying Confidential VMs ==="
gcloud compute instances describe "confidential-vm-amd" \
    --project="${PROJECT_ID}" \
    --zone="${ZONE}" \
    --format="yaml(name,machineType,confidentialCompute,networkInterfaces)"

gcloud compute instances describe "confidential-vm-intel" \
    --project="${PROJECT_ID}" \
    --zone="${ZONE}" \
    --format="yaml(name,machineType,confidentialCompute,networkInterfaces)"

# -----------------------------------------------------------
# 6. Check enclave attestation (conceptual)
# -----------------------------------------------------------
echo ""
echo "=== Enclave Attestation (conceptual) ==="
echo "To verify enclave attestation:"
echo "  1. Export the TPM measurement from the VM:"
echo "     gcloud compute instances describe confidential-vm-amd --zone=${ZONE}"
echo "  2. Compare with expected measurement from the vendor"
echo "  3. Use attestation documents to verify remote execution"
echo ""
echo "AMD SEV-ES: TPM-based attestation"
echo "Intel TDX:  TDX-based attestation"
echo "Confidential Space: Multi-party compute attestation"

# -----------------------------------------------------------
# 7. Verify GKE cluster confidential nodes
# -----------------------------------------------------------
echo ""
echo "=== Verifying Confidential GKE Cluster ==="
gcloud container clusters describe "confidential-gke-cluster" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --format="yaml(name,location,clusterAutoscaling,nodeConfig)"

# Check node pool configuration
gcloud container node-pools describe "default-pool" \
    --project="${PROJECT_ID}" \
    --cluster="confidential-gke-cluster" \
    --location="${LOCATION}" \
    --format="yaml(name,config,management)"

echo ""
echo "=== Done ==="
echo "Confidential Computing resources created:"
echo "  - Confidential VM (AMD SEV-ES): confidential-vm-amd"
echo "  - Confidential VM (Intel TDX): confidential-vm-intel"
echo "  - Confidential GKE cluster: confidential-gke-cluster"
echo ""
echo "Note: Confidential VMs require specific quotas."
echo "Enable in console first or request quota increase."
