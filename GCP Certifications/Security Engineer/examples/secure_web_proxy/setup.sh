#!/bin/bash
# ============================================================
# Secure Web Proxy — Bash Command Equivalents
# ============================================================
# This script provides the gcloud equivalent commands for
# the Secure Web Proxy Terraform configuration.
#
# Features:
#   - Secure Web Gateway deployment
#   - TLS certificate via Private CA
#   - Gateway security policy for web filtering
#   - Proxy-only subnetwork
# ============================================================

set -euo pipefail

LOCATION="${1:-us-central1}"
ORG_ID="${2:?Usage: $0 <LOCATION> <ORG_ID>}"
BILLING_ID="${3:?Usage: $0 <LOCATION> <ORG_ID> <BILLING_ACCOUNT_ID>}"

echo "=== Secure Web Proxy Setup ==="
echo "Location:    ${LOCATION}"
echo "Organization: ${ORG_ID}"
echo "Billing:     ${BILLING_ID}"
echo ""

# -----------------------------------------------------------
# 1. Create project (random ID to avoid conflicts)
# -----------------------------------------------------------
PROJECT_ID="prj-demo-swp-$((RANDOM % 1000))"
echo "=== Creating project ==="
gcloud projects create "${PROJECT_ID}" \
    --name="Demo Secure Web Proxy Demo Project" \
    --org="${ORG_ID}"

gcloud beta billing projects link "${PROJECT_ID}" \
    --billing-account="${BILLING_ID}"

# -----------------------------------------------------------
# 2. Enable required APIs
# -----------------------------------------------------------
echo ""
echo "=== Enabling required APIs ==="
gcloud services enable \
    compute.googleapis.com \
    privateca.googleapis.com \
    networksecurity.googleapis.com \
    --project="${PROJECT_ID}"

# -----------------------------------------------------------
# 3. Create VPC network and subnetworks
# -----------------------------------------------------------
echo ""
echo "=== Creating VPC network ==="
gcloud compute networks create "demo-network" \
    --project="${PROJECT_ID}" \
    --bgp-routing-mode=regional \
    --mtu=1460

echo "=== Creating subnetworks ==="
# Regular subnet for gateway
gcloud compute networks subnets create "demo-subnet" \
    --project="${PROJECT_ID}" \
    --network="demo-network" \
    --region="${LOCATION}" \
    --range="10.128.0.0/20" \
    --role=ACTIVE \
    --purpose=PRIVATE

# Proxy-only subnet (required for Secure Web Gateway)
gcloud compute networks subnets create "demo-proxy-only-subnetwork" \
    --project="${PROJECT_ID}" \
    --network="demo-network" \
    --region="${LOCATION}" \
    --range="192.168.0.0/23" \
    --role=ACTIVE \
    --purpose=REGIONAL_MANAGED_PROXY \
    --enable-flow-logs

# -----------------------------------------------------------
# 4. Create Private CA Pool and Certificate Authority
# -----------------------------------------------------------
echo ""
echo "=== Creating Private CA Pool ==="
gcloud privateca pools create "demo-ca-pool" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --tier=ENTERPRISE

echo "=== Creating Certificate Authority ==="
gcloud privateca certificate-authorities create "demo-authority" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --pool="demo-ca-pool" \
    --config="{subject_config={subject={organization=\"DavidDTessier\",common_name=\"demo-authority\"},subject_alt_name={dns_names=[\"daviddtessier.ca\"]}},x509_config={ca_options={is_ca=true},key_usage={base_key_usage={cert_sign=true,crl_sign=true},extended_key_usage={server_auth=true}}},key_spec={algorithm=RSA_PKCS1_4096_SHA256}}" \
    --deletion-protection=false \
    --skip-grace-period \
    --ignore-active-certificates-on-deletion

# -----------------------------------------------------------
# 5. Create TLS private key and certificate
# -----------------------------------------------------------
echo ""
echo "=== Creating TLS private key ==="
gcloud compute addresses create "demo-tls-ip" \
    --project="${PROJECT_ID}" \
    --region="${LOCATION}"

echo "=== Creating certificate from CA ==="
gcloud privateca certificates create "cert-1" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --pool="demo-ca-pool" \
    --certificate-authority="demo-authority" \
    --lifetime=86000s \
    --config="{subject_config={subject={common_name=\"san1.daviddtessier.ca\",country_code=\"us\",organization=\"DavidDTessier\",organizational_unit=\"enterprise\",locality=\"mountain view\",province=\"california\",street_address=\"1600 amphitheatre parkway\"},subject_alt_name={email_addresses=[\"david@daviddtessier.ca\"],ip_addresses=[\"127.0.0.1\"],uris=[\"http://www.ietf.org/rfc/rfc3986.txt\"]}},x509_config={ca_options={is_ca=true},key_usage={base_key_usage={cert_sign=true,crl_sign=true},extended_key_usage={server_auth=false}},name_constraints={critical=true,permitted_dns_names=[\"*.daviddtessier.ca\"],excluded_dns_names=[\"*.deny.daviddtessier.ca\"],permitted_ip_ranges=[\"10.0.0.0/8\"],excluded_ip_ranges=[\"10.1.1.0/24\"],permitted_email_addresses=[\".daviddtessier.ca\"],excluded_email_addresses=[\".deny.example.com\"],permitted_uris=[\".daviddtessier.ca\"],excluded_uris=[\".deny.daviddtessier.ca\"]}}}"

# -----------------------------------------------------------
# 6. Create Gateway Security Policy
# -----------------------------------------------------------
echo ""
echo "=== Creating Gateway Security Policy ==="
gcloud network-security gateway-security-policies create "demo-policy-name" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}"

echo "=== Adding Gateway Security Policy Rule ==="
gcloud network-security gateway-security-policy-rules create "demo-policyrule-name" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --gateway-security-policy="demo-policy-name" \
    --enabled \
    --priority=1 \
    --session-matcher="host() == 'daviddtessier.ca'" \
    --tls-inspection-enabled \
    --basic-profile=ALLOW

# -----------------------------------------------------------
# 7. Create Secure Web Gateway
# -----------------------------------------------------------
echo ""
echo "=== Creating Secure Web Gateway ==="
gcloud network-security gateways create "demo-swg-gateway1" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --addresses="10.128.0.99" \
    --type=SECURE_WEB_GATEWAY \
    --ports=443 \
    --scope="my-default-scope1" \
    --certificate-urls="projects/${PROJECT_ID}/locations/${LOCATION}/certificateAuthorities/demo-authority" \
    --gateway-security-policy="demo-policy-name" \
    --network="demo-network" \
    --subnetwork="demo-subnet" \
    --delete-swg-autogen-router-on-destroy

echo ""
echo "=== Done ==="
echo "Secure Web Proxy is deployed in project ${PROJECT_ID}"
echo "Gateway: demo-swg-gateway1 at ${LOCATION}"
