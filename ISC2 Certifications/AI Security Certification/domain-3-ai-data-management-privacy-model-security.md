# Domain 3: AI Data Management, Privacy, and Model Security (19%)

Part of the [ISC2 AI Security Pilot Exam study guide](00-overview.md). Exam weight: 19%.

## Exam requirements

The following are the objectives this domain is tested on, as listed in the Pilot Exam Outline.

### 3.1 Establishing AI Data Governance, Lineage, and Accountability

- Data ownership roles (e.g., information owner, steward, controller)
- Data sovereignty and cross-border residency requirements
- Data classification, tagging, and sensitive data impact assessments
- Data provenance, lineage, and sourcing (e.g., real vs. synthetic)
- Chain-of-custody controls
- AI data lifecycle (e.g., collection, validation, transformation, retention, archiving, deletion)

#### Data ownership roles (information owner, steward, controller)

Effective data governance splits accountability across three distinct roles—strategic (Information Owner), operational (Data Steward), and legal (Data Controller)—to ensure data is valuable, reliable, and compliant. While one individual or organization may wear multiple hats, separating these mandates prevents business goals from overriding data integrity or legal privacy obligations.

**Data / Information Owner (Senior Business Role)**:

- **Primary Focus:** Business Value & Strategy
- **Core Mandate:**
  - Accountable internally for the data's business value, sensitivity classification, and approving who may access it and for what purpose.
  - Non-technical role; does not run infrastructure.
- **Key Question Answered:** "What is this data worth, and who can use it?"
- **GDPR Relevance:**
  - Classifies personal and Special Category data (`Art. 9`) and ensures every approved use case respects purpose limitation (`Art. 5(1)(b)`) and data minimization (`Art. 5(1)(c)`).
- **EU AI Act Relevance:**
  - Approves whether existing datasets can be repurposed for AI training, validation, or testing, documents the system's intended purpose (required before `Article 10` tests can be evaluated), and aligns dataset use with the system's risk tier (e.g., `Annex III High-Risk AI`).
  - **Key Example:** Research Director (approves patient dataset access for clinical AI studies) or Head of Retail Banking (owns customer transaction data).

**Data Steward (Operational Quality & Governance)**:

- **Primary Focus:** Data Quality, Definitions & Day-to-Day Rules
- **Core Mandate:** Acts on the owner's behalf to maintain accuracy, schemas, metadata, lineage, and day-to-day governance rules.
- **Key Question Answered:** "Is this data clean, consistent, well-documented, and fit for purpose?"
- **GDPR Relevance:** Operationalizes accuracy (`Art. 5(1)(d)`) and storage limitation (`Art. 5(1)(e)`), and maintains the metadata and processing logs that feed the Records of Processing Activities (`Art. 30`).
- **EU AI Act Relevance:** Directly executes `Article 10 (Data and Data Governance)` for high-risk AI—documenting data origin/provenance and cleaning steps (`Art. 10(2)(b)–(c)`), verifying datasets are relevant, representative, and error-free (`Art. 10(3)`), and examining/mitigating biases (`Art. 10(2)(f)–(g)`) for technical documentation (`Annex IV`).
- **Key Example:** Clinical Informatics Lead (manages EHR schemas and bias audits) or Business Analyst (maintains field definitions for a fraud training table).

**Data Controller**:

- **Primary Focus:** Legal & Privacy
- **Core Mandate:**
  - Determines the purposes and means of processing personal data.
  - Bears ultimate external statutory liability (typically the organization itself, not a single employee).
- **Key Question Answered:** "Are we legally allowed to process this data this way?"
- **GDPR Relevance:** Establishes the lawful basis (`Art. 6 / Art. 9`), carries overarching controller accountability (`Art. 24`), runs Data Protection Impact Assessments (`Art. 35`), governs third-party processors via Data Processing Agreements (`Art. 28`), and enforces data subject rights (including automated decision-making rules under `Art. 22`).
- **EU AI Act Relevance:**
  - Maps to the AI Provider (if developing/placing the model on the market) or AI Deployer (if operating a third-party model).
  - Bears legal accountability for human oversight, Fundamental Rights Impact Assessments (`Art. 27`), and justifying the strict necessity of processing special category data for bias detection and correction (note: moved from `Art. 10(5)` to `Art. 4a` following the 2026 Digital Omnibus on AI, Regulation (EU) 2026/1744).
- **Key Example:** The Hospital (or the Bank)—the legal entity responsible for compliance, DPIAs, and regulatory audits.

**Data Custodian (IT & Security Execution)**:

- **Primary Focus:** Infrastructure, Storage & Technical Controls
- **Core Mandate:**
  - Operates the systems that store and process the data—handling encryption, backups, logging, and IAM/access enforcement.
  - Follows the owner's rules; does not decide who gets access.
- **Key Question Answered:** "Is this data securely stored, available, and protected according to policy?"
- **GDPR Relevance:**
  - Implements technical security of processing (`Art. 32`) such as encryption, pseudonymization, resilience, and access controls.
  - If an external cloud vendor, typically acts as a Data Processor (`Art. 28`) bound to process data only on the controller's documented instructions.
- **EU AI Act Relevance:**
  - Enforces cybersecurity and robustness controls (`Art. 15`) across the data pipeline, maintains immutable audit logs for high-risk systems, and prevents unauthorized tampering or poisoning of training/validation repositories.
- **Key Example:** Cloud Storage / Platform Security Team running the encrypted data lake and enforcing RBAC/IAM policies.

**Data User / Consumer (Downstream Actor)**:

- **Primary Focus:** Authorized Consumption & Model Execution
- **Core Mandate:** Accesses and uses the data strictly within the permissions and guardrails approved by the owner and enforced by the custodian.
- **Key Question Answered:** "How can I use this approved data to build or run my model?"
- **GDPR Relevance:** Bound by least-privilege access and purpose limitation—cannot copy datasets to unauthorized environments or repurpose them beyond the approved lawful basis (doing so risks turning an internal team or vendor into an unauthorized controller).
- **EU AI Act Relevance:** Applies `Article 10` design choices in practice during feature engineering, annotation, and testing, and flags data anomalies or data gaps back to the **Data Steward** (`Art. 10(2)(h)`) and risk-management process (`Art. 9`).  
- **Key Example:** ML Engineer training a fraud-detection model or a clinical AI researcher running approved validation scripts.

Together, the two regulations close a major governance gap:

- GDPR governs the lawful handling of personal data regardless of technology
- EU AI Act makes the Data Steward's operational quality and bias controls legally auditable under `Article 10` whenever that data feeds a high-risk AI system.

#### Data sovereignty and cross-border residency requirements

Data sovereignty and cross-border residency govern where data physically lives, whose laws can reach it, and what legal mechanisms are required every time it moves. In modern AI pipelines, compliance fails when teams treat sovereignty as a "pick the right cloud region for the model" checkbox. Every derived artifact and runtime hop—prompts, embeddings, vector databases, logs, and tool calls—counts as a potential restricted transfer.

**Core Concept Breakdown**:

- **Data Residency (Physical Location)**
  - **_Core Question_:** Where does the data physically sit and run?
  - **_What Sets It_:** Usually contract, enterprise policy, or cloud architecture choice (e.g., pinning storage to eu-central-1 in Frankfurt).
  - **_Typical Failure Mode:_** Primary databases stay in the EU, but backups, observability logs, or vector read replicas quietly spin up in a US region.
- **Data Localization (Strict Statutory Keep-in-Country)**
  - **_Core Question:_** Is the data legally forbidden from leaving the country?
  - **_What Sets It_:** National statutes or sectoral regulators (e.g., China’s PIPL, RBI payment rules in India).
  - **_Typical Failure Mode_:** Sending regulated local records to an offshore API or model endpoint without required statutory approval.
- **Data Sovereignty (Jurisdictional Reach)**
  - **_Core Question_:** Whose laws and courts can compel access to the data?
  - **_What Sets It_:** The jurisdiction of the data subject, the physical infrastructure, and the parent company operating the cloud/service.
  - **_Typical Failure Mode_:** Data resides physically in Frankfurt, but the cloud provider is US-headquartered and subject to the US CLOUD Act—meaning residency is met, but sovereign exposure remains.

**Regulatory Relevance - GDPR vs. EU AI Act**:

- **GDPR Relevance (Chapter V, Articles 44–50)**
  - GDPR does not mandate strict EU-only storage, but it prohibits transferring personal data outside the European Economic Area (EEA) without an approved legal mechanism—such as an **Adequacy Decision**, **Standard Contractual Clauses (SCCs)**, or **Binding Corporate Rules (BCRs)** backed by a **Transfer Impact Assessment (TIA)**.
  - Critically, under `Article 4(2)` and EDPB guidance, "transfer" covers remote access, API calls, and retrieval—meaning sending EU personal data into a non-EEA vector store or context window is a restricted transfer even if it isn't permanently stored there.
- **EU AI Act Relevance (Data Governance & Traceability)**
  - The EU AI Act does not create a standalone cross-border transfer regime, so GDPR Chapter V remains the primary rule for personal data movement.
  - However, `Article 10 (Data and Data Governance)` and high-risk logging/documentation rules (`Annex IV`) demand end-to-end provenance, traceability, and auditability across training, validation, and operational pipelines. If a system routes EU data to an undocumented US-hosted vector database, it violates both GDPR transfer rules and AI Act governance documentation requirements. (Note: Following the Digital Omnibus on AI, obligations for stand-alone high-risk systems apply from December 2, 2027, and August 2, 2028 for embedded high-risk AI).

**Example Analysis**:

- **Scenario:** EU customer embeddings stored in a US-hosted vector database may be a restricted transfer even though the model runs in the EU.
- In the example—EU customer embeddings stored in a US-hosted vector database while the LLM runs in the EU—three hidden AI governance traps collide:
  - **The "Copy Problem" (Embeddings Are Personal Data):**
    - Vector embeddings are mathematical representations, not true anonymization. Because they can be inverted, queried, or linked back to source text, regulators treat customer embeddings as pseudonymized personal data still fully in scope of GDPR.
    - **The Split-Pipeline Illusion:**
      - Pinning the LLM inference endpoint to Frankfurt only protects one layer.
      - In a RAG pipeline, the embedding store, retrieval call, orchestration layer, and prompt/response logs each create separate data-flow boundaries.
    - **Who Is Accountable (Tying Back to Our 5-Role Model):**
      - The **_Data Controller_** must execute SCCs/TIAs and log the transfer in its Record of Processing Activities (`Art. 30`)—or prohibit US storage outright.
      - The **_Data Owner_** approves which regional boundaries apply to customer records before they are vectorized.
      - The **_Data Steward_** tracks derived copies (embeddings and chunked indexes) in the data catalog and lineage inventory.
      - The **_Data Custodian_** enforces regional pinning, blocks cross-region read replicas, and locks down KMS/encryption keys.
      - The **_Data User (ML engineer)_** must use the approved regional vector endpoint rather than pointing a prototype at a default US SaaS cluster.

##### Main Transfer Routes Under GDPR

Under **Chapter V** of the GDPR (`Articles 44–50`), personal data can only leave the European Economic Area (EEA)—whether physically stored abroad or remotely accessed via an API or cloud service—through a strict hierarchy of legal routes.

**Adequacy Decisions (Article 45) — The Simplest Route**:

- The European Commission formally determines that a non-EEA country, territory, or specific framework provides an "essentially equivalent" level of data protection to the GDPR.
- **How it works:** Data flows freely as if it were staying inside the EEA—no extra contracts or **_Transfer Impact Assessments (TIAs)_** are required.
- **Examples:** Canada (commercial organizations only), the UK, Japan, South Korea, Switzerland, New Zealand, and the EU–U.S. Data Privacy Framework (DPF) (only for US companies that actively self-certify).

**Appropriate Safeguards (Article 46) — The Workhorse Route**:

- When there is no adequacy decision (or a US vendor isn't DPF-certified), organizations must use a legally binding instrument to carry GDPR protections with the data—usually backed by a **Transfer Impact Assessment (TIA)** to evaluate local surveillance/government access laws and apply supplementary technical controls (like strong encryption or pseudonymization).
- **Standard Contractual Clauses (SCCs):**
  - Pre-approved, non-modifiable European Commission contract templates between the data exporter and importer.
  - This is the most common route for SaaS, cloud, and AI vendors.
- **Binding Corporate Rules (BCRs):**
  - Internally binding, regulator-approved privacy policies used for intra-group transfers within multinational corporations.
  - They take months or years to get approved.
- **Approved Codes of Conduct & Certification Mechanisms:** Industry-specific or third-party certified frameworks (Articles 40 & 42) that remain valid but far less common in practice.

**Derogations for Specific Situations (Article 49) — The Last Resort**:

- When neither adequacy nor appropriate safeguards are in place, transfers are only allowed under narrow, occasional, and non-repetitive exceptions—never for routine business operations or continuous AI pipelines.
- Narrower exceptions
- **Common triggers:** Explicit, informed consent from the individual; necessity to perform a contract; important reasons of public interest; establishing/defending legal claims; or protecting vital interests (e.g., a medical emergency).

##### Transfer Impact Assessment (TIA)

A Transfer Impact Assessment (TIA) is a mandatory risk assessment required under the GDPR whenever an organization transfers personal data outside the European Economic Area (EEA) using Article 46 Appropriate Safeguards—most commonly Standard Contractual Clauses (SCCs) or Binding Corporate Rules (BCRs).

It came out of the landmark [**Schrems II ruling (2020)**](https://www.gdprsummary.com/schrems-ii/) by the Court of Justice of the European Union, which held that signing an SCC contract isn't enough on paper: the data exporter has to verify that the destination country's laws won't override the contract and undermine GDPR protections.

**What a TIA Actually Evaluates**:

- When you conduct a TIA (typically mapped to the European Data Protection Board's 6-step guidance), you examine:
  - **The Transfer Mapping:** What exact data is moving, who the recipient is, what format it's in (e.g., raw text, embeddings, logs), and whether onward transfers happen to sub-processors.
  - **Destination Country Laws:** Specifically, whether local surveillance, national security, or law enforcement statutes allow authorities to compel access to the data without EU-equivalent safeguards, judicial oversight, or redress rights for EU citizens.
  - **Practical Likelihood of Access:** Looking at how those laws work in practice—for instance, whether your data type (e.g., B2B SaaS logs vs. telecom or consumer chat data) is actually targeted by intelligence agencies.
  - **Supplementary Measures:** If the destination country's laws create a gap, you must document the technical, contractual, or organizational safeguards that close it.

**Common Supplementary Measures (Especially for AI)**:

- **Technical (Strongest):** End-to-end encryption or client-side encryption / pseudonymization where the encryption keys stay exclusively inside the EU (so even if a foreign government compels the vendor to hand over the database, they only get unreadable ciphertext).
- **Contractual:** Requiring the vendor to notify you of government access requests, challenge unlawful requests, and publish transparency reports.
- **Organizational:** Strict access minimization, limiting what gets stored in the destination region, and regular compliance audits.

**When You Need One vs. When You Don't**:

- **Required:** Whenever you rely on SCCs, BCRs, or other Article 46 safeguards to send EU personal data to a non-adequate country (or to a US vendor that is not certified under the EU–U.S. Data Privacy Framework).
- **Not Required:** When the transfer is covered by an **Adequacy Decision (Article 45)**—such as Canada (commercial organizations) or a DPF-certified US provider—because the European Commission has already done the legal assessment for you.

> **Note on the outcome:** If a TIA shows that local laws allow disproportionate access and no supplementary measures can effectively protect the data (for example, the vendor needs to process unencrypted EU personal data in the clear on foreign servers), the GDPR requires you to suspend or block the transfer—or move that component (like your vector database) into an EEA region.

**UK Transfer**
Under UK GDPR (enforced by the ICO), cross-border **"restricted transfers"**—including remote access to overseas AI models or vector databases—mirror the EU GDPR hierarchy but require UK-specific legal instruments. Where available, organizations rely on UK adequacy regulations (such as the **UK–US Data Bridge**, provided the US vendor is certified under both the DPF and its UK Extension, or adequacy covering the EEA and countries like Canada). When no adequacy exists, EU SCCs cannot be used alone; instead, organizations must use either the standalone [**International Data Transfer Agreement (IDTA)**](https://ico.org.uk/for-organisations/uk-gdpr-guidance-and-resources/international-transfers/appropriate-safeguards/what-are-standard-data-protection-clauses-the-uk-idta-and-the-addendum/) or the UK Addendum bolted onto existing EU SCCs, backed by a [Transfer Risk Assessment (TRA)](https://www.dpocentre.com/blog/navigating-international-data-transfers-tias-vs-tras/) (the UK's pragmatic equivalent to the EU's TIA, checking that protections are "not materially lower" after the transfer). Narrow Article 49 exceptions remain a last resort and cannot cover continuous, routine AI data flows.

#### Data classification, tagging, and sensitive data impact assessments

Data classification, tagging, and sensitive data impact assessments (SDIAs) form a closed governance loop:

- **Data classification** defines what the data is (assigning it to a sensitivity tier based on business, legal, and privacy risk).
- **Data tagging** attaches machine-readable metadata so policy enforcement travels with the artifact.
- **Sensitive data impact assessments (SDIAs)** evaluate real-world harm if exposed—including emergent risks created by aggregation, context, and AI/analytics pipelines.

**Example:** A dataset tagged _"confidential"_ that is merged with a public one may become identifying, so the combined set needs reassessment.

The core lesson of the example—a `Confidential` dataset becoming identifying after joining with a `Public` dataset—is that sensitivity is not a fixed intrinsic property of a file. It is a relational and contextual state. Treating labels as immutable stamps rather than dynamic assertions creates silent exposure gaps, particularly during **ETL (Extract, Transform, Load)** joins, data-lake exports, **RAG (Retrieval-Augmented Generation)** indexing, and model fine-tuning.

**Core Analysis**:

**Classification vs. Tagging: Separation of Semantics and Enforcement**:

- **_Classification (Taxonomy)_:** Establishes standardized business tiers (for example, `Public`, `Internal`, `Confidential`, `Restricted`) mapped to baseline controls such as encryption at rest/in transit, retention schedules, data residency, and **DLP (Data Loss Prevention)** rules—policies that monitor and block unauthorized sharing or exfiltration of sensitive content.
  - **Standard Business Taxonomy Labels**
    - **Public**
      - **_Example:_** Published product pages
      - **Typical AI Controls:_** Use freely, but record the source and licence
    - **Internal**
      - **_Example:_** Meeting notes, internal wikis
      - **_Typical AI Controls:_** Staff-only access; no sending to external model APIs without approval
    - **Confidential**
      - **_Example:_** Customer lists, contracts
      - **_Typical AI Controls:_** Owner approval, encryption, audit of access, region limits
    - **Restricted**
      - **_Example:_** Health records, payment data, special category data
      - **Typical AI Controls:_** Impact assessment, strict need-to-know, approved environments only, no external services without legal sign-off
- **_Tagging (Binding & Propagation):_** Attaches structured, machine-readable metadata (descriptive attributes about data, such as sensitivity tier, data subject category, jurisdiction, retention expiry, and lineage ID) to objects, columns, schemas, or prompts. Lineage refers to the recorded history of where data originated, how it moved, and how it was transformed.
- **_Why static labels fail:_** Manual or file-level tags degrade when data moves across boundaries—via CSV/Parquet exports, screenshot/OCR pipelines, unlabelled warehouse views, or API serialization that strips metadata headers.

**The Aggregation & Linkage Problem (Why the Example Matters)**:

- **_Mosaic / Linkage Effect:_**
  - The phenomenon where two individually low-risk or non-identifying datasets become uniquely identifying when combined.
  - By joining on quasi-identifiers (attributes that do not identify someone alone—such as timestamps, ZIP/postal codes, rare diagnoses, org roles, or device telemetry—but can pinpoint an individual when combined), a dataset can cross the re-identification threshold.
- **_Label Inheritance Inversion:_**
  - Standard label inheritance automatically propagates the highest sensitivity tag present in a source lineage graph (max(sensitivity)).
  - However, harm is non-monotonic (it does not strictly follow a simple "pick the highest existing label" rule): combining a Confidential cohort table with a Public municipal registry can elevate a dataset from "confidential business/ops" to PII (Personally Identifiable Information) or SPI (Sensitive Personal Information), creating higher legal, regulatory, and harm consequences than either source alone.
- **_Inference Risk in Analytics & AI:_**
  - Even if raw identifiers are masked, embeddings (numerical vector representations of text/data), aggregate queries, or fine-tuned model weights can leak information through membership inference (determining whether a specific record was in the training/source set) or reconstruction attacks (rebuilding underlying sensitive attributes from outputs).

**Impact Assessments as Continuous State Machines**:

- **_Traditional PIAs (Privacy Impact Assessments) or DPIAs (Data Protection Impact Assessments):**
  - Formal processes used to identify and minimize privacy risks of a project or system—often behave like one-time compliance checkboxes at project intake.
- In modern architectures, reassessment must be event-driven, triggered by schema diffs, new joins/views, cross-border replication, retention extensions, or model training runs.
- **Harm evaluation should score likelihood × severity across dimensions:** privacy/re-identification, regulatory/statutory breach (including sector and regional mandates such as GDPR, HIPAA, NIST-aligned controls, or Canadian federal/provincial privacy regimes), operational/safety impact, and reputational/economic damage.

**Control & Reassessment Matrix**:

- **Ingestion & Schema**
  - **_Primary Mechanism:_** Column-level cataloging, automated classifiers, and DLP (Data Loss Prevention).
  - **_Typical Failure Mode:_** Unmapped shadow tables; free-text PII (Personally Identifiable Information) in notes.
  - **_Required Guardrail / Reassessment Trigger:_** Block unprofiled loads into shared zones; quarantine on confidence drift.
- **Transform & Join**
  - **_Primary Mechanism:_** Lineage graphs (such as OpenLineage metadata).
  - **_Typical Failure Mode:_** Downstream views inherit stale or lower tags.
  - **_Required Guardrail / Reassessment Trigger:_** Recompute effective label on every join or union; flag quasi-identifier overlap.
- **Storage & Access**
  - **Primary Mechanism:_** ABAC / PBAC (Attribute-/Policy-Based Access Control) tied to tags.
  - **Typical Failure Mode:_** RBAC (Role-Based Access Control) bypass via legacy BI extracts or replicas.
  - **Required Guardrail / Reassessment Trigger:_** Enforce attribute checks at the query or gateway layer; strip or block untagged exports.
**AI & Sharing**
  - **_Primary Mechanism:_** Sensitivity-aware egress, RAG ACLs (Retrieval-Augmented Generation Access Control Lists), and synthetic data checks.
  - **_Typical Failure Mode:_** Cross-tenant retrieval or memorization leakage.
  - **_Required Guardrail / Reassessment Trigger:_** Re-run the SDIA (Sensitive Data Impact Assessment) before vector indexing, external sharing, or fine-tuning.

**Key Definitions Reference**:

- **_ABAC / PBAC (Attribute-/Policy-Based Access Control):_**
  - Access control models that grant or deny permissions dynamically based on tags/attributes (user clearance, data label, jurisdiction, context) rather than static group membership alone (RBAC).
- **_De-identification vs. Re-identification:_**
  - De-identification removes or obscures direct identifiers (names, government IDs); re-identification reverses that process by linking remaining attributes back to a specific person.
- **_k-Anonymity:_**
  - A privacy metric guaranteeing that any combination of quasi-identifiers in a dataset matches at least k individuals, reducing the chance of singling someone out.
- **_Data Lakehouse:_**
  - A data platform combining low-cost object storage (data lakes) with structured database management, ACID transactions, and governance features (data warehouses).
- **_TTL (Time-to-Live):_**
  - An expiration timer attached to a record, tag, or approval (such as an SDIA) after which it must be automatically invalidated or re-verified.

**Practical Takeaways for Architecture & Governance**:

- **_Separate "sensitivity" from "identifiability/harm" tags:_**
  - Keep a tier label for baseline transport/storage controls alongside orthogonal attributes (`contains_quasi_ids`, `lineage_hash`, `jurisdiction`, `assessment_id`).
- **_Enforce join-time policy gates:_**
  - Treat SQL views, dbt models, and feature-store merges that combine sources with different tags as policy transitions, requiring automated k-anonymity/linkage checks or reviewer sign-off.
- **_Bind TTLs to assessments:_**
  - Attach an expiration or re-verification condition to every SDIA so stale approvals cannot silently cover drifted datasets.

#### Data provenance, lineage, and sourcing (real vs. synthetic)

Data provenance, lineage, and sourcing establish where data comes from, how it changed, and whether it is real or synthetic. Together, they make pipelines auditable and prevent false confidence—especially around synthetic data (artificially generated records intended to mimic statistical properties of real data without exposing individuals).

> **Example:** A team generates synthetic patient records with a model trained on real ones; a membership test reveals that some synthetic records are near-copies of real patients.

The core lesson of the example—**synthetic** patient records turning out to be near-copies of **real** patients—is that synthetic is not automatically privacy-safe. Generative models can memorize tail records, rare comorbidities, or distinctive phrasing, turning "synthetic" outputs into a covert PII (Personally Identifiable Information) or PHI (Protected Health Information) breach.

**Core Analysis**
**Provenance vs. Lineage vs. Sourcing**:

- **_Provenance (Origin):_** The authoritative record of where an artifact first came from—source system, collector, licensing terms, consent scope, or capturing instrument.
- **_Lineage (Transformation History):_** The step-by-step graph of every operation applied since ingestion (filters, joins, imputations, anonymization, feature engineering, model checkpoints).
- **_Sourcing (Real vs. Synthetic):_** Explicit labeling of whether records are real (observed from subjects/systems), synthetic (generated by statistical models, simulators, or LLMs), or hybrid/augmented (real records enriched with synthetic rows or embeddings).

**Why Synthetic Data Still Leaks (The Memorization Problem)**:

- **_Memorization & Near-Duplicates:_** Over-parameterized models—especially on smaller or skewed cohorts—can store verbatim or near-verbatim training examples and emit them under targeted prompts or sampling.
- **_Membership Inference Attacks (MIAs):_** Privacy tests that determine whether a specific real individual's record was present in a model's training set by analyzing outputs, confidence, or proximity to generated samples.
- **_Attribute & Linkage Leakage:_** Even without exact name/ID matches, synthetic rows with rare combinations of quasi-identifiers (attributes that narrow identity when combined, such as age, postal code, and diagnosis) can reveal real patients.

**Governance Implications for Pipelines & AI**:

- **_Cryptographic & Metadata Binding:_** Provenance and lineage must survive exports, checkpoints, and RAG (Retrieval-Augmented Generation) indexes (for example, via signed manifests or OpenLineage events), rather than living in slide decks.
- **_Separate Utility Claims from Privacy Proofs:_** Passing a downstream accuracy check does not validate privacy; synthetic releases need empirical leakage audits (MIAs, nearest-neighbor distance checks, and differential privacy—mathematical noise bounds that limit any single record's influence—where applicable).
- **_Downstream Contamination:_** Feeding synthetic outputs back into training loops without sourcing tags causes model collapse (degrading tail fidelity and amplifying artifacts over generations).

**Control & Verification Checklist**:

- **_Ingestion & Provenance:_** Record source ID, consent/license basis, and capture timestamp; reject unverified external drops.
- **_Generation & Sourcing:_** Tag outputs as synthetic with generator version, training-set digest, and derived_from_real flag.
- **_Leakage Testing:_** Run membership inference and near-duplicate/outlier checks before sharing, publishing, or fine-tuning; quarantine high-similarity records.
- **_Lineage & Retention:_** Propagate upstream sensitivity and TTL (Time-to-Live) constraints across transformations; re-verify after retraining.

#### Chain-Of-Custody (CoC) Controls

In **forensics and legal/incident response**, **_chain of custody_** proves **admissibility** and **integrity**: 

- Who collected an artifact,
- How it was sealed/hashed,
- Every handoff, and that it was not tampered with.

In data governance and AI pipelines, provenance, lineage, tagging, and impact assessments do the same job continuously for living datasets and model artifacts:

- Proving origin,
- Transformation history,
- Sourcing (real vs. synthetic),
- And whether a join or training run changed risk.

Chain of custody and lineage overlap but are not the same. Lineage describes transformations. Custody describes possession and integrity. When a dataset is challenged in a dispute or an investigation, lineage explains how it was built and custody shows it was not tampered with.

**From Source to Model: Where lineage and custody are recorded**:

- **_1. Collect_**
  - Record source, license, owner
- **_2. Validate_**
  - Hash and classify the data
- **_3. Store_**
  - Version it, log every access
- **_4. Train_**
  - Link the dataset version to the run
- **_5. Release_**
  - Link data to model in the registry

Each hand-off gets a record, so the question _"what trained this model?"_ has an answer.

**Where Chain of Custody Maps Directly To Governance**:

- **_Custody & Handoff Logs → Tagging & Lineage:_**
  - Both track actor/system identity, timestamps, and transfer events.
  - In data pipelines, OpenLineage or catalog audit logs act as automated handoff receipts; ABAC/PBAC policy gates act like evidence-room access locks.
- **_Tamper Evidence → Provenance & Digests:_**
  - Forensic CoC relies on cryptographic hashes and seals; data pipelines rely on dataset/checkpoint digests, signed manifests, and DLP controls to catch silent mutation or header stripping.
- **_Admissibility & Scope → SDIAs & Sourcing:_**
  - Just as a break in custody can invalidate evidence, missing derived_from_real sourcing tags or stale SDIAs (Sensitive Data Impact Assessments) can invalidate compliance, licensing, or release decisions—especially when synthetic data leaks real records.

**Where Data Governance Has to Go Further**:

- **_Transformation vs. Preservation:_**
  - Forensic CoC aims to **freeze** an artifact unchanged.
  - Data pipelines must transform (joins, aggregations, embeddings, fine-tuning), so non-monotonic risk—like a `Confidential` table becoming identifying after a Public join—has no exact parallel in a static evidence bag.
- **_Generative Replication:_**
  - A seized drive isn't supposed to spawn near-duplicates of witnesses; a generative model trained on real patients can emit near-copies, requiring membership-inference and similarity gates alongside custody logs.

#### AI Data Lifecycle

**Definition**
Describes how data is sourced, shaped, stored, served, evaluated, and retired across AI systems—and, critically, how outputs and feedback loop back into future inputs. Unlike traditional BI pipelines (which treat data mostly as a one-way stream toward reports), AI workloads multiply copies across warehouses, feature stores, vector indexes, prompts, and agent tool calls.   Governance works best when it is embedded as a continuous layer traveling with the data (ownership, lineage, classification, retention, and policy-as-code) rather than bolted on at release gates.

![AI Data Lifecycle Governance](./images/ai-data-lifecycle-governance.jpeg)
<sub> Fig 1. - AI governance decision and oversight flow. </sub>

##### The 6 Stages of the AI Data Lifecycle & Governance Ties

- **Stage 1 - Ingest**
  - **_What Happens (Including GenAI / Agents):_** Collecting structured events, SaaS feeds, documents, wikis, tickets, and third-party datasets.
  - **_Primary Risk / Failure Mode:_** Unlicensed/unconsented sources; missing origin metadata.
  - **_Governance Controls & Ties:_** Intake charters, named data/model owners, risk tiering, source/consent logging, day-one classification.
- **Stage 2 - Store**
  - **_What Happens (Including GenAI / Agents):_** Persisting raw and derived copies across lakes, warehouses, snapshots, feature stores, and vector indexes.
  - **_Primary Risk / Failure Mode:_** "Shadow" copies losing labels; over-broad storage.
  - **_Governance Controls & Ties:_** Discovery/cataloging (DSPM/CSPM), encryption, RBAC/ABAC, backup & restore testing.
- **Stage 3 - Prepare**
  - **_What Happens (Including GenAI / Agents):_** Cleaning, deduplicating, labeling, PII scrubbing, chunking, and embedding for retrieval or fine-tuning.
  - **_Primary Risk / Failure Mode:_** Context stripping (dropping owner/sensitivity tags during chunking/joins).
  - **_Governance Controls & Ties:_** Data contracts, schema/quality SLAs, source-level masking, dataset versioning tied to lineage.
- **Stage 4 - Training & Serve**
  - **_What Happens (Including GenAI / Agents):_** Delivering data to training runs, RAG pipelines, fine-tuning jobs, and autonomous agents.
  - **_Primary Risk / Failure Mode:_** Prompt/context leakage; over-privileged agent writes.
  - **_Governance Controls & Ties:_** Policy-as-code enforcement (allowed for training vs. retrieval vs. blocked), short-lived scoped credentials, tool-call logs.
- **Stage - 5 Evaluate & Learn**
  - **_What Happens (Including GenAI / Agents):_** Logging prompts, responses, human feedback, red-team/eval runs, and drift/quality telemetry.
  - **_Primary Risk / Failure Mode:_** Ungoverned feedback poisoning future training or RAG indexes.
  - **_Governance Controls & Ties:_** Continuous observability, bias/fairness & threshold gates, HITL escalation for high-risk decisions, versioned feedback loops.
- **Stage 6 -  Retire & Forget**
  - **_What Happens (Including GenAI / Agents):_** Archiving, expiring copies/backups, executing deletion/unlearning requests, and decommissioning.
  - **_Primary Risk / Failure Mode:_** Orphaned embeddings or snapshots surviving deletion requests.
  - **_Governance Controls & Ties:_** Dependency/lineage maps showing every downstream consumer, retention schedules, verifiable deletion/audit evidence.

**Core Governance Pillars That Bind the Lifecycle**:

- **_Accountability & RACI:_**
  - Separate asset ownership (AI/data owners accountable for intake, deployment, and retirement) from independent risk/compliance oversight and stewardship.
- **_End-to-End Lineage & Context:_**
  - Link raw sources $\rightarrow$ transformations/chunks $\rightarrow$ dataset versions $\rightarrow$ model/index versions $\rightarrow$ runtime decisions.
- **_Proportional, Regulatory-Ready Controls:_**
  - Scale rigor to risk tier and map checkpoints to frameworks such as NIST AI RMF, OECD AI Principles, GDPR, and regional AI acts (including long-horizon record retention where applicable).
- **_Recoverability:_**
  - Treat backups, vector rebuilds, and rollback criteria as tested operational controls—not assumptions. 

Data sovereignty and residency requirements dictate where data may be stored and processed. A model trained on data from one jurisdiction may be hosted in another, and each movement is a transfer that may require legal mechanisms. Cross-border residency is often violated by convenience choices such as using a foreign managed vector database.

Classification and tagging attach sensitivity labels to data so that controls can follow it. Sensitive data impact assessments evaluate what happens if a dataset is exposed or misused, and they must be repeated when data is combined, since combined datasets can be more identifying than their parts.

Provenance answers where data came from. Lineage traces how it was transformed on the way to a model. Sourcing distinguishes real data from synthetic data, and synthetic data is not automatically safe: it can memorize and leak the real records it was generated from, and it can carry the biases of its generator. Recording the source and method for every dataset is what makes later incident response possible.

Chain-of-custody controls record who handled data and when, using tamper-evident logs or signed manifests. They matter in legal contexts and in forensic reconstruction.

The AI data lifecycle runs through collection, validation, transformation, retention, archiving, and deletion. Each stage needs a control. Validation catches corrupt or malicious records before they reach training. Deletion must reach every copy, including derived datasets, caches, and backups.

**Exam angles.** Distinguish owner from steward from controller. Know that synthetic data inherits risks from its source data. Know that combined datasets require reassessment.

**Sources.** Building an Anonymization Pipeline (Arbuckle, El Emam) covers data lifecycle and transformation in a privacy engineering context. Software Supply Chain Security (Crossley) covers provenance and integrity concepts applicable to datasets.

- OWASP Top 10 for LLM Applications 2026: LLM01 Prompt Injection, LLM02 Sensitive Information Disclosure, LLM03 Excessive Agency, LLM04 Supply Chain, LLM05 Data and Model Poisoning, LLM06 Unbounded Consumption, LLM07 Misinformation, LLM08 Vector and Embedding Weaknesses, LLM09 Vector and Embedding Weaknesses, and LLM10 Improper Output Handling. The 2026 edition renumbers several 2025 entries, so always name the edition and the number together.

### 3.2 Implementing Data Privacy and Compliance Controls

- Privacy by Design principles (e.g., consent, purpose limitation, lawful usage, data minimization)
- Data protection techniques (e.g., tokenization, anonymization, differential privacy, masking, noise injection)
- Global privacy regulations (e.g., GDPR, HIPAA, PCI DSS)
- AI-specific privacy challenges (e.g., unintentional bias, right to erasure)

#### Privacy by Design principles (consent, purpose limitation, lawful usage, data minimization)

- Integrates and embeds data protection measures into systems, processes, and products during design and development
- Applying privacy safeguards throughout the AI system’s lifecycle
- Addresses privacy risks before they arise
- Under the GDPR the idea appears as _"data protection by design and by default"_ (`Article 25`).
- By design means that, the controller builds in technical and organizational measures that put the data protection principles into practice.
- By default means that, without any action by the user, only the personal data needed for each purpose is processed, and not made available to an unlimited number of people.

- **Core Privacy Principles**:
  - **_Notice_**:
    - Informing users when they are interacting with AI
    - Notifying users if AI is used in data processing or decision-making
    - Clarifying whether user inputs and outputs are stored and used for AI training or improvement
    - **Example**:
      - A just-in-time banner explaining why a mobile app is requesting location access before the OS prompt appears.
  - **_Choice_**:
    - Allow users to accept or reject data collection and usage
    - Clearly inform users how their data will be used
    - Ensure users have the right to make informed choices about their data
    - **Example:**
      - Letting a user decline optional analytics cookies or marketing emails while still letting them complete their checkout normally.
  - **_Consent_**:
    - Obtaining clear & informed approval for data use in AI systems
    - Consent must be clear, specific, and freely given
    - Explain data use in simple terms
    - Ensure individuals fully understand what they are agreeing to
    - **Example**:
      - Using unchecked opt-in boxes for marketing emails instead of pre-checked boxes or buried terms of service.
  - **_Purpose Limitation_**:
    - Collect and use data only for clearly defined and legitimate objectives
    - Purpose for learning and production phases is different
    - Ensure purposes are lawful, clear, and communicated to users
    - **Example**:
      - Customer support transcripts collected for service quality cannot be used to train a sales model without a new legal basis and notice.
  - **_Data Minimization_**:
    - Limit data collection to what is essential for the intended purpose
    - Minimize the chances of misuse or breaches
    - Align data collection with legal and privacy standards
    - **Example**:
      - Asking a newsletter subscriber only for their email address—not their phone number, home address, or date of birth.
  - **_Transparency_**:
    - Personal data processing should be open and visible to the people affected
    - Important requirement across the EU AI Act, emerging AI codes and best practices, and broader data protection laws
    - **Example**:
      - Publishing a clear change log when privacy practices update, or providing a readable dashboard showing what data an account currently holds.
  - **_Lawful Usage / Bias_**:
    - Processing personal data requires a valid legal basis
    - Organizations must choose the most suitable basis for the activity (e.g. Contract necessity, or legitimate interests)
    - Selected basis should be reviewed and justified to confirm it fits the purpose and context
    - **Example:**
      - Processing a user's shipping address to fulfill an order they placed, rather than selling that address to third-party data brokers.

- [**Cavoukian’s 7 Foundational Principles of Privacy by Design**](https://student.cs.uwaterloo.ca/~cs492/papers/7foundationalprinciples_longer.pdf)
  - **_Proactive not Reactive; Preventative not Remedial:_** Anticipates and prevents privacy invasions before they happen—closest to building privacy in from the start.
  - **_Privacy as the Default:_** No action required by the user to get maximum protection; opt-out and retention limits happen automatically.
  - **_Privacy Embedded into Design:_** Treats privacy as a core architectural component (threat modeling, schema limits, access boundaries), not a bolt-on policy.
  - **_Positive-Sum, not Zero-Sum:_** Rejects false trade-offs (e.g., privacy vs. security or utility); aims for win-win designs like strong encryption plus telemetry.
  - **_End-to-End Lifecycle Protection:_** Covers cradle-to-grave handling—secure ingestion, transit, storage, sharing, and verifiable deletion/purge schedules.
  - **_Visibility and Transparency:_** Keeps practices auditable, documented, and verifiable by users and regulators—not just buried in a privacy notice.
  - **_Respect for User Privacy:_** Keeps the user at the center with granular controls, clear notices, and accessible redress.

- **Additional Statutory & Engineering Principles**
  - **_Storage Limitation / Retention:_** Purging or anonymizing records once they outlive their purpose—even if you didn't over-collect initially.
  - **_Accuracy & Integrity:_** Keeping personal data current and tamper-evident so decisions aren't made on stale or corrupted records.
  - **_Security & Confidentiality:_** Protecting data via encryption, least privilege, and key management (necessary, though not sufficient on its own).
  - **_Accountability:_** Assigning ownership, records of processing, DPIAs, and vendor oversight so principles are enforceable.
  - **_Data Subject Rights:_** Practical mechanisms for access, correction, portability, objection, and erasure.

###### AI Data Lifecycle & Privacy Principles

- **Stage 1 - Collection & Ingestion (Lawful Usage, Notice, Consent, Choice, Data Minimization)**:
  - Confirm a valid legal basis before scraping, logging, or pulling from third-party APIs.
  - Inform users before data is captured (Notice) and offer real opt-outs or consent toggles for model training vs. core service delivery (Consent & Choice).
  - Drop unneeded metadata or PII at the ingestion boundary (Data Minimization).
- **Stage 2 - Preparation & Preprocessing (Data Minimization, Purpose Limitation, Lawful Usage)**
  - Strip, redact, tokenize, or anonymize PII (names, emails, account IDs) before datasets hit staging.
  - Verify that datasets collected for one task (e.g., customer support QA) aren't quietly merged into a training corpus for an unrelated model without a new legal basis and notice (Purpose Limitation).
- **Stage 3 - Training & Fine-Tuning (Purpose Limitation, Data Minimization, Transparency)**
  - Keep training corpora strictly scoped to the model's intended use case.
  - Use techniques like differential privacy or federated learning to limit memorization of individual records (Data Minimization).
  - Maintain model cards and data lineage records documenting what sources trained the model (Transparency).
- **Stage 3 - Evaluation & Deployment (Transparency, Notice, Choice)**
  - Test for PII leakage, memorization, and unintended inference before release.
  - Clearly inform end users when they are interacting with an AI system or automated decision-maker (Notice), explain how outputs are generated (Transparency), and offer human review or non-AI alternatives where feasible (Choice).
- **Stage 4 - Inference & Production Use (Data Minimization, Notice, Choice, Consent, Purpose Limitation)**
  - Do not log or retain user prompts and outputs longer than needed for the request (Data Minimization).
  - If prompts are reused for future fine-tuning or RLHF, treat that as a new purpose requiring explicit notice and an opt-in/opt-out control (Purpose Limitation, Consent, Choice).
- **Stage 5 - Monitoring, Retention & Retirement (Purpose Limitation, Data Minimization, Transparency)**
  - Apply strict TTLs (time-to-live) to raw prompts, logs, and vector embeddings so data doesn't linger indefinitely.
  - Track and document model retraining, unlearning requests, or full dataset purges so deletion obligations can be verified (Transparency).

**Where AI Pipelines Usually Break Down**:

- **_Silent purpose creep:_** Logs, support tickets, or user feedback collected to debug an app quietly flow into fine-tuning pipelines—violating Purpose Limitation, Notice, and Choice all at once.
- **_Persistent embeddings & weights:_** Deleting a user's row from a relational database does not automatically remove their data from vector stores, checkpoints, or fine-tuned weights, creating a conflict with Data Minimization and Consent withdrawal.
- **_Opaque prompts at inference:_** Users often assume their prompts stay private to the session; without clear Notice and Choice at the UI layer, defaulting prompts into training data breaks user trust and compliance.



#### Data Protection Techniques

Data protection techniques are the technical and administrative controls used to safeguard sensitive information from unauthorized access, corruption, or loss throughout its lifecycle—at rest, in transit, and in use.

- **Pseudonymization**
  - Identifiable information is replaced with artificial identifiers to protect privacy while allowing data analysis
  - **_Example_:** Replacing customer names with unique codes (e.g., "User123") in a dataset
- **De-Identification**
  - Process of removing or masking SOME personal identifiers from data to prevent the identification of individuals
  - **_Example:_** Removing names, addresses, and phone numbers from a database
- **Anonymization**
  - Process that irreversibly removes or alters ALL personal identifiers from data, making it impossible to trace back to an individual
  - **_Example:_** Removing names and replacing birthdates with age ranges in a dataset
  - **_Technique_**:
    - `k-anonymity`:
      - A tabular data-privacy rule:
        - every record must share its quasi-identifiers (like age, sex, or postal code) with at least $k - 1$ others, making any individual's row indistinguishable within a group of size $\ge k$.
      - **_How it's achieved:_**
        - Strip direct IDs, then generalize (e.g., age ranges, 3-character postal/FSA codes) or suppress outliers.
      - **Key blind spots:**
        - **_Homogeneity:_** Leaks if everyone in the group shares the same sensitive attribute.
        - **_High dimensionality:_** More columns shrink groups and ruin data utility.
        - **_Linkage/composability:_** Auxiliary data or repeated releases erode protection.
      - **Stronger neighbors:**
        - `l-diversity`: varied sensitive values
        - `t-closeness`: matching overall distributions
        - differential privacy: formal worst-case bounds for ML/telemetry
- **Data Obfuscation / Masking**
  - Technique that hides sensitive data by replacing it with scrambled or masked values to protect privacy
  - **_Example:_** Replacing a credit card number "1234-5678-9012-3456" with "XXXX-XXXXXXXX-3456
- **Data Minimization**
  - Practice of collecting and retaining only the minimum amount of data necessary to fulfill a specific purpose
  - **_Example:_** Collecting only a customer’s email address instead of full contact details for a newsletter subscription

**Privacy Enhancing Technologies (PETs)**
Method or techniques used to protect sensitive data during processing, analysis, and sharing while preserving privacy:

- [**Differential Privacy**](https://privacytools.seas.harvard.edu/differential-privacy)
  - **_Definition:_** A mathematical de-identification and release control rather than a storage or transport encryption mechanism.
  - **_Problem:_**
    - Outputs from a model can be reverse-engineered to identify individual data points
    - Plain anonymisation is not enough.
  - **_Solution:_** Adds controlled "noise" to the data (input perturbation), balancing privacy and accuracy to prevent re-identification while preserving useful insights
    - **Noise Injection**
      - Input Perturbation (noise added to data as it is collected or prepared)
      - Objective Perturbation (noise added during training)
      - Output Perturbation (noise added to answers)
  - **_Epsilon and privacy budget_**
    - Epsilon ($\varepsilon$)—the privacy budget in differential privacy—is a quantitative cap on how much an individual's presence or attributes can change the output of a query, model, or dataset release.
    - Smaller $\varepsilon$ means stronger privacy and more noise; larger $\varepsilon$ means weaker privacy and higher utility.
    - **How $\varepsilon$ Works**
      - For a randomized algorithm $\mathcal{M}$ and two neighboring datasets $D$ and $D'$ that differ by one person's record, $\varepsilon$-differential privacy requires that for every possible output set $S$:
        - $$\Pr[\mathcal{M}(D) \in S] \le e^{\varepsilon} \cdot \Pr[\mathcal{M}(D') \in S]$$
        - **Privacy loss ratio:** 
          - $e^{\varepsilon}$ bounds the maximum likelihood ratio between outputs with and without one individual. At $\varepsilon = 0$, $e^{0} = 1$, so outputs are indistinguishable (perfect privacy, zero utility.
        - **Practical tuning:**
          - Low values like $\varepsilon \le 1$ are often treated as strong theoretical guarantees; values in the single digits appear in telemetry or analytics; very large $\varepsilon$ (e.g., $> 10$) offers weak formal protection on its own.
        - **Approximate DP ($\delta$):**
          - Real-world systems often pair $\varepsilon$ with a small failure probability $\delta$—$(\varepsilon, \delta)$-DP—such as in DP-SGD during model training.
    - **Privacy Budget Accounting**
      - Every query or training step that touches sensitive data consumes part of the budget, so systems track cumulative exposure with composition rules:
        - **Sequential composition:**
          - Running $k$ queries on the same data adds risk (roughly $k\varepsilon$ under basic bounds; tighter under advanced, Rényi, or GDP accountants). Analysts must cap total queries or stop once $\varepsilon$ is exhausted.
        - **Parallel composition:**
          - Querying disjoint partitions (e.g., separate regions) does not sum $\varepsilon$; the budget is the maximum across partitions. Partitioning data before aggregation preserves the budget.
        - **Post-processing:**
          - Transforming DP outputs without touching raw data cannot degrade $\varepsilon$. It is safe to clean, chart, or run downstream math on noisy results.
        - **Budget exhaustion:**
          - Once spent, further unbudgeted queries are blocked or require fresh data or re-approval. This turns privacy from an informal policy into an enforced quota.
    - **Operational Trade-Offs & Limits**
      - **_Noise vs. accuracy:_**
        - Adding Laplace or Gaussian noise calibrated to query sensitivity (and $\varepsilon$) degrades rare-cohort counts and tail metrics first.
      - **_Not a silver bullet:_**
        - $\varepsilon$ does not fix poor access control, unencrypted storage, side channels, or unit-of-privacy mismatches (e.g., protecting one row when one user has 50 rows or shares attributes with relatives).
      - **_Governance gap:_**
        - Organizations still need key management, retention limits, and release reviews because choosing $\varepsilon$ is a policy decision, not a purely technical constant.
- [**Federated Learning**](https://cloud.google.com/discover/what-is-federated-learning)
  - Introduce by Google in 2016
  - trains a shared model without collecting everyone's raw data in one place.
  - **_Problem:_** Aggregating data from multiple parties raises privacy and security concern
  - **_Solution:_** Allows parties to train a shared model locally on their devices or servers. Model updates (not data) are sent to a central model, ensuring data remains decentralized and private
  - In a typical round:
    1. A central server sends the current model to many clients (phones, hospitals, branch offices).
    2. Each client trains the model on its own local data.
    3. Each client sends back only the model update (the weights or gradients), usually protected in transit.
    4. The server combines the updates (a common method is averaging) into a new shared model and sends it out again.
  - Raw data stays where it was created, which helps with data minimization and with rules about moving data across borders.
  - Its sweet spot is large organizations and data centres that train together while protecting their own data
  - **What still leaks**
    - FL reduces data pooling but does not make the updates harmless
    - Shared gradients can be used to reconstruct training examples or to infer whether a record was used (inversion and inference attacks).
    - A dishonest client can send poisoned updates to damage the shared model (model poisoning).
    - The server and the access controls around clients become targets, so FL adds complexity in securing access.
- [**Split Learning**](https://www.media.mit.edu/projects/distributed-learning-and-collaborative-learning-1/overview/)
  - Distributed machine learning privacy technique that partitions a neural network at a cut layer so raw training data never leaves the data owner's environment—while also keeping the bulk of the model's compute and intellectual property off constrained edge devices.
  - Instead of shipping datasets to a central lake or asking every client to train a full replica of the model (as in federated learning), each client trains only the lower layers up to the cut layer, sends smashed data (intermediate activations) to a server, receives gradients back during backpropagation, and updates its portion.
  - **How Split Learning Works**
    - **_Model partitioning:_** A network is divided into a client-side sub-network (input through cut layer) and a server-side sub-network (cut layer through output).
    - **_Forward pass to the cut:_** The client runs local data through its layers and transmits only the resulting activation tensors ("smashed data")—not raw records—to the server.
    - **_Server computation & loss:_** The server completes the forward pass, calculates loss (using labels held either by the server or returned via U-shaped split learning if labels are sensitive), and computes gradients.
    - **_Backward pass & weight updates:_** The server sends gradients at the cut layer back to the client; both sides update their respective weights without exchanging full model parameters each round.
  - **Security & Privacy Realities (Threat Model)**
    - Split learning reduces data-in-transit exposure and client-side IP leakage, but it is not a cryptographic guarantee of confidentiality on its own:
      - **_Model inversion & reconstruction from smashed data:_**
        - Intermediate activations can still leak input structure if the cut layer is too shallow or unregularized.
      - **_Label & membership inference:_**
        - Even in U-shaped variants, gradient norms and timing side channels can disclose presence or class distribution.
        - **_Honest-but-curious / malicious server risks:_**
          - A server can log activations for offline replay or train shadow decoders unless paired with differential privacy, secure aggregation, or homomorphic encryption.
        - **_Operational trade-offs:_**
          - High cut-layer round-trip latency can bottleneck training over WAN links, and synchronization across many clients can stall throughput compared to asynchronous federated schemes.
    - **Practical Variants & Where It Fits**
      - **_Vanilla / U-shaped split learning:_**
        - U-shaped setups keep labels strictly on the client side (useful for regulated clinical or financial labels).
      - **_SplitFed (SFL):_**
        - Combines split execution with periodic federated aggregation on the client side to cut sequential bottlenecks across large fleets.
      - **_Best-fit scenarios:_**
        - Cross-organization collaborations with strict data-residency boundaries, thin edge sensors, or joint AI pipelines where proprietary server architectures cannot be distributed as weights.

##### Split Learning vs. Federated Learning vs. Central Training

- **Centralized Training**
  - **_Raw data location:_** Moved to central server
  - **_Client compute / memory:_** None (server-side)
  - **_Primary artifact shared:_** Raw datasets
  - **_Model IP exposure:_** Server holds full model
  - **_Network pattern:_** Bulk ingestion
- **Federated Learning**
  - **_Raw data location:_** Stays on client
  - **_Client compute / memory:_** High (full model + optimizer)
  - **_Primary artifact shared:_** Model weights / gradients
  - **_Model IP exposure:_** Clients hold full model weights
  - **_Network pattern:_** Parallel all-reduce / aggregation
- **Split Learning**
  - **_Raw data location:_** Stays on client
  - **_Client compute / memory:_** Lower (prefix layers only)
  - **_Primary artifact shared:_** Smashed activations & cut gradients
  - **_Model IP exposure:_** Split (neither side sees full weights)
  - **_Network pattern:_** Sequential per-batch / round-trip

##### [NIST SP 800-226 - Guidelines for Evaluating Differential Privacy Guarantees](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-226.pdf#:~:text=Differential%20privacy%20has%20a%20precise%20mathematical%20definition.,a%20meaningful%20privacy%20guarantee%20for%20end%20users.)

- Finalized March 2025
- NIST's primary technical and policy guide for assessing whether a software system’s differential privacy (DP) claims hold up in real-world deployments.
- Building directly on the mechanics of $\varepsilon$ and privacy budgets, SP 800-226 emphasizes that $\varepsilon$ alone does not tell you how strong a privacy guarantee is—you have to evaluate the entire mathematical and operational stack surrounding it.
- **The Differential Privacy Pyramid**
  - SP 800-226 introduces a hierarchical model ("the DP pyramid") showing that top-level privacy claims fail if any underlying layer is weak:
    - **_Top (Policy & Governance):_**
      - Organizational rules on budget limits, data retention, and who can query the system.
    - **_Middle (Mathematical & Algorithmic Design):_**
      - Choice of DP variant (pure $\varepsilon$-DP vs. approximate $(\varepsilon, \delta)$-DP, Rényi DP, zCDP), unit of privacy, noise calibration, and composition accounting.
    - **_Base (Software Implementation & Infrastructure):_**
      - Bug-free code, floating-point arithmetic safety, side-channel resistance, and standard access/encryption controls protecting the raw data.
- **Why Two Identical $\varepsilon$ Values Aren't Equal**:
  - A major focus of SP 800-226 is teaching practitioners how to compare guarantees across systems.
  - Even if two systems advertise the exact same $\varepsilon$, their actual protection can differ dramatically depending on:   
    - **_Unit of Privacy:_**
      - Protecting a single event/row vs. protecting an entire user across all time (user-level DP is much stronger than event-level DP).
      - **_Deployment Model (Trust Boundary):_**
        - Central DP (a trusted curator holds raw data and adds noise to outputs) vs. Local DP (noise is added on the user's device before collection, eliminating trust in the server).
      - **_Neighboring Dataset Definition:_**
        - Bounded (replacing one record, keeping dataset size fixed) vs. Unbounded (adding or removing one record, which changes sensitivity by a factor of two).
      - **_The $\delta$ Parameter:_**
        - In $(\varepsilon, \delta)$-DP, $\delta$ must be cryptographically negligible (typically $\delta \ll 1/n$, where $n$ is dataset size).
- **Common "Privacy Hazards" Highlighted by NIST**
  - **SP 800-226** catalogues real-world pitfalls that silently break DP guarantees:
    - **_Infinite or Unenforced Budgets:_**
      - Re-running queries or retraining models repeatedly without cumulative budget accounting.
    - **_Data-Dependent Hyperparameter Tuning:_**
      - Selecting models, clipping bounds, or $\varepsilon$ values by inspecting raw data without paying budget for the selection step.
    - **_Implementation & Numerical Flaws:_**
      - Using naive floating-point sampling for Laplace/Gaussian noise (which leaks bits of the true value) or timing side channels.
    - **_Raw Data Breaches:_**
      - DP only protects the published outputs; if the underlying database is breached or unencrypted, the DP guarantee for leaked records is nullified.
    - **_Statistical & Fairness Bias:_**
      - Heavy noise or clipping can disproportionately distort minority subgroups or rare events, creating hidden bias in downstream decisions.
- **Practical Takeaways from SP 800-226**
  - **_No universal "safe" $\varepsilon$:_**
    - NIST intentionally avoids prescribing a single magic number for $\varepsilon$, framing parameter selection as a risk-management trade-off between data sensitivity, unit of privacy, and required analytical utility.
  - **_Companion Tooling:_**
    - NIST published open-source Python Jupyter notebooks alongside SP 800-226 to help engineers test composition bounds, visualize $\varepsilon$/utility curves, and audit implementations.

##### Risk Identification to Privacy Technique

First identify the risk and then pick the appropriate technique

- **Risk 1 - Re-Identification of a released dataset**
  - **_Technique:_**
    - Masking/Obfuscation, k-anonymity, tokenization
- **Risk 2 - Leakage from outputs or a trained model**
  - **_Technique:_**
    - Differential Privacy
- **Risk 3 - Raw data moved to one place**
  - **_Technique:_**
    - Federated learning, or split learning
- **Risk 4 - Data exposed while in use**
  - **_Technique:_**
    - Secure MPC, Homomorphic Encryption, Trusted Execution Environments/Confidential Computing


#### Global privacy regulations (GDPR, HIPAA, PCI DSS)

When building or deploying AI systems, data protection laws follow the data itself—regardless of the model’s purpose or interface. Consumer AI tools and standard API tiers generally do not meet these requirements out of the box.

**Core Global Privacy Standards and Regulations**:

- **GDPR**
  - **_Scope & Jurisdiction:_** Personal data in the EU (and UK)
  - **_Key AI Requirements:_** Lawful basis, purpose limitation, data minimization, data subject rights (access, erasure, objection), and a Data Processing Agreement (DPA) with AI vendors.
  - **European Data Protection Board (EDPB)**
    - Data protection aspects of AI models primarily through Opinion 28/2024 (adopted December 17, 2024) and subsequent 2026 guidance on AI systems and personal data—takes a strict, case-by-case stance on how the GDPR applies to AI models. 
    - Its position centers on four key areas:
      - **Not automatically anonymous:** AI models trained on personal data still fall under the GDPR if personal data can be memorized, extracted, or inferred through reasonable means.
      - **Legitimate interest isn't a free pass:** Using `Article 6(1)(f)` to train or scrape data requires passing a strict three-step balancing test, supported by technical safeguards (data minimization, opt-outs, anti-regurgitation filters).
      - **Tainted training carries downstream risk:** Unlawfully trained models that retain personal data can trigger orders to delete the model itself, and deployers must perform due diligence on vendor training data.
      - **Purpose limitation applies:** You cannot repurpose an AI model or its outputs for unrelated tasks without checking compatibility with the original data collection purpose.
- **HIPAA**
  - **_Scope & Jurisdiction:_** Protected health information (PHI) in the US
  - **_Key AI Requirements:_** Signed Business Associate Agreement (BAA) with every vendor handling PHI, encrypted storage, audit logs (retained for 6 years), or full de-identification via Safe Harbor / Expert Determination.
  - **US Department of Health and Human Services (HHS) de-identification routes**:
    - **_Safe Harbor (§ 164.514(b)(2)):_**
      - Strip 18 specific identifiers (names, SSNs, full dates, exact geography smaller than a state, IPs, etc.) and have no actual knowledge the remaining data could identify someone.
    - **_Expert Determination (§ 164.514(b)(1)):_**
      - Have a qualified statistical/scientific expert formally certify and document that the risk of re-identification is "very small"—preserving more data utility (like shifted dates or finer geography) for AI and analytics.
  - **Re-identification Code Exception:**
    - Under both routes, a covered entity may assign an internal, non-derived code to allow record linkage or re-identification later, provided the derivation mechanism is not disclosed or used for any other purpose.
- **PCI DSS**
  - **_Scope & Jurisdiction:_** Payment card data (global standard, e.g., v4.0.1)
  - **_Key AI Requirements:_** Strict cardholder data environment (CDE) boundaries; full card numbers (PANs) must be masked/protected and never sent to out-of-scope AI tools, and sensitive codes (CAV2/CID) cannot be stored.

**Regional Regulations**:

- **Canada:**
  - Federal PIPEDA and Quebec’s Law 25 govern privacy, with no binding federal AI law (a narrower privacy bill, C-36, was tabled in June 2026).
- **European Union:**
  - EU AI Act pairs with GDPR for risk-based, mandatory AI rules.
- **United Kingdom:**
  - UK GDPR and regulator guidance—no single binding AI law.
- **United States:**
  - No federal AI or privacy law, but a growing patchwork of state laws (e.g., CCPA/CPRA, 38+ states with AI laws).
- **South Korea:**
  - AI Framework Act (mandatory, lighter penalties; effective January 2026).
- **China:**
  - Three targeted binding rules covering generative AI, deepfakes, and recommendation algorithms.
- **Japan:**
  - AI Promotion Act (non-binding, no penalties).
- **India:**
  - Digital Personal Data Protection Act (DPDPA) and targeted IT rules.
- **Singapore:**
  - Voluntary AI governance framework alongside PDPA.
- **Brazil:**
  - GDPR-style LGPD privacy law; comprehensive AI bill awaiting final approval.

**Core Takeaways for AI Deployment**:

- **The AI Purpose Doesn't Exempt the Data:**
  - Passing a credit card number, patient note, or customer name into an AI model brings that system directly into the scope of PCI DSS, HIPAA, or GDPR. For example, a model that processes card numbers must satisfy PCI DSS storage and masking rules regardless of whether it is used for fraud detection, billing support, or analytics.
- **Contracts & Tiers Matter:**
  - Compliance depends on the tier you use, the contracts you sign (DPAs or BAAs), and the security settings enabled—free or basic consumer plans are almost never compliant.
- **Controls Should Follow the Data:**
  - Standard safeguards include deterministic PII/PHI redaction before data reaches the LLM, encryption in transit (TLS) and at rest (AES-256), role-based access control, automated retention/purge timelines, and a maintained inventory of all AI tools.

#### AI-specific privacy challenges (unintentional bias, right to erasure)

Privacy-preserving methods can disproportionately hurt minority-group accuracy, and erasure is hard when personal data has influenced model weights.

When applying traditional privacy protections to AI systems, technical tradeoffs often create new compliance and fairness challenges—particularly around unintentional bias and the right to erasure.

- **Unintentional Bias (Privacy vs. Fairness Tradeoff):**
  - Privacy-preserving techniques like differential privacy add statistical noise to protect individual records, which disproportionately degrades accuracy for smaller, underrepresented subgroups.
  - **_Example:_** A differentially private model trained on patient or customer data may maintain strong overall accuracy while dropping sharply for a small minority demographic. Teams must actively measure, disaggregate, and document subgroup accuracy impacts before deployment.
- **Right to Erasure ("Right to be Forgotten"):**
  - **_Memorization_**:
    - Large models can memorize and repeat parts of their training data. This risk increases with:
      - Larger model capacity
      - Duplicate text appearing often in the training set
      - Longer context lengths
    - Even simple tricks work—in 2023, researchers used a cheap, repeated-word prompt to make a live chat model leak memorized training data. Fine-tuned models and small adapters are often even easier to extract from because they train on narrower data.
    - **Bottom line:** Never treat an AI model as a safe place to store personal data—assume anything in its training set could be exposed.
  - Removing a user's data from a standard database is straightforward, but deleting data that has already influenced trained model weights is technically difficult and rarely instantaneous.
  - Because full retraining is costly, organizations typically rely on machine unlearning, fine-tuning adjustments, retrieval-based architectures (RAG) that keep personal data outside the weights, or output filtering/suppression—while documenting limitations under laws like GDPR.

**Key Takeaway:**

- Mitigating these risks requires balancing privacy controls with fairness testing and designing AI architectures (like RAG) that separate mutable personal data from core model parameters.

### 3.3 Securing AI Training Data and Datasets

- Training data integrity
- Mitigation of data poisoning, backdoors, and extraction threats
- Protection against unauthorized label modification and malicious datasets
- Dataset tampering and versioning
- Recursive training data security and synthetic data trustworthiness

#### Training data integrity

Training data integrity ensures that the datasets fed into a machine learning pipeline match their approved identity, provenance, and contents—with zero unauthorized or silent alteration between sign-off and training. In practice, it turns dataset governance from a policy claim into an enforceable gate (for example, blocking a training run when a computed checksum disagrees with a signed manifest).

**Standards Note: NIST SP 800-218A Integrity Controls**
NIST SP 800-218A (Secure Software Development Practices for Generative AI and Dual-Use Foundation Models: 

- An SSDF Community Profile) treats data-pipeline integrity largely as an extension of critical-artifact controls, pairing cryptographic checks with governance and runtime detection:
  - **Least privilege:**
    - Restricts mutations to named roles, separates read/write access, and requires owner approval on training data stores (3.1.1).
    - Mitigates insider tampering, compromised CI/CD, and accidental overwrites.
  - **Hashes:**
    - Produces a fixed-size fingerprint where even a 1-byte change alters the digest; verified against a manifest before training to detect bit-level drift, corruption, or file swaps.
  - **Signatures:**
    - Cryptographically signs the manifest with a key an attacker cannot forge, proving who approved the list (3.6.4). Prevents replay/downgrade to stale snapshots or forged metadata.
  - **Validation:**
    - Runs automated format, range, and statistical checks plus anomaly detection at each stage (3.3.2) to catch malformed shards, schema bugs, or abrupt distributional shifts.
  - **Versioning and lineage:**
    - Tracks immutable dataset versions and recorded paths to the models trained on them (3.3.4, 3.1.4), supporting reproducibility, audits, and faster root-cause analysis.
  - **Vendor vetting:**
    - Sources third-party data from vetted suppliers with audit rights and reference comparisons to harden external supply-chain intake against compromised drops or unverified feeds.
  - **Monitoring:**
    - Watches for sudden performance drops or unusual loss curves during training as a behavioral early-warning signal for tampering that bypassed static checks.

**Analysis: Strengths, Blind Spots, and Trade-Offs**:

- **_Strongest against transport and storage tampering:_**
  - Binding training jobs to signed manifests and least-privilege stores creates a high-leverage gate.
  - If an attacker or buggy ETL job alters a shard after approval, the run can abort before contaminating model weights.
- **_Defense-in-depth beyond static digests:_**
  - Pairing hashes and signatures with validation, versioning/lineage, vendor vetting, and training monitoring covers gaps that raw checksums cannot—such as compromised third-party drops or subtle corruption that still needs behavioral detection.
- **_Does not guarantee semantic or epistemic truth:_**
  - Integrity is not quality, fairness, or freedom from poisoning.
  - Adversaries can still inject poisoned, mislabeled, or backdoored samples before approval, or supply valid signatures for a curated-but-biased dataset.
- **_Granularity vs. operational friction:_**
  - File-level hashes are cheap, whereas row-level checks or Merkle proofs over mutable lakehouses cost more.
  - Overly rigid gates can also slow legitimate hotfixes without a fast, auditable re-approval path.
- **_Runtime and key-management blind spots:_**
  - Even with a verified manifest, gaps remain if the data loader, tokenizer, augmentation script, or label mapping mutates records in memory, if validation thresholds are too loose to catch slow poisoning, or if signing keys are leaked.

**Practical Hardening Checklist:**

- **_Bind compute to digests, not mutable names:_**
  - Reference snapshots by immutable version and signed manifest digest in training configs.
- **_Verify inside the execution boundary:_**
  - Check signatures, hashes, and validation gates inside the isolated training/prep environment—not only on a developer laptop.
- **_Separate approval from execution:_**
  - Enforce least-privilege write boundaries and dual control (or automated policy checks) before issuing a new signed manifest.
- **_Correlate telemetry with lineage:_**
  - Log verification passes/rejections alongside dataset versions, vendor IDs, and training loss anomalies for faster incident triage.

#### Mitigation of data poisoning, backdoors, and extraction threats

Mitigating data poisoning, backdoors, and extraction threats protects a model’s behavior and the confidentiality of its training records across the full lifecycle—closing the exact gap where cryptographic integrity alone falls short. While hashes and signatures prove a dataset hasn't changed since approval, these controls target malicious content embedded before training and memorized secrets leaked after deployment (for example, stopping a tiny pixel trigger labeled "stop sign" from hijacking predictions, or preventing queries from reconstructing private records).

**Core Threats & Mitigations:**

- **Data poisoning (Target: The data):**
  - Changing training data so the model learns the wrong things.
  - **_Mitigations:_**
    - Provenance gating, outlier and label-consistency screening, robust training (such as data sanitization or down-weighting anomalous gradients), and strict separation between untrusted public feeds and approved training splits.
- **Targeted poisoning (Target: The data):**
  - Aims at specific inputs or outputs, often leaving overall accuracy intact. 
  - **_Mitigations:_**
    - Slice-based evaluation on high-risk subpopulations, provenance tracking to isolate suspect contributors, and influence-function analysis to identify samples disproportionately shifting specific predictions.
- **Untargeted poisoning (Target: The data):**
  - Aims to lower overall accuracy, for example by mislabelling a large share of records. 
  - **_Mitigations:_**
    - Automated label-noise filtering, distribution-shift and validation-loss monitoring at each training run, and holdout benchmarking before promoting a new checkpoint.
- **Backdoor (data) attack (Target: The data):**
  - Training samples carry a trigger linked to a target answer; the model behaves normally until the trigger appears.
  - **_Mitigations:_**
    - Trigger-scanning/spectral clustering on representations, fine-pruning or unlearning suspect neurons, adversarial testing with synthetic patches, and red-teaming on held-out clean and perturbed sets.
- **Clean-label backdoor (Target: The data):**
  - Poisoned samples keep correct-looking labels so the data looks normal, while the trigger is hidden in the inputs.
  - **_Mitigations:_**
    - Representation-space anomaly detection (since label checks miss these), feature-level sanitization, randomized smoothing/augmentations that disrupt subtle triggers, and behavioral trigger-inversion scans before release.
- **Trojan (model tampering) (Target: The model):**
  - Malicious code or extra logic is added to the model itself, for example through an unsafe file format, a hidden layer, or a hidden payload in the weights.
  - **_Mitigations:_**
    - Safe serialization formats (e.g., safetensors instead of pickle), static/dynamic model scanning, cryptographic signing of model artifacts and supply-chain provenance, and sandboxed model loading.
- **_Extraction & membership inference (Target: The data & model):_**
  - Querying a deployed model to recover verbatim training records or confirm whether a specific individual's record was in the training set.
  - **_Mitigations:_**
    - Deduplicating training data (memorization rises sharply with duplicates), differential privacy (DP-SGD), output filtering/redaction, rate limiting, and query-pattern anomaly detection.

**Analysis: Strengths, Blind Spots, and Trade-Offs:**

- **Integrity is necessary, not sufficient:**
  - A public dataset containing trigger-patched "stop sign" images can pass every checksum and signature check cleanly if it was poisoned upstream before the manifest was signed. Behavioral and statistical defenses are required alongside supply-chain gates.
- **Stealth vs. detection cost:**
  - Simple untargeted poisoning (mass mislabeling) is easy to catch with automated label-noise checks.
  - Clean-label backdoors, targeted poisoning, and model-layer Trojans stay statistically invisible inside aggregate accuracy metrics and require expensive activation analysis, trigger inversion, or artifact scanning.
- **Privacy-utility trade-off:**
  - Strong defenses against extraction—especially differential privacy—inject noise during training and restrict output granularity, which can reduce accuracy on rare classes or edge cases that matter in production.
- **Pre-training vs. post-training leverage:**
  - Removing poisoned or duplicated records before training is far cheaper and cleaner than trying to excise them afterward; once a backdoor or memorized secret is baked into weights, remediation often requires targeted unlearning or a full retrain.
- **Operational blind spots:**
  - Open-web scraping, crowdsourced labeling, third-party model hubs, and RLHF/fine-tuning pipelines are high-risk entry points because they continuously ingest untrusted data or weights with minimal human review.

**Practical Hardening Checklist:**

- **1. Quarantine untrusted sources:**
  - Require staged intake, provenance tags, and automated anomaly/label checks before public or crowdsourced data enters signed manifests.
- **2. Deduplicate aggressively:**
  - Strip exact and near-duplicate records prior to training to sharply cut memorization and extraction risk.
- **3. Test for triggers before release:**
  - Include activation clustering, patch/trigger probing, and targeted red-teaming in pre-deployment evaluation gates.
- **4. Apply privacy and query controls at inference:**
  - Combine differential privacy (for sensitive datasets) with output filtering, rate limits, and logging to detect systematic extraction attempts.

**Defenses**
Defending against data poisoning, backdoors, and extraction requires stage-specific controls because each phase of the AI data lifecycle exposes a different attack surface—shifting from build-time data governance (where you control what goes into weights) to runtime security (where you control what models retrieve, remember, and expose).

**Defenses by Stage of the AI Data Lifecycle**:

- **1. Data Collection & Ingestion**
  - **_Primary threats:_**
    - Upstream poisoning, split-view poisoning (expired domains), frontrunning on crowdsourced feeds, unvetted third-party datasets, and shadow data/PII intake.
  - **_Defenses:_**
    - Enforce approved-source allowlists and vendor vetting with audit rights; track provenance and content credentials from capture; quarantine untrusted feeds before merging into training stores; verify checksums/signatures at ingestion; and run sensitive-data discovery (DSPM/DLP) to enforce data minimization.
- **2. Data Preparation, Cleaning & Feature Engineering**
  - **_Primary threats:_** Label flipping, clean-label backdoors, poisoned features, transformation tampering, and excessive duplicate records that amplify memorization.
  - **_Defenses:_**
    - Deduplicate exact and near-duplicate samples; run automated schema, range, and statistical validation with anomaly/outlier detection (e.g., clustering); version every dataset and transformation script with full lineage; enforce code review on ETL/feature pipelines; and restrict write access via least privilege so raw and approved stores remain separated.
- **3. Model Training & Fine-Tuning**
  - **_Primary threats:_**
    - Backdoor embedding during training, gradient/label manipulation, compromised compute environments, and verbatim memorization of sensitive records.
  - **_Defenses:_**
    - Gate training jobs on signed manifests and immutable dataset digests; isolate training inside locked-down or confidential compute environments; apply robust training techniques (data sanitization, anomaly down-weighting, differential privacy/DP-SGD where sensitive data is present); and monitor loss curves and canary metrics for sudden shifts that signal poisoning.
- **4. Validation, Red-Teaming & Release Management**
  - **_Primary threats:_**
    - Clean-label backdoors and targeted poisoning that survive aggregate accuracy checks, tainted validation sets, and Trojans (unsafe formats, hidden layers, or weight payloads) in downloaded checkpoints.
  - **_Defenses:_**
    - Maintain isolated, integrity-verified holdout evaluation sets and run slice-based testing across high-risk subpopulations.
    - Run representation-level checks (such as activation clustering) and trigger-inversion scans (such as Neural Cleanse) to reverse-engineer and flag unusually small input triggers tied to a target label—along with unlearning/fine-tuning or neuron pruning if a backdoor is detected. (Note: trigger inversion works best on small, localized triggers and smaller label sets; it is compute-heavy for many classes and misses large, dynamic, or semantic triggers, so pair it with other checks.)
    - Conduct adversarial red-teaming on both clean and perturbed inputs before release.
    - Scan and cryptographically sign model artifacts, use safe serialization formats (e.g., safetensors instead of pickle), and generate an AI Bill of Materials (AIBOM) tying model weights back to exact dataset versions.
- **5. Deployment, Retrieval (RAG) & Runtime Monitoring**
  - **_Primary threats:_**
    - Live index/vector-store poisoning, indirect prompt injection, agent memory tampering, extraction/membership inference via API abuse, and silent data drift.
  - **_Defenses:_**
    - Apply strict write-access controls, embedding outlier checks, and corpus-change monitoring on RAG indexes; harden agent memory and allowlist tools; enforce output filtering, rate limiting, and query-pattern anomaly detection to stop extraction; and continuously track input/prediction drift alongside versioned backups so teams can roll back cleanly to a verified dataset and checkpoint if tampering is detected.

**Strategic Takeaway:**

- **Build-time vs. runtime ownership**:
  - Pre-training, prep, and fine-tuning defenses are mostly build-time controls owned by data engineering and MLOps (provenance, sanitization, signing), whereas RAG, agent context, and inference defenses are runtime controls owned by platform and security teams (access monitoring, guardrails, drift and query detection).
- **Fastest path to containment:**
  - Keep versioned, clean backups of both datasets and model checkpoints paired with end-to-end lineage.
  - If a late-stage check or production monitor catches a backdoor or poisoning event, you can immediately roll back to a known-good state, trace the compromised source, re-sanitize, and retrain.

#### Protection against unauthorized label modification and malicious datasets

**Overview**
One of the fundamental security requirements for AI training data is maintaining the integrity, authenticity, and trustworthiness of datasets throughout their lifecycle.

- **Data Poisoning**:
  - **Definitions:**
    - Attack manipulating the data that AI models learn patterns and relationships from the data used during training, which can they can influence what the model learns and how it behaves.
  - **Key Attack Categories:**
    - **Label tampering:**
      - An attacker modifies the labels or classifications assigned to otherwise legitimate training samples.
    - **Malicious dataset injection:**
      - An attacker introduces deliberately crafted or manipulated data into a training dataset to influence model behavior.
  - **Important Distinction:**
    - An attacker does not necessarily need to compromise the model, its source code, or its infrastructure.
    - Compromising the integrity of the training data may be sufficient.
  - According to [NIST AI 100-2e2025 – Adversarial Machine Learning](https://csrc.nist.gov/pubs/ai/100/2/e2025/final) and [MITRE ATLAS – Poison Training Data (AML.T0020)](https://atlas.mitre.org/techniques/AML.T0020), data poisoning can involve modifying either the underlying training samples or their labels. It can also introduce vulnerabilities that remain hidden until particular inputs activate them.

**Understanding label tampering**
Label tampering occurs when an attacker changes the expected output or classification associated with a training sample without necessarily changing the underlying input data.

In supervised machine learning, training data generally consists of:

- **Features (inputs):** The information provided to the model.
- **Labels (targets):** The expected classification, category, or outcome the model should learn to predict.

For example, consider a fraud detection model:

| Transaction   | Actual characteristics | Correct label |
| :----------   | :--------------------  | :-----------  |
| Transaction A | Legitimate purchase    | Legitimate    |
| Transaction B | Fraudulent transaction | Fraud         |
| Transaction C |	Fraudulent transaction | Fraud         |

An attacker modifies the labels:

| Transaction   | Actual characteristics  |  Tampered label  |
| :----------   | :---------------------  | :--------------  |
| Transaction A | Legitimate purchase     |  Legitimate      |
| Transaction B | Fraudulent transaction  |  Legitimate      |
| Transaction C | Fraudulent transaction  |	 Fraud           |

The model is now being trained using incorrect information.

**Why this matters**
The model learns from the relationship between **inputs** and their **assigned targets**. Incorrect labels introduce misleading relationships into the learning process.

Potential consequences include:

- Increased false negatives (fraudulent transactions classified as legitimate).
- Reduced model accuracy.
- Biased or unreliable predictions.
- Degraded detection capabilities.
- Targeted misclassification of particular types of transactions.

An attacker may not need to modify a large percentage of the dataset. Carefully selected modifications can influence specific model behaviors.

**Important distinction:** Label tampering is a **form of data poisoning**, but not all data poisoning involves label modification. An attacker can also manipulate input features, inject malicious samples, or introduce backdoor triggers while retaining apparently correct labels. Source: [NIST – Targeted Poisoning and Label-Flipping Attacks](https://nvlpubs.nist.gov/nistpubs/AI/NIST.AI.100-2e2025.pdf?utm_source=chatgpt.com#page=34).

**Protection against unauthorized label modification**
The objective is to ensure that labels cannot be modified without authorization and that unauthorized or incorrect modifications can be detected and investigated.

Several security controls work together to achieve this:

- **Multi-annotator agreement:** Have multiple independent annotators review and classify the same samples. Compare results to identify discrepancies, suspicious patterns, and potential label tampering.
- **Access controls and least privilege:** Implement RBAC and least privilege to restrict who can create, modify, approve, or publish dataset labels.
- **Multi-factor authentication (MFA):** Protect annotation platforms and administrative accounts against unauthorized access.
- **Separation of duties:** Separate annotation, review, approval, and dataset administration responsibilities to reduce opportunities for malicious modifications.
- **Immutable Audit logging and monitoring:** Record who modified labels, what changed, when it changed, and whether the modification was approved. Monitor for unusual or suspicious activity.
- **Dataset versioning:** Maintain controlled dataset versions and preserve previously approved versions to support traceability and rollback.
- **Cryptographic integrity verification:** Use hashes (e.g., SHA-256) and digital signatures to detect unauthorized dataset or annotation modifications.
- **Independent validation:** Compare labels against trusted reference datasets, gold-standard samples, and expert reviews to identify incorrect classifications.
- **Statistical analysis:** Monitor label distributions and identify unusual changes, unexpected classification patterns, or anomalies.
- **Vendor access management:** Restrict third-party annotator permissions, use individual accounts, and revoke access when no longer required.
- **Gold-standard (canary) honeypots:** Injects pre-verified test items with known labels into the labeling queue. Annotators or vendors who miss canaries or flip high-confidence items are flagged automatically before their output enters approved training splits.

#### Dataset tampering and versioning

- **Definition:**
  - Unlike label tampering, which specifically changes the classifications associated with training samples, dataset tampering occurs when an unauthorized individual or process modifies, replaces, deletes, or corrupts training data without appropriate authorization or detection.
- Dataset tampering can affect the broader contents and structure of a dataset, which includes the following:
  - Adding malicious or unauthorized records.
  - Modifying existing training samples.
  - Deleting legitimate records.
  - Replacing an approved dataset with a compromised version.
  - Altering dataset metadata or associated annotations.
  - Modifying data during collection, preprocessing, storage, or transfer.
**Security Objective**
  - Primary objective is to maintain the data integrity, authenticity, traceability, and version control throughout the AI training lifecycle.
  - **Versioning**
    - Key Protection Mechanism
    - Allows organizations to:
      - Track dataset changes
      - Identify which version was used to train a model
      - Investigate unexpected modifications, and restore a previously trusted version when necessary
  - [OWASP Artificial Intelligence Security Verification Standard (AISVS)](https://github.com/OWASP/AISVS/blob/main/1.01/en/0x10-C01-Training-Data-Integrity-and-Traceability.md?utm_source=chatgpt.com)
    - Open standard that specifically addresses training data integrity and traceability, including protecting datasets against tampering, corruption, and poisoning.
- **Understanding dataset tampering**
  - Dataset tampering is fundamentally an integrity attack.
  - AI training pipelines depend on datasets remaining consistent with their approved and intended contents.
  - If an attacker modifies those contents, the resulting model may learn unintended patterns or produce unreliable predictions.
  - **Common Dataset Tampering Scenarios**
    - **_Data insertion:_** Adds unauthorized or malicious records to a training dataset to influence model learning or introduce poisoned data.
    - **_Data modification:_** Alters existing training samples, features, or values to manipulate learned patterns and model predictions.
    - **_Data deletion:_** Removes legitimate training records, potentially creating biased, incomplete, or unrepresentative datasets.
    - **_Dataset substitution:_** Replaces an approved dataset with a modified or malicious version, causing training pipelines to consume compromised data.
    - **_Metadata manipulation:_** Changes dataset descriptions, labels, timestamps, or provenance records, potentially disrupting traceability and data interpretation.
    - **_Pipeline tampering:_** Modifies data during collection, preprocessing, transformation, or ingestion, resulting in compromised training inputs.
  - **Example: Dataset substitution**
    - Consider an organization maintaining a fraud detection model.
      1. The organization approves a training dataset containing one million transaction records.
      2. The dataset is stored in an internal repository.
      3. An attacker compromises an account with write access.
      4. The attacker replaces the approved dataset with a modified version containing manipulated records.
      5. The training pipeline retrieves the compromised dataset.
      6. The model is retrained using the altered information.
    - The resulting model may have degraded fraud detection capabilities or exhibit targeted misclassification.
    - **Important:** The training pipeline may complete successfully without generating any technical errors. The problem is that the data being consumed is no longer the approved dataset.

- **Dataset Versioning**
  - The practice of maintaining identifiable, traceable versions of datasets as they change over time.
  - Rather than overwriting an existing dataset, organizations preserve versions that represent specific approved states of the data.
  - Versioning provides several security benefits:
    - **Traceability:** Identify what changed, when it changed, and who made the modification.
    - **Accountability:** Associate dataset modifications with specific users, processes, and approvals.
    - **Integrity verification:** Compare current datasets against previously approved versions.
    - **Incident investigation:** Determine whether a compromised dataset was used in model training.
    - **Rollback and recovery:** Restore a previously trusted dataset when tampering or corruption is identified.
    - **Reproducibility:** Reconstruct the exact dataset used for a particular model training run.
  - **Important Distinction**
    - Versioning does not inherently prevent tampering
    - It provides the ability to detect, investigate, track, and recover from unauthorized changes when combined with appropriate integrity and access controls.

**Security Controls for Dataset Tampering and Versioning:**

- **Dataset version control:** Maintain identifiable versions of datasets rather than overwriting approved versions. Track changes and preserve historical versions for rollback and investigation.
- **Cryptographic integrity verification:** Use SHA-256 hashes and digital signatures to detect unauthorized modifications and verify dataset authenticity.
- **Data provenance and lineage:** Track where datasets originated, who created or modified them, and how they were processed or transformed.
- **Access controls and change management:** Apply RBAC, least privilege, MFA, and approval workflows to prevent unauthorized dataset modifications.
- **Audit logging and monitoring:** Record who accessed or modified datasets, what changed, and when. Monitor for suspicious activity.
- **Dataset validation:** Check for unexpected changes, missing records, duplicates, unusual data distributions, and potential poisoning.
- **Secure storage and transfer:** Encrypt datasets at rest and in transit. Restrict repository access and protect approved dataset versions.
- **Rollback and recovery:** Maintain protected backups and trusted historical versions so compromised datasets can be restored and verified.
- **Model retraining:** Determine whether compromised datasets were used in training and retrain affected models using verified data when necessary.
- **Link datasets, model weights, and evaluation artifacts:** Maintain bidirectional data lineage to identify all downstream models, adapters, evaluation results, and RAG indexes associated with a compromised dataset version. This enables impact analysis, targeted remediation, and recovery.
  - **_One important distinction:_**
    - RAG indexes are not necessarily derived from model weights or training datasets.
    - They may be derived from independent knowledge sources.
    - The lineage system should track these relationships separately.

**Practical example: Detecting and recovering from dataset tampering**
Consider a financial institution maintaining a fraud detection model.
The organization uses dataset versioning and cryptographic integrity verification.

**Dataset integrity workflow:**

- **1. Create approved dataset**
  - The organization creates Dataset v1.0 and generates a SHA-256 hash and signed manifest.
- **2. Store and version**
  - The approved dataset is stored in a controlled repository with restricted write permissions.
- **3. Detect modification**
  - **_Integrity Failure_**
  - During a subsequent training run, the integrity verification process identifies a hash mismatch.
- **4. Quarantine dataset**
  - The training pipeline rejects the unverified dataset and prevents it from being used for training.
- **5. Investigate**
  - Security teams review audit logs, access records, dataset changes, and provenance information to determine what happened.
- **6. Restore and validate**
  - The organization restores the previously **approved** dataset, verifies its integrity, and confirms that it is safe to use.
- **7. Resume training**
  - Training resumes using the verified dataset, with the incident and recovery actions documented.
  - **_Trusted dataset restored_**

**Key lesson:** Integrity verification should happen before a dataset enters the training process, not simply after a model has been trained.

The [FBI AI Data Security Best Practices](https://www.fbi.gov/file-repository/cyber-alerts/ai-data-security-best-practices-for-securing-data-used-to-train-and-operate-ai-systems-052225.pdf?utm_source=chatgpt.com#page=6) specifically recommends cryptographic hashes and digital signatures to detect unauthorized changes and authenticate trusted dataset revisions.

**Relevant security standards and references:**

- [**OWASP AISVS – Training Data Integrity and Traceability**](https://github.com/OWASP/AISVS/blob/main/1.01/en/0x10-C01-Training-Data-Integrity-and-Traceability.md?utm_source=chatgpt.com)
  - Dataset origin, integrity, provenance, and protection against tampering.
- [**FBI – AI Data Security Best Practices**](https://www.fbi.gov/file-repository/cyber-alerts/ai-data-security-best-practices-for-securing-data-used-to-train-and-operate-ai-systems-052225.pdf?utm_source=chatgpt.com#page=6)
  - Cryptographic hashes, digital signatures, and trusted dataset revisions.
- [**CSA AI Controls Matrix – DSP-23**](https://cloudsecurityalliance.org/artifacts/aicmv1-1-implementation-guidelines-for-cloud-service-providers-csp?utm_source=chatgpt.com)
  - Data integrity checks, dataset versioning, access controls, and monitoring.
- [**NIST AI Risk Management Framework**](https://nvlpubs.nist.gov/nistpubs/ai/NIST.AI.100-1.pdf?download=true&utm_source=chatgpt.com#page=21)
  - Data provenance, accountability, and AI system trustworthiness.
- [**CSA AI Controls Matrix – Auditing Guidelines**](https://cloudsecurityalliance.org/artifacts/aicmv1-1-auditing-guidelines-for-model-providers-mp?utm_source=chatgpt.com)
  - Data lineage, transformation tracking, and dataset/model version relationships.

> Key Takeaway: **Data lineage** is not just about knowing where data came from; it is about understanding what depends on that data and what must be investigated when it is compromised.

#### Recursive training data security and synthetic data trustworthiness

- **Recursive Training**
  - Occurs when AI-generated outputs are fed back into the training data and reused as training data for subsequent versions of the same model or other models
  - This creates a feedback loop:
    1. Model A generates synthetic training data.
    2. The generated data is added to a training dataset.
    3. Model B is trained using that dataset.
    4. Model B generates additional synthetic data.
    5. The process repeats across subsequent model generations.
  - **Security & Data Quality Risks:**
    - May introduce errors, biases, and inaccuracies generated by one model can become embedded in future models and potentially amplified over multiple cycles
- **Model collapse**
  - The progressive degradation of a model caused by repeatedly training on data generated by previous models.
  - **Potential consequences include:**
    - Loss of information and diversity.
    - Amplification of existing biases.
    - Repetition of inaccurate information.
    - Reduced ability to represent less common or unusual scenarios.
    - Increasing deviation from the original real-world data distribution.
  - **_Example:_**
    - A company trains a customer support model using FAQ responses generated by its previous model.
      - The original model generates an incorrect answer.
      - The answer enters the next training dataset.
      - The new model learns the incorrect information.
      - Subsequent models reproduce and potentially reinforce the error.
    - Eventually, the organization may have a model that confidently produces inaccurate information.
  - **Important distinction:**
    - Recursive training does not automatically cause model collapse.
    - Risk depends on how synthetic data is generated, selected, verified, and combined with original data.
    - Research has demonstrated that retaining original data alongside synthetic data can help mitigate collapse.
- **Synthetic Data**
  - Artificially generated data used to supplement or replace real-world training data.
  - **Commonly used when:**
    - Real training data is limited or unavailable.
    - Sensitive information makes real datasets difficult to share.
    - Additional training examples are needed.
    - Rare events need to be represented.
    - Organizations want to simulate scenarios that are difficult to collect naturally.
  - Synthetic data is not automatically accurate, representative, or privacy-preserving
  - Must be validated before being trusted so it does not introduce harmful inaccuracies, biases, or memorized sensitive information.
  - **Key Risks of Synthetic Data**
    - **Fidelity problems:** Generated data does not accurately represent real-world data or preserve important relationships.
    - **Bias amplification:** Existing biases are reproduced or amplified in synthetic datasets.
    - **Memorization:** Generated outputs reproduce sensitive, personal, or proprietary information from original training data.
    - **Data contamination:** Incorrect, misleading, or malicious generated information enters training datasets.
    - **Distribution drift:** Synthetic data fails to represent the diversity and characteristics of real-world scenarios.
    - **Error propagation:** Inaccuracies from previous model generations become embedded in subsequent training datasets.
  - **Data fidelity and accuracy**
    - Synthetic data should preserve the important characteristics and relationships of the original data.
    - **_Example:_**
      - Synthetic financial transaction records should realistically represent transaction amounts, frequencies, customer behavior, and fraud patterns.
  - **Memorization and privacy leakage**
    - Models can sometimes reproduce information from their training datasets.
    - Synthetic data generation does not guarantee that sensitive information has been removed.
    - **_Example:_**
      - A model trained on customer records might generate synthetic examples containing recognizable customer information, proprietary details, or other memorized content.
    - Organizations should test generated data for:
      - Exact duplicates of original records.
      - Near-duplicates and recognizable personal information.
      - Sensitive or confidential information.
      - Evidence of training-data memorization.
  - **Important:**
    - Synthetic data is not automatically anonymous or privacy-preserving.
    - If generated data does not accurately represent these characteristics, models may learn unrealistic patterns.
- NIST discusses these risks in [SP 800-188 – De-Identifying Government Datasets](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-188.pdf?utm_source=chatgpt.com#page=79) and [SP 800-226 – Guidelines for Evaluating Differential Privacy Guarantees](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-226.pdf?utm_source=chatgpt.com#page=57).
- **Security controls and hardening techniques**
  - **Retain original training data:** Maintain trusted real-world data alongside synthetic data to reduce recursive degradation and preserve data diversity.
  - **Validate synthetic data:** Check generated samples for accuracy, consistency, completeness, and alignment with real-world distributions.
  - **Verify data fidelity:** Compare synthetic datasets against trusted reference datasets to ensure important statistical relationships and characteristics are preserved.
  - **Detect memorization:** Check for exact duplicates, near-duplicates, and potential disclosure of sensitive or proprietary training information.
  - **Control synthetic data ingestion:** Require validation and approval before AI-generated outputs are introduced into training pipelines.
  - **Track data provenance & lineage:**
    - Identify whether records are human-generated, AI-generated, or derived from other synthetic datasets, use labels such as (`human-authored`, `curated-external`, `model-generated`, plus model/checkpoint ID and generation depth) and enforce caps on recursive self-training ratios.
    - Reject unlabeled synthetic drops from entering signed training manifests; track generation depth explicitly.
  - **Monitor synthetic data ratios:** Track the proportion of synthetic versus real-world data used during training to identify excessive dependence on generated content.
  - **Use independent evaluation:** Test models against trusted, real-world datasets that were not used during training.
  - **Human review:** Have qualified reviewers validate high-risk or domain-specific synthetic data before approving it for training.
  - **Monitor model performance:** Evaluate successive model generations for declining accuracy, increased bias, reduced diversity, and unexpected behavior.


> **Primary security objective** is to ensure that synthetic and recursively generated training data remains accurate, representative, reliable, and safe to use.

##### Practical Example

A financial institution uses synthetic transaction data to supplement its fraud detection training dataset.

During validation, the security team discovers:

- Some synthetic transactions contain unrealistic spending patterns.
- Certain fraud scenarios are underrepresented.
- Generated records reproduce identifiable information from original customer records.
- Subsequent model versions show declining fraud detection accuracy.

The organization should:

1. Quarantine the questionable synthetic dataset.
2. Investigate potential memorization and privacy leakage.
3. Compare generated data against trusted real-world samples.
4. Remove inaccurate or duplicated records.
5. Preserve sufficient original training data.
6. Revalidate the dataset before retraining.
7. Evaluate the new model against an independent real-world test dataset.

### 3.4 Applying Cryptographic and Data Protection Solutions

- Data Security Posture Management (DSPM)
- Data Loss Prevention (DLP) and semantic filtering on AI inputs/outputs
- Encryption for data states (in use, in transit, at rest)
- Key management lifecycle (KMS, BYOK, secret management, key rotation)
- Purpose-based and restricted data access controls (e.g., Agentic AI data catalogs)
- Media sanitization on high-density AI storage (e.g., cryptographic erasure, micro-shredding)


#### Data Security Posture Management (DSPM)

- **Definition**:
  - Data Security Posture Management (DSPM) is a security approach that discovers, classifies, monitors, and protects sensitive data across an organization's environment, including AI-specific stores such as:
    - **_Vector databases and indexes:_** Store embeddings representing source documents, which may contain sensitive information.
    - **_Embedding stores:_** Contain vector representations derived from potentially sensitive source data.
    - **_Prompt and response logs:_** May capture confidential information, credentials, personal information, or proprietary business content.
    - **_Training datasets:_** Contain information used to train or fine-tune AI models.
    - **_RAG knowledge bases:_** Store documents and information retrieved by AI applications to generate responses.
    - **_Model development repositories:_** May contain datasets, model artifacts, configurations, and other sensitive development assets.
    - **_Temporary storage and caches:_** May retain prompts, retrieved documents, generated responses, or other sensitive information.
- DSPM helps organizations understand:
  - What sensitive data they possess.
  - Where that data is stored.
  - Who or what has access to it.
  - How the data is being used.
  - Whether it is exposed, misconfigured, or inadequately protected.
- **How a DSPM Works**
  - DSPM follows a continuous process for identifying and reducing sensitive data exposure.
    - **1. Discover:** Identify where sensitive data exists across cloud storage, databases, SaaS applications, and AI environments.
    - **2. Classify:** Categorize data based on sensitivity, such as PII, financial information, credentials, and confidential business information.
    - **3. Assess:** Evaluate access permissions, exposure, misconfigurations, and potential security risks.
    - **4. Monitor:** Continuously track data movement, access, usage, and changes in security posture.
    - **5. Remediate:** Address identified risks through access restrictions, encryption, data masking, or removal of unnecessary data.
- **_Example_: Shadow AI Data Exposure**
  - An organization deploys an AI-powered customer support application.
  - The application creates a vector database containing customer emails and support records for retrieval.
  However:
    - The vector database is not included in the organization's data inventory.
    - The database contains personally identifiable information (PII).
    - Access permissions are overly permissive.
    - Security teams are unaware that the data exists.
  - A DSPM solution discovers the previously unknown data store, classifies its contents as sensitive, identifies excessive access permissions, and allows the organization to remediate the exposure.
  - **Key lesson:** AI applications can create new data repositories outside traditional data inventories, introducing shadow data and previously unknown exposure risks.
- **Common DSPM security risks**
  - **_Shadow data:_** Sensitive information exists in unknown or unmonitored storage locations.
  - **_Excessive permissions:_** Users, applications, or AI agents have more access than necessary.
  - **_Data exposure:_** Sensitive information is publicly accessible or improperly shared.
  - **_Unclassified data:_** Sensitive information has not been identified or categorized.
  - **_Data sprawl:_** Sensitive information is duplicated across multiple repositories, increasing exposure.
  - **_AI data leakage:_** Sensitive information is exposed through prompts, responses, logs, or retrieval systems.
  - **_Misconfiguration:_** Storage systems, databases, or vector indexes have inadequate security settings.
  - **_Compliance violations:_** Sensitive data is stored, processed, or retained in ways that violate organizational or regulatory requirements.
- **Security controls and hardening techniques**
  - **_Data discovery and inventory:_** Continuously discover sensitive data across traditional and AI-specific storage, including vector databases, RAG repositories, and prompt logs.
  - **_Data classification:_** Identify and categorize sensitive information such as PII, financial records, credentials, and confidential business data.
  - **_Access monitoring:_** Identify users, applications, service accounts, and AI agents with access to sensitive data.
  - **_Least privilege:_** Restrict access to sensitive datasets and AI repositories based on business requirements.
  - **_Encryption:_** Protect sensitive data at rest and in transit.
  - **_Data Loss Prevention (DLP):_** Detect and prevent unauthorized sharing of sensitive information through AI prompts, responses, and applications.
  - **_Continuous monitoring:_** Monitor data movement, access patterns, configuration changes, and unexpected exposure.
  - **_Risk assessment:_** Prioritize sensitive data based on classification, exposure, access permissions, and business impact.
  - **_Data remediation:_** Correct misconfigurations, remove unnecessary permissions, encrypt exposed data, or delete unnecessary copies.
  - **_Data lifecycle management:_** Identify outdated, duplicated, or unnecessary data and enforce appropriate retention and deletion policies.

#### Data Loss Prevention (DLP) and semantic filtering on AI inputs and outputs

- **Data Loss Prevention (DLP)**
  - a set of security technologies and policies designed to identify, monitor, and prevent unauthorized disclosure or transfer of sensitive information.
  - In AI environments, DLP protects sensitive information from being exposed through:
    - User prompts and inputs.
    - AI-generated responses and outputs.
    - RAG retrieval systems and connected knowledge bases.
    - API requests and responses.
    - AI application logs.
    - External AI services and third-party integrations.
  - **Common detection methods include:**
    - **_Pattern matching:_** Identifies known formats such as credit card numbers, Social Insurance Numbers, and email addresses.
    - **_Keyword matching:_** Detects predefined words or phrases associated with confidential information.
    - **_Regular expressions (Regex):_** Identifies information matching specific character patterns.
    - **_Data fingerprinting:_** Compares content against known sensitive documents or datasets.
    - **_Classification labels:_** Uses sensitivity labels to identify information that requires additional protection.
  - **Traditional DLP is insufficient for AI**
    - AI-generated content and prompts can communicate sensitive information without containing recognizable keywords or predefined data patterns.
    - **_Example:_**
      - An employee enters:
        - ```"We are preparing to acquire Acme next quarter, but the announcement is not public."```
      - Traditional DLP may not identify this as confidential because it contains no recognizable credentials, financial identifiers, or predefined keywords.
      - **_Solution:_**
        - **Semantic filtering** which can interpret the meaning and context of the statement and identify it as potentially confidential business information.
- **Semantic Filtering**
  - extends traditional DLP by analyzing the meaning, intent, and context of information rather than relying exclusively on predefined keywords, patterns, or data signatures.
  - Can use traditional ML, Natural Language Processing (NLP), or classification models to identify sensitive information
  - **Common capabilities include:**
    - Detecting confidential business discussions.
    - Identifying indirect references to sensitive information.
    - Recognizing personal information expressed in different formats.
    - Identifying proprietary information without exact keyword matches.
    - Detecting sensitive information that has been paraphrased or reworded.
  - **_Example:_**
    - An organization wants to prevent employees from sharing confidential acquisition information with external AI services.
    - An employee enters:
      - ```"Our leadership team has agreed to purchase a competitor, and the announcement is scheduled for next month."```
    - A semantic classifier recognizes the context as a potentially confidential merger or acquisition discussion.
    - The DLP policy can then block the submission, redact the sensitive content, or require approval.
  - **Important distinction:** Semantic filtering **_complements_** traditional DLP; it **_does not replace_** pattern matching, data classification, or access controls.
- **Key distinction:**
  - DLP identifies and prevents sensitive data exposure.
  - Semantic filtering identifies sensitive meaning and context, even when information does not match known patterns.
- **Security controls and hardening techniques**
  - **_Input filtering:_** Scan prompts and uploaded content before they reach the AI model to identify sensitive information.
  - **_Output filtering:_** Inspect generated responses before displaying or transmitting them to prevent sensitive information disclosure.
  - **_Semantic classification:_** Use NLP or machine learning classifiers to identify confidential information based on meaning and context.
  - **_Pattern matching:_** Use Regex, keywords, and predefined patterns to detect structured sensitive information such as credentials, email addresses, and financial identifiers.
  - **_Data masking and redaction:_** Remove or replace sensitive information before it reaches an external AI service or user.
  - **_Policy enforcement:_** Block, quarantine, warn, or require approval when sensitive information is detected.
  - **_RAG and retrieval filtering:_** Scan retrieved documents and enforce user permissions before sensitive information enters the model context.
  - **_Continuous monitoring:_** Log and monitor AI prompts, responses, and data transfers for potential leakage.
  - **_Least privilege:_** Restrict AI applications and agents to only the data required for their intended functions.
  - **_False-positive and false-negative testing:_** Regularly evaluate filtering accuracy to reduce unnecessary blocking and missed sensitive information.
- **Common DLP and semantic filtering risks**
  - **_Sensitive data leakage:_** Confidential information is exposed through prompts, responses, or connected AI services.
  - **_Keyword evasion:_** Sensitive information is expressed without using predefined keywords or recognizable patterns.
  - **_Semantic evasion:_** Attackers rephrase or obscure sensitive information to bypass classification.
  - **_False positives:_** Legitimate prompts are incorrectly identified as sensitive and blocked.
  - **_False negatives:_** Sensitive information passes through filtering without detection.
  - **_Prompt injection:_** Malicious instructions attempt to bypass filtering or cause unauthorized disclosure.
  - **_Output leakage:_** AI responses reveal sensitive information retrieved from documents, memory, or training data.
  - **_Incomplete coverage:_** Filtering is applied to prompts but not outputs, retrieved documents, tool calls, or logs.

> **Primary security objective:** To prevent sensitive information from entering unauthorized AI systems or leaving organizational security boundaries.


#### Encryption for data states (in use, in transit, at rest)

- **Fundamentals**:
  - Three data encryptions states:
    - **At Rest:**
      - **_Protects:_** Stored datasets, model weights, embeddings, logs
      - **_Common Techniques_**: AES-256
    - **_In Transit:**
      - **_Protects:_** Data moving between systems, APIs, agents, and services
      - **_Common Techniques:_** TLS 1.3, mTLS
    - **In Use:**
      - **_Protects:_** Data being processed in memory during inference or training
      - **_Common Techniques:_** Homomorphic Encryption, Trusted Execution Environments (TEE)
  - **Encryption vs. hashing**
    - **_Encryption:_**
      - Converts readable plaintext into ciphertext using cryptographic keys.
      - Reversible using the appropriate cryptographic key; protects confidentiality.
    - **_Hashing:_** One-way transformation used for integrity verification or password storage.
      - **SHA-256:** integrity verification.
      - [**Argon2:**](https://argon2-cffi.readthedocs.io/en/stable/argon2.html) password hashing.
- **Homomorphic Encryption**
  - **_Problem:_** Data typically needs to be decrypted before processing, exposing sensitive information during computation or model operations.
  - **_Solution:_** Allows computations to be performed directly on encrypted data without decrypting it first, which ensures:
    - Sensitive data remains encrypted during supported computations.
    - Results can be decrypted by an authorized party.
    - Useful for privacy-preserving analytics and certain machine-learning workloads.
    - Can introduce significant computational overhead and performance limitations.
  - **Key distinction:** Homomorphic encryption protects data during computation through cryptographic techniques.
- **Secure Multi-Party Computation**
  - **_Problem:_** Multiple organizations want to analyze combined data but cannot disclose their individual datasets.
  - **_Solution:_** Allows multiple parties to jointly compute results on combined data without revealing their individual and private inputs to one another, ensuring:
    - Supports collaborative analytics across organizations.
    - Reduces the need to exchange raw sensitive datasets.
    - Uses cryptographic protocols to protect individual inputs.
    - Can have communication and computational overhead.
  - **_Example:_** Multiple hospitals jointly calculate health statistics without sharing their individual patient records.
  - **_Key distinction:-** SMPC enables collaborative computation while keeping each participant's inputs private.
- **Trusted Execution Environments (TEEs)**
  - Also known as part of Confidential Computing.
  - **_Problem:_** Data in use is typically exposed in system memory while being processed.
  - **_Solution:_** A TEE creates a hardware-isolated execution environment that protects code and data from unauthorized access, including potentially privileged software outside the protected environment.
    - Protects sensitive data during processing.
    - Can support secure AI inference and model operations.
    - Hardware-based isolation helps protect against compromised host environments.
    - Attestation can help verify that workloads are running in an expected trusted environment.
  - **_Key distinction:_** TEEs protect data in use through hardware isolation; homomorphic encryption enables computation on encrypted data.

**Practical AI Security Example**
An AI inference environment uses multiple protections:

- **At rest:** Model weights and datasets are encrypted on storage.
- **In transit:** TLS 1.3 protects API requests, responses, and agent communications.
- **In use:** A TEE protects prompts and sensitive data while the inference workload processes them.
- **Homomorphic encryption:** Enables selected computations without decrypting the underlying data.
- **SMPC:** Enables organizations to collaborate on analytics without exchanging raw datasets.

**Choosing the Right Encryption Method**
Use the security requirement and data-processing scenario to determine which method is appropriate.

- **AES-256 – Data at Rest**
  - Choose when protecting stored datasets, model weights, databases, backups, or logs.
  - **_Primary goal:_** prevent unauthorized access to stored information.
- **TLS 1.3 – Data in Transit**
  - Choose when protecting data moving between clients, APIs, agents, servers, or services.
  - **Primary goal:** prevent interception or tampering during communication.
- **Homomorphic Encryption – Computation on Encrypted Data**
  - Choose when computations must be performed without exposing the underlying plaintext.
  - Useful when sensitive data must remain encrypted even during processing.
  - Consider computational overhead and performance limitations.
- **Trusted Execution Environments (TEEs) – Confidential Computing**
  - Choose when sensitive data must be decrypted and processed but needs protection from the surrounding host environment.
  - Useful for protecting AI inference, model execution, and sensitive workloads in memory.
  - Look for hardware isolation and remote attestation capabilities.
- **Secure Multi-Party Computation (SMPC) – Collaborative Processing**
  - Choose when multiple organizations need to jointly analyze data without revealing their individual inputs.
  - Useful for cross-organization analytics, fraud detection, and collaborative research.
- **SHA-256 – Integrity Verification**
  - Choose when verifying that a dataset, model file, or other artifact has not changed.
  - Does not encrypt data or provide confidentiality.
- **Argon2 – Password Storage**
  - Choose when securely storing passwords as one-way hashes.
  - Not intended for general data encryption.

#### Key Management Lifecycle (KMS, BYOK, secret management, key rotation)

**Core Fundamentals**
Key management protects the cryptographic keys and secrets used to secure AI systems, datasets, model weights, APIs, and infrastructure.

> **Key principle:** Strong encryption is only as secure as the keys protecting the data.

**Key Management Lifecycle**:

1. **Generation:** Securely create cryptographic keys.
2. **Storage:** Protect keys from unauthorized access.
3. **Distribution:** Securely provide keys to authorized users and services.
4. **Usage:** Restrict how and where keys can be used.
5. **Rotation:** Replace keys periodically or when compromised.
6. **Revocation:** Disable compromised, expired, or unnecessary keys.
7. **Destruction:** Securely remove keys when no longer required.

**Key Management Systems (KMS):**

- **Problem:** Managing encryption keys across multiple systems creates risks, including unauthorized access, inconsistent policies, and poor key lifecycle tracking.
- **Solution:** A Key Management System centralizes the creation, storage, access, usage, rotation, and revocation of cryptographic keys.
  - Centralizes key management.
  - Enforces access policies and permissions.
  - Supports automated key rotation.
  - Provides auditing and usage tracking.
  - Reduces direct exposure of encryption keys to applications.
- **Choose KMS when:**
  - Managing encryption keys across cloud services or AI infrastructure.
  - Protecting datasets, model artifacts, databases, and backups.
  - Centralizing key access, rotation, and auditing.

**Envelope Encryption (Key Service):**

- **Problem:** Encrypting large datasets, model weights, and AI artifacts directly with a centralized KMS key can be inefficient and create unnecessary dependence on the key service.
- **Solution:** Envelope encryption uses two levels of encryption: a Data Encryption Key (DEK) encrypts the actual data, while a Key Encryption Key (KEK) protects the DEK.
  - **_DEK (Data Encryption Key):_** Encrypts the actual data, such as model weights, datasets, or files.
  - **_KEK (Key Encryption Key):_** Encrypts (wraps) the **_DEK_** and is managed by a **_KMS_** or key service.
  - **_KMS:_** Protects and manages **_KEKs_**, including access control, rotation, and auditing.
  - The encrypted data and wrapped **_DEK_** can be stored together.
- **How it works:**
  1. The KMS generates or provides a DEK.
  2. The DEK encrypts the data.
  3. The KMS encrypts the DEK using the KEK.
  4. The encrypted data and wrapped DEK are stored.
  5. When access is needed, the KMS unwraps the DEK for an authorized application to decrypt the data.
- **Choose envelope encryption when:**
  - Encrypting large datasets, model weights, or backups.
  - Using cloud KMS services to manage encryption keys.
  - You want to separate data encryption from key management.
  - You need centralized key control without sending all data through the KMS.

![Envelop Encryption](./images/envelope_encryption.jpeg)
<sub> Fig 2. - Illustrative view of the Envelope Encryption Process </sub>

**Bring Your Own Key (BYOK):**

- **Problem:** Organizations may want greater control over encryption keys rather than relying entirely on cloud-provider-managed keys.
- **Solution:** BYOK allows customers to generate or obtain their own encryption keys and import or otherwise provision them into a cloud provider's KMS.
  - Gives customers greater control over key creation and ownership.
  - Supports organizational and regulatory requirements.
  - Allows customer-controlled key rotation and revocation, depending on the provider.
  - Cloud providers may still perform encryption operations using the provisioned keys.
- **Choose BYOK when:**
  - Organizational policies require customer-controlled keys.
  - Regulatory requirements demand greater control over encryption.
  - An organization wants to bring existing enterprise key-management practices into cloud environments.
- **Key distinction:** BYOK is a key ownership/control approach that can work alongside a KMS; it is not a replacement for KMS.

**Customer-Managed Keys (CMK):**

- **_Problem:-** Organizations want control over how encryption keys are managed, accessed, rotated, and revoked, rather than relying entirely on provider-managed defaults.
- **_Solution:_** Customer-Managed Keys allow customers to control key lifecycle policies through a cloud provider's KMS.
  - Customer controls key permissions and access policies.
  - Supports customer-defined rotation and revocation.
  - Provides visibility through key usage logs and auditing.
  - Keys are generally stored and managed within the cloud provider's KMS infrastructure.
- **Choose CMK when:**
  - You need greater control over encryption key policies.
  - You need to manage key access, rotation, and revocation.
  - You want centralized key management within your cloud environment.

**Hold Your Own Key (HYOK):**

- **_Problem:_** Some organizations cannot allow cloud providers to store or control their encryption keys due to strict security, regulatory, or sovereignty requirements.
- **_Solution:_** HYOK keeps encryption keys within infrastructure controlled by the customer, outside the cloud service provider's key-management environment.
  - Customer retains control of key storage and management.
  - Keys remain in an on-premises HSM or customer-controlled key service.
  - Cloud services must obtain authorization from the external key service to perform applicable cryptographic operations.
  - Revoking or disabling access to the key can prevent further access to protected data.
- **Choose HYOK when:**
  - Regulations require keys to remain under direct organizational control.
  - Data sovereignty or strict confidentiality requirements apply.
  - The organization cannot accept cloud-provider control over key storage.

**Comparing Key Ownership and Control**

| Method | Where keys are managed | Level of customer control |
| :----- | :--------------------- | :------- |
| Provider-managed keys |	Cloud provider KMS |Lower |
| CMK |	Customer-controlled configuration in cloud KMS | Greater |
| BYOK | Customer-generated/imported key in cloud KMS |	Greater control over key origin; provider still manages the KMS |
| HYOK | Customer-controlled external infrastructure |	Highest direct control |

**Secret Management:**

- **Problem:** Applications and AI agents require credentials such as API keys, database passwords, access tokens, and service credentials. Hardcoding or improperly storing these secrets can expose systems.
- **Solution:** Secret management securely stores, controls, distributes, and monitors application credentials.
  - Stores API keys, passwords, tokens, and certificates securely.
  - Restricts access through identity and access controls.
  - Supports automated secret rotation.
  - Provides auditing and access monitoring.
  - Avoids embedding credentials in source code, notebooks, or configuration files.
- **Choose secret management when:**
  - AI applications need access to external APIs.
  - Agents connect to databases, cloud services, or enterprise systems.
  - Applications require credentials at runtime.
  - Preventing hardcoded or exposed credentials is a priority.

**Key Rotation:**

- **Problem:** Long-lived encryption keys increase the potential impact if a key is compromised.
- **Solution:** Key rotation replaces existing keys with new ones according to a defined schedule or security event.
  - Limits the period a compromised key can be used.
  - Reduces exposure from long-lived credentials.
  - Supports compliance and security policies.
  - Requires careful handling of previously encrypted data.
- **Choose key rotation when:**
  - Keys or credentials have reached their rotation interval.
  - A key may have been exposed or compromised.
  - Personnel or services with access have changed.
  - Security policies require periodic replacement.
- **Important:**
  - Rotation does not automatically make previously exposed data safe.
  - Compromised keys must be revoked, and affected data or systems may require re-encryption or other remediation.

**Practical AI Security Example:**

- An AI developer hardcodes an API key into a notebook. The notebook is committed to a public repository, exposing the credential.
- **Appropriate response:**
  1. **_Revoke:_** Immediately invalidate the exposed API key.
  2. **_Rotate:_** Generate a replacement credential.
  3. **_Secret management:_** Store the new key in a secrets manager.
  4. **_Access control:_** Restrict access to the application or service that needs it.
  5. **_Audit:_** Review logs for unauthorized API usage.
  6. **_Remediate:_** Remove the exposed key from the repository and address any affected systems.

#### Purpose-based and restricted data access controls (agentic AI data catalogs)

**Core Fundamentals**
Traditional access control determines who or what can access a resource. Purpose-based access control also considers why the resource is being accessed.

- Access is granted based on an approved business purpose, not identity or permissions alone.
- Data access is restricted to what is necessary to complete the authorized task.
- Policies can consider the agent's identity, role, task, requested data, and intended action.
- Access should be limited to the duration and scope of the approved purpose.
Key principle: Having permission to access data does not mean having permission to use it for every purpose.
- Role-based access controls (RBAC) give permissios by role
  - Works well in stable organizations but can suffer from role explosion (growth in narrow roles) and it also lacks the context that dynamic AI systems need.

**Purpose-Based Access Control**

- **_Problem_:** An AI agent may have legitimate access to sensitive data but use it for an unrelated or unauthorized purpose.
- **_Solution:_** Purpose-based controls enforce access according to the declared and authorized purpose of the request.
  - Define approved purposes for accessing specific data.
  - Evaluate the requested action against the approved purpose.
  - Restrict access to the minimum data necessary.
  - Deny or escalate requests that fall outside the authorized purpose.
  - Log access decisions and the stated purpose for auditing.
  - Attribute based approach
- **Choose purpose-based controls when:**
  - Agents perform multiple business tasks using shared data.
  - Data is accessible for one purpose but restricted for another.
  - Privacy requirements limit how personal or confidential information can be used.
  - You need to enforce purpose limitation and prevent secondary use.
- **_Example:_** An agent can read a customer's order history to resolve a refund but cannot use the same information to build a marketing profile.

**Restricted Data Access Controls**

- **_Problem:_** Broad permissions can expose more information than an AI agent needs, increasing the risk of data leakage, misuse, and unauthorized actions.
- **_Solution:_** Apply granular access controls to limit which data an agent can discover, retrieve, read, modify, or share.
- **Common controls include:**
  - **_Least privilege:_** Grant only the permissions required for the task.
  - **_Row-level security:_** Restrict which individual records an agent can access.
  - **_Column-level security:_** Restrict access to specific fields, such as payment details or personal identifiers.
  - **_Attribute-Based Access Control (ABAC):_** Evaluate access using attributes such as identity, role, resource sensitivity, environment, and context.
  - **_Just-in-Time (JIT) access:_** Grant temporary permissions for a specific task, then revoke them.
  - **_Data masking:_** Hide or redact sensitive fields when full values are unnecessary.
  - **_Policy enforcement:_** Deny, restrict, or escalate requests that violate access policies.
- **Choose restricted access controls when:**
  - Agents have access to large datasets or shared databases.
  - Different tasks require different levels of data access.
  - Sensitive records or fields must be isolated.
  - Agents should only retrieve information relevant to their assigned task.

**Agentic AI Data Catalogs**

- **_Problem:_** AI agents may retrieve information from multiple datasets, databases, vector stores, and enterprise systems without understanding the sensitivity, ownership, or permitted use of that data.
- **_Solution:_** A data catalog provides an organized inventory of data assets and their metadata, helping agents and policy enforcement systems determine which data can be accessed and for what purpose.
- **A governed AI data catalog should track:**
  - **_Data classification:_** Public, internal, confidential, restricted, PII, etc.
  - **_Data ownership:_** Responsible business owner or custodian.
  - **_Data provenance:_** Where the data originated and how it was collected.
  - **_Approved purposes:_** Permitted business uses and restrictions.
  - **_Access policies:_** Which users, agents, and services can access the data.
  - **_Data lineage:_** Where data moves and which models, applications, or indexes depend on it.
  - **_Retention requirements:_** How long data may be stored and when it must be deleted.
- **Choose data catalogs when:**
  - Agents retrieve information across multiple enterprise data sources.
  - You need visibility into data sensitivity, ownership, and permitted use.
  - Access policies must be consistently applied across different systems.
  - You need to trace where sensitive information is stored or used.
- **Important:**
  - A data catalog provides metadata and governance information.
  - It does not automatically enforce access restrictions.
  - Enforcement must be implemented through IAM, data-platform permissions, policy engines, and retrieval controls.

**Practical AI Security Example**
An AI customer-service agent has access to a customer database.

| Requested action | Access decision | Reason |
| :--------------  | :-------------  | :------- |
| Read order history to process a refund | Allow | Approved business purpose |
| Read payment details to verify a transaction | Allow | Required for the authorized task |
| Retrieve customer purchase history for marketing profiling | Deny | Outside the approved purpose |
| Export all customer records | Deny | Exceeds the task's permitted scope |

The agent's identity and database permissions alone are insufficient. The system must also evaluate the purpose and scope of each request.

**Choosing the Right Access Control**

| **Requirement** |	**Appropriate control** |
| :------------   | :--------------------   |
| Restrict access based on intended business purpose | Purpose-based access control |
| Evaluate identity, resource, and contextual attributes | ABAC |
| Limit access to specific records | Row-level security |
| Restrict access to sensitive fields | Column-level security |
| Grant temporary task-specific permissions |	JIT access |
| Discover data sensitivity, ownership, and permitted uses | Data catalog |
| Enforce access decisions | Policy enforcement engine |

**Exam Takeaways**

- **Purpose-based access:** Determines whether data access is appropriate for the stated purpose.
- **Least privilege:** Limits access to only what is necessary.
- **ABAC:** Uses attributes and context to make access decisions.
- **Row-level security:** Controls which records can be accessed.
- **Column-level security:** Controls which fields can be accessed.
- **Data catalog:** Provides metadata about data assets, sensitivity, ownership, lineage, and permitted use.
- **Policy enforcement:** Ensures access decisions are actually applied.

#### Media sanitization on high-density AI storage (cryptographic erasure, micro-shredding)

**Core Fundamentals**
Media sanitization is the process of securely removing data from storage devices so that it cannot be recovered when equipment is reused, repurposed, or decommissioned.

AI infrastructure often contains high-capacity storage holding:

- Training datasets and sensitive source data.
- Model weights and checkpoints.
- Embeddings and vector databases.
- Prompt and inference logs.
- API credentials, secrets, and configuration files.

**Key terms**
There are several media sanitization methods:

- **Erasing or deleting** only removes the pointer to the data. The data remains and can be recovered with common tools.
- **Clearing** overwrites all addressable locations so the data cannot be recovered with ordinary tools. It may leave data in areas the overwrite cannot reach, such as spare or bad sectors and some areas of solid-state drives (SSDs).
- **Purging** is a stronger step that aims to make recovery infeasible, so the media can be reused in less secure places. Even so, the book notes that some bodies do not accept purging for their highest classification.
- **Degaussing** uses a strong magnetic field. It works only on magnetic media, and it does not work on optical discs or flash storage such as SSDs.
- **Destruction** makes the media unusable: shredding, disintegration, pulverising, incineration or melting. It is the most certain method.

**Data remanence** is the data that remains on media after it was supposedly erased. Verify that a sanitisation worked, because software can be flawed, tools can fail and people make mistakes.

**Key challenge:** Traditional file deletion or disk overwriting may not reliably remove data from modern flash storage.

**Why Flash Storage Is Difficult to Sanitize**
SSDs use technologies such as wear-leveling and overprovisioning to improve performance and extend device lifespan.

- Wear-leveling distributes writes across physical memory cells.
- Overprovisioning reserves additional storage capacity.
- Deleted or overwritten logical blocks may leave previous data in physical locations.
- Some physical blocks may no longer be accessible through normal operating-system commands.
Security implication: Overwriting an SSD does not necessarily guarantee that all previous data has been removed.

**Cryptographic Erasure**

- **Problem:** Overwriting high-density storage may be unreliable, time-consuming, or ineffective at removing data from inaccessible flash memory blocks.
- **Solution:** Cryptographic erasure securely destroys the encryption keys required to decrypt the stored data.
  - Data must have been encrypted before sanitization.
  - Encryption keys must be securely managed.
  - Destroying the relevant keys makes the encrypted data computationally infeasible to recover.
  - Key destruction must include all copies, backups, and escrowed versions of the applicable keys.
  - Evidence of the sanitization process should be documented.
- **Choose cryptographic erasure when:**
  - Decommissioning encrypted SSDs or NVMe storage.
  - Sanitizing large volumes of encrypted AI datasets or model artifacts.
  - Flash wear-leveling makes overwriting unreliable.
  - Rapid sanitization is required without physically destroying the storage device.
- **Important:** Cryptographic erasure is only effective if encryption was properly implemented and all relevant key copies are destroyed.

**Physical Destruction and Micro-Shredding**

- **Problem:** Some storage devices may contain highly sensitive information that must be rendered physically unrecoverable.
- **Solution:** Physically destroy storage media so that data cannot be reconstructed using conventional recovery methods.
  - **_Micro-shredding:_** Mechanically reduces storage media into very small particles.
  - **_Disintegration:_** Breaks media into small fragments through an industrial destruction process.
  - _**Crushing:_** Physically damages storage devices and memory components.
- **Choose physical destruction when:**
  - Storage contains highly sensitive or classified information.
  - Encryption cannot be verified or trusted.
  - Cryptographic keys may have been compromised.
  - Devices cannot be securely sanitized through approved logical methods.
  - Organizational policy requires physical destruction.
- **Important:**
  - Destruction methods must be appropriate for the media type.
  - Shredding an SSD enclosure alone does not guarantee destruction of its memory chips.

**Practical AI Security Example**
An organization is decommissioning a GPU server containing SSDs used to store AI training datasets, model checkpoints, and inference logs.

**_Sanitization process:_**

1. Inventory all storage devices and identify sensitive data.
2. Verify that the data was encrypted and identify the associated encryption keys.
3. Perform cryptographic erasure by securely destroying the relevant keys and their copies.
4. Verify the sanitization process using approved procedures.
5. Document the device identifiers, sanitization method, date, and verification results.
6. Physically destroy devices if required by security policy or if sanitization cannot be verified.

**Choosing the Right Sanitization Method**

| Method | Best suited for | Key consideration |
| :----- | :-------------  | :---------------  |
| Cryptographic erasure |	Properly encrypted SSDs and storage |	Destroys encryption keys |
| Micro-shredding |	Highly sensitive storage media | Physically destroys media |
| Overwriting | Suitable magnetic storage | May be unreliable on flash media |
| Secure erase / sanitize commands | Supported storage devices | Must verify implementation and results |
| Physical destruction | Media requiring irreversible destruction | Destruction must reach the actual storage components |

**Standards and Industry Guidance**

- **Primary reference**
 [NIST SP 800-88 Rev. 2 – Guidelines for Media Sanitization](https://doi.org/10.6028/NIST.SP.800-88r2)
- Published September 2025; supersedes Revision 1 (2014).
- Provides guidance for establishing an organizational media sanitization program.
- Defines **three sanitization methods**:
  - **_Clear:_** Uses logical techniques to sanitize user-addressable storage locations, protecting against basic recovery attempts.
  - **_Purge:_** Makes data recovery infeasible using state-of-the-art laboratory techniques while potentially preserving the device for reuse.
  - **_Destroy:_** Physically renders the media unusable and data recovery infeasible.
- Recognizes cryptographic erase as a purge technique.
- Emphasizes verification, validation, and documentation of sanitization.
- Recommends consulting applicable media-specific standards for sanitization techniques
- **Other Relevant Standards:**
  - [IEEE 2883](https://standards.ieee.org/ieee/2883/10277/)
    - Technical sanitization methods for information storage devices, including modern storage technologies.
  - [ISO/IEC 27040:2024](https://www.iso.org/standard/80194.html)
    - Storage security, including protection and sanitization of storage systems.
  - [NIST SP 800-53 Rev. 5](https://doi.org/10.6028/NIST.SP.800-53r5)
    - Security controls covering media protection, sanitization, and disposal.
  - [ISO/IEC 19790:2025](https://www.iso.org/standard/82423.html)
    - Security requirements for cryptographic modules, relevant to cryptographic key sanitization.
- **Important NIST Exam Distinctions**
  - **Clear** = Logical sanitization against basic recovery.
  - **Purge** = Stronger sanitization against advanced recovery techniques; cryptographic erase fits here.
  - **Destroy** = Physical destruction that prevents reuse.
  - **Verification** = Confirming the sanitization operation completed successfully.
  - **Validation** = Determining whether the result provides sufficient assurance for the sensitivity of the data.
- **Important physical destruction detail:**
  - NIST SP 800-88 Rev. 2 **_cautions_** that shredding and pulverizing may be ineffective for higher-security storage media because of increasing data density and component hardness. Use an approved, media-appropriate destruction method rather than assuming that micro-shredding is always sufficient.

**Exam Takeaways**

- **Media sanitization:** Makes stored data unrecoverable before reuse or disposal.
- **Wear-leveling:** Distributes writes across flash memory, making traditional overwriting unreliable.
- **Cryptographic erasure:** Destroys encryption keys rather than overwriting every stored data block.
- **Micro-shredding:** Physically destroys storage media into very small particles.
- **Key management:** All relevant key copies must be addressed for cryptographic erasure to be effective.
- **Verification and documentation:** Provide evidence that sanitization was completed successfully.

> **Overall takeaway:** High-density AI storage requires media-specific sanitization. Cryptographic erasure is effective for properly encrypted storage, while physical destruction is appropriate when stronger assurance is required or encryption cannot be trusted.

### 3.5 Managing AI Model Lifecycle and Security Governance

- Model governance (ownership, risk classification, approval workflows)
- Model documentation and approved model registries (e.g., model cards)
- Model deployment pipeline security (validation, packaging, serving, credential management)
- Input/output sanitization, updates, and rollback procedures
- Security lifecycle monitoring (model drift, bias tracking, anomaly detection)
- Privacy-preserving audit trails for AI data events

#### Model Governance: Ownership, Risk Classification, & Approval Workflows

**Core Fundamentals**
Model governance establishes the policies, accountability, oversight, and approval processes used to manage AI models throughout their lifecycle.

The goal is to ensure models are developed, deployed, and maintained responsibly, securely, and in accordance with organizational and regulatory requirements.

Three foundational elements:

- **Ownership:** Every model has an accountable owner.
- **Risk classification:** Every model receives a risk tier based on its intended use and potential impact.
- **Approval workflows:** Reviews and approvals are proportional to the model's risk.
Key principle: Higher-risk models require stronger oversight, more rigorous validation, and additional approvals before deployment.

**Model Ownership and Accountability**

- **_Problem:_** Without clear ownership, security issues, compliance responsibilities, and operational decisions may go unaddressed.
- **_Solution:_** Assign an accountable owner to every AI model.
  - **Model owner:** Accountable for the model's purpose, lifecycle, risk, and business outcomes.
  - **Technical owner:** Responsible for development, deployment, maintenance, and technical controls.
  - **Risk/compliance team:** Assesses regulatory, privacy, ethical, and operational risks.
  - **Security team:** Reviews threats, vulnerabilities, access controls, and security requirements.
- **Choose ownership controls when:**
  - Models are developed by multiple teams.
  - Responsibility for model updates and incidents is unclear.
  - Models require ongoing monitoring and periodic review.
  - Accountability must be demonstrated during audits.

**Model Risk Classification**

- **_Problem:_** Applying the same security and approval requirements to every model can result in insufficient oversight for high-impact systems or unnecessary overhead for low-risk applications.
- **_Solution:_** Classify models according to their intended use, sensitivity, autonomy, and potential impact.
- **Typical classification considerations:**
  - **_Business impact:_** Consequences of incorrect or biased decisions.
  - **_Data sensitivity:_** Whether the model processes personal, financial, or confidential information.
  - **_Autonomy:_** Whether the model recommends decisions or independently takes actions.
  - **_Exposure:_** Whether the model is internal, externally accessible, or publicly available.
  - **_Security impact:_** Potential consequences of model compromise, manipulation, or misuse.
  - **_Regulatory requirements:_** Applicable legal and compliance obligations.

**Example risk tiers:**

| Risk tier |	Example |	Oversight |
| :-------- | :------ | :-------- |
| Low |	Internal document classifier |	Basic review |
| Medium | Customer-service recommendation model | Security and business review |
| High | Credit scoring or hiring model | Risk, security, compliance, and business approval |
| Critical | Safety-critical or high-impact autonomous system | Formal risk assessment and executive-level oversight |

> **Note:** These tiers are illustrative. Organizations define their own classification criteria and approval thresholds.

**Approval Workflows**

- **_Problem:_** Deploying models without appropriate review can introduce security vulnerabilities, privacy violations, bias, and unacceptable operational risks.
- **_Solution:_** Establish formal approval workflows before models are deployed or materially changed.
- **Typical approval stages:**
  1. **_Development review:_** Confirm requirements, intended use, and ownership.
  2. **_Risk assessment:_** Evaluate business, security, privacy, and regulatory risks.
  3. **_Security assessment:_** Review vulnerabilities, access controls, data protection, and adversarial threats.
  4. **_Validation:_** Test model accuracy, robustness, reliability, and performance.
  5. **_Approval:_** Obtain sign-off from the appropriate stakeholders.
  6. **_Deployment authorization:_** Confirm required controls are implemented before production release.
- **Choose tier-specific approval workflows when:**
  - Models have different levels of business or security impact.
  - High-risk decisions require independent review.
  - Regulatory obligations require documented approval.
  - Changes to models could materially increase risk.

**Practical AI Security Example**
An organization operates two AI models:

- Internal document classifier: Low risk. Requires model-owner review and basic security validation.
- Credit scoring model: High risk. Requires business, security, risk, compliance, and model validation sign-off.

The credit scoring model receives additional scrutiny because inaccurate or manipulated outputs could directly affect individuals' financial opportunities.

**Standards and Frameworks**

- NIST AI RMF 1.0: Provides the Govern, Map, Measure, and Manage functions for managing AI risks. Governance establishes organizational policies, accountability, and oversight throughout the AI lifecycle.
- [ISO/IEC 42001:2023](https://www.iso.org/standard/42001):
  - **Title:** Information technology — Artificial intelligence — Management system
  - **Purpose:** Establishes requirements for an AI Management System (AIMS), including organizational roles, responsibilities, policies, and continual improvement.
- [ISO/IEC 23894:2023](https://www.iso.org/standard/77304.html):
  - **Title:** Information technology — Artificial intelligence — Guidance on risk management
  - **Purpose:** Provides guidance for identifying, assessing, treating, and monitoring AI-related risks.

**Exam Takeaways**

- **_Model ownership:_** Establishes accountability for each model.
- **_Risk classification:_** Determines the level of oversight and controls required.
- **_Approval workflows:_** Ensure models receive appropriate review before deployment.
- **_Independent review:_** Helps reduce conflicts of interest and unchecked risk acceptance.
- **_Lifecycle governance:_** Continues after deployment through monitoring, reassessment, and change approval.
- **_Risk-based governance:_** Higher-risk models require more rigorous controls and approvals.

> **Overall takeaway:** Every AI model should have an accountable owner, a documented risk classification, and an approval process proportional to its potential impact. Governance is continuous, not a one-time approval before deployment.

#### Model documentation and approved model registries (model cards)

**Core Fundamentals**
Model documentation and approved model registries provide visibility, traceability, and governance over AI models throughout their lifecycle.

Two important components:

- **Model cards:** Document a model's purpose, development, evaluation, intended use, limitations, and risks.
- **Model registries:** Maintain an authoritative inventory of models and their approval or deployment status.

> **Key principle:** A model should be documented, evaluated, and approved before it is authorized for production use.

**Model Cards**

- **_Problem:_** Without standardized documentation, teams may not understand a model's intended purpose, training data, limitations, or potential risks.
- **_Solution:_** A model card provides standardized documentation describing a model's characteristics, intended use, evaluation results, and limitations.
- **Typical model card contents:**
  - **_Model identification:_** Name, version, owner, and development date.
  - **_Intended purpose:_** What the model is designed to do.
  - **_Training data:_** Data sources, characteristics, and provenance.
  - **_Evaluation results:_** Accuracy, performance, robustness, and bias testing.
  - **_Limitations:_** Known weaknesses, failure conditions, and unsupported use cases.
  - **_Security considerations:_** Known vulnerabilities, misuse risks, and required safeguards.
  - **_Deployment requirements:_** Approved environments, access restrictions, and operational dependencies.
  - **_Risk classification:_** Assigned risk tier and required oversight.
- **Choose model cards when:**
  - Documenting model purpose and intended use.
  - Communicating known limitations and risks.
  - Supporting audits and regulatory reviews.
  - Providing transparency to developers, operators, and decision-makers.
  - Tracking model changes across versions.

**Approved Model Registries**

- **_Problem:_** Organizations may have models developed by different teams, creating risks of unauthorized, untested, outdated, or unapproved models entering production.
- **_Solution:_** A model registry maintains an authoritative inventory of models, versions, metadata, and deployment approval status.
- **Typical registry information:**
  - Model name and unique identifier.
  - Model version and artifact location.
  - Model owner and responsible team.
  - Risk classification.
  - Model card and evaluation references.
  - Approval status.
  - Deployment environment and release history.
  - Security assessment and validation results.
- **Common model lifecycle statuses:**
  - **_Development:_** Under development.
  - **_Testing:_** Under evaluation and validation.
  - **_Approved:_** Authorized for deployment.
  - **_Deprecated:_** Superseded or no longer recommended.
  - **_Revoked:_** Approval withdrawn due to security, compliance, or operational concerns.
- **Choose model registries when:**
  - Controlling which models can enter production.
  - Tracking model versions and approval status.
  - Preventing unauthorized model deployment.
  - Supporting rollback and auditability.
  - Enforcing governance through CI/CD pipelines.

**Registry Enforcement and Deployment Controls**
A registry is most effective when integrated with automated deployment controls.

**_Recommended controls_**:

- Require approved registry status before production deployment.
- Validate model identity, version, and artifact integrity.
- Require documented security and risk assessments.
- Restrict who can approve or modify registry entries.
- Maintain audit logs of approvals, changes, and deployments.
- Revoke approval when vulnerabilities or unacceptable risks are discovered.
- Prevent deployment of unregistered or unauthorized model artifacts.

> **Important distinction:** A registry records approval status; the deployment pipeline must enforce that status. Merely maintaining a registry does not prevent unauthorized deployment.

**Practical AI Security Example**
An organization develops an AI model for processing customer support requests.

1. The development team creates a model card documenting its purpose, training data, evaluation results, and limitations.
2. The model undergoes security testing and risk assessment.
3. Authorized reviewers approve the model.
4. The approved model version is entered into the model registry.
5. The CI/CD deployment pipeline checks the registry before releasing the model.
6. If the model is not registered or approved, deployment is blocked.

> **Expected outcome**
 Only authorized, documented, and approved model versions can enter production.

**Choosing the Right Governance Mechanism**

| Requirement |	Appropriate mechanism |
| :---------- | :-------------------- |
| Document intended purpose and limitations |	Model card |
| Record training data and evaluation results |	Model card |
| Maintain an inventory of models and versions |	Model registry |
| Track approval and deployment status | Model registry |
| Prevent unauthorized deployment | Registry-integrated CI/CD policy |
| Track model changes and release history |	Model registry and audit logs |
| Communicate known model risks | Model card |

Documentation records purpose, data, evaluation, and limits; the registry lists which models may be deployed. *Example:* a model not in the registry cannot be deployed because the pipeline checks the registry at release.

> **Overall takeaway:** Model cards provide transparency and documentation; model registries provide inventory and approval tracking. Integrating registries with deployment pipelines turns governance requirements into enforceable security controls.

#### Model Deployment Pipeline Security

<sub>**Validation, Packaging, Serving, Credential Management.**</sub>

**Core Fundamentals**
An AI model deployment pipeline moves a model from development and testing into production. Each stage introduces security risks that could compromise model integrity, expose sensitive information, or enable unauthorized deployment.

> **Key principle:** Secure the entire deployment pipeline, including the model registry, build infrastructure, artifact storage, credentials, and production serving environment.

Typical deployment stages:

1. **Validation:** Verify model integrity, security, performance, and approval status.
2. **Packaging:** Prepare the model and dependencies for deployment.
3. **Registry and artifact storage:** Store and control approved model versions and artifacts.
4. **Serving:** Deploy and expose the model through an inference service or API.
5. **Credential management:** Secure the identities, keys, and permissions used throughout the pipeline.

**Model Validation**

- **_Problem:_** A model may contain vulnerabilities, malicious modifications, unsafe behavior, or unapproved changes before deployment.
- **_Solution:_** Validate model artifacts and their security properties before allowing production release.
  - Verify model identity, version, and registry approval.
  - Validate cryptographic hashes or signatures to detect unauthorized modifications.
  - Scan model files and dependencies for vulnerabilities or malicious content.
  - Test model behavior, accuracy, robustness, and safety.
  - Verify training data provenance and model lineage.
  - Confirm security and compliance requirements have been met.
- **Choose validation controls when:**
  - Models originate from external sources or third parties.
  - Models have been retrained or modified.
  - Model artifacts are moving between environments.
  - Production deployment requires security approval.

**Model Packaging**

- **_Problem:_** Model packages may contain vulnerable dependencies, malicious code, exposed credentials, or unauthorized modifications.
- **_Solution:_** Secure the packaging process and ensure only trusted, verified artifacts are distributed.
  - Use trusted and approved base images.
  - Scan container images and software dependencies for vulnerabilities.
  - Generate Software Bills of Materials (SBOMs).
  - Sign model artifacts and deployment packages.
  - Verify artifact signatures before deployment.
  - Remove unnecessary files, tools, and development dependencies.
  - Store packages in protected artifact repositories.
- **Choose packaging controls when:**
  - Building model containers.
  - Including Python libraries, frameworks, and inference dependencies.
  - Moving models between development, testing, and production.
  - Preventing software supply chain compromise.

**Model Registry and Artifact Storage Security**

- **_Problem:_** Attackers who compromise a model registry or artifact repository may replace approved models or introduce malicious versions without modifying the source code repository.
- **_Solution:_** Protect model registries and artifact repositories as critical production infrastructure.
  - Enforce role-based access control (RBAC).
  - Apply least privilege to read, write, and deployment permissions.
  - Require approval before publishing production model versions.
  - Enable immutable or version-controlled artifacts where appropriate.
  - Verify model signatures and hashes before deployment.
  - Maintain audit logs for uploads, downloads, approvals, and changes.
  - Separate development and production repositories.
  - Monitor for unauthorized artifact replacement.
- **Choose these controls when:**
  - Models are shared across development teams.
  - Multiple pipelines access model repositories.
  - Production models must remain immutable and traceable.
  - Preventing model substitution is a priority.

**Model Serving Security**

- **_Problem:_** Production inference endpoints expose models to external requests, creating opportunities for unauthorized access, exploitation, abuse, and data leakage.
- **_Solution:_** Secure the infrastructure and interfaces used to serve AI models.
  - **Authentication:** Verify users, applications, and agents accessing inference endpoints.
  - **Authorization:** Restrict which identities can invoke specific models or operations.
  - **Network security:** Isolate inference infrastructure and restrict unnecessary connectivity.
  - **Rate limiting:** Prevent excessive requests and resource exhaustion.
  - **Input validation:** Validate incoming requests and enforce size and format restrictions.
  - **Output filtering:** Prevent sensitive information from being disclosed.
  - **Monitoring:** Track unusual requests, usage patterns, and inference errors.
  - **Resource isolation:** Separate workloads to reduce cross-service exposure.
- **Choose serving controls when:**
  - Exposing models through APIs.
  - Deploying externally accessible inference services.
  - Supporting multiple customers or tenants.
  - Running AI agents with access to enterprise systems.

**Credential and Secret Management**

- **_Problem:_** Deployment pipelines require credentials to access registries, cloud infrastructure, storage, and production environments. Exposed or overprivileged credentials can allow attackers to bypass normal development controls.
- **_Solution:_** Secure pipeline identities and credentials using centralized secret management and least-privilege access.
  - Avoid hardcoded credentials in source code, notebooks, and pipeline configurations.
  - Use a secrets manager for API keys, tokens, and passwords.
  - Prefer short-lived credentials over long-lived static credentials.
  - Use workload identities or federated identity where supported.
  - Restrict permissions to specific resources and operations.
  - Separate development, testing, and production credentials.
  - Rotate and revoke compromised credentials.
  - Audit credential usage and access.
- **Choose these controls when:**
  - Pipelines authenticate to cloud services.
  - Build systems publish models to registries.
  - Deployment services access production infrastructure.
  - Agents and inference services require external API access.

> **Critical risk**
 A compromised credential with production deployment permissions can allow an attacker to publish a malicious model without modifying the source code repository.


Each stage must be protected, including the registry. *Example:* a pipeline uses a long-lived credential that can push to production; a compromise lets an attacker deploy a model without touching the code repository.

**Practical AI Security Example**
An organization uses a CI/CD pipeline to deploy AI models. The pipeline has a long-lived credential with permission to publish models directly to production.

An attacker obtains the credential from a compromised build environment.

Potential attack path:

1. Attacker obtains the deployment credential.
2. Attacker authenticates to the model registry.
3. Attacker uploads or replaces a production model artifact.
4. Deployment pipeline accepts the unauthorized artifact.
5. Production begins serving the compromised model.

**_Recommended controls:_**

- Revoke and rotate the exposed credential.
- Use short-lived workload identities.
- Separate artifact publishing from production deployment permissions.
- Require approval for production releases.
- Verify artifact signatures and registry status.
- Monitor registry changes and deployment activity.
- Investigate whether unauthorized artifacts were deployed.

> **Key lesson:** Protecting source code alone is insufficient. The model registry, build pipeline, deployment credentials, and artifact repositories are all part of the AI software supply chain.

**Standards and Frameworks**

- [**_NIST SP 800-218 – Secure Software Development Framework (SSDF)**](https://doi.org/10.6028/NIST.SP.800-218): Secure development practices applicable to AI deployment pipelines and supporting software.
- [**NIST SP 800-204D: Integrating software supply chain security into CI/CD pipelines**](https://doi.org/10.6028/NIST.SP.800-204D)
- [**SLSA (Supply-chain Levels for Software Artifacts)**](https://slsa.dev/): Framework for improving build integrity, provenance, and protection against artifact tampering.
- NIST AI RMF: Provides lifecycle-oriented AI risk governance and management.
- [**OWASP Top 10 for LLM Applications**](https://owasp.org/projects/top-10-for-large-language-model-applications): Relevant risks include supply chain vulnerabilities, sensitive information disclosure, and improper output handling.



#### Input and output sanitization, updates, and rollback procedures

**Core Fundamentals**
These controls protect AI systems against malicious inputs, unsafe outputs, and compromised model updates.

- **Input sanitization:**
  - **_Problem:_** Malicious or malformed inputs can exploit model behavior, introduce prompt injection, or expose sensitive information.
  - **_Controls:_**
    - Validate input format, size, and structure.
    - Detect and filter malicious instructions and prompt injection attempts.
    - Scan uploaded files and retrieved content.
    - Apply DLP and sensitive-data filtering.
    - Enforce input restrictions and access policies.
- **Output sanitization:**
  - **_Problem:_** Model responses may contain sensitive information, malicious content, unsafe instructions, or untrusted output that downstream systems execute.
  - **_Controls:_**
    - Inspect & Filter sensitive information and PII.
  - Validate output formats and schemas.
  - Encode or escape untrusted content before rendering.
  - Validate model-generated SQL, code, and tool arguments before execution.
  - Enforce authorization independently of model-generated recommendations.
  - Apply content safety policies.
  - Inspects and filters model responses before they reach users or downstream systems.
- **Updates:** Introduce new model versions, dependencies, or configurations through controlled processes.
- **Rollback:** Restores a previously verified model version when an update introduces problems.

**Model Updates & Rollback**

- **_Controls:_**
  - **Versioning:** Maintain identifiable model and configuration versions.
  - **Validation:** Test updates before production deployment.
  - **Approval gates:** Require authorization before release.
  - **Integrity verification:** Use hashes and digital signatures to verify artifacts.
  - **Staged deployment:** Use testing, canary releases, or phased rollouts.
  - **Monitoring:** Detect unexpected behavior after updates.
  - **Rollback:** Restore a previously approved and verified version.
  - **Audit logging:** Record updates, approvals, and rollback activities.
- Choose rollback when:
  - An update introduces security vulnerabilities.
  - Model performance or reliability degrades.
  - Unexpected or unsafe behavior appears.
  - An artifact is found to be compromised.

**Practical Example**
An organization deploys a new AI model version that begins producing unsafe outputs.

1. Monitoring detects abnormal behavior.
2. The team suspends the affected deployment.
3. The previous approved model artifact is retrieved.
4. Its preserved hash or signature is verified.
5. The previous version is redeployed.
6. The incident is investigated before another release.

> **Important:** Rollback is only safe if the previous version is trusted, verified, and compatible with the current environment.

#### Security lifecycle monitoring

<sub> **Model drift, bias tracking, and anomaly detection** <sub>

**Core Fundamentals**
**_Security lifecycle monitoring_** continuously evaluates an AI system after approval and deployment to identify security threats, performance degradation, bias, and unexpected behavior.

Monitoring must continue throughout the model lifecycle—not stop once a model passes validation.

**Model Drift**

- **Types:**
  - **_Data drift:_** Changes in the distribution or characteristics of incoming data.
  - **_Concept drift:_** Changes in the relationship between input data and expected outcomes.
  - **_Model drift:_** Degradation in model performance or reliability over time.
- **Controls:**
  - Monitor input distributions, prediction accuracy, error rates, and retraining requirements.

**Bias and Fairness Tracking**

- Monitor outcomes across demographic or other relevant groups.
- Compare approval rates, error rates, false positives, and false negatives.
- Track fairness metrics over time to identify widening disparities.
- Investigate changes in data, model behavior, and decision processes.
- Reassess the model and apply corrective measures when thresholds are exceeded.
Anomaly Detection
- Identify unusual inputs, outputs, usage patterns, or system behavior.
- Detect abnormal request volumes, repeated failures, unusual access, and unexpected tool usage.
- Monitor for adversarial inputs, prompt injection attempts, data extraction, and abuse.
- Trigger alerts, investigation, access restrictions, or incident response.

**Monitoring Controls**

- **_Continuous telemetry:_** Collect model inputs, outputs, predictions, errors, and operational metrics, subject to privacy and retention controls.
- **_Baseline metrics:_** Establish expected behavior for comparison.
- **_Thresholds and alerts:_** Trigger investigation when metrics exceed defined limits.
- **_Audit logging:_** Record model versions, decisions, access, and changes.
- **_Periodic assessments:_** Review performance, bias, vulnerabilities, and compliance.
- **_Incident response:_** Investigate, contain, remediate, and document detected issues.
- **_Retraining and reassessment:_** Update models when drift or degradation warrants it, followed by validation and approval.

**Practical Example**

A financial institution generates weekly bias reports for its loan approval model.

1. Reports show a widening approval-rate gap between demographic groups.
2. Monitoring triggers an alert because a fairness threshold is exceeded.
3. The team investigates changes in training data, incoming data, and model behavior.
4. The model undergoes reassessment and, if necessary, remediation or retraining.
5. The revised model is validated before redeployment.

> **Important:** A detected disparity is a signal for investigation, not automatic proof of discriminatory behavior. Context and appropriate fairness metrics matter.

**Standards and Frameworks**

- NIST AI RMF: Govern, Map, Measure, and Manage AI risks throughout the lifecycle.
- NIST AI 600-1 (Generative AI Profile): Addresses risks specific to generative AI systems.
- ISO/IEC 23894: AI risk management guidance.
- ISO/IEC 42001: AI management system requirements, including ongoing monitoring and improvement.
- MITRE ATLAS: Knowledge base of adversarial tactics and techniques targeting AI systems.

#### Privacy-preserving audit trails for AI data events

**C**ore Fundamentals**
Privacy-preserving audit trails capture evidence of AI system activity while minimizing the collection, exposure, and retention of personal or sensitive information.

The goal is to maintain accountability and traceability without unnecessarily storing the underlying data.

**Key Principles**

- **_Data minimization:_** Record only information necessary for security, auditing, and compliance.
- **_Pseudonymization:_** Replace direct identifiers with tokens or pseudonyms.
- **_Redaction and masking:_** Remove or obscure sensitive values before logging.
- **_Access control:_** Restrict log access using least privilege and role-based permissions.
- **_Encryption:_** Protect logs at rest and in transit.
- **_Retention limits:_** Define retention periods and securely dispose of logs when no longer needed.
- **_Integrity protection:_** Use hashes, digital signatures, or tamper-evident logging to detect unauthorized changes.

**AI Data Events to Audit**
Record relevant events across the AI lifecycle:

- Data ingestion, modification, and deletion.
- Dataset access and processing.
- Prompt and response activity.
- Model and configuration changes.
- Tool calls and agent actions.
- Access approvals and authorization failures.
- Data exports and external transfers.
- Security alerts and policy violations.

Useful metadata includes:

- Timestamp and event type.
- User, service, or pseudonymous identity.
- Model and version.
- Resource or dataset identifier.
- Action performed and authorization outcome.
- Security event or policy triggered.

**Privacy-Preserving Logging Techniques

| Technique | Purpose |
| :-------- | :------ |
| Redaction	| Remove sensitive information |
| Masking	| Obscure sensitive values |
| Pseudonymization | Replace identifiers with reversible or separately linkable tokens |
| Tokenization | Substitute sensitive data with tokens |
| Hashing |	Support integrity checks or controlled correlation |
| Encryption | Protect stored and transmitted logs |

> **Important distinction:** Hashing is not automatically anonymization. Predictable or low-entropy values may be recovered through guessing or dictionary attacks.

**Practical Example**
An AI service processes a customer prompt containing a national identification number.

Instead of recording the actual number, the audit log records:

- Event: Sensitive data detected.
- Data type: National ID.
- Action: Masked.
- Timestamp: Event time.
- Model version: Version identifier.
- Outcome: Processing permitted under policy.

This provides evidence of the security event without retaining the sensitive identifier.

**Standards and Frameworks**

- [**NIST Privacy Framework:**](https://www.nist.gov/privacy-framework) Privacy risk management and data minimization.
- [**NIST SP 800-53:**](https://doi.org/10.6028/NIST.SP.800-53r5) Audit and accountability (AU) and personally identifiable information processing (PT) controls.
- [**ISO/IEC 27701:2025:**](https://www.iso.org/standard/27701) Privacy information management.
- [**ISO/IEC 27001:2022:**](https://www.iso.org/standard/27001) Information security management and logging controls.
- **GDPR:** Data minimization, storage limitation, and accountability principles.

### 3.6 Ensuring Model Confidentiality, Integrity, and Availability

- Model confidentiality (secure model weights, algorithms, IP)
- Model extraction prevention
- Model watermarking and fingerprinting
- Model integrity (model signing, hashing, version control)
- Model availability controls (rate limiting, quota enforcement, graceful degradation)

#### Model confidentiality (weights, algorithms, IP)

**Core Fundamentals**
Model confidentiality protects proprietary AI assets from unauthorized access, disclosure, copying, or extraction.

Sensitive AI assets include:

- **Model weights:** Learned numerical parameters that determine model behavior.
- **Model architecture:** Model structure, layers, and design.
- **Algorithms:** Proprietary methods, techniques, and implementations.
- **Training data:** Proprietary or sensitive datasets used to develop models.
- **Intellectual property (IP):** Source code, model artifacts, research, and trade

**Common Threats**

- **_Insider threats:_** Employees or contractors copy or disclose model artifacts.
- **_Unauthorized storage access:_** Exposed buckets, repositories, or model registries allow weight theft.
- **_Model extraction:_** Attackers query an exposed model repeatedly to approximate or reproduce its functionality.
- **_Model inversion:_** Attackers infer sensitive training information from model responses.
- **_Membership inference:_** Attackers determine whether specific records were included in training data.
- **_Credential compromise:_** Stolen API keys or service credentials provide access to models and repositories.

**Security Controls**

- **_Access control:_** Apply least privilege, RBAC/ABAC, MFA, and separation of duties.
- **_Encryption:_** Protect weights, datasets, and artifacts at rest and in transit.
- **_Key management:_** Secure encryption keys using KMS, rotation, and restricted access.
- **_Storage security:_** Restrict cloud buckets, registries, repositories, and artifact downloads.
- **_Access logging:_** Audit model access, downloads, exports, and unusual activity.
- **_API protection:_** Authenticate requests, enforce rate limits, and monitor extraction patterns.
- **_Output controls:_** Limit exposure of sensitive training information and proprietary model details.
- **_Data protection:_** Apply privacy-preserving techniques where appropriate, such as differential privacy during training.

**Practical Example**
An insider copies proprietary model weights from a shared cloud storage bucket.

Controls that reduce exposure:

1. Restrict bucket access using least privilege.
2. Require MFA and controlled service identities.
3. Encrypt stored model artifacts.
4. Log and monitor downloads and access attempts.
5. Alert on unusual bulk exports.
6. Revoke compromised credentials and investigate potential exfiltration.

**Important distinction:** Traditional access controls and encryption are necessary, but protecting model weights also requires controlling how models are accessed and used.

For example, an employee might not have permission to download model weights but could potentially exploit an overly permissive inference interface to extract model information.

> **Exam takeaway:** Model confidentiality requires defense in depth: restrict who can access weights, where they are stored, how they are accessed, and how extraction attempts are detected.

**Exam Takeaways**

- Model weights and architecture can represent valuable intellectual property.
- Storage access controls protect artifacts; API protections reduce extraction risk.
- Encryption protects confidentiality, while access controls restrict who can obtain data.
- Logging and monitoring help detect unauthorized access and exfiltration.
- Differential privacy can reduce leakage of individual training records.
Overall takeaway: Protect model weights, algorithms, and proprietary artifacts through least privilege, encryption, secure key management, API restrictions, and continuous access monitoring.

##### RAND – Securing AI Model Weights (2024)

The [RAND report]((https://www.rand.org/content/dam/rand/pubs/research_reports/RRA2800/RRA2849-1/RAND_RRA2849-1.pdf?utm_source=chatgpt.com#page=6)) examines how frontier AI model weights can be stolen, copied, or misused. It identifies approximately 38 distinct attack vectors, considers attackers ranging from opportunistic criminals to nation-state actors, and proposes five security levels (SL1–SL5).

**_Key recommendations_**

- **Centralize model weights:** Store copies in a limited number of controlled and monitored systems.
- **Restrict access:** Minimize the number of people authorized to access weights.
- **_Harden interfaces:_** Prevent unauthorized copying or extraction through model access interfaces.
- **Insider threat programs:_** Detect and mitigate malicious or compromised insiders.
- Defense in depth: Apply multiple independent security controls.
- **_Isolated environments:_** Use secure, isolated networks for training and sensitive model operations.
- **_Confidential computing:_** Protect weights during use, including through hardware-based isolation.
- **_Third-party red teaming:_** Test defenses against realistic attacker capabilities.

**Five security levels**
These are graduated security benchmarks, not a universal certification or mandatory standard.

- **SL1:** Protection against basic attackers
- **SL2:** Stronger protection against more capable attackers
- **SL3:** Protection against organized cybercrime and insider threats
- **SL4:** Protection against highly capable attackers
- **SL5:** 
  - Protection against the most sophisticated, nation-state-level threats
  - Particularly challenging and not currently considered fully achievable.

#### Model extraction prevention

**Core Fundamentals**
Model extraction is an attack where an adversary repeatedly queries a target model and uses its responses to train a surrogate model that approximates its behavior.

The goal may be to steal intellectual property, reproduce model functionality, or bypass API access restrictions.

**How Model Extraction Works**

1. Attacker gains access to a model through an API or inference interface.
2. Submits numerous carefully selected inputs.
3. Collects model predictions and responses.
4. Uses the collected input/output pairs to train a surrogate model.
5. Evaluates and refines the surrogate until it approximates the target model.

> **Key distinction:** Model extraction copies model behavior; it does not necessarily recover the original weights or architecture.

**Prevention and Detection Controls**

- **_Rate limiting:_** Restrict query frequency and volume per user, API key, or account.
- **_Query monitoring:_** Detect unusually high volumes, systematic probing, and repetitive or strategically varied inputs.
- **_Output restriction:_** Return only necessary information instead of full probability distributions, confidence scores, or internal details.
- **_Authentication and authorization:_** Require authenticated access and enforce appropriate permissions.
- **_API access controls:_** Restrict endpoints, usage quotas, and permitted operations.
- **_Anomaly detection:_** Identify automated extraction patterns and unusual query behavior.
- **_Abuse response:_** Throttle, block, or revoke access when suspicious activity is detected.
- **_Watermarking/fingerprinting:_** Where feasible, embed detectable characteristics in model outputs to help identify copied models.

**Output Detail and Extraction Risk**

| Output exposed | Extraction risk |
| :------------  | :-------------  |
| Top predicted label only | Lower information exposure |
| Top label and confidence | More information exposed |
| Full probability vector | Greater information for surrogate training |
| Detailed logits or internal representations | Potentially substantial information exposure |

Reducing output detail makes extraction harder, but does not eliminate the risk. Attackers can still learn from repeated labels and other observable behavior.

**Practical Example**
A company exposes a proprietary classification model through an API.

An attacker repeatedly submits inputs and collects the full probability vectors to train a surrogate model.

The company:

1. Restricts responses to the top predicted label.
2. Implements per-account rate limits and quotas.
3. Monitors unusual query patterns.
4. Flags systematic probing and automated activity.
5. Throttles or blocks suspicious accounts.
This reduces the information available to train a surrogate model.

**Important Distinctions**

| Attack | Objective |
| :----- | :-------  |
| **Model extraction** | Reproduce model functionality |
| **Model inversion**| Infer sensitive training information |
| **Membership inference** | Determine whether a record was in training data |
| **Model theft** | Obtain original model artifacts or weights |

**Exam Takeaways**

- Extraction uses repeated queries and responses to train a surrogate model.
- Rate limiting restricts query volume.
- Query monitoring detects suspicious probing.
- Output restriction reduces information available to attackers.
- Authentication and authorization control API access.
- No single defense completely prevents extraction.

> **Overall takeaway:** Reduce the information exposed through inference APIs, control query volume, and monitor for systematic probing to make model extraction more difficult.

#### Model watermarking and fingerprinting

**Core Fundamentals**
Model watermarking and fingerprinting are techniques used to identify, trace, and establish evidence of model ownership or unauthorized copying.

Neither technique prevents model theft directly. Both help detect misuse and support investigations or ownership claims.

**Model Watermarking:**

- Embeds a detectable signal or pattern into a model or its outputs to establish ownership or identify unauthorized use.
  - **_Weight-based watermarking:_** Embeds a signal in model parameters during training or fine-tuning.
  - **_Behavior-based watermarking:_** Uses specific trigger inputs that produce predetermined responses.
  - **_Output watermarking:_** Embeds detectable patterns into generated content.
**Purpose:**
- Establish evidence of ownership.
- Identify unauthorized model copies.
- Trace model usage or distribution.
- Support intellectual property investigations.

**Model Fingerprinting:**

- Identifies a model by analyzing its distinctive behavior when presented with carefully selected probe inputs.
  - Select unusual or carefully designed inputs.
  - Record the model's responses.
  - Create a behavioral signature.
  - Query a suspected model using the same probes.
  - Compare responses to determine whether they exhibit a matching fingerprint.
- **Purpose:**
  - Identify copied or derived models.
  - Detect unauthorized model deployment.
  - Support ownership and attribution investigations.

**Key Differences**

| Technique |	How it works | Key characteristic |
| :-------- | :----------- | :----------------- |
| Watermarking | Embeds a detectable signal |	Deliberately introduces an identifying marker |
| Fingerprinting | Measures distinctive model behavior | Identifies a model through its responses |

**Remember:** Watermarking adds a marker; fingerprinting measures an existing or deliberately established behavioral signature.

**Practical Example**
A company suspects a competitor is using a copy of its proprietary model.

1. The company submits unusual probe questions to the competitor's model.
2. The responses closely match its own model's distinctive responses.
3. The company compares the results against its established behavioral fingerprint.
4. The matching evidence supports an investigation into unauthorized copying.

**Limitations:**

- Watermarks may be removed, altered, or weakened through fine-tuning, pruning, or model transformations.
- Fingerprints may change when models are fine-tuned or updated.
- Similar models may produce similar responses, creating false attribution.
- Attackers may attempt to detect or evade watermarking and fingerprinting.
- Neither technique prevents unauthorized access, extraction, or copying.

> **Overall takeaway:** Watermarking embeds identifying signals, while fingerprinting identifies models through behavioral signatures. Both support ownership verification and misuse investigations but must complement access controls, encryption, and extraction defenses.

**Coalition for Content Provenance and Authenticity (C2PA)**
An [open technical standard](https://spec.c2pa.org/specifications/specifications/2.5/index.html) for certifying the origin and edit history of digital media, while a document fingerprint (defined as a "fingerprint" in the C2PA specification) is a computable set of inherent properties used to identify content or near-duplicates when its metadata is stripped.

- **Content Credentials.** The C2PA specification establishes a framework called Content Credentials, which acts as a tamper-evident "nutrition label" for digital images, video, audio, and documents.
- **Manifests and Assertions.** When media is created or edited, C2PA-compliant hardware or software attaches a cryptographically signed data structure called a C2PA Manifest. It contains assertions—verified statements detailing the creator, the device or AI tool used, and every action taken (such as cropping, filtering, or generating).
- **Chain of Custody** Rather than overwriting previous data, each subsequent edit appends a new signed manifest. This creates an auditable history from the moment of capture or generation to final publication.
- **Hard Bindings** By default, a manifest is linked to the media using a cryptographic hash (a hard binding). If a single pixel or byte of the file is altered without updating the signature, the hash breaks and immediately signals tampering.
- **Document Fingerprint (Soft Binding)**
In the C2PA Technical Specification (located under the terms and definitions section—numbered Section 2.4.1/2.4.2 in earlier releases and unnumbered under Section 2 in v2.5), a fingerprint is defined as:
  - _"A set of inherent properties computable from digital content that identifies the content or near duplicates of it."_
- It solves a major practical hurdle in media provenance:
  - **Metadata Stripping** Social media platforms, messaging apps, and file conversions frequently strip embedded metadata (including C2PA manifests) from files during upload or compression.
  - **Soft Binding Recovery** Unlike a cryptographic hash (which changes completely if a file is resized or re-encoded), a perceptual or document fingerprint—such as the International Standard Content Code (ISCC)—remains recognizable even after minor modifications.
  - **Fallback Lookup** C2PA classifies fingerprints as soft bindings. When a user encounters a document or media file missing its embedded manifest, a validator can compute its fingerprint and query a remote provenance repository (via the C2PA Soft Binding Resolution API) to locate and restore the original Content Credentials.

#### Model integrity (model signing, hashing, version control)

**Core Fundamentals**
Model integrity ensures that model artifacts, weights, configurations, and supporting files have not been altered, replaced, or corrupted without authorization.

Three complementary controls protect model integrity:

- **Digital signing:**
  - Uses asymetric cryptography to establish the authenticity and integrity of a model artifact
  - The publisher signs the model using a private key.
  - The receiving system verifies the signature using the corresponding public key.
  - A valid signature confirms the artifact was signed by the holder of the trusted private key and has not changed since signing.
  - Invalid or missing signatures should trigger rejection or quarantine.
  - **Important:** A valid signature does not automatically mean a model is safe. It confirms authenticity and integrity relative to a trusted signing identity.
  - **Trust root**
    - Also known as _trust anchor_ is the foundational authority—typically a self-signed root certificate or a hardware/cryptographic key—that a system relies on by default to verify whether a digital signature on a document, file, or piece of software is authentic and hasn't been tampered with.
    - **Chain of Trust:** A signing certificate (end-entity/leaf) is usually issued by an Intermediate CA, which is signed by a Root CA. When you verify a signature, your client checks that the chain leads back to a root certificate already in its trusted store
    - **Why Roots Are Protected:** Root CA private keys are kept offline (often in HSMs) with strict multi-party controls and long lifetimes (often 20+ years). If a root is compromised or misissued, every certificate under it loses trust.
    - **Timestamping:** Trusted timestamping authorities (TSAs) sign when a signature occurred, allowing a digital signature to remain valid even after the signer's certificate later expires.
    - **Hardware Root of Trust:** In devices and firmware, a root of trust can be immutable boot code, a TPM, or an HSM that validates cryptographic signatures during secure boot or firmware updates.
    - **Direct / Out-of-Band Keys:** In some workflows (like SSH or Git signing), trust isn't anchored to a public X.509 CA tree—instead, you explicitly trust a specific public key or allowed_signers list directly.

- **Cryptographic Hashing:**
  - Detects unauthorized modifications by comparing cryptographic digests.
  - Generates a fixed-length digest representing the contents of a model artifact.
  - Common algorithm: SHA-256.
  - Generate a hash when an artifact is approved or published.
  - Recalculate the hash before deployment or loading.
  - Compare the result against the trusted reference hash.
  - A mismatch indicates modification or corruption.
  - **Important distinction:**
    - Hashing detects changes but does not establish who created the artifact.
    - An attacker who can replace both the model and its reference hash may bypass this control.
- **Version control:**
  - Version control maintains a history of model artifacts and associated changes.
  - **_Track:_**
    - Model versions and identifiers.
    - Weight and configuration changes.
    - Training datasets and provenance.
    - Dependencies and evaluation results.
    - Approvals and deployment history.
    - Previous verified versions for rollback.
  - **_Controls:_**
    - Immutable artifact storage.
    - Restricted write permissions.
    - Approval workflows.
    - Audit logging.
    - Version-specific hashes and signatures.

**Practical Example**
A serving system receives a new model artifact for deployment.

1. The deployment pipeline retrieves the approved artifact.
2. The system verifies its digital signature.
3. It checks the artifact hash against the trusted reference.
4. If verification fails, deployment is rejected.
5. The event is logged and investigated.

This prevents unauthorized or modified artifacts from being loaded.

**OpenSSF**
The [OpenSSF Model Signing (OMS) specification](https://openssf.org/projects/model-signing/)is an open, implementation-agnostic standard developed under the Open Source Security Foundation (OpenSSF) AI/ML Working Group and the Sigstore project to cryptographically sign and verify machine learning models as tamper-resistant units. It defines a detached signature file that is usually shipped in the model folder. The signature covers a manifest, which is a list of hashes of the files, so one signature can protect weights, configuration, tokenisers and even datasets together. OMS is neutral about trust: it supports bare keys, enterprise or self-signed certificates, and keyless signing through Sigstore, where a short-lived certificate is tied to an identity. Its signature file follows the Sigstore bundle format.

**Safe formats and what to check before loading**
Some model file formats, notably [pickle](https://pythonnumericalmethods.studentorg.berkeley.edu/notebooks/chapter11.03-Pickle-Files.html)-based ones, can execute code when loaded. Formats that store only tensor data avoid this. [Safetensors](https://github.com/safetensors/safetensors) is the best-known example.

**What to verify BEFORE loading a downloaded model**.
Work in this order, and stop at the first failure.

1. Is the source one the organisation has approved, and is the model on the approved list?
2. Does the signature verify against a trust root you hold, and does the hash match the manifest?
3. Is the file in a format that cannot run code on load? If not, convert in a sandbox or refuse.
4. Has it been scanned, and has it been tested in an isolated environment for behaviour?
5. Is it recorded in the registry and the bill of materials with its version and hash?

Only then load it into a production environment.

**Exam Takeaways**

- Signing = authenticity and integrity verification.
- Hashing = change detection.
- Version control = traceability and recovery.
- Verify signatures and hashes before loading or deploying models.
- Protect private signing keys and trusted reference hashes.
- Reject unsigned, invalid, or unexpected artifacts according to deployment policy.

> **Overall takeaway:** Protect model integrity by signing trusted artifacts, verifying cryptographic hashes, and maintaining controlled version histories. A model should never be trusted simply because it came from an expected storage location.

#### Model availability controls (rate limiting, quota enforcement, graceful degradation)

**Core Fundamentals**
Model availability ensures AI services remain accessible and operational for authorized users, even during traffic spikes, resource constraints, or attacks.

Three important controls help maintain availability:

- **Rate limiting:**
  - Restricts how frequently requests can be submitted
  - Caps the number of requests a user, account, API key, or client can make within a specified interval.
  - Prevents excessive request volumes.
  - Reduces API abuse and automated attacks.
  - Helps protect inference infrastructure from overload.
  - Can mitigate certain denial-of-service attacks.
  - **Three Common Methods:**
    - **_Fixed Window:_**
      - **How:** Counts requests in fixed periods, such as 100 per min; reject beyond that
      - **Strength:** Simple
      - **Weakness:** A client can send 100 at the end of one window and 100 at the start of the next, so 200 pass within seconds
    - **_Token Bucket:_**
      - **How:** A bucket holds tokens that refill at a steady rate; each request takes one; an empty bucket means rejection
      - **Strength:** Allows short burts and caps the long-run rate
      - **Weakness:** Needs two settings (rate and burst) to be chosen well
      - **Example:** AWS API Gateway
    - **_Leaky Bucket:_**
      - **How:** Requests join a queue that drains at a constant rate;  a full queue drops new requests
      - **Strength:** Smooths traffic to a steady output
      - **Weakness:** Bursts are delayed or dropped; queued requests wait
  - **Example:** An API permits 60 requests per minute per API key. Additional requests are temporarily rejected or throttled.
- **Quota enforcement:**
  - Limits total resource consumption over a longer period or defined allocation.
  - OWASP entry Unbounded Consumption (LLM06:2026)
    - **Count tokens and cost, not only requests.** Set limits on the tokens used each minute and each day, and on the estimated cost of each request, as well as on requests per second.
    - **Reject before spending.** Pre-flight token estimation works out how many tokens a request will use and rejects it before inference starts, so the cost is never incurred. Checks on input size belong at the same point.
    - **Cap the money.** A hard spending cap is a budget ceiling per API key, user, team and cloud account that cannot be overridden and halts inference when it is reached. An alert threshold is not enough, because a fast-growing workload can run past it before anyone reads the alert. Caps should allow for the different costs of images, audio and tool protocols, not only text.
  - **_Common quota measurements:_**
    - API requests per day or month.
    - Tokens processed or generated.
    - GPU time or compute consumption.
    - Storage and bandwidth usage.
    - Inference costs per customer or application.
  - **Example:** A customer receives a monthly allocation of one million inference tokens. Requests exceeding the allocation are rejected, restricted, or require additional authorization.
  - **Key distinction:** Rate limits control request frequency; quotas control cumulative usage.
- **Graceful degradation:**
  - Maintains essential service functionality when the system experiences excessive load, resource shortages, or component failures.
  - **Controls:**
    - **Model fallback:** Switch to a smaller or less resource-intensive model.
    - **Feature prioritization:** Disable non-essential features while preserving core functionality.
    - **Load shedding:** Reject or defer lower-priority requests.
    - **Queue management:** Prioritize critical requests and control processing backlogs.
    - **Caching:** Reuse previously generated results where appropriate.
    - **Circuit breakers:** Temporarily stop requests to failing dependencies to prevent cascading failures.
  - **Example:** During a traffic spike, an AI service switches non-critical requests from a large model to a smaller model while reserving premium inference capacity for critical workloads.

**Practical Example**
An enterprise AI service experiences a sudden increase in API traffic.

1. Rate limiting restricts excessive requests per API key.
2. Quotas prevent individual customers from consuming disproportionate resources.
3. Load balancing distributes traffic across available inference capacity.
4. Graceful degradation switches non-critical features to a smaller model.
5. Monitoring alerts operators to resource exhaustion and unusual traffic.

The service remains available for essential operations instead of failing entirely.

**Exam Takeaways**

- Rate limits protect against excessive request frequency.
- Quotas control cumulative consumption and resource costs.
- Graceful degradation preserves essential functionality during failures or overload.
- Smaller models can serve as fallback options.
- Load shedding and prioritization protect critical workloads.
- These controls support resilience against resource exhaustion and denial-of-service conditions.

> **Overall takeaway:** Availability requires controlling demand and managing limited resources. Rate limits restrict request frequency, quotas control consumption, and graceful degradation keeps critical AI functionality operating under stress.

### 3.7 Assessing AI Data and Model Supply Chain Risks

- Supply chain risk assessments for third-party, open, and public datasets
- Provenance and authenticity verification for third-party vendors
- Risks associated with foundation and pre-trained models

#### Supply chain risk assessments for third-party, open, and public datasets

**Core Fundamentals**
AI dataset supply chain risk assessment evaluates the trustworthiness, security, legal suitability, and quality of datasets before they are introduced into AI development or training.

[CycloneDX ML-BOM](https://cyclonedx.org/capabilities/mlbom/) provides a structured way to document dataset origins, provenance, licensing, integrity, and relationships to AI models.

Dataset origin and sourcing categories:

- **Publicly available:** Data obtained from publicly accessible sources, such as government datasets and research repositories.
- **Private third-party:** Non-public data obtained from external organizations, such as commercially licensed training datasets.
- **Private/internal:** Data collected or owned by the organization, such as internal customer records.
- **Filtered or derived:** Data extracted, transformed, or selected from an existing dataset, such as a fine-tuning subset.
- **Unstructured sources:** Data collected from sources such as SIEM events, object storage, internal documents, or enterprise systems.

CycloneDX ML-BOM provenance metadata:

- `supplier / publisher`: Identify the dataset provider or publisher.
- `licenses`: Document usage rights and restrictions.
- `hashes`: Support dataset integrity verification.
- `externalReferences`: Link to source repositories and documentation.
- `pedigree`: Describe dataset ancestry, derivation, and modifications.
- `properties`: Capture additional dataset metadata.
- `bom-ref`: Link dataset components to model documentation and other BOM components.

> **Important:** Dataset origin and provenance establish where data came from and how it was obtained or derived. They do not independently prove that the data is trustworthy, accurate, or legally suitable.

**Key Assessment Areas**
**_Source and Provenance:_**

- Identify the original data owner and publisher.
- Verify collection methods and acquisition history.
- Assess supplier reputation and security practices.
- Determine whether data was obtained lawfully and ethically.
- Review provenance and chain of custody.

**_Licensing and Legal Compliance:_**

- Review licensing terms and usage restrictions.
- Identify commercial-use limitations.
- Check redistribution, modification, and attribution requirements.
- Assess privacy, copyright, and intellectual property obligations.
- Verify consent and permitted purposes where personal data is involved.

**_Integrity and Authenticity:_**

- Verify checksums, hashes, or digital signatures where available.
- Check for unauthorized modifications or tampering.
- Review dataset version history.
- Assess provenance records and metadata.
- Detect unexpected changes, poisoning, or malicious samples.

**_Fitness for Purpose:_**

- Evaluate accuracy, completeness, and relevance.
- Check representativeness and potential bias.
- Assess labeling quality and consistency.
- Identify outdated or duplicated records.
- Confirm that the dataset matches the intended model use case.

**Common Supply Chain Risks**

| Risk | Potential impact |
| :------ | :-----------  |
| Untrusted source | Malicious or unreliable data |
| License violations | Legal and intellectual property exposure |
| Dataset tampering | Training data integrity compromised |
| Data poisoning | Manipulated model behavior |
| Poor data quality | Inaccurate or unreliable predictions |
| Hidden personal information | Privacy and regulatory violations |
| Outdated datasets | Reduced model relevance and performance |

**Practical Example**
An organization plans to train a commercial AI model using a publicly available research dataset.

**_During the assessment:_**

1. The team identifies the dataset publisher and original source.
2. The license is reviewed.
3. The license explicitly prohibits commercial use.
4. Legal and compliance requirements are evaluated.
5. The dataset is rejected before entering the training pipeline.

> **Key point:** Technical availability does not establish legal permission to use a dataset.

**Assessment Controls:**

- Maintain an approved dataset inventory.
- Require documented provenance and licensing.
- Establish dataset acceptance criteria.
- Verify integrity before ingestion.
- Perform privacy, security, and quality assessments.
- Require legal or compliance review when necessary.
- Record approval or rejection decisions.
- Reassess datasets when sources, versions, or licensing terms change.

**Standards and Frameworks:**

- NIST AI RMF: Evaluates AI risks associated with data quality, provenance, and intended use.
- NIST SP 800-161 Rev. 1: Supply chain risk management practices.
- ISO/IEC 23894: AI risk management guidance.
- ISO/IEC 42001: AI management system governance and controls.

**Exam Takeaways**

| Assessment | Key question |
| :--------- | :----------- |
| Source     | Where did the dataset originate? |
| License.   | Are the intended uses legally permitted? |
| Integrity  | Has the dataset been altered or poisoned? |
| Fitness    | Is the data accurate and appropriate? |
| Privacy.   | 	Does it contain sensitive or personal information? |
| Provenance    | Can its origin and history be established? |

? **Overall takeaway:** Assess datasets before ingestion or training. Verify their source, licensing, integrity, privacy implications, and fitness for purpose. Public availability does not equal permission or trustworthiness.

#### Provenance and authenticity verification for third-party vendors

**Core Fundamentals**
Provenance and authenticity verification establishes that third-party AI models, datasets, and software components originate from the claimed source and have not been tampered with.

The objective is to verify both who supplied the artifact and whether the artifact is authentic and unchanged.

> **Important:** A vendor's claims are **not evidence**, they are only statments (sales material, Q&A, etc). Need to vet the claims against **real hard evidence**.

**Key concepts:**

- **_Provenance:_** Records where an artifact originated, who created or supplied it, and how it was obtained or modified.
- **_Authenticity:_** Confirms that an artifact comes from the claimed publisher or vendor.
- **_Integrity:_** Confirms that the artifact has not been modified or corrupted.
- **_Chain of custody:_** Documents the handling, transfer, and ownership of an artifact throughout its lifecycle.
- **_Trusted distribution channels:_** Official vendor repositories, authenticated registries, and verified download locations.

**Verification Controls:**

- **_Vendor Verification_**
  - Confirm the vendor's identity and reputation.
  - Verify official websites, repositories, and distribution channels.
  - Review vendor security practices and supply chain controls.
  - Establish approved supplier lists and contractual requirements.
- **_Artifact Authenticity_**
  - Verify digital signatures against trusted publisher certificates or public keys.
  - Validate signing identities and certificate chains.
  - Obtain artifacts through authenticated vendor channels.
  - Confirm release versions and publisher metadata.
- **_Artifact Integrity_**
  - Calculate cryptographic hashes, such as SHA-256.
  - Compare hashes against trusted publisher-provided values.
  - Verify signed manifests and provenance attestations.
  - Quarantine artifacts with mismatched hashes or invalid signatures.
- **_Provenance Documentation_**
  - Record artifact source, publisher, version, and acquisition date.
  - Maintain hashes, signatures, and verification results.
  - Track modifications, dependencies, and derived artifacts.
  - Preserve chain-of-custody records.

**Practical Example**
An organization downloads a pretrained model from a third-party mirror.

1. The model's SHA-256 hash is calculated.
2. The hash does not match the publisher's trusted reference.
3. The artifact is quarantined and blocked from use.
4. The organization retrieves the model directly from the official publisher.
5. The new artifact's signature and hash are verified before approval.

> **Important:** A matching hash verifies integrity only relative to a trusted reference. A hash obtained from the same untrusted mirror does not independently establish authenticity.

**Important Distinctions**

| Concept   | Purpose      |
| :-------- | :----------- |
| **Provenance** | Establishes origin and history |
| **Authenticity** | Verifies claimed publisher  identity |
| **Integrity** | Detects unauthorized modification |
| **Digital Signature** |	Verifies origin and signed content integrity |
| **Hash** | Detects content changes |
| **Chain of Custody** | Records artifact handling and transfers |
| **Trusted Repository** | Provides an approved distribution channel |

**Standards and Frameworks**

- CycloneDX ML-BOM: Documents model and dataset components, suppliers, hashes, licenses, and provenance.
- [SLSA](https://slsa.dev/spec/v1.2/about): Provides supply chain security levels and build provenance.
- [NIST SP 800-161 Rev. 1: Cybersecurity Supply Chain Risk Management](https://doi.org/10.6028/NIST.SP.800-161r1-upd1)
- [NIST SP 800-218 (SSDF): Secure software development and release practices](https://doi.org/10.6028/NIST.SP.800-218)
- [NIST SP 800-218A - Secure Software Development Practices for Generative AI and Dual-Use Foundation Models: An SSDF Community Profile](https://doi.org/10.6028/NIST.SP.800-218A)
- [in-toto](https://in-toto.io/): Framework for verifying software supply chain integrity and provenance.

**Exam Takeaways**
- Verify vendor identity through trusted channels.
- Use digital signatures to establish authenticity.
- Use cryptographic hashes to detect modification.
- Maintain provenance and chain-of-custody records.
- Quarantine artifacts with invalid signatures or mismatched hashes.
- Never assume a publicly accessible mirror is trustworthy.

> **Overall takeaway:** Verify the supplier, establish artifact provenance, validate digital signatures, and compare cryptographic hashes against trusted references before accepting third-party AI components.

#### Risks associated with foundation and pre-trained models

**Core Fundamentals**
Foundation and pre-trained models introduce inherited risks because they are developed, trained, packaged, and distributed by external parties. Using them without independent assessment can introduce security, privacy, legal, and operational vulnerabilities.

**Key risks include:**

- **_Undocumented training data (data lineage):_** Unknown or undisclosed datasets create uncertainty around provenance, privacy, consent, copyright, and data quality.
- **_Inherited backdoors:_** Models may contain malicious triggers or compromised behavior introduced during training or fine-tuning.
- **_License conflicts:_** Model weights, training data, and associated code may have different licensing terms that restrict commercial use, redistribution, or modification.
- **_Unsafe serialization formats:_** Some model files can contain executable objects that run code when loaded, potentially compromising the host environment.
- **_Unverified provenance:_** Models obtained from untrusted repositories or mirrors may have been modified or replaced.
- **_Unidentified vulnerabilities:_** Pre-trained models may have weaknesses that were not detected by the original publisher.

> **Important:** A model's popularity, download count, or reputation does not establish that it is safe or suitable for use.

**Serialization Format Risks – Current Guidance**
Serialization converts model data and associated objects into files that can be stored or transferred and later loaded.

The security concern is that some formats can execute code during deserialization.
Pickle and PyTorch checkpoints

- **Pickle (`.pkl`, `.pickle`):** Can execute arbitrary Python code when deserialized.
- **PyTorch (`.pt`, .`pth`):** Traditionally uses pickle-based serialization. A checkpoint may contain executable Python objects, not just tensor weights.
- **Risk:** Loading a malicious checkpoint can result in remote code execution, credential theft, or system compromise.

[Hugging Face](https://huggingface.co/docs/hub/security-pickle?utm_source=chatgpt.com) explicitly warns against loading pickle files from untrusted sources.

**Safer alternatives and controls**

- [**Safetensors**](https://github.com/safetensors/safetensors)
  - Preferred for tensor weights; designed to avoid arbitrary code execution during loading.
- [**PyTorch state_dict**](https://docs.pytorch.org/tutorials/recipes/recipes/what_is_state_dict.html)
  - Prefer saving model weights separately from executable model objects.
- [**`weights_only=True`**](https://docs.pytorch.org/docs/2.16/notes/serialization.html#weights-only-security)
  - Restricts PyTorch deserialization and reduces code-execution risk.
- **Sandboxing**
  - Isolates potentially malicious artifacts during inspection or conversion.
- **Signature/hash verification**
  - Verifies artifact origin and detects modification.

**Important current guidance:**

- Prefer Safetensors over pickle-based model files.
- PyTorch 2.6 changed torch.load() to default to weights_only=True when no custom pickle module is specified.
- weights_only=True reduces risk but is not a complete security boundary. It does not prevent every denial-of-service or memory-related issue.
- A January 2026 PyTorch security advisory identified a vulnerability affecting weights_only=True in versions up to 2.9.1, with the issue patched in 2.10.0. Keep PyTorch updated. 
  PyTorch 2.15 documentation+2
References: [PyTorch Serialization Security](https://docs.pytorch.org/docs/stable/notes/serialization?utm_source=chatgpt.com) · [Safetensors Security Guidance](https://github.com/safetensors/safetensors/blob/main/SECURITY.md?utm_source=chatgpt.com).

**Practical Example**
An organization downloads a pretrained model containing a pickle-based PyTorch checkpoint.

1. The artifact is identified as an executable serialization format.
2. Its provenance, signature, and hash are checked.
3. The team avoids loading it directly into a production environment.
4. If conversion is necessary, it is performed in an isolated, disposable sandbox with restricted permissions and network access.
5. The weights are converted into Safetensors where supported.
6. The converted artifact is verified and scanned before approval.
7. The model undergoes security and behavioral testing before deployment.

> **Important:** Conversion does not automatically make a model trustworthy. The conversion process itself must be secured.

**Exam Takeaways**

| Risk | Key control |
| :---- | :-------   |
| Undocumented training data | Provenance and dataset assessment |
| Inherited backdoors | Behavioral testing and adversarial evaluation |
| License conflicts | License and legal review |
| Malicious pickle files | Prefer Safetensors; avoid unsafe deserialization |
| Compromised model artifacts | Signature and hash verification |
| Unknown model behavior | Isolated testing and security assessment |

> **Overall takeaway:** Treat foundation and pre-trained models as untrusted third-party supply chain components. Verify provenance, licensing, integrity, and behavior. Prefer non-executable weight formats such as Safetensors, keep serialization libraries patched, and isolate any necessary conversion of potentially unsafe artifacts.

---

## Diagrams

### Figure 3.1: AI data lifecycle with control points

```mermaid
flowchart LR
  C["Collect: consent, purpose, minimization"] --> V["Validate: schema, provenance, poisoning checks"]
  V --> T["Transform: tokenize, anonymize, or apply DP"]
  T --> TR["Train: versioned dataset, hashed"]
  TR --> DP["Deploy: signed model, approved registry"]
  DP --> S["Serve: encryption in use, rate limits"]
  S --> R["Retain or delete: all copies, unlearning where required"]
```

*Each stage has a control. Deletion must reach derived datasets, embeddings, logs, and backups, and trained weights may need unlearning.*

### Figure 3.2: Choosing a privacy technique

```mermaid
flowchart TD
  A{"Need controlled reversibility?"} -->|Yes| TK["Tokenization with a secured vault"]
  A -->|No| B{"Must bound any single record's influence?"}
  B -->|Yes| DP["Differential privacy: formal bound via epsilon"]
  B -->|No| C{"Must resist re-identification in practice?"}
  C -->|Yes| AN["Anonymization: hard for rich data"]
  C -->|No| PS["Pseudonymization: still personal data"]
```

*A heuristic for matching the guarantee to the requirement. Real selection also depends on utility loss, threat model, and legal basis.*

### Figure 3.3: Where attacks hit the data and model lifecycle

```mermaid
flowchart LR
  A1["Public data sources"] -->|poisoning, label tampering| V["Training data"]
  V -->|backdoor trigger| M["Trained model"]
  M -->|extraction, inversion| O["Deployed endpoint"]
  O -->|evasion, prompt injection| U["Users and agents"]
  style A1 fill:#fdd
  style V fill:#fdd
```

*Attack points mapped to lifecycle stages. This is a teaching synthesis, not an official MITRE ATLAS mapping. Check ATLAS for official technique IDs.*

## Key terms

- **Information owner.** The role accountable for a dataset's business value, classification, and approved uses.
- **Data steward.** The role responsible for data quality, metadata, and day-to-day handling.
- **Controller.** Under the GDPR, the party that determines the purposes and means of processing personal data.
- **Processor.** A party that processes personal data on behalf of, and under the instructions of, a controller.
- **Data sovereignty.** The principle that data is subject to the laws of the jurisdiction where it is collected or stored.
- **Data residency.** A requirement that data be stored or processed in a specified location.
- **Provenance.** The record of where data came from, who produced it, and under what license or consent.
- **Lineage.** The history of transformations, joins, and derivations between a source dataset and a model or output.
- **Chain of custody.** Tamper-evident records of who handled data and when, used for legal and forensic purposes.
- **Synthetic data.** Data generated to resemble a real dataset. It can leak, memorize, or amplify bias from its source and needs its own provenance record.
- **Privacy by design.** Building privacy controls into a system from the start, including consent, purpose limitation, lawful use, and data minimization.
- **Purpose limitation.** The principle that data collected for one purpose is not reused for another without a new lawful basis.
- **Data minimization.** Collecting and retaining only the data the stated purpose requires.
- **Tokenization.** Replacing a sensitive value with a token whose mapping is held in a protected vault. It is reversible by anyone with vault access and remains personal data.
- **Pseudonymization.** Replacing direct identifiers while keeping re-identification possible with a key. Pseudonymized data is still personal data under the GDPR.
- **Anonymization.** Irreversibly removing identifiability so the data is no longer personal data. It is a high bar for rich datasets.
- **Differential privacy.** A formal technique that adds calibrated noise so any single record has a bounded influence on the output, controlled by epsilon.
- **Noise injection.** Adding randomness to data or outputs. It does not by itself provide a formal privacy guarantee.
- **Data Security Posture Management (DSPM).** Discovery and classification of sensitive data across stores, including vector indexes, prompt logs, and training corpora.
- **Data Loss Prevention (DLP).** Controls that detect and block sensitive data crossing a boundary, applied to AI inputs and outputs.
- **Semantic filtering.** Detection of sensitive content by meaning rather than keyword or pattern, used where literal rules miss context.
- **BYOK (bring your own key).** A model in which the customer supplies and controls the encryption key, so revoking it cuts off the provider's access.
- **Cryptographic erasure.** Destroying the encryption key so the data becomes unreadable. It is preferred on flash and cloud storage where overwriting is unreliable.
- **Micro-shredding.** Physically destroying storage media into small fragments as a sanitization method.
- **Model extraction.** Repeatedly querying a deployed model to train a surrogate that copies its function.
- **Watermarking.** Embedding a detectable signal in a model or its outputs to support ownership or derivation claims. It deters and proves, but does not prevent theft.
- **Fingerprinting.** Identifying a model by its characteristic behavior on probe inputs.
- **Model registry.** The authoritative list of approved models and versions that may be deployed.
- **Machine unlearning.** Removing the influence of specific training data from a trained model. Exact methods retrain; approximate methods adjust weights with weaker guarantees.
- **Model collapse.** Degradation that occurs when models are trained recursively on their own or other models' synthetic outputs, amplifying errors across generations.

## Common misconceptions

- **Misconception:** Tokenization anonymizes data. **Correction:** Tokenization is reversible by anyone with vault access, so the data remains personal data.
- **Misconception:** Pseudonymized data is anonymous. **Correction:** Pseudonymization keeps re-identification possible with a key, and the GDPR still treats it as personal data.
- **Misconception:** Synthetic data is automatically safe. **Correction:** Synthetic data can memorize and leak real records, carry its generator's biases, and needs provenance and validation.
- **Misconception:** Deleting the source records deletes the data from the model. **Correction:** Weights, embeddings, logs, and backups can retain it. Removal may require unlearning or retraining.
- **Misconception:** Hashing is anonymization. **Correction:** Hashing is a form of pseudonymization. It is vulnerable to dictionary and brute-force attacks and remains personal data.
- **Misconception:** Encryption at rest protects data while it is processed. **Correction:** In-use protection needs confidential computing or a TEE. At-rest encryption does not cover data in memory.
- **Misconception:** Overwriting a file reliably erases it on SSD or cloud storage. **Correction:** Wear leveling and replication leave copies. Use cryptographic erasure or media destruction.
- **Misconception:** Watermarking prevents model theft. **Correction:** Watermarking and fingerprinting support detection and proof, but they do not stop extraction.
- **Misconception:** A signed model is a validated model. **Correction:** A signature proves origin and integrity. It says nothing about accuracy, fairness, or fitness for a use.
- **Misconception:** Data poisoning only matters at training time. **Correction:** Retrieval indexes, agent memory, and feedback loops can be poisoned at runtime without changing weights.
- **Misconception:** Model extraction requires access to the weights. **Correction:** Repeated queries can train a surrogate that copies the model's function without the original weights.

## Grounding sources
- Source study guide: "Unofficial Study Guide: ISC2 AI Security Certification Pilot Exam", Vijayamurugan P & Claude (CC BY-SA 4.0, November 2026). Free to share and adapt. 444 pages, 6 domains, 41 subsections, 197 outline topics.



- GDPR definitions of pseudonymisation and personal data, and erasure rights (Articles 4 and 17): from general knowledge, not re-fetched in this revision. Verify on EUR-Lex.
- MITRE ATLAS (atlas.mitre.org) for poisoning, extraction, and inversion techniques in the adversarial ML taxonomy; use the current version.
- Confidential computing and trusted execution environments, BYOK, and cryptographic erasure: general security knowledge, not re-verified in this revision.
- PDF Chapter 13: Privacy techniques compared — tokenization (reversible with vault), pseudonymization (reversible with key, remains personal data), anonymization (resists re-identification), differential privacy (bounded mathematical guarantee); choose by guarantee needed.
- PDF Chapter 14: Privacy by Design — consent, purpose limitation, lawful use, data minimization; purpose limitation requires new basis for secondary use; GDPR Articles 5(1)(b) and 5(1)(c).
- PDF Chapter 15: Training data integrity — hashing, signing manifests, restricting write access, checksum verification; compromise of training data suspects everything downstream.
- PDF Chapter 16: DSPM and AI data visibility — training corpora, vector stores, prompt logs as often-overlooked data stores; you cannot protect data you have not found.
- PDF Chapter 17: Model governance — tiered approval workflows, model registry, documentation requirements; registry compliance and deployment restrictions.
- PDF Chapter 18: Model confidentiality — protection combines access control, encryption at rest, confidential computing for serving; distinction from integrity threats.
- PDF Chapter 19: Supply chain risk — third-party, open, and public datasets; poisoned, mislabeled, license-restricted datasets; risk review covering source, license, integrity, fitness for purpose.

**Deep analysis.** Domain 3 is where candidates lose points by treating privacy terms as synonyms. The exam tests whether you know what each technique guarantees. Tokenization is reversible by whoever holds the vault. Pseudonymization is reversible with a key and remains personal data. Anonymization must resist re-identification in practice. Differential privacy offers a bounded, mathematical guarantee on a query or training process. Choose the technique by the guarantee the scenario needs. Source: PDF Chapter 13 - Privacy techniques compared; see also GDPR Recital 26 (anonymization standards) and GDPR Article 4(1) (pseudonymisation definition).

The privacy technique comparison is the exam's signature question type. A scenario describes a data protection requirement, and you must select the technique that provides the required guarantee. A common trap is selecting pseudonymization when the requirement is for true anonymization (the exam distinguishes these by whether the data remains personal data under the definition in GDPR Article 4(1)). Differential privacy's mathematical guarantee (ε, δ) is often tested with specific privacy budget questions.

Model-level data protection is the frontier that most study guides under-cover. A model can memorize training records, so deletion, extraction, and inversion are all model problems as well as storage problems. This is why unlearning, watermarking, and output restriction appear in the outline. Treat trained weights as a container for data, not as a neutral artifact.

Supply chain integrity in Domain 3 connects directly to Domain 6. Provenance and signatures are the control, and the exam often pairs them with a scenario in which the artifact seemed trustworthy because it came from a popular source. Popularity is not provenance.

**Deep analysis.** Privacy by Design builds privacy into systems from the start rather than adding it later. Its principles include consent, purpose limitation, lawful use, and data minimization. Purpose limitation means data collected for one reason should not be used for another without a new basis. Data minimization means collecting and retaining only what the purpose requires. These are the principles most often violated when AI teams reuse data for training. Source: PDF Chapter 14 - Privacy by Design principles; see also GDPR Articles 5(1)(b) (data minimization) and 5(1)(c) (purpose limitation), and NIST SP 800-53 Privacy family controls.

Privacy by Design versus retrofit privacy is a frequent exam distinction. The exam presents scenarios where privacy is added after system deployment, and expects you to identify the retrofitting gaps. Purpose limitation violations are tested by scenarios where data collected for one purpose (e.g., customer service) is reused for another (e.g., training a model without consent). The exam expects you to recognize that purpose limitation requires a new legal basis for secondary use, and that "compatible purposes" under GDPR Recital 87 have strict criteria.

Privacy technique selection is a requirements exercise. Tokenization replaces a sensitive value with a non-sensitive token, and the mapping is held in a secure vault; it is reversible by whoever can access the vault, and the token preserves format or referential consistency depending on design. Masking hides parts of a value, such as showing only the last four digits; it is often reversible in part and is mainly for display or testing. Anonymization aims to make re-identification impossible in practice, a high bar that is hard to meet for rich data. Pseudonymization, a term from the GDPR, replaces identifiers but keeps re-identification possible through a key; pseudonymized data is still personal data under the GDPR. Differential privacy adds calibrated random noise to query results or training so that the presence or absence of any single individual has a bounded effect on the output, controlled by a privacy parameter often written as epsilon. Noise injection is a broader term for adding randomness to data or outputs and does not by itself give a formal guarantee.

Regulatory frameworks shape which controls are required. The GDPR governs personal data in the EU, with rights such as access, rectification, and erasure. HIPAA governs protected health information in the US. PCI DSS governs payment card data and requires specific controls for storing and processing card numbers. An AI system touching any of these data types inherits their obligations.

AI-specific privacy challenges include unintentional bias, where privacy-preserving techniques can disproportionately hurt minority-group accuracy, and the right to erasure, where a person's data may have influenced model weights in ways that cannot be simply removed. Machine unlearning research addresses this, with exact methods that retrain without the data and approximate methods that adjust weights with weaker guarantees. Neither is perfect, so organizations should document what they can and cannot delete and why.

The most tested distinction is among tokenization, anonymization, pseudonymization, and differential privacy. Know that pseudonymized data is still personal data, and that differential privacy gives a mathematical bound while masking does not.

**Deep analysis.** Training data integrity means the data is what it claims to be and has not been altered. Integrity controls include hashing datasets, signing manifests, restricting write access to training stores, and verifying checksums before each training run. Training data integrity is foundational: if the training data is compromised, everything downstream is suspect. Source: PDF Chapter 15 - Training data integrity; see also MITRE ATLAS T0137 (data poisoning) and NIST SP 800-53 IA-5 (authentication and authorization for data access).

Training data integrity is a foundational concept that the exam returns to across multiple objectives. If training data is compromised (poisoned, altered), all downstream artifacts — models, evaluations, deployments — are suspect. The exam tests this by presenting a compromise at one level and asking about the impact at a downstream level. Checksum verification and signed manifests are the expected controls, and questions may describe scenarios where these controls were absent or bypassed.

Model extraction attacks query a deployed model repeatedly to train a surrogate that copies its function. Defenses include rate limiting, query monitoring, and restricting output detail. Model watermarking embeds a detectable signal; fingerprints identify a model by its characteristic behavior on probe inputs. Both help prove theft, but do not prevent it; they are deterrents and evidentiary tools. Model integrity ensures the model in production is the one that was approved. Model signing attaches a cryptographic signature from a trusted key to the artifact, so the deployment system can verify it before loading. Hashing records a fingerprint of the artifact that can be checked against the registry. Version control keeps the history of changes so that an unauthorized modification is visible. Signing and hashing together, with verification enforced at load time, are the strongest combination.

Model availability controls protect against overload and degradation. Rate limiting caps requests per user or key. Quota enforcement caps total usage over a period, which also controls cost. Graceful degradation means the service reduces functionality under load, such as switching to a smaller model or disabling expensive tools, rather than failing entirely.

Distinguish poisoning (changing training data) from evasion (changing inputs at inference) and from extraction (stealing information from a deployed model). Know that backdoors pass clean-input testing and need trigger-based testing to detect. Know that data poisoning inserts malicious records into training data; backdoors embed a trigger that activates malicious behavior at inference; and model extraction queries a model to train a surrogate that copies its function.

Recursive training data security addresses models trained on outputs of other models, which can create feedback loops that amplify errors or biases and contribute to model collapse. Synthetic data trustworthiness means verifying that generated data is faithful to the intended distribution and free of memorized real records. Organizations should treat synthetic data as a new source requiring its own provenance record.

**Deep analysis.** Data Security Posture Management (DSPM) discovers where sensitive data lives across cloud and on-premises stores, classifies it, and reports on exposure. In AI contexts it extends to training corpora, vector stores, and prompt logs, which are often overlooked. You cannot protect data you have not found. Source: PDF Chapter 16 - DSPM and AI data visibility; see also MITRE ATLAS T1573 (hidden data) and OWASP LLM Top 10 2026 LLM06 (Vulnerable and Out-of-distribution Components).

DSPM's extension to AI-specific data stores (training corpora, vector stores, prompt logs) is a frequently tested extension. The exam may describe a scenario where DSPM covers corporate files but not vector stores, and asks what gap exists. Prompt logs are a particularly overlooked AI data store — questions may describe prompt injection incidents that could have been detected with prompt log monitoring. OLLM06 (Vulnerable and Out-of-distribution Components) tests whether you recognize that unvalidated data sources and out-of-distribution inputs create security vulnerabilities.

Data Loss Prevention (DLP) monitors and blocks sensitive data leaving controlled boundaries. Semantic filtering goes beyond pattern matching for card numbers or identifiers; it uses meaning to detect sensitive content, such as a description of a confidential project, which keyword rules would miss. Applied to AI, DLP must inspect both inputs (prompts and uploaded documents) and outputs (responses that may reveal training data or other users' data).

Encryption protects data in three states. Encryption at rest protects stored data, including model weights, datasets, and vector indexes. Encryption in transit protects data moving between components, which for AI includes API calls to model endpoints and traffic between agents. Encryption in use protects data while it is being processed, which is the hardest state and is addressed by confidential computing and trusted execution environments. Homomorphic encryption allows computation on encrypted data but is currently costly for large models.

Key management lifecycle covers generation, storage, distribution, use, rotation, and destruction of cryptographic keys. A Key Management Service centralizes this and enforces access policy. Bring Your Own Keys (BYOK) lets a customer supply and control the key used by a provider's service, so that revoking the key cuts off the provider's access to the customer's data. Secrets management handles API keys, tokens, and credentials used by AI pipelines, which are frequently hard-coded in notebooks or configuration files. Key rotation limits the damage from a compromised key.

Purpose-based and restricted data access controls limit what data a user or agent may use for a given purpose, not only by identity. Agentic AI data catalogs apply this to agents, which need access tied to a task rather than broad standing permissions.

Media sanitization on high-density AI storage addresses the difficulty of erasing data from modern storage such as SSDs with wear-leveling and flash translation layers. Cryptographic erasure destroys the encryption key so that encrypted data becomes unreadable. Micro-shredding physically destroys media into small fragments. Overwriting is unreliable on flash media, which is why cryptographic erasure is preferred for cloud and high-density storage.

Expect questions about which encryption state a control addresses, and why BYOK changes the trust relationship with a provider. Know that cryptographic erasure is preferred for high-density and cloud storage.

**Deep analysis.** Model governance defines who owns a model, how it is classified by risk, and what approvals it needs before release and before significant changes. Approval workflows should differ by tier: a low-risk internal model may need one reviewer, a high-risk model needs risk, security, and business sign-off. Model documentation records purpose, training data, evaluation, and limits; the registry lists which models may be deployed. A model not in the registry should not be deployed. Source: PDF Chapter 17 - Model governance; see also ISO/IEC 42001:2023 model registry requirements and NIST AI RMF Governance function.

The tiered approval workflow is a common exam pattern. A question may describe a model and ask "What approval is needed?" — the correct answer always matches the risk tier to the approval body. Model registry compliance is tested by scenarios where a model is deployed without registry entry; the correct answer is that deployment should be halted until the model is registered. The exam also distinguishes between model documentation (purpose, training data, evaluation, limits) and the registry (which models may be deployed).

Deployment pipeline security protects the path from trained model to production. Validation checks the model against defined tests before packaging. Packaging produces a versioned artifact. Serving runs the model behind an API or in an application. Credential management ensures pipelines and serving endpoints use scoped, rotated credentials rather than shared secrets. Each stage is a potential point of compromise, including the model registry itself.

Input and output sanitization filters what goes into and comes out of the model. Updates and rollback procedures ensure that a model can be replaced quickly with a known-good version. Rollback is only safe if the previous version is preserved and verified, which connects to the evidence-preservation point in Domain 5.

Security lifecycle monitoring tracks model drift, bias metrics, and anomalies in inputs and outputs over time. Monitoring is continuous because a model that passed approval can degrade or be attacked after deployment.

Privacy-preserving audit trails record data events for accountability while limiting the personal data stored in the logs themselves. A log that records every prompt containing personal data becomes a privacy risk; logs should minimize, mask, or tokenize sensitive content while preserving enough detail for investigation.

Know that the model registry is the control point for what may be deployed, and that rollback requires a verified prior version. Expect questions on privacy-preserving logging.

**Deep analysis.** Model confidentiality protects weights, architecture, and proprietary algorithms. Weights are valuable intellectual property and can be stolen through direct access to storage or through model extraction. Protection combines access control, encryption at rest, and confidential computing for serving. Source: PDF Chapter 18 - Model confidentiality; see also MITRE ATLAS T1558 (model theft) and OWASP LLM Top 10 2026 LLM07 (Cross-Site Scripting in LLM Context).

Model confidentiality is a distinct domain from model integrity — the exam tests whether you can differentiate between threats to confidentiality (theft of weights/architecture) and threats to integrity (poisoning, evasion). Model extraction attacks query a model many times to reconstruct its weights or architecture, and the exam expects you to know the detection and mitigation approaches. Confidential computing for serving (TEEs, hardware-based isolation) is a deep-dive topic that may appear in scenario questions about protecting models in production.

Model extraction attacks query a deployed model repeatedly to train a surrogate that copies its function. Defenses include rate limiting, query monitoring for systematic probing, output perturbation, restricting output detail such as returning labels rather than full probability vectors, and watermarking. Model watermarking embeds a detectable signal in a model or its outputs so that ownership or derivation can be established later. Fingerprinting identifies a specific model through characteristic behavior on probe inputs. Both help prove theft, but neither prevents it; they are deterrents and evidentiary tools.

Model integrity ensures the model in production is the one that was approved. Model signing attaches a cryptographic signature from a trusted key to the artifact, so the deployment system can verify it before loading. Hashing records a fingerprint of the artifact that can be checked against the registry. Version control keeps the history of changes so that an unauthorized modification is visible. Signing and hashing together, with verification enforced at load time, are the strongest combination.

Model availability controls protect against overload and degradation. Rate limiting caps requests per user or key. Quota enforcement caps total usage over a period, which also controls cost. Graceful degradation means the service reduces functionality under load, such as switching to a smaller model or disabling expensive tools, rather than failing entirely.

Distinguish extraction (stealing the function) from theft of weights (stealing the file). Know that watermarking deters and proves but does not prevent. Know that signing and hashing protect integrity, and rate limiting protects availability.

**Deep analysis.** Supply chain risk assessment covers third-party, open, and public datasets. Public datasets may be poisoned, mislabeled, licensed in ways that prohibit commercial use, or hosted by parties who can change them after you validated them. Each dataset needs a risk review covering source, license, integrity, and fitness for purpose. Source: PDF Chapter 19 - Supply chain risk; see also MITRE ATLAS T1213 (adversarial AI supply chain) and NIST SP 800-161 (supply chain risk management for AI).

The supply chain risk assessment framework is tested by scenario questions that describe a dataset's provenance and ask what risk exists. Public datasets may be poisoned (data integrity), mislabeled (incorrect training data), or have license restrictions that prohibit commercial use — each requires a different response. The risk review must cover source (who provides the dataset), license (can you use it commercially?), integrity (is the data as claimed?), and fitness for purpose (will it support the intended AI application?). NIST SP 800-161 provides the formal supply chain risk management process for AI systems.

Provenance and authenticity verification for third-party vendors confirms that the vendor is who it says and that the artifact came from it unmodified. This uses signatures, hashes, and trusted distribution channels. Downloading a model from an unverified mirror is a common compromise path.

Foundation and pre-trained models carry risks that are hard to see. They may contain backdoors inserted during their own training, licensing restrictions that conflict with your use, undocumented training data, and dependencies on other models or services. Because you did not train them, verification is harder, and you rely on the provider's documentation and your own testing. Serialization formats for models can also execute code when loaded. Loading untrusted model files is equivalent to running untrusted code, so models should be loaded in isolated environments and from formats designed to avoid code execution.

Expect a scenario in which an engineer downloads a pre-trained model from a public hub. The strongest answer verifies provenance and integrity, checks the license, tests for backdoors, and loads it in an isolated environment. Know that an AIBOM supports rapid impact assessment when a component is found vulnerable or tainted.

## Practice questions (ISC2 style)

Choose the BEST answer. Difficulty tags are for pacing practice.

**Q1 (Easy)** Under the GDPR, which statement about pseudonymized data is CORRECT?

A. It is still personal data because re-identification remains possible with additional information
B. It is anonymous and falls outside the regulation
C. It is exempt if encrypted at rest
D. It is exempt if the dataset is used only for training

**Q2 (Easy)** Which technique provides a formal, mathematically bounded limit on how much any single record can influence an output?

A. Tokenization
B. Differential privacy
C. Masking
D. Hashing

**Q3 (Medium)** A backdoored classifier performs normally on clean test data. Which detection approach is MOST likely to reveal the backdoor?

A. Additional clean-accuracy testing
B. Lowering the learning rate
C. Adding a web application firewall
D. Trigger-based testing combined with training data provenance review

**Q4 (Medium)** Model weights are loaded into GPU memory on an inference server. Which encryption state applies to that data?

A. Encryption at rest
B. Encryption in transit
C. Encryption in use
D. No encryption state applies

**Q5 (Medium)** What is the MAIN benefit of Bring Your Own Key (BYOK) for a customer of a hosted AI service?

A. The customer controls the key, so revoking it cuts the provider's access to the customer's encrypted data
B. It lowers the service price
C. It prevents model extraction
D. It replaces identity and access management

**Q6 (Hard)** A user's data is deleted following an erasure request, but the model still reproduces a distinctive phrase from that user's record. What is the BEST explanation?

A. The model is hallucinating
B. The record influenced model weights, so deletion from storage does not remove its influence; unlearning or retraining is required, and limits must be documented
C. The erasure request was processed incorrectly, and the storage deletion should be reversed
D. Hashing the phrase would prevent reproduction

**Q7 (Hard)** An engineer wants to use a pre-trained model from a public hub. Which sequence is the BEST practice?

A. Load the model and test it
B. Trust the hub's verified badge and fine-tune immediately
C. Verify hash or signature and license, screen for backdoors, then load in an isolated environment
D. Fine-tune first so that any hidden behavior is overwritten

**Q8 (Medium)** Overwriting is considered unreliable for sanitizing modern SSD storage. Why?

A. Overwriting is slower than deletion
B. SSDs do not store data
C. Overwriting is illegal in the EU
D. Wear-leveling and flash translation layers can leave data in locations overwrites do not reach

**Q9 (Medium)** A hospital wants to train a model on patient records. Under the GDPR, which role determines the purposes and means of processing that data?

A. The data controller
B. The information steward
C. The model owner
D. The security architect

**Q10 (Medium)** A German hospital stores EU patient embeddings in a US-hosted vector database while the model itself runs in the EU. Which issue does this MOST directly raise?

A. Model drift
B. Label poisoning
C. Cross-border data transfer and residency
D. Prompt injection

**Q11 (Medium)** Customer support transcripts collected for quality assurance are proposed as training data for a sales recommendation model, with no new notice or legal basis. Which Privacy by Design principle is MOST directly implicated?

A. Data minimization
B. Availability
C. Non-repudiation
D. Purpose limitation

**Q12 (Medium)** A model's accuracy regresses, but the team cannot identify which data changed between runs. Which control was MOST likely missing?

A. Differential privacy
B. Immutable dataset versioning linked to each training run
C. Model watermarking
D. Rate limiting

**Q13 (Medium)** Which control should prevent an unapproved model from reaching production?

A. A model registry that the deployment pipeline checks at release
B. A model card stored in the code repository
C. Input content filtering
D. A canary deployment

**Q14 (Hard)** An attacker queries a deployed model thousands of times and trains a surrogate that mimics it, without accessing the weights. Which threat is this, and which control BEST reduces it?

A. Weight theft; encrypt the weights at rest
B. Data poisoning; validate the training data
C. Model extraction; rate limiting and restricting output detail
D. Model inversion; add differential privacy

**Q15 (Medium)** At load time, the serving system must verify that a model artifact is the approved one. Which combination is STRONGEST?

A. A model card and a changelog
B. A watermark plus a fingerprint
C. Access logs and usage quotas
D. A cryptographic signature plus a hash verified against the registry

## Answers and rationale

**Q1 (Easy) answer: A.** Pseudonymization reduces risk but keeps data within scope because the key or mapping can re-identify individuals. Encryption at rest and training purpose do not remove personal-data status.

**Q2 (Easy) answer: B.** Differential privacy bounds influence through calibrated noise governed by a privacy parameter. The others are useful controls but do not provide that guarantee.

**Q3 (Medium) answer: D.** Backdoors are designed to pass clean-input testing, so detection requires probing for triggers and examining where training data came from.

**Q4 (Medium) answer: C.** Data being actively processed is in use. Confidential computing and trusted execution environments target this state.

**Q5 (Medium) answer: A.** BYOK shifts key control to the customer, which changes the trust relationship. It does not address price, extraction, or identity.

**Q6 (Hard) answer: B.** Deleting source data does not automatically remove memorized influence. Organizations must choose unlearning or retraining and document what they can and cannot prove.

**Q7 (Hard) answer: C.** Provenance, licensing, and backdoor testing come before loading, and loading untrusted model files should occur in isolation because some formats execute code.

**Q8 (Medium) answer: D.** Flash media remaps writes, so overwrites may not touch every physical location. Cryptographic erasure removes access by destroying the key.

**Q9 (Medium) answer: A.** The controller determines the purposes and means of processing personal data under the GDPR. The steward maintains quality and metadata, and the model owner is accountable for the model, not for the legal basis of processing.

**Q10 (Medium) answer: C.** Moving EU personal data to a US vector store is a restricted transfer even if inference happens in the EU. Drift, poisoning, and prompt injection are unrelated to the storage location.

**Q11 (Medium) answer: D.** Purpose limitation forbids using data for an unrelated purpose without a new basis and notice. Data minimization concerns how much is collected, not whether a new purpose is permitted.

**Q12 (Medium) answer: B.** Immutable dataset versions linked to training runs make changes traceable and reproducible. Privacy, watermarking, and rate limiting do not provide that record.

**Q13 (Medium) answer: A.** The registry is the authoritative list of approved models, and the pipeline enforces it at release. A model card documents a model but does not gate deployment, and a canary runs after deployment.

**Q14 (Hard) answer: C.** Repeated queries that clone a model's function are extraction, and rate limiting plus reduced output detail raise the cost. Weight theft requires access to the artifact, poisoning alters training data, and inversion reconstructs training records.

**Q15 (Medium) answer: D.** Signing proves origin and hashing detects modification, so verifying both before load protects integrity. Model cards, watermarks, and usage logs support governance but do not verify the artifact.