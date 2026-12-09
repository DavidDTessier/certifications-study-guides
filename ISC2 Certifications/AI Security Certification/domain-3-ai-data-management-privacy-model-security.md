# Domain 3: AI Data Management, Privacy, and Model Security (19%)

Part of the [ISC2 AI Security Pilot Exam study guide](00-overview.md). Exam weight: 19%.

## Exam requirements

The following are the objectives this domain is tested on, as listed in the Pilot Exam Outline.

### 3.1 Establish AI Data Governance, Lineage, and Accountability

- Data ownership roles (e.g., information owner, steward, controller)
- Data sovereignty and cross-border residency requirements
- Data classification, tagging, and sensitive data impact assessments
- Data provenance, lineage, and sourcing (e.g., real vs. synthetic)
- Chain-of-custody controls
- AI data lifecycle (e.g., collection, validation, transformation, retention, archiving, deletion)

### 3.2 Implement Data Privacy and Compliance Controls

- Privacy by Design principles (e.g., consent, purpose limitation, lawful usage, data minimization)
- Data protection techniques (e.g., tokenization, anonymization, differential privacy, masking, noise injection)
- Global privacy regulations (e.g., GDPR, HIPAA, PCI DSS)
- AI-specific privacy challenges (e.g., unintentional bias, right to erasure)

### 3.3 Secure AI Training Data and Datasets

- Training data integrity
- Mitigation of data poisoning, backdoors, and extraction threats
- Protection against unauthorized label modification and malicious datasets
- Dataset tampering and versioning
- Recursive training data security and synthetic data trustworthiness

### 3.4 Apply Cryptographic and Data Protection Solutions

- Data Security Posture Management (DSPM)
- Data Loss Prevention (DLP) and semantic filtering on AI inputs/outputs
- Encryption for data states (in use, in transit, at rest)
- Key management lifecycle (KMS, BYOK, secret management, key rotation)
- Purpose-based and restricted data access controls (e.g., Agentic AI data catalogs)
- Media sanitization on high-density AI storage (e.g., cryptographic erasure, micro-shredding)

### 3.5 Manage AI Model Lifecycle and Security Governance

- Model governance (ownership, risk classification, approval workflows)
- Model documentation and approved model registries (e.g., model cards)
- Model deployment pipeline security (validation, packaging, serving, credential management)
- Input/output sanitization, updates, and rollback procedures
- Security lifecycle monitoring (model drift, bias tracking, anomaly detection)
- Privacy-preserving audit trails for AI data events

### 3.6 Ensure Model Confidentiality, Integrity, and Availability

- Model confidentiality (secure model weights, algorithms, IP)
- Model extraction prevention
- Model watermarking and fingerprinting
- Model integrity (model signing, hashing, version control)
- Model availability controls (rate limiting, quota enforcement, graceful degradation)

### 3.7 Assess AI Data and Model Supply Chain Risks

- Supply chain risk assessments for third-party, open, and public datasets
- Provenance and authenticity verification for third-party vendors
- Risks associated with foundation and pre-trained models

## Study notes

### 3.1 Establishing AI Data Governance, Lineage, and Accountability


**What to know.** Data ownership roles separate responsibilities that are often blurred. The information owner is accountable for a dataset's business value and classification. The steward maintains quality and metadata. The controller, a regulatory term under the GDPR, determines the purposes and means of processing personal data. The exam may test whether a scenario requires a controller decision or only a steward action.

**Clarifications and examples.**

- **Data ownership roles (information owner, steward, controller).** The owner is accountable for business value and classification; the steward maintains quality and metadata; the controller determines purposes and means of personal data processing under the GDPR. *Example:* in a patient dataset, the hospital is the controller, the clinical informatics lead is the steward, and the research director is the owner who approves uses.
- **Data sovereignty and cross-border residency requirements.** Data may need to stay in a jurisdiction, and each transfer may need a legal mechanism. *Example:* EU customer embeddings stored in a US-hosted vector database may be a restricted transfer even though the model runs in the EU.
- **Data classification, tagging, and sensitive data impact assessments.** Labels attach sensitivity so controls follow the data; impact assessments evaluate harm if exposed. *Example:* a dataset tagged "confidential" that is merged with a public one may become identifying, so the combined set needs reassessment.
- **Data provenance, lineage, and sourcing (real vs. synthetic).** Provenance is origin; lineage is transformation history; sourcing distinguishes real from synthetic. Synthetic data can still leak real records through memorization. *Example:* a team generates synthetic patient records with a model trained on real ones; a membership test reveals that some synthetic records are near-copies of real patients.
- **Chain-of-custody controls.** Records of who handled data and when, using tamper-evident logs or signed manifests. *Example:* a signed manifest shows the dataset hash at export, transfer, and ingestion, so a later mismatch identifies where it changed.
- **AI data lifecycle (collection, validation, transformation, retention, archiving, deletion).** Each stage needs a control, and deletion must reach every copy. *Example:* a validation step rejects records with malformed labels before training, while a deletion procedure also purges the derived training shard.

Data sovereignty and residency requirements dictate where data may be stored and processed. A model trained on data from one jurisdiction may be hosted in another, and each movement is a transfer that may require legal mechanisms. Cross-border residency is often violated by convenience choices such as using a foreign managed vector database.

Classification and tagging attach sensitivity labels to data so that controls can follow it. Sensitive data impact assessments evaluate what happens if a dataset is exposed or misused, and they must be repeated when data is combined, since combined datasets can be more identifying than their parts.

Provenance answers where data came from. Lineage traces how it was transformed on the way to a model. Sourcing distinguishes real data from synthetic data, and synthetic data is not automatically safe: it can memorize and leak the real records it was generated from, and it can carry the biases of its generator. Recording the source and method for every dataset is what makes later incident response possible.

Chain-of-custody controls record who handled data and when, using tamper-evident logs or signed manifests. They matter in legal contexts and in forensic reconstruction.

The AI data lifecycle runs through collection, validation, transformation, retention, archiving, and deletion. Each stage needs a control. Validation catches corrupt or malicious records before they reach training. Deletion must reach every copy, including derived datasets, caches, and backups.

**Exam angles.** Distinguish owner from steward from controller. Know that synthetic data inherits risks from its source data. Know that combined datasets require reassessment.

**Sources.** Building an Anonymization Pipeline (Arbuckle, El Emam) covers data lifecycle and transformation in a privacy engineering context. Software Supply Chain Security (Crossley) covers provenance and integrity concepts applicable to datasets.

### 3.2 Implementing Data Privacy and Compliance Controls


**What to know.** Privacy by design builds privacy into systems from the start rather than adding it later. Its principles include consent, purpose limitation, lawful use, and data minimization. Purpose limitation means data collected for one reason should not be used for another without a new basis. Data minimization means collecting and retaining only what the purpose requires. These are the principles most often violated when AI teams reuse data for training.

**Clarifications and examples.**

- **Privacy by Design principles (consent, purpose limitation, lawful usage, data minimization).** Build privacy in from the start. Purpose limitation forbids reuse for an unrelated purpose without a new basis. *Example:* customer support transcripts collected for service quality cannot be used to train a sales model without a new legal basis and notice.
- **Data protection techniques (tokenization, anonymization, differential privacy, masking, noise injection).** Each technique guarantees something different. Tokenization is vault-reversible; anonymization must resist re-identification; differential privacy bounds per-record influence; masking hides parts of values; noise injection adds randomness without a formal guarantee. *Example:* a payroll export uses tokenization for account numbers so analysts can join records, and differential privacy for published salary statistics.
- **Global privacy regulations (GDPR, HIPAA, PCI DSS).** GDPR governs personal data in the EU; HIPAA governs protected health information in the US; PCI DSS governs card data. *Example:* a model that processes card numbers must satisfy PCI DSS storage rules regardless of its AI purpose.
- **AI-specific privacy challenges (unintentional bias, right to erasure).** Privacy-preserving methods can disproportionately hurt minority-group accuracy, and erasure is hard when personal data has influenced model weights. *Example:* a differentially private model loses accuracy most for a small subgroup; the team must measure and document that effect.

Protection techniques differ in what they guarantee, and the exam will test this. Tokenization replaces a sensitive value with a non-sensitive token, and the mapping is held in a secure vault; it is reversible by whoever can access the vault, and the token preserves format or referential consistency depending on design. Masking hides parts of a value, such as showing only the last four digits; it is often reversible in part and is mainly for display or testing. Anonymization aims to make re-identification impossible in practice, a high bar that is hard to meet for rich data. Pseudonymization, a term from the GDPR, replaces identifiers but keeps re-identification possible through a key; pseudonymized data is still personal data under the GDPR. Differential privacy adds calibrated random noise to query results or training so that the presence or absence of any single individual has a bounded effect on the output, controlled by a privacy parameter often written as epsilon. Noise injection is a broader term for adding randomness to data or outputs and does not by itself give a formal guarantee.

Regulatory frameworks shape which controls are required. The GDPR governs personal data in the EU, with rights such as access, rectification, and erasure. HIPAA governs protected health information in the United States. PCI DSS governs payment card data and requires specific controls for storing and processing card numbers. An AI system touching any of these data types inherits their obligations.

AI-specific privacy challenges include unintentional bias, where privacy-preserving techniques can disproportionately degrade accuracy for minority groups; and the right to erasure, where a person's data may have influenced a model's weights in ways that cannot be simply removed. Machine unlearning research addresses this, with exact methods that retrain without the data and approximate methods that adjust weights. Neither is perfect, so organizations should document what they can and cannot delete and why.

**Exam angles.** The most tested distinction is among tokenization, anonymization, pseudonymization, and differential privacy. Know that pseudonymized data is still personal data, and that differential privacy gives a mathematical bound while masking does not.

**Sources.** Building an Anonymization Pipeline (Arbuckle, El Emam) is the primary source for these techniques. Privacy and Security for Large Language Models (Lin) covers privacy-specific challenges in LLMs.

### 3.3 Securing AI Training Data and Datasets


**What to know.** Training data integrity means the data is what it claims to be and has not been altered. Integrity controls include hashing datasets, signing manifests, restricting write access to training stores, and verifying checksums before each training run.

**Clarifications and examples.**

- **Training data integrity.** Integrity means the data is what it claims to be and unchanged since approval. Controls include hashing, signed manifests, and restricted write access. *Example:* a training job refuses to start if the dataset hash differs from the approved manifest.
- **Mitigation of data poisoning, backdoors, and extraction threats.** Poisoning alters training data; backdoors embed a trigger; extraction recovers training records or membership. *Example:* an attacker submits images with a small pixel pattern labeled as "stop sign" in a public dataset; the trained model stops at any image with the pattern.
- **Protection against unauthorized label modification and malicious datasets.** Label tampering changes targets rather than inputs. Controls include multi-annotator agreement and audit logs on labeling tools. *Example:* a labeling vendor's account flips 2% of fraud labels to "legitimate"; agreement checks against a second annotator flag the pattern.
- **Dataset tampering and versioning.** Immutable dataset versions make runs reproducible and changes traceable. *Example:* a regression appears; comparing run records to dataset versions shows that version 14 added 3,000 unreviewed rows.
- **Recursive training data security and synthetic data trustworthiness.** Training on model outputs can amplify errors and cause collapse; synthetic data must be checked for fidelity and memorization. *Example:* a team's new model is trained partly on the previous model's generated FAQ answers; a factual error propagates and grows across generations.

Data poisoning inserts malicious records into training data to change model behavior. Targeted poisoning aims at specific inputs; indiscriminate poisoning aims to degrade overall performance. Backdoor attacks are a form of poisoning in which the model learns a trigger, such as a particular token or image patch, that produces attacker-chosen output. A backdoored model behaves normally on clean inputs, which makes it hard to detect by ordinary testing. Data extraction threats include membership inference, which determines whether a specific record was in training, and training data extraction, which recovers memorized records from the model.

Unauthorized label modification is a poisoning variant that changes labels rather than inputs. Controls include label review, multiple annotators with agreement checks, audit logs on labeling tools, and anomaly detection on label distributions. Malicious datasets may come from public sources or from third parties; they should be screened and their provenance verified before use.

Dataset tampering is detected through versioning. Each training run should reference an immutable dataset version so that a result can be reproduced and an unexpected change can be traced. Versioning also supports rollback when poisoning is discovered.

Recursive training data security addresses models trained on outputs of other models, which can create feedback loops that amplify errors or biases and contribute to model collapse. Synthetic data trustworthiness means verifying that generated data is faithful to the intended distribution and free of memorized real records. Organizations should treat synthetic data as a new source requiring its own provenance record.

**Exam angles.** Distinguish poisoning (changing training data) from evasion (changing inputs at inference) and from extraction (stealing information from a deployed model). Know that backdoors pass clean-input testing and need trigger-based testing to detect.

**Sources.** Combating Cyberattacks Targeting the AI Ecosystem (Sood) covers poisoning, backdoors, and extraction. Adversarial AI Attacks, Mitigations, and Defense Strategies (Sotiropoulos) covers these attacks in depth with defenses.

### 3.4 Applying Cryptographic and Data Protection Solutions


**What to know.** Data Security Posture Management (DSPM) discovers where sensitive data lives across cloud and on-premises stores, classifies it, and reports on exposure. In AI contexts it extends to training corpora, vector stores, and prompt logs, which are often overlooked. You cannot protect data you have not found.

**Clarifications and examples.**

- **Data Security Posture Management (DSPM).** DSPM discovers, classifies, and monitors where sensitive data lives, including AI-specific stores such as vector indexes and prompt logs. *Example:* DSPM finds a vector store containing customer emails that no inventory listed.
- **Data Loss Prevention (DLP) and semantic filtering on AI inputs and outputs.** DLP blocks sensitive data crossing boundaries; semantic filtering detects meaning, not just patterns. *Example:* a prompt says "our unreleased merger with Acme" with no keyword match; a semantic classifier flags it as confidential.
- **Encryption for data states (in use, in transit, at rest).** At rest protects stored weights and data; in transit protects API traffic and agent messages; in use protects data during processing, addressed by confidential computing. *Example:* model weights are encrypted on disk, the API uses TLS, and the inference server runs in a TEE so prompts are protected while processed.
- **Key management lifecycle (KMS, BYOK, secret management, key rotation).** A KMS centralizes keys; BYOK gives the customer control of the key; secret management protects API keys; rotation limits exposure. *Example:* a hardcoded API key in a notebook is found in a leaked repository; the response includes rotation and moving the key to a secrets manager.
- **Purpose-based and restricted data access controls (agentic AI data catalogs).** Access is granted for a stated purpose, not only by identity. *Example:* an agent may read a customer's order history to resolve a refund but not to build a marketing profile, even though it has read access to the table.
- **Media sanitization on high-density AI storage (cryptographic erasure, micro-shredding).** Flash media's wear-leveling can leave data in unreachable blocks, so overwriting is unreliable; cryptographic erasure destroys the key. *Example:* decommissioning a GPU server with SSDs, the operator destroys the encryption keys and documents the erasure.

Data Loss Prevention (DLP) monitors and blocks sensitive data leaving controlled boundaries. Semantic filtering goes beyond pattern matching for card numbers or identifiers; it uses meaning to detect sensitive content, such as a description of a confidential project, which keyword rules would miss. Applied to AI, DLP must inspect both inputs (prompts and uploaded documents) and outputs (responses that may reveal training data or other users' data).

Encryption protects data in three states. Encryption at rest protects stored data, including model weights, datasets, and vector indexes. Encryption in transit protects data moving between components, which for AI includes API calls to model endpoints and traffic between agents. Encryption in use protects data while it is being processed, which is the hardest state and is addressed by confidential computing and trusted execution environments. Homomorphic encryption allows computation on encrypted data but is currently costly for large models.

Key management lifecycle covers generation, storage, distribution, use, rotation, and destruction of cryptographic keys. A Key Management Service centralizes this and enforces access policy. Bring Your Own Keys (BYOK) lets a customer supply and control the key used by a provider's service, so that revoking the key cuts off the provider's access to the customer's data. Secrets management handles API keys, tokens, and credentials used by AI pipelines, which are frequently hard-coded in notebooks or configuration files. Key rotation limits the damage from a compromised key.

Purpose-based and restricted data access controls limit what data a user or agent may use for a given purpose, not only whether they may access a system. Agentic AI data catalogs apply this to agents, which need access tied to a task rather than broad standing permissions.

Media sanitization on high-density AI storage addresses the difficulty of erasing data from modern storage such as SSDs with wear-leveling and flash translation layers. Cryptographic erasure destroys the encryption key so that encrypted data becomes unreadable. Micro-shredding physically destroys media into small fragments. Overwriting is unreliable on flash media, which is why cryptographic erasure is preferred for cloud and high-density storage.

**Exam angles.** Expect questions about which encryption state a control addresses, and why BYOK changes the trust relationship with a provider. Know that cryptographic erasure is preferred for high-density and cloud storage.

**Sources.** Security Architecture for Hybrid Cloud (Buckwell, Van daele, Horst) covers encryption and key management in hybrid environments. Software Supply Chain Security (Crossley) covers secret handling in pipelines.

### 3.5 Managing AI Model Lifecycle and Security Governance


**What to know.** Model governance defines who owns a model, how it is classified by risk, and what approvals it needs before release and before significant changes. Approval workflows should differ by tier: a low-risk internal model may need one reviewer, a high-risk model needs risk, security, and business sign-off.

**Clarifications and examples.**

- **Model governance (ownership, risk classification, approval workflows).** Each model has an owner, a risk tier, and tier-specific approvals. *Example:* a low-tier internal classifier needs one reviewer; a high-tier credit model needs risk, security, and business sign-off.
- **Model documentation and approved model registries (model cards).** Documentation records purpose, data, evaluation, and limits; the registry lists which models may be deployed. *Example:* a model not in the registry cannot be deployed because the pipeline checks the registry at release.
- **Model deployment pipeline security (validation, packaging, serving, credential management).** Each stage must be protected, including the registry. *Example:* a pipeline uses a long-lived credential that can push to production; a compromise lets an attacker deploy a model without touching the code repository.
- **Input and output sanitization, updates, and rollback procedures.** Sanitization filters what enters and leaves the model; rollback restores a verified prior version. *Example:* after a bad update, the team rolls back to the previous artifact, but only because its hash was preserved and verified.
- **Security lifecycle monitoring (model drift, bias tracking, anomaly detection).** Continuous monitoring catches degradation and attacks after approval. *Example:* a weekly bias report shows a widening gap in approval rates for one group, triggering reassessment.
- **Privacy-preserving audit trails for AI data events.** Logs should record events without storing unnecessary personal data. *Example:* the log stores "prompt contained a national ID, masked" rather than the ID itself.

Model documentation records purpose, training data, evaluation results, known limitations, intended and prohibited uses, and version history. A model card is a standard format for this. Approved model registries are the authoritative list of models permitted for use, with their documentation, approval status, and version. A model not in the registry should not be deployed.

Deployment pipeline security protects the path from trained model to production. Validation checks the model against defined tests before packaging. Packaging produces a versioned artifact. Serving runs the model behind an API or in an application. Credential management ensures pipelines and serving endpoints use scoped, rotated credentials rather than shared secrets. Each stage is a potential point of compromise, including the model registry itself.

Input and output sanitization filters what goes into and comes out of the model. Updates and rollback procedures ensure that a model can be replaced quickly with a known-good version. Rollback is only safe if the previous version is preserved and verified, which connects to the evidence-preservation point in Domain 5.

Security lifecycle monitoring tracks model drift, bias metrics, and anomalies in inputs and outputs over time. Monitoring is continuous because a model that passed approval can degrade or be attacked after deployment.

Privacy-preserving audit trails record data events for accountability while limiting the personal data stored in the logs themselves. A log that records every prompt containing personal data becomes a privacy risk; logs should minimize, mask, or tokenize sensitive content while preserving enough detail for investigation.

**Exam angles.** Know that the model registry is the control point for what may be deployed, and that rollback requires a verified prior version. Expect questions on privacy-preserving logging.

**Sources.** The Machine Learning Solutions Architect Handbook (Ping) covers MLOps and deployment pipelines in depth. The Developer's Playbook for Large Language Model Security (Wilson) covers secure deployment of LLM applications.

### 3.6 Ensuring Model Confidentiality, Integrity, and Availability


**What to know.** Model confidentiality protects weights, architecture, and proprietary algorithms. Weights are valuable intellectual property and can be stolen through direct access to storage or through model extraction. Protection combines access control, encryption at rest, and confidential computing for serving.

**Clarifications and examples.**

- **Model confidentiality (weights, algorithms, IP).** Weights are valuable and can be stolen through storage access or extraction. *Example:* an insider copies weights from a shared bucket; access control, encryption, and access logging limit this exposure.
- **Model extraction prevention.** Extraction trains a surrogate through repeated queries. Defenses include rate limiting, query monitoring, and restricting output detail. *Example:* returning only the top label instead of full probability vectors makes it harder to clone the decision boundary.
- **Model watermarking and fingerprinting.** Watermarks embed a detectable signal; fingerprints identify a model by its behavior on probe inputs. Both deter and support proof, but do not prevent theft. *Example:* a provider finds a competitor's model answers a set of unusual probe questions the same way its own does, which supports a fingerprint-based claim.
- **Model integrity (model signing, hashing, version control).** Signing proves origin; hashing detects modification; version control records changes. *Example:* the serving system verifies the model's signature at load time and refuses an unsigned artifact.
- **Model availability controls (rate limiting, quota enforcement, graceful degradation).** Rate limits cap requests per key; quotas cap usage over time; graceful degradation keeps core service during load. *Example:* under a traffic spike, the service switches non-critical features to a smaller model rather than failing entirely.

Model extraction attacks query a deployed model repeatedly to train a surrogate that imitates it, stealing functionality without access to the weights. Defenses include rate limiting, query monitoring for systematic probing, output perturbation, restricting output detail such as returning labels rather than full probability vectors, and watermarking.

Model watermarking embeds a detectable signal in a model or its outputs so that ownership or derivation can be established later. Fingerprinting identifies a specific model through characteristic behavior on a set of probe inputs. Both help prove theft, but neither prevents it; they are deterrents and evidentiary tools.

Model integrity ensures the model in production is the one that was approved. Model signing attaches a cryptographic signature from a trusted key to the artifact, so the deployment system can verify it before loading. Hashing records a fingerprint of the artifact that can be checked against the registry. Version control keeps the history of changes so that an unauthorized modification is visible. Signing and hashing together, with verification enforced at load time, are the strongest combination.

Model availability controls protect against overload and degradation. Rate limiting caps requests per user or key. Quota enforcement caps total usage over a period, which also controls cost. Graceful degradation means the service reduces functionality under load, such as switching to a smaller model or disabling expensive tools, rather than failing entirely.

**Exam angles.** Distinguish extraction (stealing the function) from theft of weights (stealing the file). Know that watermarking deters and proves but does not prevent. Know that signing and hashing protect integrity, and rate limiting protects availability.

**Sources.** Adversarial AI Attacks, Mitigations, and Defense Strategies (Sotiropoulos) covers extraction and defenses. Combating Cyberattacks Targeting the AI Ecosystem (Sood) covers model theft.

### 3.7 Assessing AI Data and Model Supply Chain Risks


**What to know.** Supply chain risk assessment covers third-party, open, and public datasets. Public datasets may be poisoned, mislabeled, licensed in ways that prohibit commercial use, or hosted by parties who can change them after you validated them. Each dataset needs a risk review covering source, license, integrity, and fitness for purpose.

**Clarifications and examples.**

- **Supply chain risk assessments for third-party, open, and public datasets.** Assess source, license, integrity, and fitness for purpose before use. *Example:* a public dataset's license forbids commercial use; the risk assessment blocks it before training begins.
- **Provenance and authenticity verification for third-party vendors.** Confirm the vendor and the artifact's origin using signatures and trusted channels. *Example:* a model downloaded from a mirror with a mismatched hash is quarantined until it is re-obtained from the publisher.
- **Risks associated with foundation and pre-trained models.** Undocumented training data, inherited backdoors, license conflicts, and unsafe serialization formats that can run code on load. *Example:* a pickle-based model file executes code when loaded; the team loads it only in an isolated sandbox after conversion to a non-executable format. *Verify* current format guidance.

Provenance and authenticity verification for third-party vendors confirms that the vendor is who it says and that the artifact came from it unmodified. This uses signatures, hashes, and trusted distribution channels. Downloading a model from an unverified mirror is a common compromise path.

Foundation and pre-trained models carry risks that are hard to see. They may contain backdoors inserted during their own training, licensing restrictions that conflict with your use, undocumented training data, and dependencies on other models or services. Because you did not train them, verification is harder, and you rely on the provider's documentation and your own testing. Serialization formats for models can also execute code when loaded. Loading untrusted model files is equivalent to running untrusted code, so models should be loaded in isolated environments and from formats designed to avoid code execution.

**Exam angles.** Expect a scenario in which an engineer downloads a pre-trained model from a public hub. The strongest answer verifies provenance and integrity, checks the license, tests for backdoors, and loads it in an isolated environment.

**Sources.** Software Supply Chain Security (Crossley) is the primary source for provenance and verification. AI Strategy and Security (Wendt) covers vendor and model risk at the organizational level.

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

- GDPR definitions of pseudonymisation and personal data, and erasure rights (Articles 4 and 17): from general knowledge, not re-fetched in this revision. Verify on EUR-Lex.
- OWASP Top 10 for LLM Applications 2026: LLM02 Sensitive Information Disclosure, LLM05 Data and Model Poisoning, and LLM09 Vector and Embedding Weaknesses.
- MITRE ATLAS (atlas.mitre.org) for poisoning, extraction, and inversion techniques in the adversarial ML taxonomy; use the current version.
- Confidential computing and trusted execution environments, BYOK, and cryptographic erasure: general security knowledge, not re-verified in this revision.

**Deep analysis.** Domain 3 is where candidates lose points by treating privacy terms as synonyms. The exam tests whether you know what each technique guarantees. Tokenization is reversible by whoever holds the vault. Pseudonymization is reversible with a key and remains personal data. Anonymization must resist re-identification in practice. Differential privacy offers a bounded, mathematical guarantee on a query or training process. Choose the technique by the guarantee the scenario needs.

Model-level data protection is the frontier that most study guides under-cover. A model can memorize training records, so deletion, extraction, and inversion are all model problems as well as storage problems. This is why unlearning, watermarking, and output restriction appear in the outline. Treat trained weights as a container for data, not as a neutral artifact.

Supply chain integrity in Domain 3 connects directly to Domain 6. Provenance and signatures are the control, and the exam often pairs them with a scenario in which the artifact seemed trustworthy because it came from a popular source. Popularity is not provenance.

**Deep analysis.** Privacy by Design builds privacy into systems from the start rather than adding it later. Its principles include consent, purpose limitation, lawful use, and data minimization. Purpose limitation means data collected for one reason should not be used for another without a new basis. Data minimization means collecting and retaining only what the purpose requires. These are the principles most often violated when AI teams reuse data for training.

Privacy technique selection is a requirements exercise. Tokenization replaces a sensitive value with a non-sensitive token, and the mapping is held in a secure vault; it is reversible by whoever can access the vault, and the token preserves format or referential consistency depending on design. Masking hides parts of a value, such as showing only the last four digits; it is often reversible in part and is mainly for display or testing. Anonymization aims to make re-identification impossible in practice, a high bar that is hard to meet for rich data. Pseudonymization, a term from the GDPR, replaces identifiers but keeps re-identification possible through a key; pseudonymized data is still personal data under the GDPR. Differential privacy adds calibrated random noise to query results or training so that the presence or absence of any single individual has a bounded effect on the output, controlled by a privacy parameter often written as epsilon. Noise injection is a broader term for adding randomness to data or outputs and does not by itself give a formal guarantee.

Regulatory frameworks shape which controls are required. The GDPR governs personal data in the EU, with rights such as access, rectification, and erasure. HIPAA governs protected health information in the US. PCI DSS governs payment card data and requires specific controls for storing and processing card numbers. An AI system touching any of these data types inherits their obligations.

AI-specific privacy challenges include unintentional bias, where privacy-preserving techniques can disproportionately hurt minority-group accuracy, and the right to erasure, where a person's data may have influenced model weights in ways that cannot be simply removed. Machine unlearning research addresses this, with exact methods that retrain without the data and approximate methods that adjust weights with weaker guarantees. Neither is perfect, so organizations should document what they can and cannot delete and why.

The most tested distinction is among tokenization, anonymization, pseudonymization, and differential privacy. Know that pseudonymized data is still personal data, and that differential privacy gives a mathematical bound while masking does not.

**Deep analysis.** Training data integrity means the data is what it claims to be and has not been altered. Integrity controls include hashing datasets, signing manifests, restricting write access to training stores, and verifying checksums before each training run. Training data integrity is foundational: if the training data is compromised, everything downstream is suspect.

Model extraction attacks query a deployed model repeatedly to train a surrogate that copies its function. Defenses include rate limiting, query monitoring, and restricting output detail. Model watermarking embeds a detectable signal; fingerprints identify a model by its characteristic behavior on probe inputs. Both help prove theft, but do not prevent it; they are deterrents and evidentiary tools. Model integrity ensures the model in production is the one that was approved. Model signing attaches a cryptographic signature from a trusted key to the artifact, so the deployment system can verify it before loading. Hashing records a fingerprint of the artifact that can be checked against the registry. Version control keeps the history of changes so that an unauthorized modification is visible. Signing and hashing together, with verification enforced at load time, are the strongest combination.

Model availability controls protect against overload and degradation. Rate limiting caps requests per user or key. Quota enforcement caps total usage over a period, which also controls cost. Graceful degradation means the service reduces functionality under load, such as switching to a smaller model or disabling expensive tools, rather than failing entirely.

Distinguish poisoning (changing training data) from evasion (changing inputs at inference) and from extraction (stealing information from a deployed model). Know that backdoors pass clean-input testing and need trigger-based testing to detect. Know that data poisoning inserts malicious records into training data; backdoors embed a trigger that activates malicious behavior at inference; and model extraction queries a model to train a surrogate that copies its function.

Recursive training data security addresses models trained on outputs of other models, which can create feedback loops that amplify errors or biases and contribute to model collapse. Synthetic data trustworthiness means verifying that generated data is faithful to the intended distribution and free of memorized real records. Organizations should treat synthetic data as a new source requiring its own provenance record.

**Deep analysis.** Data Security Posture Management (DSPM) discovers where sensitive data lives across cloud and on-premises stores, classifies it, and reports on exposure. In AI contexts it extends to training corpora, vector stores, and prompt logs, which are often overlooked. You cannot protect data you have not found.

Data Loss Prevention (DLP) monitors and blocks sensitive data leaving controlled boundaries. Semantic filtering goes beyond pattern matching for card numbers or identifiers; it uses meaning to detect sensitive content, such as a description of a confidential project, which keyword rules would miss. Applied to AI, DLP must inspect both inputs (prompts and uploaded documents) and outputs (responses that may reveal training data or other users' data).

Encryption protects data in three states. Encryption at rest protects stored data, including model weights, datasets, and vector indexes. Encryption in transit protects data moving between components, which for AI includes API calls to model endpoints and traffic between agents. Encryption in use protects data while it is being processed, which is the hardest state and is addressed by confidential computing and trusted execution environments. Homomorphic encryption allows computation on encrypted data but is currently costly for large models.

Key management lifecycle covers generation, storage, distribution, use, rotation, and destruction of cryptographic keys. A Key Management Service centralizes this and enforces access policy. Bring Your Own Keys (BYOK) lets a customer supply and control the key used by a provider's service, so that revoking the key cuts off the provider's access to the customer's data. Secrets management handles API keys, tokens, and credentials used by AI pipelines, which are frequently hard-coded in notebooks or configuration files. Key rotation limits the damage from a compromised key.

Purpose-based and restricted data access controls limit what data a user or agent may use for a given purpose, not only by identity. Agentic AI data catalogs apply this to agents, which need access tied to a task rather than broad standing permissions.

Media sanitization on high-density AI storage addresses the difficulty of erasing data from modern storage such as SSDs with wear-leveling and flash translation layers. Cryptographic erasure destroys the encryption key so that encrypted data becomes unreadable. Micro-shredding physically destroys media into small fragments. Overwriting is unreliable on flash media, which is why cryptographic erasure is preferred for cloud and high-density storage.

Expect questions about which encryption state a control addresses, and why BYOK changes the trust relationship with a provider. Know that cryptographic erasure is preferred for high-density and cloud storage.

**Deep analysis.** Model governance defines who owns a model, how it is classified by risk, and what approvals it needs before release and before significant changes. Approval workflows should differ by tier: a low-risk internal model may need one reviewer, a high-risk model needs risk, security, and business sign-off. Model documentation records purpose, training data, evaluation, and limits; the registry lists which models may be deployed. A model not in the registry should not be deployed.

Deployment pipeline security protects the path from trained model to production. Validation checks the model against defined tests before packaging. Packaging produces a versioned artifact. Serving runs the model behind an API or in an application. Credential management ensures pipelines and serving endpoints use scoped, rotated credentials rather than shared secrets. Each stage is a potential point of compromise, including the model registry itself.

Input and output sanitization filters what goes into and comes out of the model. Updates and rollback procedures ensure that a model can be replaced quickly with a known-good version. Rollback is only safe if the previous version is preserved and verified, which connects to the evidence-preservation point in Domain 5.

Security lifecycle monitoring tracks model drift, bias metrics, and anomalies in inputs and outputs over time. Monitoring is continuous because a model that passed approval can degrade or be attacked after deployment.

Privacy-preserving audit trails record data events for accountability while limiting the personal data stored in the logs themselves. A log that records every prompt containing personal data becomes a privacy risk; logs should minimize, mask, or tokenize sensitive content while preserving enough detail for investigation.

Know that the model registry is the control point for what may be deployed, and that rollback requires a verified prior version. Expect questions on privacy-preserving logging.

**Deep analysis.** Model confidentiality protects weights, architecture, and proprietary algorithms. Weights are valuable intellectual property and can be stolen through direct access to storage or through model extraction. Protection combines access control, encryption at rest, and confidential computing for serving.

Model extraction attacks query a deployed model repeatedly to train a surrogate that copies its function. Defenses include rate limiting, query monitoring for systematic probing, output perturbation, restricting output detail such as returning labels rather than full probability vectors, and watermarking. Model watermarking embeds a detectable signal in a model or its outputs so that ownership or derivation can be established later. Fingerprinting identifies a specific model through characteristic behavior on probe inputs. Both help prove theft, but neither prevents it; they are deterrents and evidentiary tools.

Model integrity ensures the model in production is the one that was approved. Model signing attaches a cryptographic signature from a trusted key to the artifact, so the deployment system can verify it before loading. Hashing records a fingerprint of the artifact that can be checked against the registry. Version control keeps the history of changes so that an unauthorized modification is visible. Signing and hashing together, with verification enforced at load time, are the strongest combination.

Model availability controls protect against overload and degradation. Rate limiting caps requests per user or key. Quota enforcement caps total usage over a period, which also controls cost. Graceful degradation means the service reduces functionality under load, such as switching to a smaller model or disabling expensive tools, rather than failing entirely.

Distinguish extraction (stealing the function) from theft of weights (stealing the file). Know that watermarking deters and proves but does not prevent. Know that signing and hashing protect integrity, and rate limiting protects availability.

**Deep analysis.** Supply chain risk assessment covers third-party, open, and public datasets. Public datasets may be poisoned, mislabeled, licensed in ways that prohibit commercial use, or hosted by parties who can change them after you validated them. Each dataset needs a risk review covering source, license, integrity, and fitness for purpose.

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