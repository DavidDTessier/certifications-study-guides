#!/bin/bash
# ============================================================
# Section 2: Securing Communications — Cloud NGFW
# ============================================================
# This script provides gcloud command equivalents for the
# Cloud NGFW Terraform example.
#
# Key tiers:
#   - Essentials: VPC firewall rules, IAM tags, address groups
#   - Standard: + FQDN objects, geolocation, threat intelligence
#   - Enterprise: + Intrusion Prevention Service (IPS)
# ============================================================

set -euo pipefail

PROJECT_ID="${1:-security-engineer-demo}"
ORG_ID="${2:?Usage: $0 <PROJECT_ID> <ORG_ID>}"
REGION="${3:-us-central1}"

echo "=== Cloud NGFW Setup ==="
echo "Project:   ${PROJECT_ID}"
echo "Organization: ${ORG_ID}"
echo "Region:    ${REGION}"
echo ""

# -----------------------------------------------------------
# 1. Enable required APIs
# -----------------------------------------------------------
echo "=== Enabling required APIs ==="
gcloud services enable \
    compute.googleapis.com \
    networksecurity.googleapis.com \
    --project="${PROJECT_ID}"

# -----------------------------------------------------------
# 2. Create VPC network and subnet
# -----------------------------------------------------------
echo ""
echo "=== Creating VPC ==="
gcloud compute networks create "enterprise-vpc" \
    --project="${PROJECT_ID}" \
    --bgp-routing-mode=regional \
    --auto-create-subnetworks=false

gcloud compute networks subnets create "main-subnet" \
    --project="${PROJECT_ID}" \
    --network="enterprise-vpc" \
    --region="${REGION}" \
    --ip-cidr-range="10.128.0.0/20"

# -----------------------------------------------------------
# 3. Create Cloud NGFW Firewall Policy (Org-level)
# -----------------------------------------------------------
echo ""
echo "=== Creating NGFW Firewall Policy ==="
gcloud compute firewall-policies create "enterprise-ngfw-policy" \
    --project="${PROJECT_ID}" \
    --organization="${ORG_ID}" \
    --region="${REGION}" \
    --description="Cloud NGFW policy for enterprise security controls"

# -----------------------------------------------------------
# 4. Add allow internal traffic rule
# -----------------------------------------------------------
echo ""
echo "=== Adding allow internal traffic rule ==="
gcloud compute firewall-policies rules create 1000 \
    --project="${PROJECT_ID}" \
    --firewall-policy="enterprise-ngfw-policy" \
    --action=allow \
    --direction=INGRESS \
    --source-ranges="10.128.0.0/16" \
    --target-all-resources \
    --target-all-service-accounts \
    --description="Allow internal traffic"

# -----------------------------------------------------------
# 5. Add deny all external ingress rule
# -----------------------------------------------------------
echo ""
echo "=== Adding deny all external ingress rule ==="
gcloud compute firewall-policies rules create 2000 \
    --project="${PROJECT_ID}" \
    --firewall-policy="enterprise-ngfw-policy" \
    --action=deny \
    --direction=INGRESS \
    --source-ranges="0.0.0.0/0" \
    --target-all-resources \
    --description="Deny all external ingress (default deny)"

# -----------------------------------------------------------
# 6. Add allow internal egress rule
# -----------------------------------------------------------
echo ""
echo "=== Adding allow internal egress rule ==="
gcloud compute firewall-policies rules create 1000 \
    --project="${PROJECT_ID}" \
    --firewall-policy="enterprise-ngfw-policy" \
    --action=allow \
    --direction=EGRESS \
    --destination-ranges="10.0.0.0/8" \
    --target-all-resources \
    --description="Allow internal egress"

# -----------------------------------------------------------
# 7. Add FQDN rule to block malicious domains
# -----------------------------------------------------------
echo ""
echo "=== Adding FQDN block rule ==="
gcloud compute firewall-policies rules create 2100 \
    --project="${PROJECT_ID}" \
    --firewall-policy="enterprise-ngfw-policy" \
    --action=deny \
    --direction=EGRESS \
    --enabled \
    --fqdn-patterns="malicious-domain.example.com,*.malware.example.org" \
    --target-all-resources \
    --description="Block known malicious FQDNs"

# -----------------------------------------------------------
# 8. Create a Compute Engine instance with tags
# -----------------------------------------------------------
echo ""
echo "=== Creating web server instance ==="
gcloud compute instances create "web-server" \
    --project="${PROJECT_ID}" \
    --zone="${REGION}-a" \
    --machine-type=e2-medium \
    --image-family=debian-11 \
    --image-project=debian-cloud \
    --tags="web-server,frontend" \
    --subnetwork="main-subnet"

# -----------------------------------------------------------
# 9. Add tag-based rule for micro-segmentation
# -----------------------------------------------------------
echo ""
echo "=== Adding tag-based firewall rule ==="
gcloud compute firewall-policies rules create 3000 \
    --project="${PROJECT_ID}" \
    --firewall-policy="enterprise-ngfw-policy" \
    --action=allow \
    --direction=INGRESS \
    --enabled \
    --source-ranges="10.128.0.0/20" \
    --target-tags="web-server" \
    --description="Allow web server traffic from VPC"

# -----------------------------------------------------------
# 10. Create Network Security Address Group
# -----------------------------------------------------------
echo ""
echo "=== Creating Address Group ==="
gcloud network-security address-groups create "threat-intel-addresses" \
    --project="${PROJECT_ID}" \
    --location="global" \
    --parent="organizations/${ORG_ID}" \
    --type=IPV4 \
    --capacity=100 \
    --description="Known threat IP addresses"

# -----------------------------------------------------------
# 11. Verify NGFW configuration
# -----------------------------------------------------------
echo ""
echo "=== Verifying NGFW Policy ==="
gcloud compute firewall-policies describe "enterprise-ngfw-policy" \
    --project="${PROJECT_ID}" \
    --region="${REGION}" \
    --format="yaml(name,description,rules)"

# List all rules
echo ""
echo "=== Firewall Policy Rules ==="
gcloud compute firewall-policies rules list \
    --project="${PROJECT_ID}" \
    --firewall-policy="enterprise-ngfw-policy" \
    --region="${REGION}" \
    --format="table(priority,action,direction,description,match.config.srcIpRanges,match.config.fqdnMatches)"

echo ""
echo "=== Address Groups ==="
gcloud network-security address-groups list \
    --project="${PROJECT_ID}" \
    --location="global" \
    --format="table(name,type,capacity,description)"

echo ""
echo "=== Done ==="
echo "Cloud NGFW policy 'enterprise-ngfw-policy' created"
echo "Rules: allow internal, deny external, FQDN block, tag-based"
echo "Address group for threat intelligence created"
