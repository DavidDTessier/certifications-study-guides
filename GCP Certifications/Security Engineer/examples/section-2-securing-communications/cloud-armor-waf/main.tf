terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "5.39.1"
    }
  }
}

# ============================================================
# Section 2: Securing Communications — Cloud Armor WAF
# ============================================================
# Cloud Armor provides Layer 7 DDoS protection, WAF capabilities,
# and API Shield for API endpoints.
#
# Key features:
#   - OWASP ModSecurity rulesets
#   - API Shield for API protection
#   - Rate limiting
#   - Geo-blocking
#   - IP allowlist/blocklist
#   - Custom security policies
# ============================================================

locals {
  project_id  = "security-engineer-demo"
  org_id      = "123456789012"
  region      = "us-central1"
}

# -----------------------------------------------------------
# 1. Cloud Armor Security Policy (WAF)
#    Blocks common web attacks while allowing legitimate traffic
# -----------------------------------------------------------
resource "google_compute_security_policy" "waf_policy" {
  name        = "api-waf-policy"
  description = "WAF policy with OWASP rules and API Shield"
  type        = "CLOUD_ARMOR_SECURITY_POLICY"

  rule {
    action = "allow"
    match {
      version = "2021-03-25"
      config {
        src_ip_ranges   = ["0.0.0.0/0"]
        # Allow all traffic by default; specific deny rules below override
      }
    }
    priority = 2147483647
    description = "Default allow rule"
  }

  rule {
    action = "deny-403"
    match {
      version = "2021-03-25"
      config {
        src_ip_ranges   = ["0.0.0.0/0"]
        # OWASP Top 10 — SQL Injection detection
        expr = "evaluatePreconfiguredWaf('owasp-crs-2021-03-25-sqli-stable')"
      }
    }
    priority = 1000
    description = "Block SQL Injection (OWASP CRS)"
  }

  rule {
    action = "deny-403"
    match {
      version = "2021-03-25"
      config {
        src_ip_ranges   = ["0.0.0.0/0"]
        # OWASP Top 10 — XSS detection
        expr = "evaluatePreconfiguredWaf('owasp-crs-2021-03-25-xss-stable')"
      }
    }
    priority = 1100
    description = "Block Cross-Site Scripting (OWASP CRS)"
  }

  rule {
    action = "deny-403"
    match {
      version = "2021-03-25"
      config {
        src_ip_ranges   = ["0.0.0.0/0"]
        # Block known bad bots and scanners
        expr = "evaluatePreconfiguredWaf('owasp-crs-2021-03-25-exclusion-stable')"
      }
    }
    priority = 1200
    description = "Block known bad bots"
  }

  rule {
    action = "deny-403"
    match {
      version = "2021-03-25"
      config {
        src_ip_ranges   = ["0.0.0.0/0"]
        # Block requests containing sensitive data patterns
        expr = "request.query Matches \"(?i)(password|secret|api_key|token)=\" "
      }
    }
    priority = 1300
    description = "Block requests leaking credentials in query params"
  }

  # Rate limiting rule (100 requests per 60 seconds per IP)
  rule {
    action = "throttle"
    match {
      version = "2021-03-25"
      config {
        src_ip_ranges = ["0.0.0.0/0"]
      }
    }
    rate_limit_options {
      max_rate_threshold {
        count = 100
        interval_sec = 60
      }
      conform_action = "allow"
      excess_action  = "deny-429"
      enforce_on_target = true
    }
    priority = 2000
    description = "Rate limit: 100 req/min per IP, excess denied with 429"
  }

  # Geo-blocking — deny traffic from specific countries
  rule {
    action = "deny-403"
    match {
      version = "2021-03-25"
      config {
        src_ip_ranges = ["0.0.0.0/0"]
        expr = "inStr(request.headers['x-appengine-country'], 'RU') || inStr(request.headers['x-appengine-country'], 'CN')"
      }
    }
    priority = 3000
    description = "Block traffic from RU and CN based on App Engine geo headers"
  }

  # Cloud Armor API Shield — protect specific API endpoint
  rule {
    action = "allow"
    match {
      version = "2021-03-25"
      config {
        src_ip_ranges = ["0.0.0.0/0"]
        expr = "request.path == '/api/v1/submit' && request.method == 'POST'"
      }
    }
    priority = 5000
    description = "API Shield protected endpoint — /api/v1/submit"
  }

  # Log all matched rules for monitoring
  log_config {
    enable = true
    sampling_percentage = 100
  }
}

# -----------------------------------------------------------
# 2. Attach policy to backend service
# -----------------------------------------------------------
resource "google_compute_backend_service" "api_backend" {
  name        = "api-backend"
  description = "Backend service with Cloud Armor WAF protection"
  port_name   = "http"
  protocol    = "HTTP"
  timeout_sec = 30

  security_policy = google_compute_security_policy.waf_policy.id

  log_config {
    enable = true
  }
}

# -----------------------------------------------------------
# 3. Backend bucket for static content
# -----------------------------------------------------------
resource "google_storage_bucket" "static_bucket" {
  name          = "static-content-bucket"
  location      = local.region
  force_destroy = true
}

resource "google_compute_backend_bucket" "static_backend" {
  name        = "static-backend"
  description = "Backend bucket for static content"
  bucket_name = google_storage_bucket.static_bucket.name

  security_policy = google_compute_security_policy.waf_policy.id
}

# -----------------------------------------------------------
# 4. URL Map to route traffic
# -----------------------------------------------------------
resource "google_compute_url_map" "api_url_map" {
  name            = "api-url-map"
  description     = "URL map routing to API and static backends"
  default_service = google_compute_backend_bucket.static_backend.id
}
