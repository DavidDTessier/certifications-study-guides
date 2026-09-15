# GCP Security Engineer — Examples

Sample Terraform configurations and Bash scripts organized by exam section.

## Sections

| Section | Topic | Weight | Examples Directory |
|---------|-------|--------|--------------------|
| [Section 1](section-1-configuring-access/) | Configuring Access (IAM, Identity, Authorization) | ~27% | `section-1-configuring-access/` |
| [Section 2](section-2-securing-communications/) | Securing Communications (Network Security, Perimeters) | ~22% | `section-2-securing-communications/` |
| [Section 3](section-3-data-protection/) | Data Protection (DLP, Encryption, Confidential Computing) | ~23% | `section-3-data-protection/` |
| [Section 4](section-4-managing-operations/) | Managing Operations (SCC, Logging, Automation) | ~19% | `section-4-managing-operations/` |
| [Section 5](section-5-compliance/) | Compliance (Assured Workloads, Policies, Audit) | ~11% | `section-5-compliance/` |

---

## Section 1: Configuring Access (~27%)

### Subsections

| Subtopic | Example Type | Description |
|----------|-------------|-------------|
| [IAM Conditions](section-1-configuring-access/iam-conditions/) | Terraform | Time-based, IP-restricted, and resource-scoped IAM bindings |
| [IAM Deny Policies](section-1-configuring-access/iam-deny-policy/) | Terraform + Bash | Explicit deny rules that override allow policies |
| [Principal Access Boundary](section-1-configuring-access/principal-access-boundary/) | Terraform | Limits resource scope for service accounts |
| [Privileged Access Manager](section-1-configuring-access/privileged-access-manager/) | Bash | Just-in-time elevation for emergency access |

### Key Concepts
- **Roles**: Basic, Predefined, Custom
- **Resource Hierarchy**: Org → Folder → Project → Resource
- **Policy Inheritance**: Child inherits from parent; Allow + Deny = Deny wins
- **Service Account Best Practices**: Never use default SAs, avoid SA keys, use Workload Identity Federation

---

## Section 2: Securing Communications (~22%)

### Subsections

| Subtopic | Example Type | Description |
|----------|-------------|-------------|
| [Cloud Armor WAF](section-2-securing-communications/cloud-armor-waf/) | Terraform | Layer 7 WAF with OWASP rules, rate limiting, geo-blocking |
| [VPC Service Controls](section-2-securing-communications/vpc-service-controls/) | Bash | Security perimeters to prevent data exfiltration |
| [Access Context Manager](section-2-securing-communications/access-context-manager/) | Terraform | Context-aware access (BeyondCorp Enterprise) |
| [Cloud NGFW](section-2-securing-communications/cloud-ngfw/) | Terraform | Distributed firewall with micro-segmentation |
| [Cloud IDS](section-2-securing-communications/cloud-ids/) | Terraform | Intrusion detection for VPC traffic |
| [Private Service Connect](section-2-securing-communications/private-service-connect/) | Terraform | Private access to Google APIs and services |

### Key Concepts
- **Network Security Services**: Cloud NGFW (L3-L7), Cloud Armor (L7), IAP (App layer)
- **Firewall Rule Evaluation Order**: Hierarchical policy → VPC rules → Implied rules
- **Always Blocked Traffic**: GRE, non-TCP/UDP/ICMP/IPIP, TCP 25/465/587
- **Private Connectivity**: Private Google Access, Private Service Connect, VPC Service Controls

---

## Section 3: Data Protection (~23%)

### Subsections

| Subtopic | Example Type | Description |
|----------|-------------|-------------|
| [DLP Scanning](section-3-data-protection/dlp-scanning/) | Bash | Sensitive data discovery, inspection, and continuous scanning |
| [CMEK with KMS](section-3-data-protection/cmek-with-kms/) | Terraform | Customer-managed encryption keys with rotation |
| [Secret Manager](section-3-data-protection/secret-manager/) | Terraform | Secret storage with version tracking and rotation |
| [Confidential Computing](section-3-data-protection/confidential-computing/) | Terraform | Confidential VMs, Intel TDX, AMD SEV, Confidential Space |
| [Model Armor](section-3-data-protection/model-armor/) | Bash | AI/LLM protection (prompt injection, PII detection) |

### Key Concepts
- **Encryption Decision Matrix**: Google Default vs CMEK vs Cloud EKM vs CSEK
- **Key Protection Levels**: SOFTWARE (FIPS 140-2 L1), HSM (FIPS 140-2 L3), EXTERNAL
- **DLP Methods**: Redact, Replace, Bucketing, FPE, Crypto-hashing, Date shifting
- **Confidential Computing**: Confidential VMs (AMD SEV, Intel TDX), Confidential GKE Nodes, Confidential Space
- **Model Armor**: Inline AI firewall for LLM prompts/responses

---

## Section 4: Managing Operations (~19%)

### Subsections

| Subtopic | Example Type | Description | Description |
|----------|-------------|-------------|-------------|
| [SCC Findings](section-4-managing-operations/scc-findings/) | Bash | Query, mute, and export Security Command Center findings |
| [Binary Authorization](section-4-managing-operations/binary-authorization/) | Bash | Container image signing, attestation, and policy enforcement |
| [Log Sinks](section-4-managing-operations/log-sinks/) | Bash | Export logs to BigQuery, Pub/Sub, Cloud Storage |
| [CI/CD Pipeline](section-4-managing-operations/cloud-build-pipeline/) | YAML + Docker | Secure build pipeline with vulnerability scanning |

### Key Concepts
- **SCC Tiers**: Standard (free) → Premium (+ Event Threat Detection, Container Threat Detection, VM Threat Detection, Policy Intelligence)
- **Binary Authorization**: Attestor → Attestation → Policy → Enforcement
- **Logging Architecture**: Cloud Logging → Log Router → Log Buckets → Sinks → BigQuery/Pub/Sub/GCS
- **Container Security Stack**: Binary Authorization → Admission Control → Workload Identity → Secret Manager

---

## Section 5: Compliance (~11%)

### Subsections

| Subtopic | Example Type | Description |
|----------|-------------|-------------|
| [Access Approval & Transparency](section-5-compliance/access-approval-transparency/) | Bash | Control and audit Google personnel access |
| [Assured Workloads](section-5-compliance/assured-workloads/) | Bash | Pre-configured compliance folders (FedRAMP, HIPAA, PCI-DSS, etc.) |
| [Org Policy Regionalization](section-5-compliance/org-policy-regionalization/) | Bash | Data residency enforcement via organization policies |
| [Compliance Evidence Export](section-5-compliance/compliance-evidence/) | Bash | Collect audit evidence for regulatory compliance |

### Key Concepts
- **Shared Responsibility Model**: Google secures the cloud; you secure in the cloud
- **Assured Workloads Frameworks**: FEDRAMP_MODERATE, FEDRAMP_HIGH, IL4, CJIS, HIPAA, PCI_DSS, EU_REGIONS, CA_REGIONS
- **Access Transparency vs Access Approval**: Transparency = logs Google access; Approval = YOU approve/deny
- **Data Regionalization**: `constraints/gcp.resourceLocations`, VPC Service Controls, Dedicated Interconnect
- **Compliance Frameworks**: FedRAMP, HIPAA, PCI-DSS, GDPR, SOX, ISO 27001, NIST 800-53, CIS

---

## Prerequisites

### Terraform Examples
- Terraform ≥ 1.5
- Google Cloud Provider ≥ 5.39.1
- Service account with appropriate permissions
- `terraform init` before `terraform apply`

### Bash Examples
- `gcloud` CLI installed and authenticated (`gcloud auth login`)
- Appropriate IAM permissions for each operation
- Required APIs enabled before running scripts
- Shell: `bash` or `sh`

---

## Running Examples

### Terraform
```bash
cd <example-directory>
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```

### Bash Scripts
```bash
# Make executable if needed
chmod +x script.sh

# Run with required parameters
./script.sh <ORG_ID> [PROJECT_ID] [OPTIONS]
```

---

## See Also
- [GCP Security Engineer Study Guide](../README.md)
- [GCP Documentation](https://cloud.google.com/docs)
