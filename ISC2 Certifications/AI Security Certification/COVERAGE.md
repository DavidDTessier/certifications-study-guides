# Outline Coverage Matrix

Every objective and topic in the ISC2 AI Security Pilot Exam Outline mapped to the section of this guide that teaches it. Use this file to audit completeness and to see what changed when the outline is revised.

> **Status:** complete against the official outline effective 26 October 2026. Last verified 9 December 2026.

## Summary

| Domain | Weight | Objectives | Topics | Guide file |
|---|---:|---:|---:|---|
| 1 | 10% | 7 | 35 | [AI Concepts and Security Fundamentals](domain-1-ai-concepts-security-fundamentals.md) |
| 2 | 17% | 7 | 33 | [AI Governance, Ethics, Risk, and Compliance](domain-2-ai-governance-ethics-risk-compliance.md) |
| 3 | 19% | 7 | 35 | [AI Data Management, Privacy, and Model Security](domain-3-ai-data-management-privacy-model-security.md) |
| 4 | 18% | 7 | 32 | [Secure AI Architecture, Engineering, and IAM](domain-4-secure-ai-architecture-iam.md) |
| 5 | 19% | 7 | 35 | [Secure AI Operations and Incident Response](domain-5-secure-ai-operations-incident-response.md) |
| 6 | 17% | 6 | 27 | [AI Threats, Testing, and Lifecycle Management](domain-6-ai-threats-testing-lifecycle.md) |
| **Total** | **100%** | **41** | **197** | |

## How to read this matrix

- **Covered** means the topic is taught in the linked domain file with an explanation and at least one example, and the objective is listed in that file's exam requirements.
- Items marked *verify* inside the domain files are taught but carry a note that the underlying standard, vendor feature, or legal date should be checked against a primary source. Coverage and verification are separate questions.
- ISC2 does not number outline bullets. The topic IDs below (for example, `1.4.2`) are this guide's stable references, not official numbering.

## Domain 1: AI Concepts and Security Fundamentals (10%)

Guide file: [domain-1-ai-concepts-security-fundamentals.md](domain-1-ai-concepts-security-fundamentals.md)

### 1.1 Understand Core AI and Machine Learning (ML) Foundations

| Topic | Outline topic | Status |
|---|---|---|
| 1.1.1 | AI types, evolution, and the broader AI ecosystem | Covered |
| 1.1.2 | ML paradigms (e.g., supervised, unsupervised, reinforcement) | Covered |
| 1.1.3 | Deep learning and evolutionary computation | Covered |
| 1.1.4 | Neural networks (e.g., Convolutional Neural Networks (CNN), Recurrent Neural Networks (RNN), transformers) | Covered |
| 1.1.5 | AI hardware infrastructure (e.g., Graphics Processing Unit (GPU), Tensor Processing Unit (TPU), memory) | Covered |

### 1.2 Analyze Generative Artificial Intelligence (GenAI) and Modern Architectures

| Topic | Outline topic | Status |
|---|---|---|
| 1.2.1 | GenAI, language, and multi-modal models | Covered |
| 1.2.2 | Prompt engineering concepts | Covered |
| 1.2.3 | Retrieval-Augmented Generation (RAG) | Covered |
| 1.2.4 | Model fine-tuning techniques (e.g., Low-Rank Adaptation (LoRA), Parameter-Efficient Fine-Tuning (PEFT)) | Covered |
| 1.2.5 | Autonomous systems, agents, and Agentic AI (e.g., agent-to-agent, session persistence, memory) | Covered |
| 1.2.6 | Natural Language Processing (NLP) building blocks | Covered |
| 1.2.7 | Embeddings and context windows | Covered |
| 1.2.8 | Token management | Covered |
| 1.2.9 | Vector databases | Covered |

### 1.3 Evaluate AI Limitations and Performance

| Topic | Outline topic | Status |
|---|---|---|
| 1.3.1 | Model reliability limitations (e.g., hallucinations, non-determinism, uncertainty) | Covered |
| 1.3.2 | Lifecycle degradation (e.g., model, data, and behavioral drift) | Covered |
| 1.3.3 | Model collapse | Covered |
| 1.3.4 | Standard evaluation metrics and benchmarks | Covered |
| 1.3.5 | Operational modes (e.g., Human-in-the-Loop (HITL) vs. automated execution) | Covered |

### 1.4 Apply Data Management and Privacy in AI

| Topic | Outline topic | Status |
|---|---|---|
| 1.4.1 | Data types and collection parameters (e.g., structured vs. unstructured) | Covered |
| 1.4.2 | Data lifecycle stages (e.g., acquisition, extraction, cleaning, transformation, labeling) | Covered |
| 1.4.3 | Data quality standards (e.g., accuracy, completeness, relevance) | Covered |
| 1.4.4 | Data provenance | Covered |
| 1.4.5 | Privacy preservation techniques (e.g., tokenization, k-anonymity, masking, synthetic data) | Covered |

### 1.5 Identify AI Security Fundamentals and Threats

| Topic | Outline topic | Status |
|---|---|---|
| 1.5.1 | Zero Trust (ZT) principles in AI | Covered |
| 1.5.2 | Adversarial threats (e.g., prompt injection, jailbreaking, evasion, exfiltration) | Covered |
| 1.5.3 | Model inversion and data poisoning | Covered |
| 1.5.4 | Common AI threat frameworks (e.g., Open Worldwide Application Security Project (OWASP), National Institute of Standards and Technology (NIST), MITRE Adversarial Threat Landscape for Artificial-Intelligence Systems (ATLAS)) | Covered |

### 1.6 Implement AI Controls, Safeguards, and Principles

| Topic | Outline topic | Status |
|---|---|---|
| 1.6.1 | Large Language Model (LLM) guardrails (e.g., input/output validation, toxicity detection) | Covered |
| 1.6.2 | Responsible AI principles (e.g., transparency, explainability, fairness, bias awareness) | Covered |
| 1.6.3 | Model verification techniques | Covered |
| 1.6.4 | Isolation techniques for AI environments | Covered |

### 1.7 Analyze AI Solutions and Use Cases

| Topic | Outline topic | Status |
|---|---|---|
| 1.7.1 | AI deployments in business workflows and software development | Covered |
| 1.7.2 | Industry-specific use cases (e.g., healthcare, finance, law enforcement) | Covered |
| 1.7.3 | AI for security operations (e.g., threat analysis, vulnerability management, security automation) | Covered |

## Domain 2: AI Governance, Ethics, Risk, and Compliance (17%)

Guide file: [domain-2-ai-governance-ethics-risk-compliance.md](domain-2-ai-governance-ethics-risk-compliance.md)

### 2.1 Establish AI Governance, Frameworks, and Policies

| Topic | Outline topic | Status |
|---|---|---|
| 2.1.1 | Core AI regulations and standards (e.g., European Union (EU) AI Act, NIST AI Risk Management Framework (AI RMF), International Organization for Standardization/International Electrotechnical Commission (ISO/IEC) 42001, General Data Protection Regulation (GDPR)) | Covered |
| 2.1.2 | Differences between AI governance and traditional Information Technology (IT) governance | Covered |
| 2.1.3 | AI policies, standards, and procedures | Covered |
| 2.1.4 | Centralized AI use-case inventories | Covered |
| 2.1.5 | Organizational roles (e.g., Chief AI Officer, AI Champions, AI Ethics Officer) | Covered |

### 2.2 Apply Responsible AI Principles and Ethics

| Topic | Outline topic | Status |
|---|---|---|
| 2.2.1 | Core Responsible AI principles (e.g., fairness, reliability, safety, privacy, inclusiveness, transparency) | Covered |
| 2.2.2 | Algorithmic bias mitigation and fairness across protected groups | Covered |
| 2.2.3 | AI transparency and explainability | Covered |
| 2.2.4 | Systemic impacts, sustainability, and societal tradeoffs of AI deployments | Covered |

### 2.3 Implement AI Risk Management and Assessments

| Topic | Outline topic | Status |
|---|---|---|
| 2.3.1 | AI-specific risk quantification and mapping | Covered |
| 2.3.2 | Impact assessments (e.g., algorithmic risk, blast radius, autonomous actions) | Covered |
| 2.3.3 | Use-case risk tiers based on human impact and technical complexity | Covered |
| 2.3.4 | Risk treatments for AI components | Covered |
| 2.3.5 | Reassessment triggers (e.g., model updates, behavioral drift, vulnerability disclosures) | Covered |

### 2.4 Ensure Data Privacy, Protection, and Intellectual Property (IP) Rights

| Topic | Outline topic | Status |
|---|---|---|
| 2.4.1 | Regulated and sensitive data types (e.g., Personally Identifiable Information (PII), Protected Health Information (PHI), financial, export-controlled) | Covered |
| 2.4.2 | IP, copyright compliance, and fair use of training data | Covered |
| 2.4.3 | Risks of data derivation and regulatory contamination | Covered |
| 2.4.4 | Data retention and deletion management | Covered |
| 2.4.5 | Consent mechanisms for data collection and public data usage | Covered |

### 2.5 Manage Third-Party and AI Supply Chain Risks

| Topic | Outline topic | Status |
|---|---|---|
| 2.5.1 | Third-party AI due diligence and provider security controls | Covered |
| 2.5.2 | Procurement controls, security Service-Level Agreements (SLA), and incident notification rights | Covered |
| 2.5.3 | AI component dependency tracking (e.g., Software Bill of Materials (SBOM), AI Bill of Materials (AIBOM)) | Covered |
| 2.5.4 | Shared responsibility models | Covered |
| 2.5.5 | Data center security considerations (e.g., Trusted Execution Environments, confidential computing) | Covered |

### 2.6 Enforce Accountability, Human Oversight, and Auditing

| Topic | Outline topic | Status |
|---|---|---|
| 2.6.1 | Human-in-the-Loop (HITL) and Human-on-the-Loop (HOTL) oversight | Covered |
| 2.6.2 | Intervention, override, and sign-off authorities | Covered |
| 2.6.3 | Shadow AI detection and management | Covered |
| 2.6.4 | Governance artifacts (e.g., model documentation, decision logs, exception records) | Covered |
| 2.6.5 | AI interaction labeling (e.g., synthetic content, deepfake disclosure) | Covered |
| 2.6.6 | Internal and external audits for compliance, bias, drift, and business outcomes | Covered |

### 2.7 Develop AI Security Education and Awareness

| Topic | Outline topic | Status |
|---|---|---|
| 2.7.1 | Skills assessments and gap analyses for AI operator competence | Covered |
| 2.7.2 | Role-based AI security and ethics training programs | Covered |
| 2.7.3 | Metrics for training program effectiveness and risk-aware culture | Covered |

## Domain 3: AI Data Management, Privacy, and Model Security (19%)

Guide file: [domain-3-ai-data-management-privacy-model-security.md](domain-3-ai-data-management-privacy-model-security.md)

### 3.1 Establish AI Data Governance, Lineage, and Accountability

| Topic | Outline topic | Status |
|---|---|---|
| 3.1.1 | Data ownership roles (e.g., information owner, steward, controller) | Covered |
| 3.1.2 | Data sovereignty and cross-border residency requirements | Covered |
| 3.1.3 | Data classification, tagging, and sensitive data impact assessments | Covered |
| 3.1.4 | Data provenance, lineage, and sourcing (e.g., real vs. synthetic) | Covered |
| 3.1.5 | Chain-of-custody controls | Covered |
| 3.1.6 | AI data lifecycle (e.g., collection, validation, transformation, retention, archiving, deletion) | Covered |

### 3.2 Implement Data Privacy and Compliance Controls

| Topic | Outline topic | Status |
|---|---|---|
| 3.2.1 | Privacy by Design principles (e.g., consent, purpose limitation, lawful usage, data minimization) | Covered |
| 3.2.2 | Data protection techniques (e.g., tokenization, anonymization, differential privacy, masking, noise injection) | Covered |
| 3.2.3 | Global privacy regulations (e.g., General Data Protection Regulation (GDPR), Health Insurance Portability and Accountability Act (HIPAA), Payment Card Industry Data Security Standard (PCI DSS)) | Covered |
| 3.2.4 | AI-specific privacy challenges (e.g., unintentional bias, right to erasure) | Covered |

### 3.3 Secure AI Training Data and Datasets

| Topic | Outline topic | Status |
|---|---|---|
| 3.3.1 | Training data integrity | Covered |
| 3.3.2 | Mitigation of data poisoning, backdoors, and extraction threats | Covered |
| 3.3.3 | Protection against unauthorized label modification and malicious datasets | Covered |
| 3.3.4 | Dataset tampering and versioning | Covered |
| 3.3.5 | Recursive training data security and synthetic data trustworthiness | Covered |

### 3.4 Apply Cryptographic and Data Protection Solutions

| Topic | Outline topic | Status |
|---|---|---|
| 3.4.1 | Data Security Posture Management (DSPM) | Covered |
| 3.4.2 | Data Loss Prevention (DLP) and semantic filtering on AI inputs/outputs | Covered |
| 3.4.3 | Encryption for data states (e.g., in use, in transit, at rest) | Covered |
| 3.4.4 | Key management lifecycle (e.g., Key Management Service (KMS), Bring Your Own Keys (BYOK), secret management, key rotation) | Covered |
| 3.4.5 | Purpose-based and restricted data access controls (e.g., Agentic AI data catalogs) | Covered |
| 3.4.6 | Media sanitization on high-density AI storage (e.g., cryptographic erasure, micro-shredding) | Covered |

### 3.5 Manage AI Model Lifecycle and Security Governance

| Topic | Outline topic | Status |
|---|---|---|
| 3.5.1 | Model governance (e.g., ownership, risk classification, approval workflows) | Covered |
| 3.5.2 | Model documentation and approved model registries (e.g., model cards) | Covered |
| 3.5.3 | Model deployment pipeline security (e.g., validation, packaging, serving, credential management) | Covered |
| 3.5.4 | Input/output sanitization, updates, and rollback procedures | Covered |
| 3.5.5 | Security lifecycle monitoring (e.g., model drift, bias tracking, anomaly detection) | Covered |
| 3.5.6 | Privacy-preserving audit trails for AI data events | Covered |

### 3.6 Ensure Model Confidentiality, Integrity, and Availability

| Topic | Outline topic | Status |
|---|---|---|
| 3.6.1 | Model confidentiality (e.g., secure model weights, algorithms, IP) | Covered |
| 3.6.2 | Model extraction prevention | Covered |
| 3.6.3 | Model watermarking and fingerprinting | Covered |
| 3.6.4 | Model integrity (e.g., model signing, hashing, version control) | Covered |
| 3.6.5 | Model availability controls (e.g., rate limiting, quota enforcement, graceful degradation) | Covered |

### 3.7 Assess AI Data and Model Supply Chain Risks

| Topic | Outline topic | Status |
|---|---|---|
| 3.7.1 | Supply chain risk assessments for third-party, open, and public datasets | Covered |
| 3.7.2 | Provenance and authenticity verification for third-party vendors | Covered |
| 3.7.3 | Risks associated with foundation and pre-trained models | Covered |

## Domain 4: Secure AI Architecture, Engineering, and IAM (18%)

Guide file: [domain-4-secure-ai-architecture-iam.md](domain-4-secure-ai-architecture-iam.md)

### 4.1 Apply AI Architecture and Secure Design Principles

| Topic | Outline topic | Status |
|---|---|---|
| 4.1.1 | AI-specific security strategies (e.g., Zero Trust (ZT), Defense-in-Depth (DiD), Privacy-by-Design, Secure Defaults) | Covered |
| 4.1.2 | AI threat modeling across architectural components (e.g., Retrieval Augmented Generation (RAG), vector databases, inference) | Covered |
| 4.1.3 | Architectural trade-offs (e.g., latency vs. explainability vs. cost) | Covered |
| 4.1.4 | Build vs. buy evaluations (e.g., hosted vs. self-managed) | Covered |
| 4.1.5 | Secure integration for tools, Application Programming Interfaces (API), and plugins (e.g., Model Context Protocol (MCP), Agent-to-Agent (A2A)) | Covered |

### 4.2 Architect Secure AI Infrastructure and Platforms

| Topic | Outline topic | Status |
|---|---|---|
| 4.2.1 | Hardening of cloud, on-premises, and hybrid AI deployments | Covered |
| 4.2.2 | Isolation and sandboxing for AI training and inference workloads | Covered |
| 4.2.3 | Availability controls against resource exhaustion (e.g., rate limiting, compute throttling) | Covered |
| 4.2.4 | Isolated accelerator capacity | Covered |
| 4.2.5 | Physical and environmental security (e.g., data center power, cooling, rack security, fire suppression) | Covered |

### 4.3 Secure Data and Model Deployment Pipelines (e.g., MLOps/LLMOps)

| Topic | Outline topic | Status |
|---|---|---|
| 4.3.1 | Secure Continuous Integration and Continuous Delivery (CI/CD) and model deployment pipelines (e.g., packaging, containerization) | Covered |
| 4.3.2 | Integrity and confidentiality controls for data ingestion and transformation | Covered |
| 4.3.3 | Lineage tracking for fine-tuning | Covered |
| 4.3.4 | Validation checkpoints and pipeline gating patterns | Covered |
| 4.3.5 | Data unlearning capabilities for trained artifacts | Covered |

### 4.4 Design and Implement AI Guardrails and Controls

| Topic | Outline topic | Status |
|---|---|---|
| 4.4.1 | AI input/output handling (e.g., prompt sanitization, content filtering, context boundary validation) | Covered |
| 4.4.2 | Architectural guardrails for autonomous AI behavior (e.g., harness, orchestration) | Covered |
| 4.4.3 | Functional, performance, and load testing | Covered |
| 4.4.4 | Stress testing and exception handling validation | Covered |

### 4.5 Implement AI Identification and Authentication Strategies

| Topic | Outline topic | Status |
|---|---|---|
| 4.5.1 | Classification of human vs. non-human identities (e.g., workloads, agents, services, tools) | Covered |
| 4.5.2 | Identity architectures for non-repudiation and verified accountability | Covered |
| 4.5.3 | Machine-to-Machine (M2M) authentication protocols and API tokens | Covered |
| 4.5.4 | Federated identities, Multi-Factor Authentication (MFA), and Single Sign-On (SSO) | Covered |
| 4.5.5 | Secrets and key management for AI platforms | Covered |

### 4.6 Design and Enforce AI Authorization and Access Controls

| Topic | Outline topic | Status |
|---|---|---|
| 4.6.1 | Principle of Least Privilege (PoLP) and Separation of Duties (SoD) across AI models and agentic workflows | Covered |
| 4.6.2 | Authorization methodologies and Just-in-Time (JIT) access (e.g., Role-Based Access Control (RBAC), Attribute-Based Access Control (ABAC), Policy-Based Access Control (PBAC)) | Covered |
| 4.6.3 | Execution boundaries and API scope limitations | Covered |
| 4.6.4 | Prevention of excessive agency, over-delegation, and lateral movement by autonomous agents | Covered |

### 4.7 Manage Identity Lifecycle and Auditing

| Topic | Outline topic | Status |
|---|---|---|
| 4.7.1 | AI identity inventories (e.g., human, non-human) | Covered |
| 4.7.2 | Provisioning and deprovisioning transitions | Covered |
| 4.7.3 | Periodic access reviews and Identity Security Posture Management (ISPM) | Covered |
| 4.7.4 | Audit of AI resource utilization (e.g., token accounting, rate limits, session time-outs) | Covered |

## Domain 5: Secure AI Operations and Incident Response (19%)

Guide file: [domain-5-secure-ai-operations-incident-response.md](domain-5-secure-ai-operations-incident-response.md)

### 5.1 Establish AI SecOps Foundations and Operational Readiness

| Topic | Outline topic | Status |
|---|---|---|
| 5.1.1 | Core security principles in AI operations (e.g., Principle of Least Privilege (PoLP), Separation of Duties (SoD)) | Covered |
| 5.1.2 | AI operational roles and responsibilities (e.g., model owners, data owners) | Covered |
| 5.1.3 | Release requirements (e.g., human override baselines, reject rate thresholds) | Covered |
| 5.1.4 | Operational playbooks, runbooks, and tabletop simulations (e.g., data poisoning, model tampering) | Covered |
| 5.1.5 | Configuration Management (CM), automated model updates, and configuration drift tracking | Covered |

### 5.2 Monitor, Log, and Collect AI Security Telemetry

| Topic | Outline topic | Status |
|---|---|---|
| 5.2.1 | AI telemetry data (e.g., prompts, completions, embeddings, tool calls, Application Programming Interface (API) traffic) | Covered |
| 5.2.2 | AI event correlation across Security Information and Event Management (SIEM), Security Orchestration, Automation and Response (SOAR), and threat intelligence pipelines | Covered |
| 5.2.3 | Log integrity and evidence documentation | Covered |
| 5.2.4 | Privacy-preserving telemetry masking | Covered |
| 5.2.5 | Real-time monitoring of AI behavior, performance drift, and agent actions | Covered |

### 5.3 Detect Runtime Threats, Misuse, and Compromises

| Topic | Outline topic | Status |
|---|---|---|
| 5.3.1 | Runtime threat detection (e.g., inputs, prompts, retrieval chains, outputs, resource consumption) | Covered |
| 5.3.2 | AI access and agency misuse (e.g., unauthorized identities, over-privileged agents) | Covered |
| 5.3.3 | Secret exposure and tool execution anomalies | Covered |
| 5.3.4 | AI asset and lifecycle integrity (e.g., data, knowledge bases, models, deployment pipelines) | Covered |
| 5.3.5 | AI-driven security operations (e.g., User and Entity Behavior Analytics (UEBA), automated alert triage, threat hunting) | Covered |

### 5.4 Manage AI Vulnerabilities and Asset Posture

| Topic | Outline topic | Status |
|---|---|---|
| 5.4.1 | Model vulnerability and exposure registers | Covered |
| 5.4.2 | Context and consequence prioritization | Covered |
| 5.4.3 | Patch management for AI pipelines, dependencies, and open-source components | Covered |
| 5.4.4 | Compensating controls and strict usage restrictions for legacy models | Covered |
| 5.4.5 | Continuous AI security reviews and posture assurance metrics | Covered |

### 5.5 Respond to and Contain AI Security Incidents

| Topic | Outline topic | Status |
|---|---|---|
| 5.5.1 | AI-specific triage taxonomy (e.g., prompt injection, jailbreaking, data poisoning, model theft) | Covered |
| 5.5.2 | Multi-disciplinary escalation paths (e.g., SecOps, MLOps, data science, legal, compliance) | Covered |
| 5.5.3 | AI-specific containment actions (e.g., model rollback, endpoint isolation, rate limiting) | Covered |
| 5.5.4 | Pipeline suspension and agent termination | Covered |
| 5.5.5 | Preservation of investigative artifacts (e.g., model states, weights, configurations, dataset snapshots) | Covered |

### 5.6 Investigate, Eradicate, and Perform Forensics on AI Incidents

| Topic | Outline topic | Status |
|---|---|---|
| 5.6.1 | Attack kill chain reconstruction (e.g., data poisoning, untrusted tool outputs) | Covered |
| 5.6.2 | Root Cause Analysis (RCA), forensics, and timeline tracking | Covered |
| 5.6.3 | Threat actor attribution | Covered |
| 5.6.4 | Threat eradication (e.g., data sanitization, model retraining, patching vulnerabilities) | Covered |
| 5.6.5 | Safety regression testing prior to production reintroduction | Covered |

### 5.7 Execute Recovery, Business Continuity (BC), and Post-Incident Reviews

| Topic | Outline topic | Status |
|---|---|---|
| 5.7.1 | Recovery strategies (e.g., trusted model rollback, clean checkpoint restoration, vector-store recovery) | Covered |
| 5.7.2 | AI circuit breakers and kill switches | Covered |
| 5.7.3 | Business Continuity and Disaster Recovery (BC/DR) plans and critical AI dependency mapping | Covered |
| 5.7.4 | Post-incident reviews, lessons learned, and Tactics, Techniques, and Procedures (TTP) register updates | Covered |
| 5.7.5 | Secure decommissioning, disposal, and remediation (e.g., machine unlearning, model termination) | Covered |

## Domain 6: AI Threats, Testing, and Lifecycle Management (17%)

Guide file: [domain-6-ai-threats-testing-lifecycle.md](domain-6-ai-threats-testing-lifecycle.md)

### 6.1 Conduct AI Threat Modeling and Intelligence

| Topic | Outline topic | Status |
|---|---|---|
| 6.1.1 | Threat modeling methodologies for AI/ML pipelines (e.g., Spoofing, Tampering, Repudiation, Information Disclosure, Denial of Service, and Elevation of Privilege (STRIDE), Process for Attack Simulation and Threat Analysis (PASTA), Multi-Agent Environment, Security, Threat, Risk, & Outcome (MAESTRO)) | Covered |
| 6.1.2 | AI threat actors, objectives, and insider threats (e.g., human, non-human) | Covered |
| 6.1.3 | Adversarial ML attacks (e.g., evasion, poisoning, model extraction, model inversion, backdoors) | Covered |
| 6.1.4 | Threats specific to GenAI, RAG, agentic workflows, and multimodal systems | Covered |
| 6.1.5 | Availability attacks (e.g., compute, token exhaustion) | Covered |

### 6.2 Manage Secure AI Development Lifecycle (AIDLC) and Change Management

| Topic | Outline topic | Status |
|---|---|---|
| 6.2.1 | Security integration across the AI/ML pipeline and CI/CD environments (e.g., MLOps/LLMOps) | Covered |
| 6.2.2 | Environmental control adaptations (e.g., separation, PoLP, secure API integration) | Covered |
| 6.2.3 | AI-specific change management (e.g., model, dataset, retrieval versioning) | Covered |
| 6.2.4 | Staged rollouts and rollback procedures (e.g., canary deployments) | Covered |

### 6.3 Secure AI Supply Chain, Procurement, and Provenance

| Topic | Outline topic | Status |
|---|---|---|
| 6.3.1 | Third-party vendor risks, certifications, and assessment reports | Covered |
| 6.3.2 | AI acquisition practices, data ownership, licensing, and legal/regulatory considerations | Covered |
| 6.3.3 | Pedigree and provenance verification (e.g., cryptographic hashing, digital signatures) | Covered |
| 6.3.4 | AI Bill of Materials (AIBOM) for hardware, software, and data dependencies | Covered |

### 6.4 Design and Execute AI Security Testing and Red Teaming

| Topic | Outline topic | Status |
|---|---|---|
| 6.4.1 | Scope, objectives, and test scenarios for AI security assessments | Covered |
| 6.4.2 | Adversarial testing targeting GenAI, RAG, and Agentic AI architectures | Covered |
| 6.4.3 | AI red teaming methodologies | Covered |
| 6.4.4 | AI-assisted security tools for evaluating AI controls and novel attack paths | Covered |

### 6.5 Evaluate, Validate, and Report Assessment Findings

| Topic | Outline topic | Status |
|---|---|---|
| 6.5.1 | Triage of assessment findings (e.g., severity, exploitability, reproducibility, business impact) | Covered |
| 6.5.2 | Differentiation between security vulnerabilities and model limitations (e.g., hallucinations) | Covered |
| 6.5.3 | Correlation of findings against industry frameworks (e.g., MITRE ATLAS, OWASP LLM Top 10) | Covered |
| 6.5.4 | Documentation of evidence and reproducibility steps | Covered |
| 6.5.5 | Risk communication strategies for stakeholders (e.g., technical vs. non-technical) | Covered |

### 6.6 Define, Implement, and Validate Mitigations

| Topic | Outline topic | Status |
|---|---|---|
| 6.6.1 | Targeted mitigations (e.g., adversarial training, provenance tracking, data validation) | Covered |
| 6.6.2 | Filtering, sandboxing, rate limiting, and watermarking | Covered |
| 6.6.3 | Mitigation prioritization based on risk feasibility and business context | Covered |
| 6.6.4 | Mitigation validation via regression testing | Covered |
| 6.6.5 | Continuous monitoring for residual risks | Covered |

## Maintenance

1. When ISC2 publishes a new outline edition, diff the objective and topic counts in the summary table against the new outline before changing anything else.
2. Add or remove rows here at the same time as the matching exam-requirements bullet in the domain file. A topic that appears in one place but not the other is a defect.
3. Keep the objective ID stable even if the title changes, so links and revision notes remain comparable. Record title changes in the revision history.
4. The `Link check` GitHub Actions workflow runs `scripts/check_links.py`, which fails when a domain file listed here is missing or renamed. Run it locally with `python3 scripts/check_links.py`.

## Related

- [Study guide README](README.md)
- [Glossary](GLOSSARY.md)
- [Revision sheets](REVISION.md)
- [Case study](CASE-STUDY.md)
- [Exam blueprint](EXAM-BLUEPRINT.md)
- [Study plan and verification status](00-overview.md)

