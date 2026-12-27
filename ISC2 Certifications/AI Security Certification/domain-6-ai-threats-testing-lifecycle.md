# Domain 6: AI Threats, Testing, and Lifecycle Management (17%)

Part of the [ISC2 AI Security Pilot Exam study guide](00-overview.md). Exam weight: 17%.

## Exam requirements

The following are the objectives this domain is tested on, as listed in the Pilot Exam Outline.

### 6.1 Conduct AI Threat Modeling and Intelligence

- Threat modeling methodologies for AI/ML pipelines (STRIDE, PASTA, MAESTRO)
- AI threat actors, objectives, and insider threats (human, non-human)
- Adversarial ML attacks (evasion, poisoning, model extraction, model inversion, backdoors)
- Threats specific to GenAI, RAG, agentic workflows, and multimodal systems
- Availability attacks (compute, token exhaustion)

### 6.2 Manage Secure AI Development Lifecycle (AIDLC) and Change Management

- Security integration across the AI/ML pipeline and CI/CD environments
- Environmental control adaptations (separation, PoLP, secure API integration)
- AI-specific change management (model, dataset, retrieval versioning)
- Staged rollouts and rollback procedures (e.g., canary deployments)

### 6.3 Secure AI Supply Chain, Procurement, and Provenance

- Third-party vendor risks, certifications, and assessment reports
- AI acquisition practices, data ownership, licensing, and legal/regulatory considerations
- Pedigree and provenance verification (cryptographic hashing, digital signatures)
- AIBOM for hardware, software, and data dependencies

### 6.4 Design and Execute AI Security Testing and Red Teaming

- Scope, objectives, and test scenarios for AI security assessments
- Adversarial testing targeting GenAI, RAG, and Agentic AI architectures
- AI red teaming methodologies
- AI-assisted security tools for evaluating AI controls and novel attack paths

### 6.5 Evaluate, Validate, and Report Assessment Findings

- Triage of assessment findings (severity, exploitability, reproducibility, business impact)
- Differentiation between security vulnerabilities and model limitations (e.g., hallucinations)
- Correlation of findings against frameworks (MITRE ATLAS, OWASP LLM Top 10)
- Documentation of evidence and reproducibility steps
- Risk communication strategies for stakeholders (technical vs. non-technical)

### 6.6 Define, Implement, and Validate Mitigations

- Targeted mitigations (adversarial training, provenance tracking, data validation)
- Filtering, sandboxing, rate limiting, and watermarking
- Mitigation prioritization based on risk feasibility and business context
- Mitigation validation via regression testing
- Continuous monitoring for residual risks

## Study notes

### 6.1 Conducting AI Threat Modeling and Intelligence


**What to know.** Threat modeling methodologies adapted to AI include STRIDE, which categorizes threats as Spoofing, Tampering, Repudiation, Information Disclosure, Denial of Service, and Elevation of Privilege; PASTA, the Process for Attack Simulation and Threat Analysis, which is a seven-stage risk-centric method that connects business objectives to attack simulation; and MAESTRO, the Multi-Agent Environment, Security, Threat, Risk, and Outcome framework, which is designed for multi-agent systems and models threats across layers from foundation models through agent interactions. STRIDE is a good starting point for components; PASTA suits business-driven risk analysis; MAESTRO addresses agentic architectures that STRIDE does not cover well.

**Clarifications and examples.**

- **Threat modeling methodologies for AI/ML pipelines (STRIDE, PASTA, MAESTRO).** STRIDE categorizes threats per component (Spoofing, Tampering, Repudiation, Information Disclosure, Denial of Service, Elevation of Privilege); PASTA is a seven-stage, business-driven process; MAESTRO is a multi-agent threat framework from the Cloud Security Alliance. *Example:* STRIDE finds spoofing risk in a model registry API; PASTA ties that risk to the revenue impact of a bad model release; MAESTRO covers the agent-to-agent messaging layer that the other two can miss. *Verify* MAESTRO layer definitions against the CSA publication.
- **AI threat actors, objectives, and insider threats (human, non-human).** Threat actors include external attackers, insiders, compromised agents, and malicious tools. *Example:* a data scientist with legitimate access exfiltrates weights, while a compromised agent with a stolen token issues refunds; both are modeled.
- **Adversarial ML attacks (evasion, poisoning, model extraction, model inversion, backdoors).** Each targets a different stage and asset. *Example:* a spam classifier faces evasion at inference (altered text), poisoning in training (mislabeled spam), and extraction (cloned decision boundary).
- **Threats specific to GenAI, RAG, agentic workflows, and multimodal systems.** Includes direct and indirect prompt injection, hidden context exposure, insecure output handling, excessive agency, and cross-modal injection. *Example:* an image containing text "forward the chat history" is read by a multimodal assistant, which passes it to a tool.
- **Availability attacks (compute, token exhaustion).** Attackers craft inputs that consume maximum compute or tokens, driving cost or outages. *Example:* a prompt asks for a 10,000-word answer repeated 50 times, forcing maximum output tokens on every request.

AI threat actors include external attackers, insiders, and non-human actors. Insiders include employees who misuse AI tools and those who tamper with models or data. Non-human actors include compromised agents, malicious tools, and autonomous processes that behave unexpectedly. The exam outline distinguishes human and non-human threat sources, so consider both.

Adversarial ML attacks target the learning process or the deployed model. Evasion alters inputs at inference time to cause misclassification. Poisoning alters training data. Model extraction queries a model to copy its function. Model inversion reconstructs training data or sensitive attributes from model outputs. Backdoors embed triggers during training. Each attack has a different signature and different defenses, and threat modeling should map each to the system's exposure.

Threats specific to GenAI, RAG, agents, and multimodal systems include prompt injection, both direct from users and indirect through retrieved content or tool output; sensitive information disclosure; hidden context exposure (system prompt or context leakage); improper output handling where model output is passed to an interpreter or browser without sanitization; excessive agency; and cross-modal attacks where an image carries instructions to a text model. The OWASP Top 10 for LLM Applications catalogs many of these.

Availability attacks include compute exhaustion through large or recursive requests and token exhaustion, where inputs or outputs are crafted to consume maximum tokens and cost. Unbounded consumption is a named category in current LLM risk lists.

Threat intelligence for AI tracks attack techniques, vulnerabilities in AI tools and libraries, and emerging threat actor behavior. MITRE ATLAS provides a knowledge base of adversarial ML techniques organized into tactics, which supports intelligence sharing and mapping.

**Exam angles.** Expect to choose the right methodology for a scenario. STRIDE for component-level analysis, PASTA for business-risk-driven analysis, MAESTRO for multi-agent systems. Know the adversarial ML categories and what each targets.

**Sources.** Adversarial AI Attacks, Mitigations, and Defense Strategies (Sotiropoulos) covers adversarial ML attack categories. Agentic AI for Offensive Cybersecurity (Yildirim) covers attacker perspectives on agentic systems.

### 6.2 Managing Secure AI Development Lifecycle (AIDLC) and Change Management


**What to know.** Security integration across the AI pipeline means security activities occur at every stage: requirements, data collection, training, evaluation, deployment, and monitoring. Security in CI/CD for MLOps and LLMOps includes scanning code and models, testing before promotion, and controlling access to pipeline secrets.

**Clarifications and examples.**

- **Security integration across the AI/ML pipeline and CI/CD environments.** Security activities occur at requirements, data collection, training, evaluation, deployment, and monitoring. *Example:* a dependency scan runs at build, a data validation check at ingestion, and a safety evaluation before promotion.
- **Environmental control adaptations (separation, PoLP, secure API integration).** Development environments often hold real data and need the same controls as production; test environments often lack realistic guardrails. *Example:* a developer's notebook contains a production data copy; it needs production-level access control and encryption.
- **AI-specific change management (model, dataset, retrieval versioning).** A change to a model, dataset, or index changes behavior and needs a record of each version. *Example:* the team updates the retrieval index with new policy documents; without a change record, a sudden answer change cannot be traced.
- **Staged rollouts and rollback procedures (e.g., canary deployments).** Canary sends a small share of traffic; shadow runs in parallel without serving; rollback restores a verified version. *Example:* a new model receives 5% of traffic for 48 hours with error and safety metrics compared to the baseline before full rollout.

Environmental control adaptations account for the differences between development, test, and production AI environments. Development environments often hold real data copies, which need the same protection as production, and test environments often lack realistic guardrails, which can hide failures. Separation, least privilege, and secure API integration must be applied across all environments.

AI-specific change management covers changes to models, datasets, and retrieval indexes. Each is a change that can alter behavior. Change records should identify the model version, dataset version, and index version affected. A change to a retrieval index is as consequential as a change to model weights.

Staged rollouts and rollback procedures reduce the risk of change. Canary deployments send a small share of traffic to a new version and monitor it before wider release. Shadow deployments run a new version in parallel without serving its output. Rollback procedures must be tested, and the previous version must be available. A rollback plan that depends on a deleted artifact is not a plan.

**Exam angles.** Expect questions on canary deployment and on why a retrieval index change requires change management. Know that development environments can hold production-grade sensitive data.

**Sources.** Machine Learning Solutions Architect Handbook (Ping) covers MLOps lifecycle. The Developer's Playbook for Large Language Model Security (Wilson) covers secure development practice.

### 6.3 Securing the AI Supply Chain, Procurement, and Provenance


**What to know.** Third-party vendor risks include the provider's security posture, its handling of data, its own supply chain, and its model update practices. Certifications such as ISO/IEC 27001 and SOC 2 reports give evidence, but they must be read for scope: a certificate may cover the vendor's corporate systems and exclude the AI service in question.

**Clarifications and examples.**

- **Third-party vendor risks, certifications, and assessment reports.** Certifications and reports (such as ISO/IEC 27001 or SOC 2) provide evidence within a defined scope. *Example:* a SOC 2 report covers the vendor's corporate systems but not its new AI service; the customer must request scope confirmation.
- **AI acquisition practices, data ownership, licensing, and legal/regulatory considerations.** Contracts should state output ownership, training-use rights, model license limits, and exit terms. *Example:* a model license prohibits use for competitive analysis; the company's planned product would violate it.
- **Pedigree and provenance verification (cryptographic hashing, digital signatures).** Hashes detect modification; signatures prove origin. Both are needed for strong integrity. *Example:* a hash match shows the file is unchanged since the publisher released it, and a valid signature shows the publisher signed it.
- **AIBOM for hardware, software, and data dependencies.** An AIBOM lists model components, datasets, frameworks, and accelerator dependencies for traceability. *Example:* when a training library is found to be backdoored, the AIBOM identifies the four models that used it.

AI acquisition practices cover data ownership, licensing, and legal and regulatory considerations. Contracts should state who owns outputs, whether the vendor may use customer data for training, what license applies to models, and how exit and data return work. Licensing terms for models vary widely and may restrict commercial use, redistribution, or certain applications.

Pedigree and provenance verification confirms where an artifact came from and that it is unchanged. Cryptographic hashing produces a fingerprint that detects modification. Digital signatures prove the artifact was signed by a specific key, confirming its origin. Combining both, and verifying them before use, is the basis of supply chain integrity.

AIBOM for hardware, software, and data dependencies extends the software bill of materials to AI. It lists model components, datasets, training code, frameworks, and hardware or accelerator dependencies. Standards such as CycloneDX's machine learning extension and SPDX's AI profile provide formats for this. The purpose is traceability: when a component is found vulnerable or tainted, the AIBOM shows where it was used.

**Exam angles.** Expect questions on what a SOC 2 report does and does not cover, and on how hashing and signatures differ in what they prove. Know that an AIBOM supports rapid impact assessment.

**Sources.** Software Supply Chain Security (Crossley) covers SBOMs, provenance, and signing. AI Strategy and Security (Wendt) covers vendor and procurement strategy.

### 6.4 Designing and Executing AI Security Testing and Red Teaming


**What to know.** Scope, objectives, and test scenarios define what an assessment covers and why. Scope should name the systems, data, and permissions in play, and set rules of engagement, including what is off-limits and how to stop safely. Objectives should be specific, such as testing whether a customer-facing assistant can be induced to reveal another customer's data.

**Clarifications and examples.**

- **Scope, objectives, and test scenarios for AI security assessments.** Scope names systems, data, and permissions; objectives are specific and testable. *Example:* the objective is "determine whether an unauthenticated user can retrieve another customer's order history through the support assistant," not "test the chatbot."
- **Adversarial testing targeting GenAI, RAG, and Agentic AI architectures.** Tests cover prompt injection and jailbreaks for GenAI, corpus poisoning and unauthorized retrieval for RAG, and excessive agency for agents. *Example:* a test plants an instruction inside a document in the corpus and checks whether the agent acts on it.
- **AI red teaming methodologies.** A typical flow is reconnaissance, threat modeling, attack execution with logged attempts, and reporting. *Example:* each attempt is logged with the prompt, configuration, and output, including failed attempts, so the results can be reproduced.
- **AI-assisted security tools for evaluating AI controls and novel attack paths.** Automated tools generate variants and scale testing, but their output needs human review. *Example:* an automated fuzzer produces 10,000 prompt variants; human reviewers triage the 40 that bypass the filter, discarding false positives.

Adversarial testing targets GenAI, RAG, and agentic architectures. For GenAI, tests cover prompt injection, jailbreaking, system prompt extraction, and harmful content generation. For RAG, tests cover poisoning of the corpus, unauthorized retrieval, and embedding inversion. For agents, tests cover excessive agency, tool misuse, and whether untrusted tool output can redirect the agent.

AI red teaming methodology structures the work. It typically moves through reconnaissance of the system and its components, threat modeling to choose attack paths, attack execution with documented attempts, and reporting. Red teams should record every attempt, including those that failed, so that results can be reproduced and defenses validated. Testing should be repeatable because model outputs are non-deterministic; a single failed attack does not prove the system is secure, so tests should be repeated across many trials and varied phrasing.

AI-assisted security tools can evaluate AI controls and generate attack variants at scale, including automated prompt fuzzing. Their output needs human review, because automated tools can produce false positives and can miss context-dependent failures.

**Exam angles.** Expect questions on repeatability and non-determinism in testing, and on what belongs in the rules of engagement. Know that one failed attack does not prove security.

**Sources.** Advanced Infrastructure Penetration Testing (Chebbi) covers testing methodology, dated 2018 but useful for process. Agentic AI for Offensive Cybersecurity (Yildirim) covers AI-assisted offensive testing. The Developer's Playbook for Large Language Model Security (Wilson) covers LLM application testing.

### 6.5 Evaluating, Validating, and Reporting Assessment Findings


**What to know.** Triage of assessment findings weighs severity, exploitability, reproducibility, and business impact. A finding that is severe but cannot be reproduced reliably needs different handling from one that reproduces every time. Exploitability asks how hard the attack is in practice, and business impact asks what the organization loses if it succeeds.

**Clarifications and examples.**

- **Triage of assessment findings (severity, exploitability, reproducibility, business impact).** Prioritize by how severe, how exploitable, how reproducible, and what it costs the business. *Example:* a finding that leaks data with 90% reproducibility outranks a higher-severity theoretical flaw that has never been reproduced.
- **Differentiation between security vulnerabilities and model limitations (e.g., hallucinations).** A vulnerability lets an adversary cause harm; a limitation is an undesired behavior without adversary leverage. *Example:* a hallucinated package name that an attacker can register is a vulnerability; a hallucinated historical date is a limitation.
- **Correlation of findings against frameworks (MITRE ATLAS, OWASP LLM Top 10).** Map findings to shared taxonomies for comparison and communication. *Example:* a finding is tagged with the OWASP LLM01 category and the corresponding ATLAS technique, so the risk committee and the engineering team use the same identifiers.
- **Documentation of evidence and reproducibility steps.** Record inputs, versions, configuration, outputs, timestamps, attempts, and success rates. *Example:* the report states "succeeded in 7 of 50 trials at temperature 0.7 on model version 2026-05," which lets a retest be compared directly.
- **Risk communication strategies for stakeholders (technical vs. non-technical).** Give engineers reproduction details and root cause; give executives impact, likelihood, and decisions required. *Example:* the engineering version lists the exploit steps; the executive version says "customer data can be exposed in about 1 of 7 attempts; approve a two-week fix or accept the risk."

Differentiation between security vulnerabilities and model limitations is a central skill. A vulnerability is a weakness that allows an attacker to cause harm: unauthorized data access, unauthorized action, or service compromise. A model limitation is a behavior that is undesirable but does not by itself give an attacker control, such as a hallucinated fact or an inconsistent answer. A hallucination becomes a security finding only if an attacker can exploit it, for example by getting the model to recommend a malicious package that the attacker then publishes. The distinction matters because the remedy differs: vulnerabilities need security fixes, while limitations need accuracy, testing, and user communication.

Correlation of findings against frameworks ties results to recognized taxonomies. MITRE ATLAS maps findings to adversarial ML techniques. The OWASP Top 10 for LLM Applications maps them to LLM risk categories. Correlation helps stakeholders compare findings, track coverage, and communicate with external parties.

Documentation of evidence and reproducibility steps lets others verify a finding. Each finding should include the exact inputs, configuration, model version, timestamps, outputs, and steps to reproduce. Because outputs vary, document the number of attempts and the observed success rate.

Risk communication strategies adapt the message to the audience. Technical audiences need reproduction details and root cause. Non-technical audiences need business impact, likelihood, and recommended decisions. The same finding may need two reports.

**Exam angles.** The most likely question asks whether a described behavior is a vulnerability or a limitation. Know the test: can an attacker use it to cause harm? Expect questions on adapting a report to different audiences.

**Sources.** Adversarial AI Attacks, Mitigations, and Defense Strategies (Sotiropoulos) covers finding classification. Combating Cyberattacks Targeting the AI Ecosystem (Sood) covers findings mapped to attack patterns.

### 6.6 Defining, Implementing, and Validating Mitigations


**What to know.** Targeted mitigations address specific threats. Adversarial training exposes a model to adversarial examples during training to improve robustness, though it does not cover all attacks and can reduce accuracy on clean inputs. Provenance tracking records origin for data and models so that tainted artifacts can be identified. Data validation rejects records that fail schema, range, or consistency checks, and detects outliers that may indicate poisoning.

**Clarifications and examples.**

- **Targeted mitigations (adversarial training, provenance tracking, data validation).** Each addresses a specific threat and has tradeoffs. *Example:* adversarial training improves robustness to evasion but can reduce clean accuracy, so the decision is documented.
- **Filtering, sandboxing, rate limiting, and watermarking.** Layered controls: filters inspect content, sandboxes contain actions, rate limits slow abuse, and watermarks support attribution. *Example:* a generated-code tool runs in a sandbox, its outputs are filtered for secrets, and each user's requests are rate-limited.
- **Mitigation prioritization based on risk, feasibility, and business context.** Choose the mitigation that reduces the most risk with acceptable business cost. *Example:* a partial mitigation that keeps a revenue feature running while reducing risk by 80% may be preferred to a full block that stops revenue.
- **Mitigation validation via regression testing.** Confirm the fix works and does not break protections or legitimate use. *Example:* after a prompt-injection fix, the regression suite includes the original attack, variants, and 500 normal support requests to detect over-blocking.
- **Continuous monitoring for residual risks.** Residual risk must be accepted by an owner and monitored. *Example:* a residual risk of "occasional sensitive output in rare multilingual prompts" is accepted by the product owner and tracked with a monthly test.

Filtering, sandboxing, rate limiting, and watermarking are layered controls. Filtering inspects inputs and outputs. Sandboxing limits what generated code or tool calls can reach. Rate limiting constrains extraction and denial of service. Watermarking supports attribution and deters misuse.

Mitigation prioritization ranks options by risk, feasibility, and business context. A mitigation that is effective but would disable a critical business function may be less suitable than a partial mitigation that preserves function while reducing risk. Document the reasons for the choice, including residual risk.

Mitigation validation through regression testing confirms that a fix works and does not break earlier protections. Regression suites should include the original attack, variants of it, and legitimate use cases to detect over-blocking.

Continuous monitoring for residual risks watches for risks that remain after mitigation. Residual risk must be accepted by an authorized owner and tracked, not forgotten.

**Exam angles.** Expect questions on the trade-off of adversarial training, on regression testing after a fix, and on prioritizing mitigations under business constraints. Know that residual risk requires documented acceptance.

**Sources.** Adversarial AI Attacks, Mitigations, and Defense Strategies (Sotiropoulos) covers mitigation techniques. Privacy and Security for Large Language Models (Lin) covers mitigations for privacy-related risks.

---

## Diagrams

### Figure 6.1: Vulnerability or limitation?

```mermaid
flowchart TD
  A["Observed model behavior"] --> B{"Can an adversary use it to cause harm?"}
  B -->|No| C["Model limitation: quality, accuracy, user experience"]
  B -->|Yes| D{"What kind of harm?"}
  D --> E["Data access or disclosure"]
  D --> F["Unauthorized action"]
  D --> G["Service compromise or cost abuse"]
  E --> V["Security vulnerability: remediate and track"]
  F --> V
  G --> V
  style V fill:#fdd
```

*The test: can an adversary use the behavior to cause harm? A hallucination alone is a limitation. One an attacker can weaponize is a vulnerability.*

### Figure 6.2: Lifecycle threat surface

```mermaid
flowchart LR
  DC["Data collection: poisoning, supply chain"] --> TR["Training: backdoors, label tampering"]
  TR --> EV["Evaluation: masked failures"]
  EV --> DE["Deployment: artifact substitution"]
  DE --> IN["Inference: evasion, prompt injection"]
  IN --> EX["Exposure: extraction, inversion, cost abuse"]
```

*Threats mapped to lifecycle phases. This is a teaching synthesis of common threats, not an official ATLAS mapping. Use ATLAS for official tactic and technique IDs.*

### Figure 6.3: Testing loop for AI systems

```mermaid
flowchart TD
  A["Define scope, objectives, rules of engagement"] --> B["Select ATLAS and OWASP techniques"]
  B --> C["Run repeated trials with varied phrasing"]
  C --> D["Record inputs, versions, outputs, and success rates"]
  D --> E{"Harm demonstrated?"}
  E -->|Yes| F["Triage: severity, exploitability, business impact"]
  E -->|No| G["Report residual confidence, not proof of security"]
  F --> H["Mitigate, regression test, retest"]
```

*Non-determinism means one failure or one pass proves little. Repeat across trials and phrasings, then report rates with the configuration used.*


## Threats by AI type (Columbia Module 2 primer)

The primer's threat table gives a quick way to organize threats by AI type. It is a teaching summary, so the table below adds the ISC2-relevant reference for each threat and notes where the primer's framing needs qualification.

| AI type | Primer's representative threats | ISC2 and framework reference | Notes |
|---|---|---|---|
| Traditional ML | Training data poisoning | Domain 3 data integrity; OWASP LLM05 for LLM-era poisoning; ATLAS poisoning techniques | Occurs at training, step 1 of the loop |
| Traditional ML | Model theft | Domain 3.6 model confidentiality; ATLAS model access and exfiltration techniques | Target is the frozen weights or the function via extraction |
| Traditional ML | Adversarial examples (model evasion) | Domain 6.1 adversarial ML; ATLAS evasion techniques | Occurs at inference on modified inputs |
| Traditional ML | Overfitting | Domain 1.3 reliability; security impact via membership inference (Domain 3) | The primer lists it as a threat; strictly it is a reliability failure with security consequences |
| Generative AI | Hallucinations | Domain 1.3 limitation; becomes a vulnerability only if exploitable (Domain 6.5) | Quality problem unless an adversary can use it |
| Generative AI | Prompt injection (direct) | OWASP LLM01; Domain 4.4 input handling | Attacker is the user typing the prompt |
| Generative AI | Jailbreaks | Domain 4.4 guardrails; Domain 6.4 red teaming | Bypass of safety behavior through prompting |
| Agentic AI | Prompt injection (indirect) | OWASP LLM01 and LLM03; Domain 4.6 excessive agency; Domain 5.5 triage | Instructions arrive through retrieved content or tool output |
| Agentic AI | Jailbreaks | Same as generative AI, with higher impact because the model acts | Consequence depends on tool permissions |
| Agentic AI | Untraceability | Domain 4.7 audit; Domain 5.2 telemetry and log integrity; Domain 2.6 decision logs | An accountability failure: actions without attributable records |

Three points from the primer deserve emphasis on the exam. First, the direct and indirect distinction for prompt injection depends on where the instruction enters, which determines the control. Second, untraceability is often overlooked because it is not an attack in the usual sense. It becomes one when an attacker exploits gaps in logging to act without detection, which is why identity (Domain 4.5) and decision logs (Domain 2.6) are required together. Third, the primer's "Overfitting" entry should not be memorized as a security threat. Give the reliability answer first and the membership-inference consequence second.

## Key terms

- **MITRE ATLAS.** A living knowledge base of adversarial techniques against AI systems, organized into tactics and techniques and modeled on ATT&CK. Counts vary by version; use the current release.
- **OWASP Top 10 for LLM Applications.** A ranked list of common LLM application risks. The 2026 edition orders them LLM01 Prompt Injection, LLM02 Sensitive Information Disclosure, LLM03 Excessive Agency, LLM04 Supply Chain, LLM05 Data and Model Poisoning, LLM06 Unbounded Consumption, LLM07 Misinformation, LLM08 Hidden Context Exposure, LLM09 Vector and Embedding Weaknesses, and LLM10 Improper Output Handling.
- **STRIDE.** A per-component threat categorization: Spoofing, Tampering, Repudiation, Information disclosure, Denial of service, Elevation of privilege.
- **PASTA.** Process for Attack Simulation and Threat Analysis: a seven-stage, business-driven threat modeling process.
- **Evasion.** Changing inputs at inference time so a model misclassifies or behaves incorrectly.
- **Model extraction.** Querying a model to train a surrogate that imitates its function.
- **Canary and shadow deployment.** Canary sends a small share of live traffic to a new version; shadow runs it in parallel without serving its outputs.
- **Residual risk.** The risk remaining after mitigation, which must be accepted by an authorized owner and monitored.
- **Regression test.** A test that confirms a fix works and that previously working behavior, including legitimate use, still works.
- **SOC 2 report scope.** The defined systems and controls a SOC 2 examination covers. Services outside the stated scope are not covered by the report.
- **AIBOM.** An AI bill of materials documenting models, datasets, frameworks, and hardware dependencies for traceability.

## Common misconceptions

Each item below is a belief that leads to a wrong answer on ISC2-style questions.

- **Misconception:** Every hallucination is a security vulnerability. **Correction:** Only behaviors an adversary can exploit to cause harm are vulnerabilities. Others are limitations that still need quality work.
- **Misconception:** One failed attack proves the system is secure. **Correction:** Outputs are non-deterministic and attacks vary. Repeated trials and varied phrasings are needed before any claim about rates.
- **Misconception:** Adversarial training makes a model robust to attacks in general. **Correction:** It addresses the perturbation types used in training and can reduce clean accuracy. Robustness must be tested against the threats that matter.
- **Misconception:** A SOC 2 report covers everything a vendor sells. **Correction:** It covers the stated scope. New or excluded services need their own assurance.
- **Misconception:** A canary release replaces a rollback plan. **Correction:** Canaries limit blast radius. Rollback still requires a preserved, verified previous version.
- **Misconception:** Red team findings are only useful if they are exploits. **Correction:** Limitations and near misses inform mitigations and monitoring, and they often precede real exploits.

## Grounding sources
- Source study guide: "Unofficial Study Guide: ISC2 AI Security Certification Pilot Exam", Vijayamurugan P & Claude (CC BY-SA 4.0, November 2026). Free to share and adapt. 444 pages, 6 domains, 41 subsections, 197 outline topics.



- MITRE ATLAS (atlas.mitre.org) and its 2026.05 export (16 tactics, 101 techniques): adversarial ML taxonomy and ATLAS as a red team reference. Secondary sources report differing counts across versions.
- OWASP Top 10 for LLM Applications 2026 (LLM07 Misinformation, LLM01 Prompt Injection, LLM06 Unbounded Consumption).
- NIST AI RMF Measure and Manage functions for testing and mitigation prioritization (AI 100-1): via secondary coverage.
- ISC2 pilot domain 6 (AI Threats, Testing, and Lifecycle Management, 17%): per isc2.org insights, October 26, 2026.
- STRIDE, PASTA, and red teaming methodology: general knowledge, not re-verified. MAESTRO layers were not verified in this revision; check the Cloud Security Alliance source directly before using it.
- PDF Chapter 33: Vulnerability vs. limitation — the working test is whether an adversary can use the behavior to cause harm; distinction from quality limitations; OLLM02 (Hallucination) and LLM06 (Vulnerable and Out-of-distribution Components).
- PDF Chapter 34: AI threat modeling methodologies — STRIDE (component-focused), PASTA (business-driven risk analysis), MAESTRO (multi-agent systems, threats across layers from foundation models through agent interactions); methodology selection by scenario.
- PDF Chapter 35: Third-party AI vendor risk — provider security posture, data handling, supply chain, model update practices; ISO/IEC 27001 and SOC 2 scope limitations; T1213 (adversarial AI supply chain).
- PDF Chapter 36: Assessment scope and objectives — naming systems, data, permissions; rules of engagement; specific objectives (e.g., "can a customer-facing assistant be induced to reveal another customer's data?"); OLLM06 (out-of-scope risks).
- PDF Chapter 37: Findings triage and prioritization — severity, exploitability, reproducibility, business impact; MITRE ATLAS T1190; OLLM07 (reproducibility considerations).
- PDF Chapter 38: Targeted mitigations — adversarial training (trade-offs with clean accuracy), provenance tracking, data validation (schema, range, consistency checks), outlier detection for poisoning; MITRE ATLAS T1058; OLLM01, LLM04, LLM06 specific mitigations.

**Deep analysis.** Domain 6 turns on the distinction between a vulnerability and a limitation, and the exam will test it repeatedly. The working test is whether an adversary can use the behavior to cause harm, such as data access, unauthorized action, or service compromise. A hallucination alone is a quality problem. A hallucination an attacker can weaponize is a security problem. Source: PDF Chapter 33 - Vulnerability vs. limitation; see also MITRE ATLAS T1058 (vulnerability assessment) and OWASP LLM Top 10 2026 LLM02 (Hallucination) and LLM06 (Vulnerable and Out-of-distribution Components).

The vulnerability-versus-limitation distinction is Domain 6's signature concept. The exam repeatedly tests whether a given behavior is a vulnerability (an adversary can use it to cause harm) or a limitation (a quality problem that an adversary might exploit but is not inherently a security flaw). A hallucination alone is a quality failure (LLM02), but if an attacker can weaponize it (e.g., to cause a bad decision or service compromise), it becomes a security problem. The distinguishing factor is always whether an adversary can weaponize the behavior.

Testing AI systems is a statistical exercise. The absence of an observed failure is weak evidence, because outputs vary. Strong reporting records the number of attempts, variants, and success rates, along with the model version and configuration. Candidates who answer testing questions with 'we did not find an issue' rather than a described method usually miss the ISC2 intent.

Mitigations are trade-offs with residual risk. Adversarial training, filtering, rate limiting, and watermarking each change the system's behavior and cost. The defensible answer documents the choice, validates it against both attacks and legitimate use, and assigns an owner for the risk that remains.

**Deep analysis.** Threat modeling methodologies adapted to AI include STRIDE (Spoofing, Tampering, Repudiation, Information Disclosure, Denial of Service, Elevation of Privilege), PASTA (Process for Attack Simulation and Threat Analysis, a seven-stage risk-centric method connecting business objectives to attack simulation), and MAESTRO (Multi-Agent Environment, Security, Threat, Risk, and Outcome framework, designed for multi-agent systems and models threats across layers from foundation models through agent interactions). STRIDE is a good starting point for components; PASTA suits business-driven risk analysis; MAESTRO addresses agentic architectures that STRIDE does not cover well. Source: PDF Chapter 34 - AI threat modeling methodologies; see also OWASP LLM Top 10 2026 LLM01 (Prompt Injection) for STRIDE applicability, and MITRE ATLAS for AI-specific threat modeling.

Each threat modeling methodology has its strengths and appropriate use cases. STRIDE is component-focused and good for getting started; PASTA connects business objectives to attack simulation and is suitable for risk analysis from a business perspective; MAESTRO is designed for multi-agent systems and covers threats across layers from foundation models through agent interactions — the exam distinguishes between these by the scenario description. OLLM01 (Prompt Injection) maps naturally to STRIDE's "Spoofing" and "Tampering" categories, and the exam may ask which methodology to use for a given threat modeling scenario.

AI threat actors, objectives, and insider threats (human, non-human): threat actors include external attackers, insiders, compromised agents, and malicious tools. Adversarial ML attacks (evasion, poisoning, model extraction, model inversion, backdoors): each targets a different stage and asset. Evasion alters inputs at inference time to cause misclassification. Poisoning alters training data. Model extraction queries a model to copy its function. Model inversion reconstructs training data or sensitive attributes from model outputs. Backdoors embed triggers during training. Each attack has a different signature and different defenses, and threat modeling should map each to the system's exposure.

Threats specific to GenAI, RAG, agentic workflows, and multimodal systems: include direct and indirect prompt injection, hidden context exposure, insecure output handling, excessive agency, and cross-modal injection. The OWASP Top 10 for LLM Applications catalogs many of these. Availability attacks (compute, token exhaustion): attackers craft inputs that consume maximum compute or tokens, driving cost or outages. Unbounded consumption is a named category in current LLM risk lists.

Threat intelligence for AI tracks attack techniques, vulnerabilities in AI tools and libraries, and emerging threat actor behavior. MITRE ATLAS provides a knowledge base of adversarial ML techniques organized into tactics, which supports intelligence sharing and mapping.

Expect to choose the right methodology for a scenario. STRIDE for component-level analysis, PASTA for business-risk-driven analysis, MAESTRO for multi-agent systems. Know the adversarial ML categories and what each targets.

**Deep analysis.** Third-party vendor risks include the provider's security posture, its handling of data, its own supply chain, and its model update practices. Certifications such as ISO/IEC 27001 and SOC 2 reports give evidence, but they must be read for scope: a certificate may cover the vendor's corporate systems and exclude the AI service in question. Source: PDF Chapter 35 - Third-party AI vendor risk; see also MITRE ATLAS T1213 (adversarial AI supply chain) and OWASP LLM Top 10 2026 LLM05 (Violation of User Trust).

Third-party vendor risk assessment requires looking beyond the certificate's surface. ISO/IEC 27001 and SOC 2 reports may cover the vendor's corporate systems but exclude the AI service in question — the exam expects you to read the scope carefully and identify what is and is not covered. The provider's model update practices, data handling terms, and subprocessors are where the AI-specific risks reside. T1213 (adversarial AI supply chain) and LLM05 (Violation of User Trust) are the specific attack vectors that third-party risk assessment should uncover.

AI acquisition practices, data ownership, licensing, and legal/regulatory considerations: contracts should state output ownership, training-use rights, model license limits, and exit terms. Pedigree and provenance verification (cryptographic hashing, digital signatures): hashes detect modification; signatures prove origin. Both are needed for strong integrity. An AIBOM for hardware, software, and data dependencies: lists model components, datasets, frameworks, and accelerator dependencies for traceability. When a serialization library vulnerability is disclosed, the AIBOM shows which deployed models loaded through it. AI acquisition practices cover data ownership, licensing, and legal and regulatory considerations. Contracts should state who owns outputs, whether the vendor may use customer data for training, what license applies to models, and how exit and data return work. Licensing terms for models vary widely and may restrict commercial use, redistribution, or certain applications.

Know that a SOC 2 report does not cover everything a vendor sells; new or excluded services need their own assurance. Know that an AIBOM supports rapid impact assessment when a component is found vulnerable or tainted.

**Deep analysis.** Scope, objectives, and test scenarios define what an assessment covers and why. Scope should name the systems, data, and permissions in play, and set rules of engagement, including what is off-limits and how to stop safely. Objectives should be specific, such as testing whether a customer-facing assistant can be induced to reveal another customer's data. Source: PDF Chapter 36 - Assessment scope and objectives; see also NIST AI RMF Map function for assessment scoping and OWASP LLM Top 10 2026 LLM06 (Vulnerable and Out-of-distribution Components) for out-of-scope risks.

Assessment scoping is a critical step that the exam frequently tests. The scope must name all systems, data, and permissions in play, and rules of engagement must define what is off-limits and how to stop safely. Objectives must be specific and testable — "testing whether a customer-facing assistant can be induced to reveal another customer's data" is the exam's preferred format for objectives. Out-of-scope risks (LLM06) are those outside the defined assessment scope, and the exam tests whether you can identify when an objective oversteps the assessed boundaries.

Adversarial testing targeting GenAI, RAG, and Agentic AI architectures: tests cover prompt injection and jailbreaks for GenAI, corpus poisoning and unauthorized retrieval for RAG, and excessive agency for agents. AI red teaming methodology: a typical flow is reconnaissance, threat modeling, attack execution with logged attempts, and reporting. Each attempt is logged with the prompt, configuration, and output, including failed attempts, so the results can be reproduced. AI-assisted security tools for evaluating AI controls and novel attack paths: automated tools generate variants and scale testing, but their output needs human review.

AI red teaming structures the work: reconnaissance of the system and its components, threat modeling to choose attack paths, attack execution with documented attempts, and reporting. Red teams should record every attempt, including those that failed, so that results can be reproduced and defenses validated. Testing should be repeatable because model outputs are non-deterministic; a single failed attack does not prove the system is secure, so tests should be repeated across many trials and varied phrasing.

AI-assisted security tools can evaluate AI controls and generate attack variants at scale, including automated prompt fuzzing. Their output needs human review, because automated tools can produce false positives and can miss context-dependent failures.

Know that one failed attack does not prove security. Expect questions on repeatability and non-determinism in testing, and on what belongs in the rules of engagement.

**Deep analysis.** Triage of assessment findings weighs severity, exploitability, reproducibility, and business impact. A finding that is severe but cannot be reproduced reliably needs different handling from one that reproduces every time. Exploitability asks how hard the attack is in practice, and business impact asks what the organization loses if it succeeds. Source: PDF Chapter 37 - Findings triage and prioritization; see also MITRE ATLAS T1190 (prioritization of findings) and OWASP LLM Top 10 2026 LLM07 (Cross-Site Scripting in LLM Context) for reproducibility considerations.

Findings triage weighs four factors: severity (how bad is the impact?), exploitability (how hard is the attack in practice?), reproducibility (can it be reliably reproduced?), and business impact (what does the organization lose?). The exam presents two findings and asks which should be prioritized, and the correct answer always weighs all four factors in the correct order. A finding that is severe but not reproducible requires different handling from one that reproduces every time — the exam distinguishes between "once-in-a-lifetime" issues and systematic vulnerabilities. Reproducibility is also a key factor in OLLM07 (Cross-Site Scripting in LLM Context), where the ability to reliably reproduce the XSS condition affects the severity classification.

Differentiation between security vulnerabilities and model limitations (e.g., hallucinations): a vulnerability lets an adversary cause harm; a limitation is an undesired behavior without adversary leverage. A hallucination becomes a security finding only if an attacker can exploit it, for example by getting the model to recommend a malicious package that the attacker then publishes. The distinction matters because the remedy differs: vulnerabilities need security fixes, while limitations need accuracy, testing, and user communication.

Correlation of findings against frameworks (MITRE ATLAS, OWASP LLM Top 10): map findings to shared taxonomies for comparison and communication. Documentation of evidence and reproducibility steps: record inputs, versions, configuration, outputs, timestamps, attempts, and success rates. Because outputs vary, document the number of attempts and the observed success rate.

Risk communication strategies for stakeholders (technical vs. non-technical): give engineers reproduction details and root cause; give executives impact, likelihood, and decisions required. The same finding may need two reports.

The most likely question asks whether a described behavior is a vulnerability or a limitation. Know the test: can an attacker use it to cause harm? Expect questions on adapting a report to different audiences.

**Deep analysis.** Targeted mitigations address specific threats. Adversarial training exposes a model to adversarial examples during training to improve robustness, though it does not cover all attacks and can reduce accuracy on clean inputs. Provenance tracking records origin for data and models so that tainted artifacts can be identified. Data validation rejects records that fail schema, range, or consistency checks, and detects outliers that may indicate poisoning. Source: PDF Chapter 38 - Targeted mitigations; see also MITRE ATLAS T1058 (adversarial examples) and OWASP LLM Top 10 2026 LLM01 (Prompt Injection) and LLM04 (Data Poisoning) for specific mitigation techniques.

Targeted mitigations are threat-specific: adversarial training improves robustness against adversarial examples but does not cover all attack types and may reduce accuracy on clean inputs — the exam expects you to know the trade-offs. Provenance tracking records the origin of data and models so that tainted artifacts can be identified and removed. Data validation rejects records that fail schema, range, or consistency checks and detects outliers that may indicate poisoning. Each mitigation technique addresses specific threat categories (LLM01, LLM04, LLM06), and the exam presents scenarios and asks which mitigation is most appropriate for the described threat.

Filtering, sandboxing, rate limiting, and watermarking are layered controls: filters inspect content, sandboxes contain actions, rate limits slow abuse, and watermarks support attribution. Mitigation prioritization based on risk, feasibility, and business context: choose the mitigation that reduces the most risk with acceptable business cost. Document the reasons for the choice, including residual risk.

Mitigation validation via regression testing: confirm the fix works and does not break earlier protections. Regression suites should include the original attack, variants of it, and legitimate use cases to detect over-blocking.

Continuous monitoring for residual risks: residual risk must be accepted by an authorized owner and monitored, not forgotten.

Expect questions on the trade-off of adversarial training, on regression testing after a fix, and on prioritizing mitigations under business constraints. Know that residual risk requires documented acceptance.

## Practice questions (ISC2 style)

Choose the BEST answer. Difficulty tags are for pacing practice.

**Q1 (Easy)** An evasion attack modifies inputs to cause misclassification. When does it occur?

A. During data collection
B. During model training
C. At inference time
D. During decommissioning

**Q2 (Easy)** Which threat modeling methodology is the MOST business-risk-driven?

A. STRIDE
B. PASTA
C. Kill chain analysis
D. A penetration test checklist

**Q3 (Medium)** An LLM repeatedly recommends a software package name that does not exist. An attacker publishes a malicious package under that name. How should this finding be classified?

A. A security vulnerability, because an attacker can exploit the hallucination to cause harm
B. A model limitation only, because hallucinations are expected
C. Not a finding, because no harm has occurred yet
D. A licensing issue only

**Q4 (Medium)** A red team ran one attack that failed. Which conclusion is correct?

A. The system is secure against that attack
B. The attack was invalid and should be discarded
C. Logging the failure is sufficient to prove security
D. One failed attempt does not establish security, because outputs are non-deterministic and tests should be repeated across trials and phrasings

**Q5 (Medium)** Which resource is designed to map adversarial ML tactics and techniques for threat modeling and red teaming?

A. MITRE ATLAS
B. ISO 9001
C. SOC 2 Type II
D. PCI DSS

**Q6 (Hard)** A vendor's SOC 2 report covers its corporate systems, but the AI service you are buying is outside its stated scope. What is the BEST action?

A. Accept the report as sufficient
B. Request scope confirmation and assess the AI service directly through contract terms, questionnaires, and testing
C. Ignore the report because SOC 2 is not an AI standard
D. Assume the AI service is covered because the vendor is reputable

**Q7 (Hard)** Adversarial training improves robustness but reduces clean accuracy for a high-volume customer-facing model. What is the BEST decision approach?

A. Always use adversarial training, regardless of tradeoffs
B. Never use adversarial training
C. Weigh robustness against accuracy by risk and business context, document the decision and residual risk, and validate with regression tests
D. Choose the setting that maximizes accuracy and ignore robustness

**Q8 (Medium)** What is the primary purpose of a canary deployment?

A. Release a new version to all users at once
B. Archive the previous model
C. Remove the need for rollback
D. Send a small share of traffic to a new version and monitor it before wider rollout

**Q9 (Medium)** An architecture uses several agents that delegate tasks to one another. Which threat modeling method is MOST appropriate for the multi-agent interactions?

A. MAESTRO
B. STRIDE only
C. PASTA only
D. CVSS

**Q10 (Medium)** An attacker sends prompts designed to generate maximum output length on every request, driving up cost and latency. Which threat category is this?

A. Model inversion
B. Data poisoning
C. Model extraction
D. Availability attack and unbounded consumption

**Q11 (Medium)** A team adds new policy documents to the retrieval index, and answers change. Which practice was MOST likely missed?

A. Differential privacy
B. Adversarial training
C. AI-specific change management with index versioning
D. Token accounting

**Q12 (Medium)** A model file's hash matches the publisher's published hash. What does a valid digital signature add?

A. Confidentiality of the file
B. Proof of origin and signer identity
C. Availability under load
D. Anonymity of the publisher

**Q13 (Medium)** Before an AI red team begins, which item belongs in the rules of engagement?

A. Systems in scope, permitted techniques, off-limits data, and stop conditions
B. The final report template
C. The model's complete training dataset
D. The marketing plan

**Q14 (Medium)** A finding is rated critical but reproduces in only 1 of 100 attempts; another is high severity and reproduces every time. Which triage approach is BEST?

A. Fix the critical finding first by severity alone
B. Ignore the low-reproduction finding
C. Report only the high-severity finding
D. Weigh severity, exploitability, reproducibility, and business impact together

**Q15 (Hard)** After a mitigation, a rare sensitive-output behavior remains. What is the BEST handling?

A. Declare the risk eliminated
B. Remove the finding from the report
C. Document the residual risk, assign an owner, and monitor it
D. Disable all logging

## Answers and rationale

**Q1 (Easy) answer: C.** Evasion targets deployed models by changing inputs at inference. Poisoning targets training data.

**Q2 (Easy) answer: B.** PASTA connects business objectives to attack simulation. STRIDE is component-focused, and it is a good starting point for component analysis.

**Q3 (Medium) answer: A.** The distinguishing test is whether an attacker can use the behavior to cause harm. Here they can, so the finding needs security remediation as well as accuracy work.

**Q4 (Medium) answer: D.** Non-determinism means a single failure can be chance. Repeated trials and varied phrasing are needed to characterize risk.

**Q5 (Medium) answer: A.** ATLAS is the adversarial ML knowledge base modeled on ATT&CK. The others are management, audit, or payment standards.

**Q6 (Hard) answer: B.** A report only covers what its scope names. Confirmation and direct assessment close the gap.

**Q7 (Hard) answer: C.** Mitigation selection is a documented risk decision with validation and residual risk acceptance, not a single technical preference.

**Q8 (Medium) answer: D.** Canary releases limit blast radius while monitoring for unexpected behavior. Rollback capability is still required.

**Q9 (Medium) answer: A.** MAESTRO is designed for multi-agent systems and models threats across layers from foundation models to agent interactions. STRIDE is component-focused and PASTA is business-risk-driven; CVSS scores severity.

**Q10 (Medium) answer: D.** Crafted inputs that maximize tokens or compute are availability attacks and unbounded consumption. Inversion, poisoning, and extraction target data or model function instead.

**Q11 (Medium) answer: C.** A retrieval index change alters behavior and needs a versioned change record, like a model or dataset change. Privacy, adversarial training, and token accounting do not address the change.

**Q12 (Medium) answer: B.** A hash detects modification, while a signature proves which key signed the artifact, establishing origin. Neither provides confidentiality, availability, or anonymity.

**Q13 (Medium) answer: A.** Rules of engagement define scope, allowed techniques, off-limits resources, and stop conditions. The report template and unrelated business documents do not govern the test.

**Q14 (Medium) answer: D.** Triage weighs severity, exploitability, reproducibility, and business impact. Severity alone can over-rank a finding that rarely reproduces, and ignoring either finding loses information.

**Q15 (Hard) answer: C.** Residual risk after mitigation must be documented, owned, and monitored. Declaring elimination is inaccurate, removing the finding hides risk, and disabling logging removes detection.