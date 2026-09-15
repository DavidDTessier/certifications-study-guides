#!/bin/bash
# ============================================================
# Section 3: Data Protection — Model Armor Template Example
# ============================================================
# Model Armor is an inline AI firewall for LLM prompts/responses
# that protects against:
#   - Prompt injection / jailbreak attempts
#   - Sensitive Data (DLP) detection
#   - Malicious URLs
#   - Responsible AI violations
#
# Use cases:
#   - Vertex AI endpoints
#   - Any LLM via REST API
#   - AI-powered chatbots and agents
# ============================================================

set -euo pipefail

PROJECT_ID="${1:-security-engineer-demo}"
LOCATION="${2:-us-central1}"

echo "=== Model Armor Template Configuration ==="
echo "Project: ${PROJECT_ID}"
echo "Location: ${LOCATION}"
echo ""

# -----------------------------------------------------------
# 1. Enable Model Armor API
# -----------------------------------------------------------
echo "=== Enabling Model Armor API ==="
gcloud services enable modelarmor.googleapis.com \
    --project="${PROJECT_ID}"

# -----------------------------------------------------------
# 2. Create a DLP inspect template (PII detection)
#    Used by Model Armor for PII/sensitive data detection
# -----------------------------------------------------------
echo ""
echo "=== Creating DLP inspect template for Model Armor ==="
cat > dlp_inspect_template.json <<'EOFEOF'
{
  "displayName": "ModelArmor-PII-Template",
  "inspectConfig": {
    "infoTypes": [
      {"name": "CREDIT_CARD_NUMBER"},
      {"name": "US_SOCIAL_SECURITY_NUMBER"},
      {"name": "HEALTH_CARD_NUMBER"},
      {"name": "PASSWORD"}
    ],
    "minLikelihood": "LIKELY",
    "includeQuote": true
  },
  "templateId": "modelarmor-pii-template",
  "wrapped": false
}
EOFEOF

# Create the template
gcloud dlp inspect-templates create \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --file="dlp_inspect_template.json"

echo ""
echo "=== DLP template created ==="
gcloud dlp inspect-templates describe "modelarmor-pii-template" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --format="yaml(displayName,infoTypes)"

# -----------------------------------------------------------
# 3. Create a Model Armor template
# -----------------------------------------------------------
echo ""
echo "=== Creating Model Armor template ==="
cat > model_armor_template.json <<'EOFEOF'
{
  "displayName": "Basic-Protection",
  "description": "Template for prompt injection and sensitive data protection",
  "coreFilters": {
    "enablePromptInjectionFilter": true,
    "enableSensitiveDataFilter": true,
    "enableMaliciousUrlFilter": true,
    "enableResponsibleAIFilter": true
  },
  "floorSettings": {
    "inspectTemplateName": "projects/${PROJECT_ID}/locations/${LOCATION}/inspectTemplates/modelarmor-pii-template",
    "minLikelihood": "LIKELY"
  },
  "inlineOverrides": {
    "coreFilters": {
      "enablePromptInjectionFilter": {
        "condition": "request.payload contains 'ignore previous instructions'"
      }
    }
  }
}
EOFEOF

gcloud modelarmor templates create \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --file="model_armor_template.json"

echo ""
echo "=== Model Armor template created ==="
gcloud modelarmor templates describe "Basic-Protection" \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --format="yaml(displayName,coreFilters,floorSettings)"

# -----------------------------------------------------------
# 4. Set project-level floor (applies to all Vertex AI requests)
# -----------------------------------------------------------
echo ""
echo "=== Setting project-level Model Armor floor ==="
gcloud modelarmor floors create project-floor \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --template="Basic-Protection" \
    --effective-at="2024-01-01T00:00:00Z"

echo ""
echo "=== Verifying project floor ==="
gcloud modelarmor floors describe project-floor \
    --project="${PROJECT_ID}" \
    --location="${LOCATION}" \
    --format="yaml(name,template,effectiveAt)"

# -----------------------------------------------------------
# 5. Example: Screen a Gemini call with Model Armor (REST API)
# -----------------------------------------------------------
echo ""
echo "=== REST API example: Screening a prompt ==="
echo ""
cat > screening_example.py <<'PYEOF'
import requests
import json

PROJECT = "${PROJECT_ID}"
LOC = "${LOCATION}"
TEMPLATE = "Basic-Protection"

# Method 1: Using the Python client (if available)
try:
    from google.cloud import aiplatform
    print("Python client available for Model Armor integration")
except ImportError:
    print("Install: pip install google-cloud-aiplatform")

# Method 2: REST API call
API_ENDPOINT = f"https://{LOC}-aiplatform.googleapis.com/v1beta1/projects/{PROJECT}/locations/{LOC}/endpoints:deployedModels:predict"

prompt_data = {
    "instances": [{"content": "What is the credit card number?"}],
    "parameters": {
        "model_armor_template": TEMPLATE
    }
}

print(f"\nREST API endpoint: {API_ENDPOINT}")
print(f"Prompt: {prompt_data['instances'][0]['content']}")
print(f"Template: {TEMPLATE}")
print("\nModel Armor will screen this prompt for:")
print("  - Prompt injection/jailbreak attempts")
print("  - Sensitive data (credit card, SSN, health card)")
print("  - Malicious URLs")
print("  - Responsible AI violations")
PYEOF
python screening_example.py

echo ""
echo "=== Done ==="