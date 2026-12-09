# Domain 2: AI Governance, Ethics, Risk, and Compliance (17%)

Part of the [ISC2 AI Security Pilot Exam study guide](00-overview.md). Exam weight: 17%.

## Exam requirements

The following are the objectives this domain is tested on, as listed in the Pilot Exam Outline.

### 2.1 Establish AI Governance, Frameworks, and Policies

- Core AI regulations and standards (e.g., EU AI Act, NIST AI RMF, ISO/IEC 42001, GDPR)
- Differences between AI governance and traditional IT governance
- AI policies, standards, and procedures
- Centralized AI use-case inventories
- Organizational roles (e.g., Chief AI Officer, AI Champions, AI Ethics Officer)

### 2.2 Apply Responsible AI Principles and Ethics

- Core Responsible AI principles (e.g., fairness, reliability, safety, privacy, inclusiveness, transparency)
- Algorithmic bias mitigation and fairness across protected groups
- AI transparency and explainability
- Systemic impacts, sustainability, and societal tradeoffs of AI deployments

### 2.3 Implement AI Risk Management and Assessments

- AI-specific risk quantification and mapping
- Impact assessments (e.g., algorithmic risk, blast radius, autonomous actions)
- Use-case risk tiers based on human impact and technical complexity
- Risk treatments for AI components
- Reassessment triggers (e.g., model updates, behavioral drift, vulnerability disclosures)

### 2.4 Ensure Data Privacy, Protection, and Intellectual Property (IP) Rights

- Regulated and sensitive data types (e.g., PII, PHI, financial, export-controlled)
- IP, copyright compliance, and fair use of training data
- Risks of data derivation and regulatory contamination
- Data retention and deletion management
- Consent mechanisms for data collection and public data usage

### 2.5 Manage Third-Party and AI Supply Chain Risks

- Third-party AI due diligence and provider security controls
- Procurement controls, security SLAs, and incident notification rights
- AI component dependency tracking (e.g., SBOM, AIBOM)
- Shared responsibility models
- Data center security considerations (e.g., TEEs, confidential computing)

### 2.6 Enforce Accountability, Human Oversight, and Auditing

- Human-in-the-Loop (HITL) and Human-on-the-Loop (HOTL) oversight
- Intervention, override, and sign-off authorities
- Shadow AI detection and management
- Governance artifacts (e.g., model documentation, decision logs, exception records)
- AI interaction labeling (e.g., synthetic content, deepfake disclosure)
- Internal and external audits for compliance, bias, drift, and business outcomes

### 2.7 Develop AI Security Education and Awareness

- Skills assessments and gap analyses for AI operator competence
- Role-based AI security and ethics training programs
- Metrics for training program effectiveness and risk-aware culture

## Study notes

### 2.1 Establishing AI Governance, Frameworks, and Policies


**What to know.** The main frameworks are the EU AI Act, the NIST AI Risk Management Framework, ISO/IEC 42001, and the GDPR. The EU AI Act is binding law with a risk-based structure: unacceptable-risk practices are prohibited, high-risk systems face conformity obligations, limited-risk systems have transparency duties, and minimal-risk systems have few requirements. It also contains specific obligations for general-purpose AI models. The NIST AI RMF is voluntary and organizes activity into four functions: Govern, Map, Measure, and Manage. Govern is cross-cutting and sets the policies and accountability that the other three rely on. ISO/IEC 42001 is a certifiable management system standard for AI, structured like other ISO management standards, with requirements for policy, roles, risk treatment, and continual improvement. The GDPR governs personal data processing in the EU, including automated decision-making and data subject rights.

**Clarifications and examples.**

- **Core AI regulations and standards (EU AI Act, NIST AI RMF, ISO/IEC 42001, GDPR).** The EU AI Act and GDPR are binding law; NIST AI RMF is voluntary guidance; ISO/IEC 42001 is a certifiable management system standard. *Example:* a bank serving EU customers must comply with the AI Act and GDPR regardless of choice; it may adopt NIST AI RMF to structure its internal process and pursue ISO/IEC 42001 certification to evidence that process to customers.
- **Differences between AI governance and traditional IT governance.** AI systems are probabilistic, models change without code changes, training data is a governed asset, and harms include fairness and societal effects. *Example:* an IT change review can verify a patch; an AI change review must also ask whether the retrained model still meets fairness thresholds.
- **AI policies, standards, and procedures.** Policy states principles and scope; standards set mandatory requirements; procedures describe steps. *Example:* the policy says "AI must be fair"; the standard requires subgroup error rates within a set band; the procedure specifies how the test is run and who signs off.
- **Centralized AI use-case inventories.** A single register of every AI system with owner, purpose, data, and risk tier. It is the main way to find shadow AI and to scope governance. *Example:* a procurement team discovers that a vendor's CRM has an AI summarization feature enabled by default; the inventory forces a review before data flows further.
- **Organizational roles (Chief AI Officer, AI Champions, AI Ethics Officer).** The Chief AI Officer owns AI strategy and risk at executive level; AI Champions promote practice within business units; the Ethics Officer advises on sensitive use. *Example:* the Ethics Officer can advise that a hiring tool is high-impact, but the Chief AI Officer or designated owner must accept the residual risk and approve deployment.

AI governance differs from IT governance in several ways. AI systems are probabilistic, so acceptance testing cannot prove correctness the way it can for deterministic software. Training data is itself a governed asset with its own rights and provenance. Models change behavior without a code change when retrained or when the upstream provider updates them. Risks include fairness, explainability, and societal effects that do not appear in traditional IT risk registers.

Policy hierarchy: a top-level AI policy states principles and scope, standards set mandatory requirements such as minimum testing before release, and procedures describe how specific tasks are performed. A centralized use-case inventory records every AI system, its owner, purpose, data sources, risk tier, and status. Shadow AI is any AI use outside that inventory, and the inventory is the main control for discovering it.

Organizational roles include the Chief AI Officer, who holds executive accountability for AI strategy and risk; AI Champions, who promote good practice inside business units; and the AI Ethics Officer, who advises on ethical risk and reviews sensitive use cases. The exam may test whether a role owns a decision or only advises on it. Accountability should sit with a named owner, not a committee.

**Exam angles.** Know what each framework is for and whether it is voluntary or binding. Expect a scenario where a company operates in the EU and asks which framework creates legal obligations. Know that the use-case inventory is the foundation for governance.

**Sources.** AI Strategy and Security (Wendt) covers organizational roadmaps and governance structures. Principles of AI Governance and Model Risk Management (Sayles) covers policy and model risk.

### 2.2 Applying Responsible AI Principles and Ethics


**What to know.** Responsible AI principles usually include fairness, reliability and safety, privacy and security, inclusiveness, transparency, and accountability. They are principles, so the exam tends to ask how to operationalize them, such as turning fairness into a measurable test across groups.

**Clarifications and examples.**

- **Core Responsible AI principles (fairness, reliability, safety, privacy, inclusiveness, transparency).** These are principles to be operationalized, not checkboxes. Each needs a measurable test or control. *Example:* "fairness" becomes a documented metric, a threshold, and a review cadence for a loan model.
- **Algorithmic bias mitigation and fairness across protected groups.** Bias can enter through historical data, representation gaps, measurement proxies, and aggregation. Mitigation happens before, during, or after training, and metrics can conflict. *Example:* using arrest records as a proxy for crime encodes past enforcement patterns; the fix is to choose a different label or to document why the proxy is accepted and monitored.
- **AI transparency and explainability.** Transparency discloses that AI is used and its limits; explainability gives reasons for an output that a human can evaluate. *Example:* a customer is told an AI reviewed their application (transparency) and receives the top three factors that drove the decision (explainability).
- **Systemic impacts, sustainability, and societal tradeoffs.** Consider energy use, labor effects, concentration of market power, and information ecosystem effects. *Example:* a content generator that floods a platform with plausible but false articles has a systemic impact even if each output is accurate-looking.

Algorithmic bias enters at several points. Historical bias is present in the data because the world that produced it was unequal. Representation bias occurs when some groups are underrepresented in training data. Measurement bias occurs when the proxy used as a label reflects a group difference rather than the true target; for example, using past arrest data as a proxy for crime. Aggregation bias occurs when one model is applied to groups that need different models. Mitigation can happen before training (rebalancing, collecting better data), during training (fairness constraints), or after (adjusting thresholds per group, subject to legal limits). Fairness metrics often conflict with one another, so choosing a metric is a value-laden decision that should be documented and approved, not left to the data science team alone.

Transparency and explainability are related but different. Transparency is about disclosing that AI is in use, what it does, and its limits. Explainability is about providing reasons for an output that a human can evaluate. Post-hoc explanation methods approximate a model's reasoning after the fact and can be misleading; intrinsically interpretable models are easier to justify but may be less accurate.

Systemic impact includes environmental cost of training and inference, labor displacement, concentration of market power, and effects on public information ecosystems. Sustainability and societal tradeoffs are framed as considerations to weigh and document, not as problems with a single correct answer.

**Exam angles.** A common pattern is a scenario where a model performs well overall but poorly for one group. The best answer usually involves measuring performance by group, documenting the tradeoff, and involving stakeholders, rather than simply retraining. Know the difference between transparency and explainability.

**Sources.** Beyond the Algorithm (Santos, Radanliev) covers AI ethics and its security and privacy implications. The ISC2 Code of Ethics is directly relevant to professional judgment in these scenarios.

### 2.3 Implementing AI Risk Management and Assessments


**What to know.** AI risk quantification starts with mapping the system: who uses it, what decisions it informs, what data it touches, what it can change, and what happens when it fails. Risks are then scored on likelihood and impact, with AI-specific factors added such as model opacity, degree of automation, and potential for scale. An error in an automated system used by millions has a different blast radius from a single bad recommendation.

**Clarifications and examples.**

- **AI-specific risk quantification and mapping.** Map the system's context, actors, data, and decision impact, then score likelihood and impact with AI factors such as opacity and automation. *Example:* an internal summarizer and a clinical triage model may have similar technical risk but very different impact scores.
- **Impact assessments (algorithmic risk, blast radius, autonomous actions).** Impact assessments evaluate effects on people; blast radius asks how far an error spreads; autonomous action analysis asks whether effects are reversible. *Example:* an agent that can cancel subscriptions for 500,000 customers has a large blast radius; the assessment should require rate limits and a reversal path.
- **Use-case risk tiers based on human impact and technical complexity.** Tiers set control depth and approval level. Higher human impact (employment, credit, health, legal) and higher unpredictability raise the tier. *Example:* an agent that writes code for internal testing is lower tier than an agent that approves insurance claims.
- **Risk treatments for AI components.** Avoid, reduce, transfer, or accept. For AI these map to concrete controls. *Example:* a risky feature is avoided by removing a sensitive input; reduced with human review; transferred by contract with an indemnity; accepted with a signed exception.
- **Reassessment triggers (model updates, behavioral drift, vulnerability disclosures).** A change in model, data, population, or dependency can change risk, so approval must be re-examined. *Example:* a vendor silently retrains its model; the customer's approval was for the old model and must be revisited.

Impact assessments examine a specific system's effects on individuals and groups before deployment. Algorithmic risk assessments focus on the decision logic and its error modes. Blast-radius analysis asks how far an error or compromise can spread, including through connected systems. For autonomous actions, the assessment must also cover reversibility: whether an action can be undone, and how quickly.

Use-case risk tiers classify systems by human impact and technical complexity. A system that affects employment, credit, health, or legal rights sits in a higher tier than an internal summarization tool. Technical complexity raises tier when behavior is hard to predict, such as with autonomous agents or systems that learn online. Tiers determine the required controls, review depth, and approval level.

Risk treatment options are the familiar four: avoid, reduce, transfer, and accept. For AI components they translate into concrete controls such as restricting the use case, adding human review, adding monitoring, contracting for liability, or accepting residual risk with documented sign-off.

Reassessment triggers force a fresh review when conditions change. Examples include a model update or retraining, detected behavioral drift, a new vulnerability disclosure in a dependency, a change in the data source, expansion to a new user group, or a serious incident. A system that was approved once is not approved forever.

**Exam angles.** Expect scenario questions asking which event requires reassessment. Retraining, a new data source, a new user population, and a vulnerability disclosure all qualify. Know that tiering drives the depth of control.

**Sources.** AI Trust, Risk, and Security Management (Manoj et al.) covers risk frameworks and management processes. Principles of AI Governance and Model Risk Management (Sayles) covers model risk assessment.

### 2.4 Ensuring Data Privacy, Protection, and Intellectual Property Rights


**What to know.** Regulated and sensitive data types include personally identifiable information, protected health information, financial data, and export-controlled technical data. Each carries its own legal regime, and AI systems can create new regulated data, such as inferences about health or creditworthiness derived from ordinary inputs. This is risk of data derivation: a model can reveal sensitive attributes that were never collected.

**Clarifications and examples.**

- **Regulated and sensitive data types (PII, PHI, financial, export-controlled).** Each type has its own legal regime and handling rule. *Example:* a model trained on medical notes handles PHI under HIPAA in the US; the same notes in the EU fall under GDPR special-category rules.
- **IP, copyright compliance, and fair use of training data.** Training on copyrighted material raises contested legal questions, and outputs may reproduce protected text. Fair use is a jurisdiction-specific legal doctrine for counsel to assess. *Example:* a code model trained on repositories with restrictive licenses may output code that triggers those license terms; the organization needs a license review and output filtering.
- **Risks of data derivation and regulatory contamination.** Models can infer sensitive attributes that were never collected, and unlawfully collected training data can taint every model trained on it. *Example:* a purchasing model infers pregnancy from shopping patterns, creating a sensitive inference the company never collected.
- **Data retention and deletion management.** Deletion must reach raw data, derived datasets, embeddings, logs, and backups, and may require unlearning. *Example:* a deletion request covers the source table, but the vector index still returns the person's text until the embedding is removed.
- **Consent mechanisms for data collection and public data usage.** Consent is purpose-specific, and public availability does not equal permission to train. *Example:* a user consented to share photos for account recovery; that consent does not cover training a face model.

Regulatory contamination occurs when training data introduces obligations the organization did not plan for. If a dataset contains personal data collected without a lawful basis, every model trained on it inherits that problem, and removing the data later may not remove its influence on the model.

Intellectual property issues have three parts. Training data may be copyrighted, and the legal status of training on copyrighted material varies by jurisdiction and is actively litigated; the exam is unlikely to require a legal ruling, but it will test awareness of the risk. Model outputs may reproduce training material. Ownership of generated content and of fine-tuned models depends on the contract and jurisdiction. Fair use is a legal doctrine specific to some jurisdictions and should be treated as a question for counsel.

Retention and deletion must cover training data, derived artifacts such as embeddings and fine-tuned weights, logs of prompts and outputs, and backups. A deletion request may require removing a person's data from every location where it persists, including vector stores. Consent mechanisms cover collection, use for training, and use of public data. Consent for one purpose does not cover another, and public availability of data does not automatically make it free to train on.

**Exam angles.** Know that personal data in training sets creates obligations that persist into the model, and that deletion requests reach embeddings and logs too. Know that consent is purpose-specific.

**Sources.** Privacy and Security for Large Language Models (Lin) covers privacy in LLMs. Building an Anonymization Pipeline (Arbuckle, El Emam) gives practical privacy engineering, relevant to retention and deletion.

### 2.5 Managing Third-Party and AI Supply Chain Risks


**What to know.** Third-party AI risk is assessed through due diligence: the provider's security controls, data handling and retention terms, model update practices, incident history, certifications, and subprocessors. Ask where data is processed, whether prompts are used for training, and how the provider notifies customers of model changes.

**Clarifications and examples.**

- **Third-party AI due diligence and provider security controls.** Assess provider security, data handling, subprocessors, model update practices, and incident history. *Example:* a questionnaire reveals the provider uses customer prompts to improve its model by default; the customer must negotiate an opt-out or reject the service.
- **Procurement controls, security SLAs, and incident notification rights.** Contracts set the baseline for response and disclosure. *Example:* a clause requiring notice of a model data breach within 72 hours lets the customer meet its own notification obligations.
- **AI component dependency tracking (SBOM, AIBOM).** An SBOM lists software components; an AIBOM extends that to models, datasets, and training dependencies. *Example:* when a serialization library vulnerability is disclosed, the AIBOM shows which deployed models loaded through it.
- **Shared responsibility models.** Provider and customer split security duties. Misunderstanding the split is a common incident root cause. *Example:* the provider secures the serving infrastructure; the customer must still secure its prompts, retrieval permissions, and output handling.
- **Data center security considerations (TEEs, confidential computing).** Trusted execution environments isolate code and data in hardware-protected enclaves; confidential computing extends this to data in use. *Example:* a customer runs inference inside a TEE so that the cloud operator cannot read the model weights or prompts. *Verify* current vendor support.

Procurement controls set the contractual baseline. A security SLA defines availability, response times, and support. Incident notification rights require the provider to tell you about incidents within a set time, which matters because you cannot respond to an incident you do not know about. Audit rights and data return or deletion terms at exit belong in the contract.

Dependency tracking uses an SBOM (software bill of materials) for software components and an AIBOM (AI bill of materials) that extends the idea to models, datasets, training pipelines, and hardware dependencies. An AIBOM answers which model version, which dataset snapshot, and which fine-tuning adapter are in production, which is essential when a vulnerability is disclosed in one of them.

Shared responsibility models divide security duties between provider and customer. A hosted model provider typically secures the infrastructure and the model serving layer, while the customer secures its data, prompts, access control, outputs, and how it integrates the model. Misunderstanding this boundary is a common root cause of incidents, so the exam may ask who owns a given control.

Data center security considerations include Trusted Execution Environments, which isolate code and data in hardware-protected enclaves, and confidential computing, which extends that protection to data in use. These matter when model weights or sensitive inputs must be protected from the infrastructure operator.

**Exam angles.** Expect questions asking who is responsible for a control under a shared responsibility model, and which contract clause addresses a risk. Know that an AIBOM is needed to respond to a dependency vulnerability quickly.

**Sources.** Software Supply Chain Security (Crossley) covers SBOMs and dependency integrity. Security Architecture for Hybrid Cloud (Buckwell, Van daele, Horst) covers the infrastructure side of shared responsibility.

### 2.6 Enforcing Accountability, Human Oversight, and Auditing


**What to know.** Human-in-the-loop means a human approves each decision before it takes effect. Human-on-the-loop means the system acts while a human monitors and can override. The choice depends on consequence and reversibility. High-stakes decisions in healthcare or criminal justice typically warrant human-in-the-loop; high-volume, low-stakes, reversible actions may suit human-on-the-loop.

**Clarifications and examples.**

- **Human-in-the-Loop (HITL) and Human-on-the-Loop (HOTL) oversight.** HITL requires approval before action; HOTL allows action with monitoring and override. *Example:* a drug-dosing recommendation requires HITL approval; a spam filter that moves messages to quarantine with a daily review is HOTL.
- **Intervention, override, and sign-off authorities.** These must be named roles with documented authority to stop or change a system. *Example:* the on-call security lead has written authority to suspend a model endpoint without waiting for a committee.
- **Shadow AI detection and management.** Detect unsanctioned tools through network telemetry, browser inventories, and expense reviews, then bring usage under governance. *Example:* a browser extension inventory reveals a summarization tool that employees use with contracts; the response is an approved alternative plus a policy, not only a ban.
- **Governance artifacts (model documentation, decision logs, exception records).** Model cards describe a model; decision logs record outputs and reasons; exception records document approved deviations with owners and expiry. *Example:* an exception allowing a legacy model to run without subgroup testing expires in 90 days and requires compensating monitoring.
- **AI interaction labeling (synthetic content, deepfake disclosure).** Users must be told when they interact with AI or view synthetic content. *Example:* a customer service avatar discloses it is an AI, and generated product images carry a visible or machine-readable label.
- **Internal and external audits (compliance, bias, drift, business outcomes).** Internal audits are run by the organization; external audits by independent assessors, often needed for certification. *Example:* an external auditor samples decision logs to check whether the bias thresholds were enforced in production, not just documented.

Intervention, override, and sign-off authority must be explicit. The exam is likely to test whether a named role has authority to stop a deployment, override an output, or approve a release. Authority without a documented procedure is weak in an incident, and procedures without authority are ignored.

Shadow AI detection looks for unsanctioned tools through network and endpoint monitoring, expense and license reviews, browser extension inventories, and staff surveys. The aim is to bring usage under governance, not only to punish it. A ban that drives use underground increases risk.

Governance artifacts include model documentation such as model cards, decision logs that record what a system decided and why, and exception records that document approved deviations from policy. Exception records should have an owner, an expiry date, and compensating controls.

AI interaction labeling discloses when content is synthetic, such as watermarking or labeling AI-generated images, or disclosing that a person is speaking with a chatbot. Deepfake disclosure is a notable case: the disclosure obligation protects people who might otherwise be deceived.

Audits examine compliance with policy and regulation, bias and fairness, drift, and whether the system achieves its business outcomes. Internal audits are performed by the organization; external audits by independent assessors, often required for certification. Audit evidence must be reproducible, which connects back to non-determinism in Domain 1.

**Exam angles.** Know when HITL is appropriate and that override authority must be named. Expect questions about what evidence an audit requires, such as decision logs and model documentation, and about how to find shadow AI.

**Sources.** Principles of AI Governance and Model Risk Management (Sayles) covers oversight and model validation. Beyond the Algorithm (Santos, Radanliev) covers accountability and transparency.

### 2.7 Developing AI Security Education and Awareness


**What to know.** AI operators need competence matched to their role. A data scientist needs to know poisoning and privacy techniques, an analyst reviewing AI output needs to recognize hallucination and manipulation, and an executive needs to know accountability and reporting duties. Skills assessments compare required competence against actual competence, and gap analyses set training priorities from the difference.

**Clarifications and examples.**

- **Skills assessments and gap analyses for AI operator competence.** Compare required competence per role with actual competence and prioritize training by the gap. *Example:* data scientists pass a poisoning quiz, but the MLOps team fails the question on model signing; the training priority is clear.
- **Role-based AI security and ethics training programs.** Training should match how each role uses AI. *Example:* customer service staff learn to spot prompt-injection attempts in customer messages; developers learn secure tool integration.
- **Metrics for training program effectiveness and risk-aware culture.** Measure behavior change, such as fewer policy violations or more early escalations, not completion rates alone. *Example:* the number of AI-related concerns raised early by staff rises after training, which is a stronger signal than a 100% completion rate.

Role-based programs deliver the right content to the right group. Generic awareness training is weaker than training tied to how people actually use AI in their jobs, including what data they may enter into external tools.

Training effectiveness is measured through behavior, not attendance. Useful metrics include reduction in policy violations, rate of shadow AI discovered, quality of incident reports, phishing or prompt-injection simulation results, and participation in governance reviews. A risk-aware culture is evidenced by people raising concerns early, not by completion rates.

**Exam angles.** Expect a question asking how to measure whether training worked. The strongest answer uses behavioral indicators, not completion rates.

**Sources.** The ISC2 Code of Professional Conduct is relevant to responsibilities of professionals who train others. Defensive Security Handbook (Brotherston, Berlin, Reyor) covers operational practices that training should reinforce.

---

## Diagrams

### Figure 2.1: EU AI Act risk tiers (simplified)

```mermaid
flowchart TD
  A["AI system in scope"] --> B{"Prohibited practice under Article 5?"}
  B -->|Yes| U["Unacceptable: prohibited"]
  B -->|No| C{"Listed high-risk use or safety component?"}
  C -->|Yes| H["High risk: conformity, documentation, human oversight"]
  C -->|No| D{"Interacts with people or generates content?"}
  D -->|Yes| L["Limited risk: transparency duties"]
  D -->|No| M["Minimal risk: no specific obligations"]
  style U fill:#fdd
  style H fill:#fed
```

*A simplified decision path, not legal advice. Use the Act and EUR-Lex for classification, including the Article 5 prohibitions and Annex III high-risk list.*

### Figure 2.2: NIST AI RMF function relationships

```mermaid
flowchart TD
  G["GOVERN: policies, roles, risk culture (cross-cutting)"] -.-> M["MAP: context and risks"]
  G -.-> ME["MEASURE: analyze, benchmark, monitor"]
  G -.-> MA["MANAGE: prioritize and respond"]
  M --> ME --> MA
  MA -->|feedback| M
```

*Govern is cross-cutting and supports the other three. Map, Measure, and Manage run in a loop per system, with feedback from Manage back to Map.*

### Figure 2.3: Reassessment triggers

```mermaid
flowchart LR
  T1["Model update or retraining"] --> R["Reassess risk tier and controls"]
  T2["Drift detected in production"] --> R
  T3["New user population or use context"] --> R
  T4["New or changed data source"] --> R
  T5["Vulnerability disclosed in a dependency"] --> R
  T6["Serious incident"] --> R
  R --> D["Documented decision: approve, restrict, or retire"]
```

*Events that should send a deployed system back through risk assessment. Each trigger changes risk or impact, not only the code.*

## Key terms

- **AI governance.** The policies, roles, and decision rights an organization uses to direct and control AI systems across their lifecycle. It differs from IT governance because models are probabilistic, change without code changes, and create fairness and societal risks.
- **AI use-case inventory.** A central register of every AI system with its owner, purpose, data, risk tier, and status. It is the primary way to find shadow AI and scope governance.
- **Shadow AI.** Any AI use that is not in the approved inventory, including unsanctioned SaaS tools, browser extensions, and locally run models.
- **EU AI Act.** Binding EU law that classifies AI systems by risk: unacceptable (prohibited), high (conformity and oversight duties), limited (transparency duties), and minimal (few requirements), with separate duties for general-purpose models.
- **NIST AI Risk Management Framework (AI RMF).** A voluntary framework organized into Govern, Map, Measure, and Manage. Govern is cross-cutting and sets the conditions the other three rely on.
- **ISO/IEC 42001.** A certifiable management-system standard for AI covering policy, roles, risk treatment, and continual improvement. Certification does not by itself prove compliance with the EU AI Act.
- **GDPR.** EU law governing personal data, including lawful basis, purpose limitation, data subject rights, and automated decision-making. It can apply to organizations outside the EU.
- **Policy, standard, and procedure.** A three-level hierarchy: policy states principles and scope, standards set mandatory requirements, and procedures describe the steps used to meet them.
- **Responsible AI.** Principles such as fairness, reliability and safety, privacy and security, inclusiveness, transparency, and accountability, each operationalized with an owner, a metric, and a test.
- **Algorithmic bias.** Systematic error that produces unfair outcomes for a group, entering through historical data, representation gaps, measurement proxies, or aggregation.
- **Fairness metric.** A measurable criterion for comparable outcomes across groups. Metrics often conflict, so choosing one is a documented, approved value decision.
- **Transparency.** Disclosing that AI is in use, what it does, and its limits. It is not the same as explainability.
- **Explainability.** Providing reasons for an output that a human can evaluate. Post-hoc explanations approximate the model's reasoning and can mislead.
- **Risk tier.** A classification based on human impact, reversibility, autonomy, regulation, and technical complexity that sets the required controls and approval level.
- **Blast radius.** How far an error or compromise can spread, including through connected systems and downstream decisions.
- **Risk treatment.** Avoid, reduce, transfer, or accept. For AI these become concrete controls, contractual terms, or a signed exception.
- **Reassessment trigger.** A change that requires a fresh risk review, such as a model update, drift, a new population, a new data source, a vulnerability disclosure, or an incident.
- **Human-in-the-loop (HITL).** A person approves each consequential decision before it takes effect.
- **Human-on-the-loop (HOTL).** The system acts while a person monitors and can override. It suits high-volume, reversible actions.
- **Model card.** Standard documentation of a model's purpose, data, evaluation, limits, and intended and prohibited uses.
- **Exception record.** Documented approval of a deviation from policy, with an owner, an expiry date, and compensating controls.
- **AIBOM.** An AI bill of materials listing models, datasets, adapters, prompts, software, and hardware dependencies, extending the SBOM idea to AI artifacts.
- **Shared responsibility model.** The division of security duties between a provider and a customer. Controls the provider does not cover remain the customer's.
- **Trusted execution environment (TEE).** A hardware-protected enclave that isolates code and data during processing, supporting confidential computing.
- **Regulatory contamination.** Obligations inherited by every model trained on data that was collected or used unlawfully.
- **AI interaction labeling.** Disclosing that a user is interacting with AI or that content is synthetic, including deepfake disclosure.

## Common misconceptions

- **Misconception:** ISO/IEC 42001 certification proves EU AI Act compliance. **Correction:** 42001 certifies an AI management system, not conformity with the Act. The Act's obligations are separate and use-specific.
- **Misconception:** The NIST AI RMF is mandatory. **Correction:** It is voluntary guidance. The EU AI Act and GDPR create legal obligations.
- **Misconception:** The GDPR only applies to organizations based in the EU. **Correction:** It can apply to any organization that processes EU residents' personal data or is otherwise subject to EU law.
- **Misconception:** Publicly available data can be used for training without restriction. **Correction:** Public availability is not a lawful basis or a license. Consent, contract, law, or another basis is still required, and licenses may forbid training.
- **Misconception:** Consent for one purpose covers later training. **Correction:** Consent is purpose-specific. Training needs its own basis and notice.
- **Misconception:** Deleting the source records removes the person's data from the model. **Correction:** Trained weights, embeddings, logs, and backups can retain it. Deletion may require unlearning or retraining.
- **Misconception:** Overall accuracy proves the model is fair. **Correction:** Aggregate accuracy can hide group-level error. Fairness is measured per group against a documented metric.
- **Misconception:** Human-in-the-loop means a person glances at the output. **Correction:** It means real authority, time, and information to stop or change the decision, with the intervention logged.
- **Misconception:** Banning shadow AI solves it. **Correction:** Bans drive use underground. The durable fix is an approved alternative plus discovery, policy, and governance.
- **Misconception:** A model approved once stays approved. **Correction:** Approval is tied to a context. Updates, drift, new populations, new data, and vulnerabilities require reassessment.

## Grounding sources

- NIST AI 100-1, AI Risk Management Framework 1.0 (released January 26, 2023): four functions and voluntary status, confirmed through secondary coverage at jdsupra.com and casrai.org. Govern described as cross-cutting. Its GenAI Profile is NIST AI 600-1 (July 2024).
- EU AI Act risk tiers (unacceptable, high, limited, minimal): confirmed across several secondary guides, including seers.ai and scytale.ai. Prohibitions applied from February 2, 2025; GPAI from August 2025.
- EU AI Act timeline: several sources report that the Digital Omnibus amended high-risk deadlines (to December 2027 for Annex III and August 2028 for Annex I per one source) and that Regulation (EU) 2026/1744 entered into force July 27, 2026. Sources conflict on details, so verify on EUR-Lex.
- ISC2 AI Security Pilot Exam domain 2 (AI Governance, Ethics, Risk, and Compliance, 17%): per the outline coverage and isc2.org insights.
- Not re-verified in this revision: ISO/IEC 42001 clause content, GDPR articles, and the ISC2 Code of Ethics canons. Check the ISC2 Code of Ethics PDF directly.

**Deep analysis.** Governance questions reward precision about who decides and when. The EU AI Act is binding law with specific obligations; NIST AI RMF is voluntary guidance for risk management; ISO/IEC 42001 is a certifiable management system. A common trap is answering a legal-obligation question with a voluntary framework. Reassessment is a recurring theme: model updates, drift, new populations, new data sources, and new vulnerabilities each justify revisiting the approval. The correct response always adds an accountable owner, a documented decision, or a reassessment trigger.

Governance differs from IT governance because AI systems are probabilistic, models change without code changes, training data is a governed asset, and harms include fairness and societal effects. Policy hierarchy matters: a top-level AI policy states principles and scope; standards set mandatory requirements; procedures describe steps. A centralized use-case inventory is the main way to find shadow AI and scope governance. Organizational roles include the Chief AI Officer (executive accountability), AI Champions (promote practice), and the AI Ethics Officer (advises on sensitive use). The exam may test whether a role owns a decision or only advises on it. Accountability should sit with a named owner, not a committee.

**Deep analysis.** Responsible AI principles (fairness, reliability, safety, privacy, inclusiveness, transparency) are principles to be operationalized, not checkboxes. Each needs a measurable test or control. Algorithmic bias mitigation and fairness across protected groups: bias can enter through historical data, representation gaps, measurement proxies, and aggregation. Mitigation happens before, during, or after training, and metrics can conflict. Transparency discloses that AI is used and its limits; explainability gives reasons for an output that a human can evaluate. Post-hoc explanation methods can be misleading; intrinsically interpretable models are easier to justify but may be less accurate. Systemic impacts include environmental cost, labor effects, market concentration, and information ecosystem effects. Sustainability and societal tradeoffs are considerations to weigh and document.

Algorithmic bias enters at several points: historical bias (present in the data because the world was unequal), representation bias (some groups underrepresented in training data), measurement bias (proxy reflects a group difference rather than the true target), and aggregation bias (one model applied to groups that need different models). Mitigation can happen before training (rebalancing, collecting better data), during training (fairness constraints), or after (adjusting thresholds per group, subject to legal limits). Fairness metrics often conflict with one another, so choosing a metric is a value-laden decision that should be documented and approved, not left to the data science team alone.

Transparency and explainability are related but different. Transparency is about disclosing that AI is in use, what it does, and its limits. Explainability is about providing reasons for an output that a human can evaluate. A common pattern is a model that performs well overall but poorly for one group; the best answer usually involves measuring performance by group, documenting the tradeoff, and involving stakeholders, rather than simply retraining. Know the difference between transparency and explainability.

**Deep analysis.** AI risk quantification starts with mapping the system: who uses it, what decisions it informs, what data it touches, what it can change, and what happens when it fails. Risks are scored on likelihood and impact, with AI-specific factors added such as model opacity, degree of automation, and potential for scale. An error in an automated system used by millions has a different blast radius from a single bad recommendation. Impact assessments evaluate effects on people; blast-radius analysis asks how far an error or compromise can spread, including through connected systems. For autonomous action, the assessment must also cover reversibility: whether an action can be undone, and how quickly.

Use-case risk tiers based on human impact and technical complexity: higher human impact (employment, credit, health, legal) and higher unpredictability raise the tier. Technical complexity raises tier when behavior is hard to predict, such as with autonomous agents or systems that learn online. Tiers determine the required controls, review depth, and approval level. Risk treatment options are the familiar four: avoid, reduce, transfer, or accept. For AI these map to concrete controls such as restricting the use case, adding human review, adding monitoring, contracting for liability, or accepting residual risk with documented sign-off.

Reassessment triggers force a fresh review when conditions change: model update or retraining, detected behavioral drift, a new vulnerability disclosure in a dependency, a change in the data source, expansion to a new user group, or a serious incident. A system that was approved once is not approved forever. Know that tiering drives the depth of control.

**Deep analysis.** Regulated and sensitive data types include PII, PHI, financial data, and export-controlled technical data. Each carries its own legal regime, and AI systems can create new regulated data, such as inferences about health or creditworthiness derived from ordinary inputs. This is risk of data derivation: a model can reveal sensitive attributes that were never collected. Regulatory contamination occurs when training data introduces obligations the organization did not plan for. If a dataset contains personal data collected without a lawful basis, every model trained on it inherits that problem, and removing the data later may not remove its influence on the model.

Intellectual property issues have three parts: training data may be copyrighted, and the legal status varies by jurisdiction and is actively litigated; model outputs may reproduce training material; ownership of generated content and of fine-tuned models depends on the contract and jurisdiction. Fair use is a legal doctrine specific to some jurisdictions. Retention and deletion must cover training data, derived artifacts such as embeddings and fine-tuned weights, logs of prompts and outputs, and backups. Consent mechanisms cover collection, use for training, and use of public data. Consent for one purpose does not cover another, and public availability of data does not automatically make it free to train on. Know that personal data in training sets creates obligations that persist into the model, and that deletion requests reach embeddings and logs too. Know that consent is purpose-specific.

**Deep analysis.** Third-party AI risk is assessed through due diligence: the provider's security controls, data handling and retention terms, model update practices, incident history, certifications, and subprocessors. Ask where data is processed, whether prompts are used for training, and how the provider notifies customers of model changes. Procurement controls, security SLAs, and incident notification rights set the contractual baseline. An SBOM lists software components; an AIBOM extends that to models, datasets, and training dependencies. Shared responsibility models divide security duties between provider and customer. Misunderstanding the split is a common incident root cause. Data center security considerations include Trusted Execution Environments (TEEs) and confidential computing, which isolate code and data in hardware-protected enclaves.

Know that an AIBOM is needed to respond to a dependency vulnerability quickly. Expect questions asking who is responsible for a control under a shared responsibility model, and which contract clause addresses a risk. Know that a SOC 2 report covers the stated scope only; services outside that scope are not covered.

**Deep analysis.** Human-in-the-loop (HITL) means a human approves each decision before it takes effect; Human-on-the-loop (HOTL) means the system acts while a human monitors and can override. High-stakes decisions in healthcare or criminal justice typically warrant HITL; high-volume, low-stakes, reversible actions may suit HOTL. Intervention, override, and sign-off authorities must be named roles with documented authority to stop or change a system. Shadow AI detection looks for unsanctioned tools through network telemetry, browser inventories, and expense reviews, then brings usage under governance. A ban that drives use underground increases risk.

Governance artifacts include model documentation (model cards), decision logs (record what a system decided and why), and exception records (document approved deviations with owners and expiry). Model cards describe a model's purpose, data, evaluation, limits, and intended/prohibited uses. Exception records should have an owner, an expiry date, and compensating controls. AI interaction labeling (synthetic content, deepfake disclosure) discloses when users interact with AI or view synthetic content. Internal and external audits examine compliance with policy and regulation, bias and fairness, drift, and whether the system achieves its business outcomes. Audit evidence must be reproducible, which connects back to non-determinism in Domain 1.

Know when HITL is appropriate and that override authority must be named. Expect questions about what evidence an audit requires, such as decision logs and model documentation, and about how to find shadow AI. Know that authority without a documented procedure is weak in an incident, and procedures without authority are ignored.

**Deep analysis.** AI operators need competence matched to their role. A data scientist needs to know poisoning and privacy techniques, an analyst reviewing AI output needs to recognize hallucination and manipulation, and an executive needs to know accountability and reporting duties. Skills assessments compare required competence against actual competence, and gap analyses set training priorities from the difference. Role-based AI security and ethics training programs deliver the right content to the right group. Generic awareness training is weaker than training tied to how people actually use AI in their jobs.

Training effectiveness is measured through behavior, not attendance. Useful metrics include reduction in policy violations, rate of shadow AI discovered, quality of incident reports, prompt-injection simulation results, and participation in governance reviews. A risk-aware culture is evidenced by people raising concerns early, not by completion rates. Expect a question asking how to measure whether training worked; the strongest answer uses behavioral indicators, not completion rates.

## Practice questions (ISC2 style)

Choose the BEST answer. Difficulty tags are for pacing practice.

**Q1 (Easy)** Which AI risk framework is voluntary and organized around the functions Govern, Map, Measure, and Manage?

A. NIST AI Risk Management Framework
B. EU AI Act
C. GDPR
D. A regulatory certification scheme required in the EU

**Q2 (Easy)** Under the EU AI Act, a government social scoring system is classified as which risk tier?

A. Minimal risk
B. Limited risk
C. High risk
D. Unacceptable risk

**Q3 (Medium)** A company operates a customer-facing chatbot in the EU. Which obligation most directly applies to the chatbot itself?

A. Full conformity assessment as a high-risk system
B. Registration of the training dataset in a public database
C. Transparency: users must be informed they are interacting with an AI system
D. Prohibition on any customer data processing

**Q4 (Medium)** Which description of the NIST Govern function is MOST accurate?

A. It is a per-system red team activity
B. It is a cross-cutting function that establishes policies, accountability, and risk culture, and enables Map, Measure, and Manage
C. It produces the technical metrics used in testing
D. It covers decommissioning only

**Q5 (Medium)** A credit-scoring model was approved for one customer segment. Product now wants to deploy it to a new segment with different demographics. What is the BEST action?

A. Trigger reassessment, since a new population can change impact, fairness, and risk tier
B. Proceed, because the approval covers the model
C. Retrain the model and skip further review
D. Notify customers only after launch

**Q6 (Hard)** A model satisfies demographic parity but shows unequal error rates across groups. What is the BEST response?

A. Select whichever metric the data science team prefers
B. Document the tradeoff between fairness metrics, have an accountable owner decide with stakeholders in context, and measure the outcome
C. Remove the sensitive attribute and consider the problem solved
D. Report only the metric that passes

**Q7 (Hard)** A SaaS LLM vendor's terms allow it to use customer prompts for training unless the customer opts out. Who is accountable for the risk of that data use?

A. The vendor alone, because it controls the service
B. No one, because the data is anonymized
C. The customer, which must verify contract terms and govern whether its data may be used this way
D. The regulator, which pre-approves all vendor terms

**Q8 (Medium)** The organization discovers employees using unapproved AI tools with customer data. What is the BEST first step?

A. Ban all AI tools immediately
B. Ignore it because the tools are popular
C. Delete the employees' accounts
D. Discover the usage through monitoring and surveys, bring it into the inventory, then apply risk-based governance

**Q9 (Medium)** An AI policy states "AI must be fair," a second document sets maximum subgroup error rates, and a third describes how to run the fairness test and who signs off. Which document is the standard?

A. The first, because it states the principle
B. The second, because it sets mandatory measurable requirements
C. The third, because it defines the test procedure
D. None, because fairness cannot be standardized

**Q10 (Medium)** A lender tells applicants that an AI reviewed their application and provides the top three factors behind the decision. Which pairing is CORRECT?

A. The disclosure is transparency; the factors are explainability
B. Both the disclosure and the factors are transparency
C. The disclosure is explainability; the factors are transparency
D. Both the disclosure and the factors are explainability

**Q11 (Medium)** An agent can issue refunds up to $50 without review. A configuration error removes the cap, and the agent can now refund any amount. Which assessment MOST directly captures the resulting risk?

A. An algorithmic bias assessment
B. A differential privacy impact assessment
C. A blast-radius and reversibility analysis
D. A copyright and licensing review

**Q12 (Medium)** A retailer's model infers pregnancy likelihood from purchase patterns, a fact customers never provided. Which risk does this BEST illustrate?

A. Model inversion of training records
B. Data derivation creating sensitive inferences
C. Training data poisoning
D. Copyright contamination

**Q13 (Medium)** A vulnerability is disclosed in a model serialization library. Which artifact MOST quickly shows which deployed models are affected?

A. A software bill of materials limited to operating-system packages
B. A model card describing intended use
C. A data protection impact assessment
D. An AIBOM linking models, datasets, training code, and dependencies

**Q14 (Hard)** A system recommends drug dosages, and a pharmacist must approve each recommendation before it is dispensed. Which oversight model is this, and why?

A. Human-in-the-loop, because approval precedes the action
B. Human-on-the-loop, because a human monitors the system
C. Human-on-the-loop, because the system acts first
D. Fully autonomous, because the system generates the recommendation

**Q15 (Medium)** After role-based AI security training, which metric BEST indicates that the program changed behavior?

A. A 100% course completion rate
B. Higher training satisfaction scores
C. More staff reporting AI concerns early and fewer policy violations
D. More training hours delivered per employee

## Answers and rationale

**Q1 (Easy) answer: A.** The NIST AI RMF (NIST AI 100-1, January 2023) is voluntary and not sector-specific. The EU AI Act is binding law, and the GDPR governs personal data.

**Q2 (Easy) answer: D.** Social scoring by public authorities is among the prohibited unacceptable-risk practices, banned from February 2, 2025.

**Q3 (Medium) answer: C.** Chatbots fall under limited-risk transparency duties. Conformity assessment applies to high-risk systems, which a generic customer chatbot usually is not.

**Q4 (Medium) answer: B.** NIST describes Govern as cross-cutting and foundational. Map, Measure, and Manage are typically applied per system, while Govern runs across the organization.

**Q5 (Medium) answer: A.** Reassessment triggers include changes in population and use context, not only model updates. Approval is tied to the context it was granted in.

**Q6 (Hard) answer: B.** Fairness metrics can conflict, so the choice is a value-laden governance decision. Removing a sensitive attribute does not remove proxy bias, and cherry-picking metrics is a governance failure.

**Q7 (Hard) answer: C.** Under shared responsibility, the customer remains accountable for its data governance decisions, including whether to accept a vendor's data-use terms. Vendor anonymization claims must be verified.

**Q8 (Medium) answer: D.** Discovery and inventory precede enforcement. A blanket ban often drives use underground, increasing risk.

**Q9 (Medium) answer: B.** In the policy hierarchy, the policy states principles, the standard sets mandatory measurable requirements, and the procedure describes how to meet them. A principle alone is not testable, and a procedure does not set the threshold.

**Q10 (Medium) answer: A.** Transparency discloses that AI is in use and its limits; explainability gives reasons a human can evaluate. The top factors are an explanation, not merely a disclosure.

**Q11 (Medium) answer: C.** Blast radius asks how far an error can spread, and reversibility asks whether the action can be undone. Removing a refund cap increases both, which a bias or privacy assessment would not capture directly.

**Q12 (Medium) answer: B.** Data derivation creates sensitive attributes that were never collected. Inversion reconstructs training records, poisoning corrupts training data, and copyright contamination concerns unlawful training material.

**Q13 (Medium) answer: D.** An AIBOM records models, datasets, training code, frameworks, and dependencies, so a library disclosure can be traced to affected deployments. An OS-only SBOM, a model card, or a privacy assessment does not map the dependency.

**Q14 (Hard) answer: A.** Human-in-the-loop means a person approves before the action takes effect. Monitoring after the fact is human-on-the-loop, and generating a recommendation is not the same as acting autonomously.

**Q15 (Medium) answer: C.** Behavioral indicators such as earlier reporting and fewer violations show changed practice. Completion, satisfaction, and hours measure activity, not whether the training reduced risk.