terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "5.39.1"
    }
  }
}

# ============================================================
# Section 3: Data Protection — Confidential Computing
# ============================================================
# Confidential Computing encrypts data in memory using hardware
#-based TEEs (Trusted Execution Environments), protecting data
# while it's being processed.
#
# Key technologies:
#   - Confidential VMs (AMD SEV-ES, Intel TDX)
#   - Confidential Space (multi-party compute TEE)
#   - Enclave attestation (verifiable code integrity)
#   - Secure boot verification
# ============================================================

locals {
  project_id = "security-engineer-demo"
  location   = "us-central1"
}

# -----------------------------------------------------------
# 1. Confidential VM with AMD SEV-ES
# -----------------------------------------------------------
resource "google_compute_instance" "confidential_vm_amd" {
  name         = "confidential-vm-amd"
  machine_type = "n1-standard-4"
  zone         = "${local.location}-a"

  # Confidential compute flag
  confidential_compute {
    # AMD SEV-ES with TPM for attestation
    hardware_enclave_attestation = "TRUSTED_PLATFORM_MODULE"
  }

  # Restrict to trusted images only
  guest_accelerators {
    accelerator_type = "NVIDIA_TESLA_K80"
    accelerator_count = 0
  }

  # Minimal OS image
  boot_disk {
    initialize_params {
      image = "confidential-vm-image-debian-11"
    }
  }

  network_interface {
    # Private only - no external IP
    access_config {
      nat_ip = ""
    }
  }

  # Confidential VMs require specific quotas
  # Must enable in console first or via support
  # Enable with: gcloud compute confidential-vms create ...
}

# -----------------------------------------------------------
# 2. Confidential VM with Intel TDX
# -----------------------------------------------------------
resource "google_compute_instance" "confidential_vm_intel" {
  name         = "confidential-vm-intel"
  machine_type = "c2-standard-8"
  zone         = "${local.location}-a"

  confidential_compute {
    # Intel TDX (Trust Domain Extensions)
    hardware_enclave_attestation = "INTEL_TDX"
  }

  boot_disk {
    initialize_params {
      image = "confidential-vm-image-rhel-9"
    }
  }

  network_interface {
    access_config {
      nat_ip = ""
    }
  }
}

# -----------------------------------------------------------
# 3. Confidential Space (multi-party compute)
# -----------------------------------------------------------
resource "google_compute_instance" "confidential_space" {
  name         = "confidential-space-workbench"
  machine_type = "n2-standard-4"
  zone         = "${local.location}-a"

  confidential_compute {
    # Confidential Space for multi-party secure computation
    space {
      # For multi-party workloads
    }
  }

  boot_disk {
    initialize_params {
      image = "confidential-space-image"
    }
  }

  network_interface {
    access_config {
      nat_ip = ""
    }
  }
}

# -----------------------------------------------------------
# 4. Enclave attestation setup
# -----------------------------------------------------------
resource "google_compute_attested_node" "enclave_node" {
  name          = "enclave-node"
  machine_type  = "e2-medium"
  zone          = "${local.location}-a"
  guest_accelerators {
    accelerator_type = "NVIDIA_TESLA_K80"
  }

  attested_node_config {
    # Enable attestation for remote verification
    measurement {
      measurement_method = "TEE"
    }

    # The expected measurement (provided by the cloud provider)
    expected_measurement = "BASE64-ENCODED-TEE-MEASUREMENT"

    # Expected measurements per vendor:
    # AMD SEV-ES: SEV-ES-specific measurement
    # Intel TDX: TDX-specific measurement
    # Confidential Space: Space-specific measurement
  }
}

# -----------------------------------------------------------
# 5. Confidential GKE cluster (node level)
# -----------------------------------------------------------
resource "google_container_cluster" "confidential_gke" {
  name               = "confidential-gke-cluster"
  location           = local.location
  initial_node_count = 1

  confidential_space_config {
    # Enable Confidential GKE Nodes (Intel TDX or AMD SEV-SNP)
  }

  # Node configuration for confidential workloads
  node_config {
    machine_type = "e2-standard-4"
    oauth2_access_scope = []
  }
}