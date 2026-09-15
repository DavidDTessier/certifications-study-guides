terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "5.39.1"
    }
  }
}

# ============================================================
# Section 1: Configuring Access — Principal Access Boundary (PAB)
# ============================================================
# PAB limits the scope of IAM roles a principal can use.
# It prevents over-privileged service accounts from accessing
# resources outside their designated boundary.
#
# Key concepts:
#   - Attached to a resource (project, folder, org)
#   - Restricts which resources a principal can access
#   - Does NOT grant permissions — only limits existing ones
#   - Evaluated after IAM allow policies
# ============================================================

locals {
  project_id = "security-engineer-demo"
  org_id     = "123456789012"
}

# -----------------------------------------------------------
# 1. Create a service account that needs restricted access
# -----------------------------------------------------------
resource "google_service_account" "data_reader" {
  account_id   = "data-reader-sa"
  display_name = "Data Reader Service Account"
  description  = "Reads data from approved datasets only"
}

# -----------------------------------------------------------
# 2. Create the PAB policy
#    Limits data-reader-sa to only read from datasets
#    with the label "team:analytics"
# -----------------------------------------------------------
resource "google_project_access_boundary_policy" "analytics_boundary" {
  project = local.project_id
  spec {
    rules {
      available_resources = [
        "//cloudresourcemanager.googleapis.com/projects/${local.project_id}"
      ]
      available_permissions = [
        "bigquery.datasets.get",
        "bigquery.tables.get",
        "bigquery.tables.list",
        "bigquery.jobs.create",
        "storage.objects.get",
        "storage.objects.list"
      ]
      availability_conditions {
        expression = <<-EOT
          resource.labels["team"] == "analytics"
        EOT
      }
      principals = [
        "principal://iam.googleapis.com/projects/${local.project_id}/serviceAccounts/${google_service_account.data_reader.email}"
      ]
    }
  }
}

# -----------------------------------------------------------
# 3. Attach the PAB policy to the service account
# -----------------------------------------------------------
resource "google_service_account_access_boundary_policy" "data_reader_boundary" {
  project            = local.project_id
  service_account_id = google_service_account.data_reader.email
  access_boundary_policy {
    rules {
      available_resources = [
        "//bigquery.googleapis.com/projects/${local.project_id}/datasets/*",
        "//storage.googleapis.com/b/*"
      ]
      available_permissions = [
        "bigquery.datasets.get",
        "bigquery.tables.get",
        "bigquery.tables.list",
        "storage.objects.get",
        "storage.objects.list"
      ]
      availability_conditions {
        expression = <<-EOT
          resource.labels["team"] == "analytics"
        EOT
      }
    }
  }
}

# -----------------------------------------------------------
# 4. Grant Editor role (PAB will limit its effective scope)
# -----------------------------------------------------------
resource "google_project_iam_member" "data_reader_editor" {
  project = local.project_id
  role    = "roles/editor"
  member  = "serviceAccount:${google_service_account.data_reader.email}"
}
