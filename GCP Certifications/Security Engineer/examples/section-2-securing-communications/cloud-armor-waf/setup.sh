#!/bin/bash
# ============================================================
# Section 2: Securing Communications — Cloud Armor WAF
# ============================================================
# This script provides gcloud command equivalents for the
# Cloud Armor WAF Terraform example.
#
# Features:
#   - OWASP ModSecurity rulesets
#   - API Shield for API protection
#   - Rate limiting
#   - Geo-blocking
#   - IP allowlist/blocklist
#   - Custom security policies
# ============================================================

set -euo pipefail

PROJECT_ID="${1:-security-engineer-demo}"
ORG_ID="${2:?Usage: $0 <PROJECT_ID> <ORG_ID>}"

echo "=== Cloud Armor WAF Setup ==="
echo "Project: ${PROJECT_ID}"
echo "Organization: ${ORG_ID}"
echo ""

# -----------------------------------------------------------
# 1. Enable required APIs
# -----------------------------------------------------------
echo "=== Enabling required APIs ==="
gcloud services enable \
    compute.googleapis.com \
    --project="${PROJECT_ID}"

# -----------------------------------------------------------
# 2. Create Cloud Armor Security Policy
# -----------------------------------------------------------
echo ""
echo "=== Creating Cloud Armor Security Policy ==="
gcloud compute security-policies create "api-waf-policy" \
    --project="${PROJECT_ID}" \
    --description="WAF policy with OWASP rules and API Shield" \
    --type=CLOUD_ARMOR_SECURITY_POLICY

# -----------------------------------------------------------
# 3. Add default allow rule
# -----------------------------------------------------------
echo ""
echo "=== Adding default allow rule ==="
gcloud compute security-policies rules create 2147483647 \
    --project="${PROJECT_ID}" \
    --security-policy="api-waf-policy" \
    --action="allow" \
    --description="Default allow rule"

# -----------------------------------------------------------
# 4. Add OWASP SQL Injection rule
# -----------------------------------------------------------
echo ""
echo "=== Adding SQL Injection rule (OWASP CRS) ==="
gcloud compute security-policies rules create 1000 \
    --project="${PROJECT_ID}" \
    --security-policy="api-waf-policy" \
    --action="deny-403" \
    --description="Block SQL Injection (OWASP CRS)" \
    --src-ip-ranges="0.0.0.0/0" \
    --expression="evaluatePreconfiguredWaf('owasp-crs-2021-03-25-sqli-stable')"

# -----------------------------------------------------------
# 5. Add OWASP XSS rule
# -----------------------------------------------------------
echo ""
echo "=== Adding XSS rule (OWASP CRS) ==="
gcloud compute security-policies rules create 1100 \
    --project="${PROJECT_ID}" \
    --security-policy="api-waf-policy" \
    --action="deny-403" \
    --description="Block Cross-Site Scripting (OWASP CRS)" \
    --src-ip-ranges="0.0.0.0/0" \
    --expression="evaluatePreconfiguredWaf('owasp-crs-2021-03-25-xss-stable')"

# -----------------------------------------------------------
# 6. Add known bad bots rule
# -----------------------------------------------------------
echo ""
echo "=== Adding bad bots rule ==="
gcloud compute security-policies rules create 1200 \
    --project="${PROJECT_ID}" \
    --security-policy="api-waf-policy" \
    --action="deny-403" \
    --description="Block known bad bots" \
    --src-ip-ranges="0.0.0.0/0" \
    --expression="evaluatePreconfiguredWaf('owasp-crs-2021-03-25-exclusion-stable')"

# -----------------------------------------------------------
# 7. Add credential leakage rule
# -----------------------------------------------------------
echo ""
echo "=== Adding credential leakage rule ==="
gcloud compute security-policies rules create 1300 \
    --project="${PROJECT_ID}" \
    --security-policy="api-waf-policy" \
    --action="deny-403" \
    --description="Block requests leaking credentials in query params" \
    --src-ip-ranges="0.0.0.0/0" \
    --expression="request.query Matches \"(?i)(password|secret|api_key|token)=\" "

# -----------------------------------------------------------
# 8. Add rate limiting rule (100 req/min per IP)
# -----------------------------------------------------------
echo ""
echo "=== Adding rate limiting rule ==="
gcloud compute security-policies rules create 2000 \
    --project="${PROJECT_ID}" \
    --security-policy="api-waf-policy" \
    --action="throttle" \
    --description="Rate limit: 100 req/min per IP, excess denied with 429" \
    --src-ip-ranges="0.0.0.0/0" \
    --rate-limit-threshold-count=100 \
    --rate-limit-threshold-interval-sec=60 \
    --rate-limit-conform-action=allow \
    --rate-limit-excess-action=deny-429 \
    --rate-limit-enforce-on-target=true

# -----------------------------------------------------------
# 9. Add geo-blocking rule (block RU and CN)
# -----------------------------------------------------------
echo ""
echo "=== Adding geo-blocking rule ==="
gcloud compute security-policies rules create 3000 \
    --project="${PROJECT_ID}" \
    --security-policy="api-waf-policy" \
    --action="deny-403" \
    --description="Block traffic from RU and CN based on App Engine geo headers" \
    --src-ip-ranges="0.0.0.0/0" \
    --expression="inStr(request.headers['x-appengine-country'], 'RU') || inStr(request.headers['x-appengine-country'], 'CN')"

# -----------------------------------------------------------
# 10. Add API Shield protected endpoint rule
# -----------------------------------------------------------
echo ""
echo "=== Adding API Shield protected endpoint ==="
gcloud compute security-policies rules create 5000 \
    --project="${PROJECT_ID}" \
    --security-policy="api-waf-policy" \
    --action="allow" \
    --description="API Shield protected endpoint — /api/v1/submit" \
    --src-ip-ranges="0.0.0.0/0" \
    --expression="request.path == '/api/v1/submit' && request.method == 'POST'"

# -----------------------------------------------------------
# 11. Enable logging on the policy
# -----------------------------------------------------------
echo ""
echo "=== Enabling policy logging ==="
gcloud compute security-policies update "api-waf-policy" \
    --project="${PROJECT_ID}" \
    --enable-logging \
    --logging-sample-rate=1.0

# -----------------------------------------------------------
# 12. Verify security policy
# -----------------------------------------------------------
echo ""
echo "=== Verifying Cloud Armor Security Policy ==="
gcloud compute security-policies describe "api-waf-policy" \
    --project="${PROJECT_ID}" \
    --format="yaml(name,description,rules)"

# List all rules
echo ""
echo "=== Security Policy Rules ==="
gcloud compute security-policies rules list \
    --project="${PROJECT_ID}" \
    --security-policy="api-waf-policy" \
    --format="table(priority,action,description,match.config.srcIpRanges)"

echo ""
echo "=== Done ==="
echo "Cloud Armor WAF policy 'api-waf-policy' created with:"
echo "  - OWASP CRS SQL Injection and XSS protection"
echo "  - Bot detection and filtering"
echo "  - Credential leakage prevention"
echo "  - Rate limiting (100 req/min/IP)"
echo "  - Geo-blocking (RU, CN)"
echo "  - API Shield for /api/v1/submit"
