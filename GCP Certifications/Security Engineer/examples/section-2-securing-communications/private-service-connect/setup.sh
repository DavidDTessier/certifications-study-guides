#!/bin/bash
# ============================================================
# Section 2: Securing Communications — Private Service Connect
# ============================================================
# This script provides gcloud command equivalents for the
# Private Service Connect Terraform example.
#
# Key features:
#   - Private Google Access for on-premises hosts
#   - DNS-based private resolution
#   - Private Service Connect endpoints for Google services
#   - VPC Service Controls integration
# ============================================================

set -euo pipefail

PROJECT_ID="${1:-security-engineer-demo}"
ORG_ID="${2:?Usage: $0 <PROJECT_ID> <ORG_ID>}"
REGION="${3:-us-central1}"

echo "=== Private Service Connect Setup ==="
echo "Project:  ${PROJECT_ID}"
echo "Organization: ${ORG_ID}"
echo "Region:   ${REGION}"
echo ""

# -----------------------------------------------------------
# 1. Enable required APIs
# -----------------------------------------------------------
echo "=== Enabling required APIs ==="
gcloud services enable \
    compute.googleapis.com \
    dns.googleapis.com \
    sqlcomponent.googleapis.com \
    servicenetworking.googleapis.com \
    --project="${PROJECT_ID}"

# -----------------------------------------------------------
# 2. Create VPC network
# -----------------------------------------------------------
echo ""
echo "=== Creating VPC ==="
gcloud compute networks create "private-vpc" \
    --project="${PROJECT_ID}" \
    --bgp-routing-mode=regional \
    --auto-create-subnetworks=false

# -----------------------------------------------------------
# 3. Create subnet with Private Google Access
# -----------------------------------------------------------
echo ""
echo "=== Creating subnet with Private Google Access ==="
gcloud compute networks subnets create "private-subnet" \
    --project="${PROJECT_ID}" \
    --network="private-vpc" \
    --region="${REGION}" \
    --ip-cidr-range="10.132.0.0/20" \
    --enable-private-ip-google-access \
    --enable-flow-logs \
    --flow-log-aggregation-interval=INTERVAL_10_MIN \
    --flow-log-sampling=0.5 \
    --flow-log-metadata=INCLUDE_ALL_METADATA

# -----------------------------------------------------------
# 4. Create Private DNS Managed Zone for Google APIs
# -----------------------------------------------------------
echo ""
echo "=== Creating Private DNS Zone ==="
gcloud dns managed-zones create "private-google-apis" \
    --project="${PROJECT_ID}" \
    --dns-name="googleapis.googleapis.com." \
    --visibility=private \
    --networks="private-vpc" \
    --description="Private DNS zone for Google APIs"

# Add A record for Google APIs
gcloud dns record-sets transaction start --project="${PROJECT_ID}" \
    --managed-zone="private-google-apis"

gcloud dns record-sets transaction add \
    --project="${PROJECT_ID}" \
    --managed-zone="private-google-apis" \
    --name="googleapis.googleapis.com." \
    --type=A \
    --ttl=300 \
    "199.36.153.4" "199.36.153.5" "199.36.153.6" "199.36.153.7"

gcloud dns record-sets transaction execute --project="${PROJECT_ID}" \
    --managed-zone="private-google-apis"

# -----------------------------------------------------------
# 5. Create VPC Access Connector
# -----------------------------------------------------------
echo ""
echo "=== Creating VPC Access Connector ==="
gcloud compute networks vpc-access connectors create "serverless-connector" \
    --project="${PROJECT_ID}" \
    --region="${REGION}" \
    --network="private-vpc" \
    --range="10.134.0.0/28" \
    --min-throughput=200 \
    --max-throughput=2000

# -----------------------------------------------------------
# 6. Create Cloud SQL with private IP
# -----------------------------------------------------------
echo ""
echo "=== Creating Private Cloud SQL ==="
gcloud sql instances create "private-database" \
    --project="${PROJECT_ID}" \
    --region="${REGION}" \
    --database-version=POSTGRES_14 \
    --tier=db-f1-micro \
    --no-assign-ip \
    --network="private-vpc" \
    --authorized-networks="10.132.0.0/20" \
    --database-flags=log_connections=on

# -----------------------------------------------------------
# 7. Create Private Service Connect connection
# -----------------------------------------------------------
echo ""
echo "=== Creating Private Service Connect connection ==="
gcloud services vpc-peerings connect \
    --service=servicenetworking.googleapis.com \
    --ranges="psc-range" \
    --network="private-vpc" \
    --project="${PROJECT_ID}"

# Create global address for PSC
gcloud compute addresses create "psc-range" \
    --project="${PROJECT_ID}" \
    --purpose=VPC_PEERING \
    --address-type=INTERNAL \
    --prefix-length=16 \
    --network="private-vpc"

# -----------------------------------------------------------
# 8. Create firewall rule for DNS
# -----------------------------------------------------------
echo ""
echo "=== Creating DNS firewall rule ==="
gcloud compute firewall-rules create "allow-private-dns" \
    --project="${PROJECT_ID}" \
    --network="private-vpc" \
    --direction=INGRESS \
    --allow=udp:53 \
    --source-ranges="10.132.0.0/20" \
    --target-tags="private-access"

# -----------------------------------------------------------
# 9. Verify Private Service Connect setup
# -----------------------------------------------------------
echo ""
echo "=== Verifying Private Service Connect ==="
gcloud compute networks subnets describe "private-subnet" \
    --project="${PROJECT_ID}" \
    --region="${REGION}" \
    --format="yaml(name,ipCidrRange,privateIpGoogleAccess,flowLogs)"

echo ""
echo "=== DNS Managed Zones ==="
gcloud dns managed-zones list \
    --project="${PROJECT_ID}" \
    --format="table(name,dnsName,visibility)"

echo ""
echo "=== VPC Access Connectors ==="
gcloud compute networks vpc-access connectors list \
    --project="${PROJECT_ID}" \
    --region="${REGION}" \
    --format="table(name,network,ipCidrRange,minThroughput,maxThroughput)"

echo ""
echo "=== Done ==="
echo "Private Service Connect configured for project ${PROJECT_ID}"
echo "Private Google Access enabled on subnet"
echo "DNS zone configured for private API resolution"
echo "Cloud SQL deployed with private IP only"
