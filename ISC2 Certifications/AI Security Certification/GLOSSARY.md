# Glossary

One-sentence definitions for the terms used across the guide. Each entry links to the domain where the term is taught in context.

141 unique terms, consolidated from the 149 definitions in the six domain glossaries. Where a term appears in more than one domain, the entry merges the definitions and links to each domain.

> Definitions are study simplifications, not standards text. Check any legal, framework, or vendor-specific term against its primary source before relying on it.

## A

**A2A (Agent-to-Agent).** A protocol for communication between agents. It introduces delegation and identity risks. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**ABAC.** Attribute-based access control: decisions based on subject, resource, action, and environment attributes. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Agent.** A model in a loop that plans, calls tools, observes results, and continues. Its security boundary is what it can do, not what it says. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md))

**AIBOM.** An AI bill of materials listing models, datasets, adapters, prompts, frameworks, software, and hardware dependencies, extending the SBOM idea to AI artifacts. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md), [Domain 6](domain-6-ai-threats-testing-lifecycle.md))

**AI governance.** The policies, roles, and decision rights an organization uses to direct and control AI systems across their lifecycle. It differs from IT governance because models are probabilistic, change without code changes, and create fairness and societal risks. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**AI interaction labeling.** Disclosing that a user is interacting with AI or that content is synthetic, including deepfake disclosure. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**AI SecOps.** Security operations applied to AI systems, covering readiness, monitoring, detection, response, and recovery. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**AI use-case inventory.** A central register of every AI system with its owner, purpose, data, risk tier, and status. It is the primary way to find shadow AI and scope governance. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Algorithmic bias.** Systematic error that produces unfair outcomes for a group, entering through historical data, representation gaps, measurement proxies, or aggregation. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Anonymization.** Irreversibly removing identifiability so the data is no longer personal data. It is a high bar for rich datasets. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Attribution.** Identifying who or what caused an incident, stated with the confidence the evidence supports. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

## B

**BC/DR plan.** Business continuity and disaster recovery arrangements, including mapped AI dependencies and fallback processes. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**Blast radius.** How far an error or compromise can spread, including through connected systems and downstream decisions. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**BYOK (bring your own key).** A model in which the customer supplies and controls the encryption key, so revoking it cuts off the provider's access. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

## C

**Canary and shadow deployment.** Canary sends a small share of live traffic to a new version; shadow runs it in parallel without serving its outputs. ([Domain 6](domain-6-ai-threats-testing-lifecycle.md))

**Chain of custody.** Tamper-evident records of who handled data and when, used for legal and forensic purposes. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Circuit breaker.** An automatic control that halts or degrades a system when a metric crosses a threshold. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**Compensating control.** An alternative control used when a vulnerability cannot be patched, such as restricting use, adding monitoring, or filtering. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**Compute throttling.** Limiting GPU or CPU time per request or tenant to prevent resource exhaustion. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Configuration drift.** A running system differing from its approved baseline, which may indicate tampering or an unapproved change. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**Container isolation.** Process-level isolation that shares the host kernel. It is weaker than a virtual machine for hostile tenants. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Containment.** Actions that stop harm at the narrowest scope that works: rate limiting, endpoint isolation, pipeline suspension, agent termination, or rollback. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**Context window.** The maximum number of tokens the model can attend to in one request. Everything inside it, including system prompt, user text, and retrieved documents, is processed as one sequence. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md))

**Controller.** Under the GDPR, the party that determines the purposes and means of processing personal data. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Cryptographic erasure.** Destroying the encryption key so the data becomes unreadable. It is preferred on flash and cloud storage where overwriting is unreliable. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

## D

**Data Loss Prevention (DLP).** Controls that detect and block sensitive data crossing a boundary, applied to AI inputs and outputs. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Data minimization.** Collecting and retaining only the data the stated purpose requires. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Data owner.** The role accountable for the data a model uses and for approving changes to it. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**Data provenance.** The record of where a dataset came from, who changed it, and under what license or consent. Lineage adds the transformations between source and model. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md))

**Data residency.** A requirement that data be stored or processed in a specified location. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Data Security Posture Management (DSPM).** Discovery and classification of sensitive data across stores, including vector indexes, prompt logs, and training corpora. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Data sovereignty.** The principle that data is subject to the laws of the jurisdiction where it is collected or stored. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Data steward.** The role responsible for data quality, metadata, and day-to-day handling. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Defense in depth.** Layering independent controls so that one failure does not expose the system. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Differential privacy.** A formal privacy technique that adds calibrated noise so any single record has a bounded influence on aggregate results. Epsilon controls the privacy-utility tradeoff. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md), [Domain 3](domain-3-ai-data-management-privacy-model-security.md))

## E

**Embedding.** A dense vector representing text or other data so that similarity approximates meaning. Embeddings are derived data and can sometimes be inverted to approximate their source. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md))

**Eradication.** Removing the cause, such as sanitizing data, retraining, and patching, verified before return to service. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**EU AI Act.** Binding EU law that classifies AI systems by risk: unacceptable (prohibited), high (conformity and oversight duties), limited (transparency duties), and minimal (few requirements), with separate duties for general-purpose models. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Evasion.** Changing inputs at inference time so a model misclassifies or behaves incorrectly. ([Domain 6](domain-6-ai-threats-testing-lifecycle.md))

**Exact unlearning.** Retraining without the data to guarantee its influence is removed. Approximate unlearning is cheaper but weaker. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Exception record.** Documented approval of a deviation from policy, with an owner, an expiry date, and compensating controls. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Excessive agency.** An agent having more tools, permissions, or autonomy than the task requires. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Explainability.** Providing reasons for an output that a human can evaluate. Post-hoc explanations approximate the model's reasoning and can mislead. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Exposure register.** A record of whether a known vulnerability is reachable in the environment, alongside status and owner. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

## F

**Fail-open.** A design in which a failing control allows the action. It is risky for high-consequence controls. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Fail-safe.** A design in which a failing control denies or degrades safely instead of allowing the action. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Fairness metric.** A measurable criterion for comparable outcomes across groups. Metrics often conflict, so choosing one is a documented, approved value decision. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Fine-tuning and PEFT.** Adapting a pretrained model. Parameter-efficient fine-tuning, such as LoRA, trains a small set of added parameters while the base model stays frozen. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md))

**Fingerprinting.** Identifying a model by its characteristic behavior on probe inputs. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

## G

**GDPR.** EU law governing personal data, including lawful basis, purpose limitation, data subject rights, and automated decision-making. It can apply to organizations outside the EU. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Guardrail.** A control around the model that constrains inputs, outputs, or actions, such as a filter, classifier, or schema check. It reduces risk but is not a security boundary by itself. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md), [Domain 4](domain-4-secure-ai-architecture-iam.md))

## H

**Hallucination.** Fluent output that is not supported by inputs or facts. A quality limitation by default; a security issue only when an adversary can exploit it. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md))

**Harness.** Fixed surrounding logic that enforces budgets, loop limits, and approvals for an agent's actions. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Human-in-the-loop (HITL).** A person approves each consequential decision before it takes effect. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Human-in-the-loop (HITL) and human-on-the-loop (HOTL).** HITL requires approval before each consequential action. HOTL lets the system act while a human monitors and can intervene. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md))

**Human-on-the-loop (HOTL).** The system acts while a person monitors and can override. It suits high-volume, reversible actions. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Human override baseline.** A release requirement stating which outputs must be reviewed by a person. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

## I

**Information owner.** The role accountable for a dataset's business value, classification, and approved uses. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**ISO/IEC 42001.** A certifiable management-system standard for AI covering policy, roles, risk treatment, and continual improvement. Certification does not by itself prove compliance with the EU AI Act. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Isolated accelerator capacity.** Dedicated GPU or TPU resources that reduce side-channel and noisy-neighbor risk. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**ISPM (identity security posture management).** Continuous assessment of identity configuration for risky combinations, such as data access plus unrestricted egress. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

## J

**JIT access.** Temporary elevated permission granted for a task or incident and revoked automatically. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

## K

**k-anonymity.** A de-identification property that makes each record indistinguishable from at least k-1 others on the quasi-identifiers. It is vulnerable to linkage attacks. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md))

**Kill chain reconstruction.** Rebuilding the sequence from initial access to impact using lineage and telemetry. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**Kill switch.** A manual or automated control that disables a model or agent entirely. It must be independent of the system it stops. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

## L

**Least privilege.** Granting only the access a task requires, for only as long as it requires it. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Lineage.** The history of transformations, joins, and derivations between a source dataset and a model or output. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Log integrity.** Tamper-evidence for logs, through write-once storage, hash chaining, signing, and time synchronization. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

## M

**M2M authentication.** Authentication between services, often using OAuth client credentials, mutual TLS, or signed tokens. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Machine unlearning.** Removing the influence of specific training data from a trained model. Exact methods retrain; approximate methods adjust weights with weaker guarantees. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**MCP (Model Context Protocol).** A standard for connecting models to tools and data sources. Each server extends capability and attack surface. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Micro-shredding.** Physically destroying storage media into small fragments as a sanitization method. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**MITRE ATLAS.** A living knowledge base of adversarial techniques against AI systems, organized into tactics and techniques and modeled on ATT&CK. Counts vary by version; use the current release. ([Domain 6](domain-6-ai-threats-testing-lifecycle.md))

**Model card.** Standard documentation of a model's purpose, data, evaluation, limits, and intended and prohibited uses. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Model collapse.** Degradation that occurs when models are trained recursively on their own or other models' synthetic outputs, amplifying errors and losing rare patterns across generations. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md), [Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Model, data, concept, and behavioral drift.** Model drift: observable decay in predictive accuracy, often downstream of data or concept drift. Data drift: the input distribution changes. Concept drift: the relationship between inputs and correct answers, or the ground truth, changes. Behavioral drift: unintended changes in system execution without a deliberate internal update. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md))

**Model extraction.** Repeatedly querying a deployed model to train a surrogate that copies or imitates its function without access to the weights. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md), [Domain 6](domain-6-ai-threats-testing-lifecycle.md))

**Model owner.** The role accountable for a model's behavior and for approving changes to it. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**Model registry.** The authoritative list of approved models and versions that may be deployed. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Model verification.** Confirming an artifact's source, hash, signature, and safe format before use. It is not the same as validation, which confirms fitness for a specific use. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md))

## N

**NIST AI Risk Management Framework (AI RMF).** A voluntary framework organized into Govern, Map, Measure, and Manage. Govern is cross-cutting and sets the conditions the other three rely on. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Noise injection.** Adding randomness to data or outputs. It does not by itself provide a formal privacy guarantee. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Non-human identity (NHI).** An identity for a workload, service, agent, or tool. Each needs an owner, scope, and lifecycle. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

## O

**Over-delegation.** Passing authority to another agent or tool beyond what was intended. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**OWASP Top 10 for LLM Applications.** A ranked list of common LLM application risks. The 2026 edition orders them LLM01 Prompt Injection, LLM02 Sensitive Information Disclosure, LLM03 Excessive Agency, LLM04 Supply Chain, LLM05 Data and Model Poisoning, LLM06 Unbounded Consumption, LLM07 Misinformation, LLM08 Hidden Context Exposure, LLM09 Vector and Embedding Weaknesses, and LLM10 Improper Output Handling. ([Domain 6](domain-6-ai-threats-testing-lifecycle.md))

## P

**PASTA.** Process for Attack Simulation and Threat Analysis: a seven-stage, business-driven threat modeling process. ([Domain 6](domain-6-ai-threats-testing-lifecycle.md))

**PBAC.** Policy-based access control: rules evaluated by a policy engine at decision time. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Pipeline gate.** A checkpoint that blocks promotion of a model until defined security, safety, and quality tests pass. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Playbook.** A broader guide to roles, decisions, and coordination for a class of scenarios. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**Policy, standard, and procedure.** A three-level hierarchy: policy states principles and scope, standards set mandatory requirements, and procedures describe the steps used to meet them. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Preservation.** Snapshotting model states, weights, configurations, logs, and dataset versions before recovery actions overwrite them. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**Privacy by design.** Building privacy controls into a system from the start, including consent, purpose limitation, lawful use, and data minimization. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Privacy-preserving telemetry masking.** Redacting or tokenizing personal data in logs while retaining the security signal. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**Processor.** A party that processes personal data on behalf of, and under the instructions of, a controller. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Prompt injection.** Instructions hidden in data the model processes. Direct injection comes from the user; indirect injection comes from retrieved content, tool output, or memory. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md))

**Provenance.** The record of where data came from, who produced it, and under what license or consent. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Pseudonymization.** Replacing direct identifiers while keeping re-identification possible with a key. Pseudonymized data is still personal data under the GDPR. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Purpose limitation.** The principle that data collected for one purpose is not reused for another without a new lawful basis. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

## R

**RAG.** Retrieval-Augmented Generation: retrieve documents at query time and place them in the prompt. Each retrieved document is untrusted input that can carry instructions. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md))

**RAG (retrieval-augmented generation).** An architecture that retrieves external content and adds it to the model's context. Retrieval is a trust boundary. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Rate limiting.** Capping requests per identity or key to protect availability and cost. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**RBAC.** Role-based access control: permissions granted through roles. It is simple and auditable but coarse. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Reassessment trigger.** A change that requires a fresh risk review, such as a model update, drift, a new population, a new data source, a vulnerability disclosure, or an incident. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Regression test.** A test that confirms a fix works and that previously working behavior, including legitimate use, still works. ([Domain 6](domain-6-ai-threats-testing-lifecycle.md))

**Regulatory contamination.** Obligations inherited by every model trained on data that was collected or used unlawfully. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Reject-rate threshold.** The expected proportion of outputs a filter or reviewer rejects. An extreme low or high rate signals a problem. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**Residual risk.** The risk remaining after mitigation, which must be accepted by an authorized owner and monitored. ([Domain 6](domain-6-ai-threats-testing-lifecycle.md))

**Responsible AI.** Principles such as fairness, reliability and safety, privacy and security, inclusiveness, transparency, and accountability, each operationalized with an owner, a metric, and a test. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Risk tier.** A classification based on human impact, reversibility, autonomy, regulation, and technical complexity that sets the required controls and approval level. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Risk treatment.** Avoid, reduce, transfer, or accept. For AI these become concrete controls, contractual terms, or a signed exception. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Root cause analysis (RCA).** Finding the underlying control failure, not only the triggering event. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**Runbook.** Step-by-step operational instructions for a specific task or incident. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

## S

**Safety regression testing.** Confirming the incident behavior is gone and legitimate behavior still works before reintroduction. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**Sandboxing.** Running a model, model-generated code, or tool actions in an isolated environment with limited network, filesystem, and credential access so a compromise cannot spread. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md), [Domain 4](domain-4-secure-ai-architecture-iam.md))

**Secure decommissioning.** Retiring a model or data store by revoking credentials, removing endpoints, deleting artifacts, and covering backups and derived copies. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**Secure defaults.** Starting from the most protective configuration so users must actively choose to reduce it. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Semantic filtering.** Detection of sensitive content by meaning rather than keyword or pattern, used where literal rules miss context. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Separation of duties.** Splitting a sensitive process so no single identity can complete it alone. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Shadow AI.** Any AI use that is not in the approved inventory, including unsanctioned SaaS tools, browser extensions, and locally run models. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Shared responsibility model.** The division of security duties between a provider and a customer. Controls the provider does not cover remain the customer's. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**SIEM.** A platform that aggregates and correlates security events. SOAR automates response, and UEBA baselines user and entity behavior. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**SOC 2 report scope.** The defined systems and controls a SOC 2 examination covers. Services outside the stated scope are not covered by the report. ([Domain 6](domain-6-ai-threats-testing-lifecycle.md))

**STRIDE.** A per-component threat categorization: Spoofing, Tampering, Repudiation, Information disclosure, Denial of service, Elevation of privilege. ([Domain 6](domain-6-ai-threats-testing-lifecycle.md))

**Synthetic data.** Data generated to resemble a real dataset. It can preserve privacy, but it can also leak, memorize, amplify bias, or degrade a model if it is not validated, and it needs its own provenance record. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md), [Domain 3](domain-3-ai-data-management-privacy-model-security.md))

## T

**Tabletop exercise.** A discussion-based rehearsal of decisions and communication for a scenario such as poisoning or model tampering. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**Telemetry.** Security-relevant data from AI systems, including prompts, completions, embeddings activity, tool calls, and API traffic. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**Temperature and sampling.** Settings that control randomness in generation. Lower temperature reduces variance but does not guarantee identical output across hardware or software versions. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md))

**Threat modeling.** Structured identification of threats per component and data flow before a system is built or changed. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Token.** The unit a language model reads and produces, often a word fragment. Tokens set cost, latency, and the context limit, and they are the unit of unbounded-consumption attacks. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md))

**Token accounting.** Measuring token consumption per identity for cost control and abuse detection. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Tokenization.** Replacing a sensitive value with a token whose mapping is held in a protected vault. It is reversible by anyone with vault access and remains personal data. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Transparency.** Disclosing that AI is in use, what it does, and its limits. It is not the same as explainability. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**Triage taxonomy.** A classification of AI incidents, such as prompt injection, jailbreaking, poisoning, or model theft, that selects the response playbook. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

**Trust boundary.** A point where data, instructions, or actions cross between trust levels, where a control belongs. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

**Trusted execution environment (TEE).** A hardware-protected enclave that isolates code and data during processing, supporting confidential computing. ([Domain 2](domain-2-ai-governance-ethics-risk-compliance.md))

**TTP register.** A record of observed attack techniques and the detections that cover them, updated after incidents. ([Domain 5](domain-5-secure-ai-operations-incident-response.md))

## U

**Use-case risk tier.** A risk classification based on human impact, reversibility, autonomy, regulation, and technical complexity. It determines the required oversight and controls. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md))

## V

**Vector database.** A store indexed for nearest-neighbor search over embeddings. It usually holds sensitive content and needs the same access control as the source data. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md))

## W

**Watermarking.** Embedding a detectable signal in a model or its outputs to support ownership or derivation claims. It deters and proves, but does not prevent theft. ([Domain 3](domain-3-ai-data-management-privacy-model-security.md))

**Workload identity.** A credential bound to a workload rather than a person, used for pipelines and services. ([Domain 4](domain-4-secure-ai-architecture-iam.md))

## Z

**Zero Trust.** A security model that verifies every identity and request explicitly, grants least privilege, and assumes breach. In AI it means the model, its input, its retrieved context, and its output are all untrusted. ([Domain 1](domain-1-ai-concepts-security-fundamentals.md), [Domain 4](domain-4-secure-ai-architecture-iam.md))

## Related

- [Study guide README](README.md)
- [Outline coverage matrix](COVERAGE.md)
- [Revision sheets](REVISION.md)
- [Case study](CASE-STUDY.md)
- [Exam blueprint](EXAM-BLUEPRINT.md)
- [Study plan and verification status](00-overview.md)
