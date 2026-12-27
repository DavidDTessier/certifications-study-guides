# Domain 5: Secure AI Operations and Incident Response (19%)

Part of the [ISC2 AI Security Pilot Exam study guide](00-overview.md). Exam weight: 19%.

## Exam requirements

The following are the objectives this domain is tested on, as listed in the Pilot Exam Outline.

### 5.1 Establish AI SecOps Foundations and Operational Readiness

- Core security principles in AI operations (PoLP, SoD)
- AI operational roles and responsibilities (model owners, data owners)
- Release requirements (human override baselines, reject rate thresholds)
- Operational playbooks, runbooks, and tabletop simulations (e.g., data poisoning, model tampering)
- Configuration Management (CM), automated model updates, and configuration drift tracking

### 5.2 Monitor, Log, and Collect AI Security Telemetry

- AI telemetry data (prompts, completions, embeddings, tool calls, API traffic)
- AI event correlation across SIEM, SOAR, and threat intelligence pipelines
- Log integrity and evidence documentation
- Privacy-preserving telemetry masking
- Real-time monitoring of AI behavior, performance drift, and agent actions

### 5.3 Detect Runtime Threats, Misuse, and Compromises

- Runtime threat detection (inputs, prompts, retrieval chains, outputs, resource consumption)
- AI access and agency misuse (unauthorized identities, over-privileged agents)
- Secret exposure and tool execution anomalies
- AI asset and lifecycle integrity (data, knowledge bases, models, deployment pipelines)
- AI-driven security operations (UEBA, automated alert triage, threat hunting)

### 5.4 Manage AI Vulnerabilities and Asset Posture

- Model vulnerability and exposure registers
- Context and consequence prioritization
- Patch management for AI pipelines, dependencies, and open-source components
- Compensating controls and strict usage restrictions for legacy models
- Continuous AI security reviews and posture assurance metrics

### 5.5 Respond to and Contain AI Security Incidents

- AI-specific triage taxonomy (prompt injection, jailbreaking, data poisoning, model theft)
- Multi-disciplinary escalation paths (SecOps, MLOps, data science, legal, compliance)
- AI-specific containment actions (model rollback, endpoint isolation, rate limiting)
- Pipeline suspension and agent termination
- Preservation of investigative artifacts (model states, weights, configurations, dataset snapshots)

### 5.6 Investigate, Eradicate, and Perform Forensics on AI Incidents

- Attack kill chain reconstruction (data poisoning, untrusted tool outputs)
- Root Cause Analysis (RCA), forensics, and timeline tracking
- Threat actor attribution
- Threat eradication (data sanitization, model retraining, patching vulnerabilities)
- Safety regression testing prior to production reintroduction

### 5.7 Execute Recovery, Business Continuity (BC), and Post-Incident Reviews

- Recovery strategies (trusted model rollback, clean checkpoint restoration, vector-store recovery)
- AI circuit breakers and kill switches
- BC/DR plans and critical AI dependency mapping
- Post-incident reviews, lessons learned, and TTP register updates
- Secure decommissioning, disposal, and remediation (machine unlearning, model termination)

## Study notes

### 5.1 Establishing AI SecOps Foundations and Operational Readiness


**What to know.** AI SecOps applies security operations practices to AI systems. Core principles include least privilege and separation of duties, as in Domain 4, now applied to operational roles. Model owners are accountable for a model's behavior and approve changes; data owners are accountable for the data it uses. Operations staff keep it running; security staff monitor and respond. Clear assignment prevents the gap where each party assumes another is responsible.

**Clarifications and examples.**

- **Core security principles in AI operations (PoLP, SoD).** The same principles as Domain 4, applied to operational roles and runbook actions. *Example:* the on-call engineer can pause an endpoint but cannot change its approved model version without the model owner's approval.
- **AI operational roles and responsibilities (model owners, data owners).** The model owner is accountable for behavior and changes; the data owner for the data used. *Example:* when a retrieval source is changed, the data owner approves it and the model owner is notified, because the model's answers change.
- **Release requirements (human override baselines, reject rate thresholds).** A human override baseline states which outputs must be reviewed by a person; a reject-rate threshold states how often a filter may block output. *Example:* all loan decisions above a threshold require human review (override baseline), and the filter's expected reject rate is between 1% and 5% (threshold); a rate of 0.01% suggests the filter is not working.
- **Operational playbooks, runbooks, and tabletop simulations (data poisoning, model tampering).** Runbooks give step-by-step actions; tabletops rehearse decisions. *Example:* a tabletop exercise reveals that no one knows who can authorize taking a customer-facing model offline on a weekend.
- **Configuration Management, automated model updates, and configuration drift tracking.** Track the approved configuration and detect unapproved change. *Example:* a provider's automatic update changes the default temperature; drift tracking flags the new setting against the approved baseline.

Release requirements define what must be true before a model or agent goes live. Human override baselines specify the level of human intervention required, such as which output categories must be reviewed. Reject rate thresholds define the proportion of outputs that a filter or reviewer may reject; a threshold that is too high means the filter is not working, and one that is too low may mean it is blocking legitimate use. Release criteria should be documented and approved before launch.

Operational playbooks and runbooks give responders step-by-step guidance. Tabletop simulations rehearse scenarios such as data poisoning or model tampering on paper, testing decision-making and communication before a real event. Scenarios should include the non-technical parts: who decides to take a model offline, who informs legal, and who speaks to customers.

Configuration management tracks the intended configuration of models, prompts, tools, and infrastructure. Automated model updates must be controlled, since an automatic update from a provider can change behavior. Configuration drift tracking detects when a running system differs from its approved baseline, which may indicate tampering or an unapproved change.

**Exam angles.** Expect questions on what must be documented before release, and on the value of tabletop exercises. Know that automated updates from providers are a change-management issue.

**Sources.** Defensive Security Handbook, 2nd Ed. (Brotherston, Berlin, Reyor) is the main operations source. Hands-On Cybersecurity for Finance (Ozkaya, Aslaner) covers operational controls in a regulated setting.

### 5.2 Monitoring, Logging, and Collecting AI Security Telemetry


**What to know.** AI telemetry includes prompts, completions, embeddings, tool calls, and API traffic. Each has security value and privacy cost. Prompts and completions reveal intent and data exposure. Tool calls show what an agent did. Embeddings and API traffic show patterns such as systematic probing for extraction. Telemetry design must decide what to capture, how long to keep it, and who can read it.

**Clarifications and examples.**

- **AI telemetry data (prompts, completions, embeddings, tool calls, API traffic).** Each source reveals different things. Prompts show intent; completions show exposure; tool calls show actions; embeddings and traffic patterns show probing. *Example:* repeated near-identical prompts with small variations from one account suggest a systematic extraction attempt.
- **AI event correlation across SIEM, SOAR, and threat intelligence pipelines.** Correlate AI signals with identity and network signals. *Example:* an unusual prompt, a new tool call, and a token spike from the same identity within ten minutes correlate into one incident.
- **Log integrity and evidence documentation.** Logs must be tamper-evident and their handling documented for investigation or legal use. *Example:* log entries are hash-chained, and the export procedure is recorded so that the logs can be presented as evidence.
- **Privacy-preserving telemetry masking.** Mask or tokenize personal data in logs while keeping the security signal. *Example:* a log records that a prompt contained an email address, with the address masked, so analysts can measure exposure without storing the address.
- **Real-time monitoring of AI behavior, performance drift, and agent actions.** Establish baselines during testing and alert on deviation. *Example:* an agent that normally makes two database reads per task begins making 200; the monitor alerts and throttles it.

Event correlation across SIEM, SOAR, and threat intelligence pipelines turns separate signals into incidents. A suspicious prompt, an unusual tool call, and a spike in token use from the same identity may together indicate compromise. Correlation rules for AI should be designed around AI-specific signals, not only network and endpoint events.

Log integrity and evidence documentation ensure that logs can be trusted in investigation and legal proceedings. Integrity controls include write-once storage, cryptographic chaining or signing of log entries, and time synchronization. Documentation records how logs were collected, handled, and preserved.

Privacy-preserving telemetry masking removes or tokenizes personal data in logs while preserving the security signal. A log can record that a prompt contained a personal identifier without storing the identifier itself. This reduces the privacy risk of the logs themselves.

Real-time monitoring of AI behavior watches for performance drift, unexpected outputs, and agent actions that differ from expected patterns. Monitoring needs baselines to detect deviation, which means baselines must be established during testing and updated through approved change.

**Exam angles.** Know that telemetry must balance security value against privacy risk, and that prompts themselves can contain sensitive data. Expect questions on log integrity and on which telemetry signals reveal extraction attempts.

**Sources.** Defensive Security Handbook (Brotherston, Berlin, Reyor) covers SIEM and logging practice. Combating Cyberattacks Targeting the AI Ecosystem (Sood) covers AI-specific detection signals.

### 5.3 Detecting Runtime Threats, Misuse, and Compromises


**What to know.** Runtime threat detection watches each stage of the AI request path. Input monitoring detects prompt injection, jailbreak attempts, and anomalous inputs. Prompt monitoring includes checking whether a user is trying to override the system prompt. Retrieval chain monitoring inspects which documents were retrieved and whether they were expected, since poisoned documents may surface through unusual queries. Output monitoring checks for sensitive data, policy violations, and signs of manipulation. Resource consumption monitoring detects denial-of-service patterns and cost abuse.

**Clarifications and examples.**

- **Runtime threat detection (inputs, prompts, retrieval chains, outputs, resource consumption).** Monitor each stage of the request path. *Example:* retrieval logs show a document from an unexpected source was retrieved for a routine query, suggesting index poisoning.
- **AI access and agency misuse (unauthorized identities, over-privileged agents).** Detect use by unexpected identities and agents acting outside their role. *Example:* an agent with HR read access calls a finance tool it has never used before.
- **Secret exposure and tool execution anomalies.** Detect credentials appearing in outputs and tools behaving outside their function. *Example:* a reporting tool that normally queries a database begins making outbound network calls to an unknown host.
- **AI asset and lifecycle integrity (data, knowledge bases, models, deployment pipelines).** Detect changes to approved artifacts. *Example:* the hash of a deployed model file no longer matches the registry; the event is an integrity incident.
- **AI-driven security operations (UEBA, automated alert triage, threat hunting).** AI supports defenders through behavioral baselines, triage, and hunting. These tools need governance too, since they can be manipulated or can suppress real alerts. *Example:* an automated triage model learns to downgrade a pattern an attacker uses deliberately; periodic review of downgraded alerts catches it.

AI access and agency misuse includes unauthorized identities using AI services, and over-privileged agents taking actions beyond their task. Detection looks for an agent calling a tool it has never used, accessing data outside its role, or chaining calls in an unusual sequence.

Secret exposure and tool execution anomalies cover credentials appearing in prompts, outputs, or logs, and tools executing commands that do not match their function. A tool that normally queries a database and suddenly makes outbound network calls is an anomaly.

AI asset and lifecycle integrity monitors that data, knowledge bases, models, and pipelines remain as approved. A changed hash on a model file, an unexpected new document in a knowledge base, or an unapproved change to a deployment pipeline are all integrity events.

AI-driven security operations uses AI to support defense. User and Entity Behavior Analytics builds baselines for users and entities and flags deviations. Automated alert triage uses models to prioritize alerts. Threat hunting uses AI to search for patterns humans might miss. These tools themselves need governance, because an AI triage system can be manipulated or can make errors that suppress real alerts.

**Exam angles.** Expect scenarios where a tool suddenly makes unexpected network calls, or where an agent accesses data outside its role. Know that AI-driven security tools are themselves attack surfaces.

**Sources.** Combating Cyberattacks Targeting the AI Ecosystem (Sood) covers runtime detection. Defensive Security Handbook (Brotherston, Berlin, Reyor) covers detection practice.

### 5.4 Managing AI Vulnerabilities and Asset Posture


**What to know.** A model vulnerability and exposure register records known weaknesses in models, pipelines, and dependencies, with status and owner. Exposure refers to whether a vulnerability is reachable in your environment; a vulnerability in a feature you do not use has lower exposure.

**Clarifications and examples.**

- **Model vulnerability and exposure registers.** A register records weaknesses, status, owner, and whether each is reachable. *Example:* a vulnerability in a model-serving library is recorded as "reachable" because the affected endpoint is public.
- **Context and consequence prioritization.** Rank by business impact, data sensitivity, and reachability, not only severity score. *Example:* a moderate flaw in a credit model outranks a critical flaw in an internal test environment.
- **Patch management for AI pipelines, dependencies, and open-source components.** AI stacks include OS, drivers, containers, libraries, and model dependencies; each must be tracked. *Example:* a GPU driver advisory requires patching on every inference host, with the SBOM confirming which hosts run that version.
- **Compensating controls and strict usage restrictions for legacy models.** When patching is not possible, restrict use, add monitoring, or add filters, and document them. *Example:* a legacy model that cannot be patched is limited to internal drafting, with output review and monitoring, and the residual risk is signed by its owner.
- **Continuous AI security reviews and posture assurance metrics.** Measure control effectiveness over time. *Example:* metrics track the percentage of agents with scoped permissions each month, and the trend shows whether the program is working.

Context and consequence prioritization ranks vulnerabilities by business impact, not only severity score. A moderate vulnerability in a model making credit decisions may outrank a critical one in an internal test model. Prioritization should consider data sensitivity, reachability, and whether the affected system is externally facing.

Patch management for AI pipelines covers the operating systems, container images, libraries, drivers, and model dependencies that make up the stack. AI dependencies are numerous and fast-moving, so dependency tracking through SBOMs and AIBOMs is essential for knowing what to patch.

Compensating controls and strict usage restrictions apply to legacy models that cannot be patched or replaced quickly. Controls might include restricting the model to low-risk use cases, adding monitoring, or putting it behind additional filters. Usage restrictions should be documented and enforced technically, not only as policy.

Continuous AI security reviews and posture assurance metrics measure whether controls are working over time. Metrics might include percentage of models with current documentation, time to patch critical AI dependencies, and proportion of agents with scoped permissions.

**Exam angles.** Know that prioritization uses context and consequence, not only severity. Expect questions on handling a legacy model that cannot be patched.

**Sources.** Software Supply Chain Security (Crossley) covers dependency management and patching. Defensive Security Handbook (Brotherston, Berlin, Reyor) covers vulnerability management practice.

### 5.5 Responding to and Containing AI Security Incidents


**What to know.** An AI-specific triage taxonomy classifies incidents so that responders apply the right playbook. Prompt injection manipulates model behavior through input. Jailbreaking bypasses safety behavior, often through role-play or encoding tricks. Data poisoning corrupts training or retrieval data. Model theft or extraction copies a model's function or weights. Each category has different containment, evidence, and recovery steps, so triage must identify the category early.

**Clarifications and examples.**

- **AI-specific triage taxonomy (prompt injection, jailbreaking, data poisoning, model theft).** Classify first, because each category has different containment and evidence needs. *Example:* a user message that instructs the model to ignore its rules is jailbreaking; a retrieved web page instructing an agent to act is indirect prompt injection.
- **Multi-disciplinary escalation paths (SecOps, MLOps, data science, legal, compliance).** Specify who is notified and who decides. *Example:* a poisoned training dataset escalates to MLOps for pipeline suspension, legal for disclosure assessment, and data science for retraining decisions.
- **AI-specific containment actions (model rollback, endpoint isolation, rate limiting).** Choose the least disruptive action that stops harm. *Example:* rate limiting one abusive key contains the extraction attempt without taking the service offline for all users.
- **Pipeline suspension and agent termination.** Halt a compromised pipeline or stop an agent and revoke its credentials. *Example:* an agent that begins sending files to an external address is terminated and its tokens revoked within minutes.
- **Preservation of investigative artifacts (model states, weights, configurations, dataset snapshots).** Snapshot before rollback or retraining. *Example:* before rolling back, the team copies the poisoned weights, the training configuration, and the dataset version to write-protected storage.

Multi-disciplinary escalation paths bring the right people in. A model incident may involve SecOps, MLOps, data science, legal, compliance, communications, and business owners. Escalation paths should specify who is notified, in what order, and who has decision authority at each stage, including the authority to take the system offline.

AI-specific containment actions limit damage quickly. Model rollback reverts to a previous approved version. Endpoint isolation cuts off a serving endpoint from users or from upstream systems. Rate limiting slows an attack or abuse. Pipeline suspension halts training or deployment that may be compromised. Agent termination stops a running agent and revokes its credentials. Containment should be chosen to stop harm while preserving evidence.

Preservation of investigative artifacts keeps the material needed for analysis. This includes model states, weights, configurations, prompt and output logs, and dataset snapshots. Preservation must happen before rollback or retraining overwrites the evidence. Snapshot first, then contain, is the general sequence when evidence matters.

**Exam angles.** Expect questions on the first action in an AI incident. Containment is important, but evidence must be preserved before a rollback or retrain erases it. Know which AI incident category a described scenario belongs to.

**Sources.** Defensive Security Handbook (Brotherston, Berlin, Reyor) covers incident response structure. Combating Cyberattacks Targeting the AI Ecosystem (Sood) covers AI-specific response.

### 5.6 Investigating, Eradicating, and Performing Forensics on AI Incidents


**What to know.** Attack kill chain reconstruction traces how an attacker moved from initial access to impact. For an AI incident, the chain might run from poisoning a public dataset, to training a model that absorbs the poison, to deploying it, to triggering the backdoor in production. Reconstruction needs the lineage and telemetry described earlier. Untrusted tool outputs are a common link: a tool returns content that alters an agent's later actions.

**Clarifications and examples.**

- **Attack kill chain reconstruction (data poisoning, untrusted tool outputs).** Trace how the attacker moved from access to impact. *Example:* a poisoned public dataset enters training run 42, the model is deployed on day 3, and the trigger appears in production logs on day 9.
- **Root Cause Analysis (RCA), forensics, and timeline tracking.** RCA finds the underlying cause, not only the trigger; timelines require synchronized logs. *Example:* the trigger was a prompt, but the root cause was a retrieval index that accepted unreviewed documents.
- **Threat actor attribution.** Attribution may be uncertain and should be stated with the confidence the evidence supports. *Example:* the logs show an insider's account created the malicious documents, but the report notes the account may have been compromised.
- **Threat eradication (data sanitization, model retraining, patching vulnerabilities).** Eradication removes the cause and must be verified before return to service. *Example:* poisoned records are removed, the model is retrained from a verified dataset, and the ingestion control is patched.
- **Safety regression testing prior to production reintroduction.** Test that the incident behavior is gone and that legitimate behavior still works. *Example:* after an injection fix, regression tests confirm the attack fails and that normal refund requests still succeed.

Root cause analysis identifies the underlying cause rather than the triggering event. A model that produced harmful output may have been triggered by a prompt, but the root cause may be a retrieval store that allowed unvetted documents. Forensics and timeline tracking place each event in order, which depends on synchronized, integral logs.

Threat actor attribution identifies who or what is responsible. In AI incidents, attribution may be to an external attacker, an insider, a compromised agent, or a benign error. Attribution is often uncertain, and conclusions should be stated with the confidence the evidence supports.

Threat eradication removes the attacker's presence and the cause of the incident. Eradication options include data sanitization to remove poisoned records, model retraining from a clean dataset, and patching the vulnerability that allowed the attack. Eradication must be verified before the system returns to service.

Safety regression testing before reintroduction tests that the system no longer exhibits the incident behavior and that fixes did not break other safety properties. A fix for prompt injection might introduce over-refusal, so regression tests should cover both attacks and legitimate use.

**Exam angles.** Know that root cause may sit upstream of the visible symptom, such as in data or retrieval. Expect questions about what to verify before returning a model to service.

**Sources.** Defensive Security Handbook (Brotherston, Berlin, Reyor) covers forensics and RCA. Adversarial AI Attacks, Mitigations, and Defense Strategies (Sotiropoulos) covers attack chains and remediation for ML systems.

### 5.7 Executing Recovery, Business Continuity, and Post-Incident Reviews


**What to know.** Recovery strategies restore service safely. Trusted model rollback returns to a previously verified version. Clean checkpoint restoration resumes training or fine-tuning from a checkpoint created before the compromise. Vector-store recovery rebuilds or restores the retrieval index from a verified source, since a poisoned index can persist even after the model is fixed. Each recovery must confirm the restored artifact's integrity against its recorded hash or signature.

**Clarifications and examples.**

- **Recovery strategies (trusted model rollback, clean checkpoint restoration, vector-store recovery).** Restore to a verified state, including the retrieval index. *Example:* the model is rolled back, and the vector index is rebuilt from the verified source corpus because the poisoned index would still return bad content.
- **AI circuit breakers and kill switches.** A circuit breaker trips on metrics; a kill switch disables on command. Both must be independent of the system they stop. *Example:* a breaker halts an agent when its tool-error rate exceeds 20% in five minutes, and an on-call engineer can halt it manually from a separate console.
- **BC/DR plans and critical AI dependency mapping.** Map which processes depend on which models and providers, and define fallbacks. *Example:* when a model provider has an outage, the claims team reverts to a rules-based queue documented in the continuity plan.
- **Post-incident reviews, lessons learned, and TTP register updates.** Reviews produce actions with owners; TTP updates record the technique and detection. *Example:* the review adds a detection for documents containing instruction-like text to the TTP register, so future attempts are detected.
- **Secure decommissioning, disposal, and remediation (machine unlearning, model termination).** Decommissioning covers credentials, endpoints, artifacts, derived copies, and backups. *Example:* retiring a model removes its endpoint, revokes keys, deletes the weights after the retention period, and confirms that backups and embeddings are handled too.

AI circuit breakers and kill switches stop a system automatically or on command. A circuit breaker trips when metrics cross a threshold, such as an error rate or unusual output frequency, and halts or degrades the system. A kill switch is a manual or automated control that disables a model or agent entirely. Kill switches must be tested, accessible to authorized people, and independent of the system they control.

Business continuity and disaster recovery plans cover critical AI dependencies. Mapping those dependencies shows which business processes rely on which models, providers, and data sources, so that a provider outage or model withdrawal has a planned response. A fallback process, whether manual or a simpler system, should be defined in advance.

Post-incident reviews and lessons learned examine what happened, what worked, and what must change. Reviews should be blameless in structure, to encourage honest reporting, and should produce specific actions with owners. TTP register updates add the attack technique and detection to the organization's record, so future detection improves.

Secure decommissioning, disposal, and remediation handles retiring models and data. Machine unlearning or retraining may be required to remove data's influence. Model termination includes revoking credentials, removing endpoints, deleting or archiving artifacts according to retention policy, and documenting the closure. Decommissioning is incomplete if copies remain in backups, caches, or derived datasets.

**Exam angles.** Expect questions on restoring a vector store as well as a model, since poisoned retrieval data can persist. Know that kill switches must be independent of the system they stop. Know that decommissioning covers derived artifacts.

**Sources.** Defensive Security Handbook (Brotherston, Berlin, Reyor) covers continuity and post-incident practice. Security Architecture for Hybrid Cloud (Buckwell, Van daele, Horst) covers continuity architecture.

---

## Diagrams

### Figure 5.1: AI incident response sequence

```mermaid
flowchart LR
  A["Detect and triage: classify the incident"] --> B["Preserve: snapshot weights, configs, logs"]
  B --> C["Contain: isolate endpoint, suspend pipeline, terminate agent"]
  C --> D["Investigate: kill chain, root cause, attribution"]
  D --> E["Eradicate: sanitize data, retrain, patch"]
  E --> F["Recover: verified rollback and index restore"]
  F --> G["Safety regression test and post-incident review"]
```

*Preserve before you contain irreversibly. Rollback and retraining are recovery actions that can destroy evidence, so snapshot first.*

### Figure 5.2: Recovery must cover every stateful component

```mermaid
flowchart TD
  I["Compromised incident scope"] --> M["Model weights"]
  I --> VI["Vector index"]
  I --> PC["Prompts and configuration"]
  I --> TR["Tool registry and permissions"]
  I --> MEM["Agent memory"]
  M --> R["Restore only verified artifacts by hash or signature"]
  VI --> R
  PC --> R
  TR --> R
  MEM --> R
  R --> RS["Return to service with monitoring"]
```

*A model-only rollback leaves poisoned state in place. Every stateful component needs verification by hash or signature before return to service.*

### Figure 5.3: Choosing a containment action

```mermaid
flowchart TD
  A{"What is the harm?"} -->|Unauthorized data access| B["Restrict access and rotate credentials"]
  A -->|Unauthorized actions by an agent| C["Terminate agent and revoke its tokens"]
  A -->|Poisoned or harmful model output| D["Isolate endpoint and roll back to verified version"]
  A -->|Resource abuse or cost spike| E["Apply rate limits and quotas"]
  A -->|Compromised pipeline| F["Suspend pipeline and freeze promotions"]
```

*Pick the least disruptive action that stops the harm. Each action is reversible only if its artifacts were preserved first.*

## Key terms

- **AI SecOps.** Security operations applied to AI systems, covering readiness, monitoring, detection, response, and recovery.
- **Model owner.** The role accountable for a model's behavior and for approving changes to it.
- **Data owner.** The role accountable for the data a model uses and for approving changes to it.
- **Human override baseline.** A release requirement stating which outputs must be reviewed by a person.
- **Reject-rate threshold.** The expected proportion of outputs a filter or reviewer rejects. An extreme low or high rate signals a problem.
- **Runbook.** Step-by-step operational instructions for a specific task or incident.
- **Playbook.** A broader guide to roles, decisions, and coordination for a class of scenarios.
- **Tabletop exercise.** A discussion-based rehearsal of decisions and communication for a scenario such as poisoning or model tampering.
- **Configuration drift.** A running system differing from its approved baseline, which may indicate tampering or an unapproved change.
- **Telemetry.** Security-relevant data from AI systems, including prompts, completions, embeddings activity, tool calls, and API traffic.
- **SIEM.** A platform that aggregates and correlates security events. SOAR automates response, and UEBA baselines user and entity behavior.
- **Log integrity.** Tamper-evidence for logs, through write-once storage, hash chaining, signing, and time synchronization.
- **Privacy-preserving telemetry masking.** Redacting or tokenizing personal data in logs while retaining the security signal.
- **Exposure register.** A record of whether a known vulnerability is reachable in the environment, alongside status and owner.
- **Compensating control.** An alternative control used when a vulnerability cannot be patched, such as restricting use, adding monitoring, or filtering.
- **Triage taxonomy.** A classification of AI incidents, such as prompt injection, jailbreaking, poisoning, or model theft, that selects the response playbook.
- **Containment.** Actions that stop harm at the narrowest scope that works: rate limiting, endpoint isolation, pipeline suspension, agent termination, or rollback.
- **Preservation.** Snapshotting model states, weights, configurations, logs, and dataset versions before recovery actions overwrite them.
- **Kill chain reconstruction.** Rebuilding the sequence from initial access to impact using lineage and telemetry.
- **Root cause analysis (RCA).** Finding the underlying control failure, not only the triggering event.
- **Attribution.** Identifying who or what caused an incident, stated with the confidence the evidence supports.
- **Eradication.** Removing the cause, such as sanitizing data, retraining, and patching, verified before return to service.
- **Safety regression testing.** Confirming the incident behavior is gone and legitimate behavior still works before reintroduction.
- **Circuit breaker.** An automatic control that halts or degrades a system when a metric crosses a threshold.
- **Kill switch.** A manual or automated control that disables a model or agent entirely. It must be independent of the system it stops.
- **BC/DR plan.** Business continuity and disaster recovery arrangements, including mapped AI dependencies and fallback processes.
- **TTP register.** A record of observed attack techniques and the detections that cover them, updated after incidents.
- **Secure decommissioning.** Retiring a model or data store by revoking credentials, removing endpoints, deleting artifacts, and covering backups and derived copies.

## Common misconceptions

- **Misconception:** Restore service first and investigate later. **Correction:** Restoring first can destroy the evidence. Preserve the artifacts while you contain, then recover from a verified state.
- **Misconception:** A model rollback restores the whole system. **Correction:** Vector indexes, prompts, tool permissions, and agent memory can remain poisoned. Every stateful component needs verification.
- **Misconception:** A kill switch can run on the same platform it disables. **Correction:** It must be independent and tested, or it fails with the system it is meant to stop.
- **Misconception:** The root cause is the trigger. **Correction:** The prompt or alert is the trigger. The root cause is the control that failed, such as missing authorization or unreviewed retrieval.
- **Misconception:** Attribution should be stated definitively even with thin evidence. **Correction:** State attribution with the confidence the evidence supports and note alternatives.
- **Misconception:** Containment before preservation is always acceptable. **Correction:** Rollback and retraining overwrite evidence. Snapshot first whenever evidence matters.
- **Misconception:** Deleting the model deletes the data's influence. **Correction:** Backups, embeddings, caches, and derived datasets can retain it. Decommissioning must cover all copies.
- **Misconception:** Automated provider updates are not changes and need no review. **Correction:** They change behavior. Treat them as configuration changes with drift tracking and approval.
- **Misconception:** AI triage tools can be trusted to suppress alerts without review. **Correction:** They are attack surfaces and can downgrade real incidents. Review suppressions and measure recall.
- **Misconception:** Full prompt logging is harmless because the logs are internal. **Correction:** Prompts contain personal and secret data. Mask or tokenize at collection while preserving the security signal.
- **Misconception:** Patching the model fixes a compromised pipeline. **Correction:** The pipeline may still be able to redeploy the compromise. Suspend it, review its identities, and verify the build path.
- **Misconception:** The most recent backup is clean after a long-running poisoning campaign. **Correction:** Poison can predate the backup window. Restore from a verified source or a known-clean checkpoint.

## Grounding sources
- Source study guide: "Unofficial Study Guide: ISC2 AI Security Certification Pilot Exam", Vijayamurugan P & Claude (CC BY-SA 4.0, November 2026). Free to share and adapt. 444 pages, 6 domains, 41 subsections, 197 outline topics.



- NIST AI RMF Manage function (AI 100-1), which prioritizes and responds to risks identified in Map and Measure: via jdsupra.com and casrai.org secondary coverage.
- MITRE ATLAS (atlas.mitre.org) for tactics and techniques used in AI attack chains, including the 2026 agentic AI additions noted in secondary coverage.
- OWASP Top 10 for LLM Applications 2026: LLM01 Prompt Injection, LLM02 Sensitive Information Disclosure, LLM03 Excessive Agency, LLM04 Supply Chain, LLM05 Data and Model Poisoning, LLM06 Unbounded Consumption, LLM07 Misinformation, LLM08 Hidden Context Exposure, LLM09 Vector and Embedding Weaknesses, and LLM10 Improper Output Handling. The 2026 edition renumbers several 2025 entries, so always name the edition and the number together. LLM01 Prompt Injection and LLM06 Unbounded Consumption, which relate to triage and containment.
- ISC2 pilot domain 5 (Secure AI Operations and Incident Response, 19%): per isc2.org insights coverage. ISC2 notes AI-specific containment, forensics, recovery, and post-incident review.
- Incident handling sequencing, kill switches, and circuit breakers: general knowledge, not re-verified. Verify against NIST SP 800-61 for general incident response practice.
- PDF Chapter 26: Incident response sequencing — contain-investigate-recover sequence, kill switches, circuit breakers; NIST SP 800-61 Rev. 4.
- PDF Chapter 27: AI telemetry and monitoring — prompts, completions, embeddings, tool calls, API traffic; security value and privacy cost balance; privacy-preserving configuration.
- PDF Chapter 28: Runtime threat detection — AI request path monitoring, input/prompt injection detection, retrieval chain monitoring, output monitoring, resource consumption monitoring; MITRE ATLAS integration.
- PDF Chapter 29: Model vulnerability and exposure register — known weaknesses, status, owner, exposure determination (reachable vs. not reachable); MITRE ATLAS T1591.
- PDF Chapter 30: AI incident triage — four categories (prompt injection, jailbreaking, data poisoning, model theft/extraction), playbook assignment; MITRE ATLAS incident classification.
- PDF Chapter 31: AI kill chain reconstruction — from dataset poisoning to backdoor trigger; lineage and telemetry requirements; untrusted tool outputs.
- PDF Chapter 32: Recovery strategies — trusted model rollback, clean checkpoint restoration, vector-store recovery; integrity confirmation via hash/signature; NIST SP 800-157.

**Deep analysis.** Domain 5 is an ordering domain. Many items present several reasonable actions, and the discriminator is sequence. In AI incidents the common error is to restore service first and investigate later. The correct habit is to contain while preserving the artifacts that show what happened, then recover from a verified state. Read every operational question as a sequence question. Source: PDF Chapter 26 - Incident response sequencing; see also NIST SP 800-61 Rev. 4 (computer network incident handling) and OWASP LLM Top 10 2026 LLM07 (Cross-Site Scripting in LLM Context).

Incident response sequencing is the domain's defining concept — the exam's favorite pattern presents multiple reasonable actions and asks for the correct order. The discriminator is always sequence: containing the incident while preserving evidence comes before investigating, and recovering from a verified state comes last. The common error of restoring service first is tested as a distractor; the correct answer always follows the contain-investigate-recover sequence. Read every operational question as a sequence question, even if the scenario doesn't explicitly ask for ordering.

Recovery must cover every component that carries state. The model, the retrieval index, the prompt configuration, the tool registry, and the agent's memory can each hold compromised state. A recovery that restores only the model leaves the attack surface in place. This is the most common reason the exam's correct answer differs from what a model-focused candidate would choose.

Operational readiness is measurable. Reject rates, human override baselines, and telemetry coverage are the controls that let an organization detect when something is wrong. Candidates should be able to explain why a metric exists and what its abnormal values indicate, not only recite its name.

**Deep analysis.** AI telemetry includes prompts, completions, embeddings, tool calls, and API traffic. Each has security value and privacy cost. Prompts and completions reveal intent and data exposure. Tool calls show what an agent did. Embeddings and API traffic show patterns such as systematic probing for extraction. Telemetry design must decide what to capture, how long to keep it, and who can read it. Source: PDF Chapter 27 - AI telemetry and monitoring; see also MITRE ATLAS T1078 (valid accounts for telemetry access) and OWASP LLM Top 10 2026 LLM02 (Hallucination) as telemetry integrity concern.

AI telemetry is a double-edged sword: it provides the visibility needed for detection and investigation, but each telemetry type has a security value and privacy cost. Prompts and completions can reveal user intent and sensitive data exposure; tool calls show agent activity and can confirm or deny suspected actions; embeddings and API traffic can show systematic probing for extraction attempts. Telemetry design questions require balancing security value against privacy cost — the exam presents scenarios and asks what to capture, how long to retain, and who has access, and the correct answer always reflects the privacy-preserving configuration.

AI event correlation across SIEM, SOAR, and threat intelligence pipelines: correlate AI signals with identity and network signals. An unusual prompt, a new tool call, and a token spike from the same identity within ten minutes may correlate into one incident. Log integrity and evidence documentation: logs must be tamper-evident and their handling documented for investigation or legal use. Privacy-preserving telemetry masking: mask or tokenize personal data in logs while keeping the security signal. Real-time monitoring of AI behavior, performance drift, and agent actions: establish baselines during testing and alert on deviation.

Event correlation turns separate signals into incidents. A suspicious prompt, an unusual tool call, and a spike in token use from the same identity within ten minutes may correlate into one incident. Correlation rules for AI should be designed around AI-specific signals, not only network and endpoint events.

Log integrity and evidence documentation ensure that logs can be trusted in investigation and legal proceedings. Integrity controls include write-once storage, cryptographic chaining or signing of log entries, and time synchronization. Documentation records how logs were collected, handled, and preserved.

Privacy-preserving telemetry masking removes or tokenizes personal data in logs while preserving the security signal. A log can record that a prompt contained a personal identifier without storing the identifier itself. This reduces the privacy risk of the logs themselves.

Real-time monitoring of AI behavior watches for performance drift, unexpected outputs, and agent actions that differ from expected patterns. Monitoring needs baselines to detect deviation, which means baselines must be established during testing and updated through approved change.

Know that telemetry must balance security value against privacy risk, and that prompts themselves can contain sensitive data. Expect questions on log integrity and on which telemetry signals reveal extraction attempts.

**Deep analysis.** Runtime threat detection watches each stage of the AI request path. Input monitoring detects prompt injection, jailbreak attempts, and anomalous inputs. Prompt monitoring includes checking whether a user is trying to override the system prompt. Retrieval chain monitoring inspects which documents were retrieved and whether they were expected, since poisoned documents may surface through unusual queries. Output monitoring checks for sensitive data, policy violations, and signs of manipulation. Resource consumption monitoring detects denial-of-service patterns and cost abuse. Source: PDF Chapter 28 - Runtime threat detection; see also MITRE ATLAS T1078 (adversarial AI system behavior) and OWASP LLM Top 10 2026 LLM03 (Prompt Injection) and LLM05 (Violation of User Trust).

Runtime threat detection spans the entire AI request path, from input to output. Each stage has distinct threat types: input monitoring detects prompt injection and jailbreaks; retrieval chain monitoring detects poisoned documents surfacing through unusual queries; output monitoring checks for sensitive data leakage and policy violations; resource consumption monitoring detects cost abuse and DoS patterns. The exam presents a threat at one stage and asks which detection control would have caught it, or presents multiple detection options and asks which is most effective. OLLM03 (Prompt Injection) and LLM05 (Violation of User Trust) are key threat categories at the input and output stages respectively.

AI access and agency misuse (unauthorized identities, over-privileged agents): detect use by unexpected identities and agents acting outside their role. Secret exposure and tool execution anomalies: detect credentials appearing in outputs and tools behaving outside their function. AI asset and lifecycle integrity (data, knowledge bases, models, deployment pipelines): detect changes to approved artifacts. AI-driven security operations (UEBA, automated alert triage, threat hunting): AI supports defenders through behavioral baselines, triage, and hunting. These tools need governance too, since they can be manipulated or can suppress real alerts.

AI access and agency misuse includes unauthorized identities using AI services, and over-privileged agents taking actions beyond their task. Detection looks for an agent calling a tool it has never used, accessing data outside its role, or chaining calls in an unusual sequence. Secret exposure and tool execution anomalies cover credentials appearing in prompts, outputs, or logs, and tools executing commands that do not match their function. AI asset and lifecycle integrity monitors that data, knowledge bases, models, and pipelines remain as approved. A changed hash on a model file, an unexpected new document in a knowledge base, or an unapproved change to a deployment pipeline are all integrity events.

AI-driven security operations uses AI to support defense. User and Entity Behavior Analytics (UEBA) builds baselines for users and entities and flags deviations. Automated alert triage uses models to prioritize alerts. Threat hunting uses AI to search for patterns humans might miss. These tools themselves need governance, because an AI triage system can be manipulated or can make errors that suppress real alerts.

Expect scenarios where a tool suddenly makes unexpected network calls, or where an agent accesses data outside its role. Know that AI-driven security tools are themselves attack surfaces.

**Deep analysis.** A model vulnerability and exposure register records known weaknesses in models, pipelines, and dependencies, with status and owner. Exposure refers to whether a vulnerability is reachable in your environment; a vulnerability in a feature you do not use has lower exposure. Source: PDF Chapter 29 - Model vulnerability and exposure register; see also MITRE ATLAS T1591 (vulnerability disclosure) and NIST SP 800-53 SI-2 (system flaws).

Model vulnerability and exposure registers are a proactive risk management tool. The register records known weaknesses with their status (open, mitigated, closed) and owner (who is responsible for remediation). Exposure distinguishes between a vulnerability that is theoretically present and one that is reachable in your specific environment — a vulnerability in a feature you do not run has lower exposure and may be a lower remediation priority. The exam tests this distinction by presenting vulnerabilities at different exposure levels and asking for the correct prioritization.

Context and consequence prioritization ranks vulnerabilities by business impact, not only severity score. A moderate flaw in a credit model outranks a critical flaw in an internal test environment. Patch management for AI pipelines, dependencies, and open-source components: AI stacks include OS, drivers, containers, libraries, and model dependencies; each must be tracked. Compensating controls and strict usage restrictions for legacy models: when patching is not possible, restrict use, add monitoring, or add filters, and document them. Continuous AI security reviews and posture assurance metrics: measure control effectiveness over time.

Context and consequence prioritization ranks vulnerabilities by business impact, not only severity score. A moderate vulnerability in a model making credit decisions may outrank a critical one in an internal test model. Prioritization should consider data sensitivity, reachability, and whether the affected system is externally facing.

Patch management for AI pipelines covers the operating systems, container images, libraries, drivers, and model dependencies that make up the stack. AI dependencies are numerous and fast-moving, so dependency tracking through SBOMs and AIBOMs is essential for knowing what to patch.

Compensating controls and strict usage restrictions apply to legacy models that cannot be patched or replaced quickly. Controls might include restricting the model to low-risk use cases, adding monitoring, or putting it behind additional filters. Usage restrictions should be documented and enforced technically, not only as policy.

Continuous AI security reviews and posture assurance metrics measure whether controls are working over time. Metrics might include percentage of models with current documentation, time to patch critical AI dependencies, and proportion of agents with scoped permissions.

**Deep analysis.** An AI-specific triage taxonomy classifies incidents so that responders apply the right playbook. Prompt injection manipulates model behavior through input. Jailbreaking bypasses safety behavior, often through role-play or encoding tricks. Data poisoning corrupts training or retrieval data. Model theft or extraction copies a model's function or weights. Each category has different containment, evidence, and recovery steps, so triage must identify the category early. Source: PDF Chapter 30 - AI incident triage; see also MITRE ATLAS incident classification and OWASP LLM Top 10 2026 LLM01 (Prompt Injection) and LLM04 (Data Poisoning).

AI incident triage requires categorizing the incident type so the correct playbook is applied. The four categories — prompt injection, jailbreaking, data poisoning, and model theft/extraction — each have distinct containment, evidence collection, and recovery steps. The exam presents an incident description and asks for the correct triage category, and the correct answer always matches the incident description to the category. Prompt injection containment involves input sanitization; jailbreaking containment involves safety behavior restoration; data poisoning containment involves data re-validation; model theft containment involves access control and forensic analysis.

Multi-disciplinary escalation paths (SecOps, MLOps, data science, legal, compliance): specify who is notified and who decides. AI-specific containment actions (model rollback, endpoint isolation, rate limiting): choose the least disruptive action that stops harm. Pipeline suspension and agent termination: halt a compromised pipeline or stop an agent and revoke its credentials. Preservation of investigative artifacts (model states, weights, configurations, dataset snapshots): snapshot before rollback or retraining.

Multi-disciplinary escalation paths bring the right people in. A model incident may involve SecOps, MLOps, data science, legal, compliance, communications, and business owners. Escalation paths should specify who is notified, in what order, and who has decision authority at each stage, including the authority to take the system offline.

AI-specific containment actions limit damage quickly. Model rollback reverts to a previous approved version. Endpoint isolation cuts off a serving endpoint from users or from upstream systems. Rate limiting slows an attack or abuse. Pipeline suspension halts training or deployment that may be compromised. Agent termination stops a running agent and revokes its credentials. Containment should be chosen to stop harm while preserving evidence.

Preservation of investigative artifacts keeps the material needed for analysis. This includes model states, weights, configurations, prompt and output logs, and dataset snapshots. Preservation must happen before rollback or retraining overwrites the evidence. Snapshot first, then contain, is the general sequence when evidence matters.

Know that root cause may sit upstream of the visible symptom, such as in data or retrieval. Expect questions about what to verify before returning a model to service.

**Deep analysis.** Attack kill chain reconstruction traces how an attacker moved from initial access to impact. For an AI incident, the chain might run from poisoning a public dataset, to training a model that absorbs the poison, to deploying it, to triggering the backdoor in production. Reconstruction needs the lineage and telemetry described earlier. Untrusted tool outputs are a common link: a tool returns content that alters an agent's later actions. Source: PDF Chapter 31 - AI kill chain reconstruction; see also MITRE ATT&CK kill chain adaptation for AI and OWASP LLM Top 10 2026 LLM02 (Hallucination) as a secondary effect of backdoor triggering.

AI kill chain reconstruction is a sequence-analysis question type. The exam describes an incident and asks you to identify the correct sequence of events from initial access to impact. The typical AI kill chain runs from dataset poisoning → model training absorption → deployment → backdoor trigger in production. Lineage and telemetry are essential for reconstruction without these, you cannot trace how the poison was introduced and when it was triggered. Untrusted tool outputs are a common link: a tool returning compromised content can alter an agent's later actions, creating a cascading effect through the kill chain.

Root cause analysis (RCA), forensics, and timeline tracking: RCA finds the underlying cause, not only the trigger; timelines require synchronized logs. Threat actor attribution: attribution may be uncertain and should be stated with the confidence the evidence supports. Threat eradication (data sanitization, model retraining, patching vulnerabilities): eradicate the cause and must be verified before return to service. Safety regression testing prior to production reintroduction: test that the incident behavior is gone and that legitimate behavior still works.

Root cause analysis identifies the underlying control failure, not only the triggering event. A model that produced harmful output may have been triggered by a prompt, but the root cause may be a retrieval store that allowed unvetted documents. Forensics and timeline tracking place each event in order, which depends on synchronized, integral logs.

Threat actor attribution identifies who or what is responsible. In AI incidents, attribution may be to an external attacker, an insider, a compromised agent, or a benign error. Attribution is often uncertain, and conclusions should be stated with the confidence the evidence supports.

Threat eradication removes the attacker's presence and the cause of the incident. Eradication options include data sanitization to remove poisoned records, model retraining from a clean dataset, and patching the vulnerability that allowed the attack. Eradication must be verified before the system returns to service.

Safety regression testing before reintroduction tests that the system no longer exhibits the incident behavior and that fixes did not break other safety properties. A fix for prompt injection might introduce over-refusal, so regression tests should cover both attacks and legitimate use.

Know that root cause may sit upstream of the visible symptom, such as in data or retrieval. Expect questions about what to verify before returning a model to service.

**Deep analysis.** Recovery strategies restore service safely. Trusted model rollback returns to a previously verified version. Clean checkpoint restoration resumes training or fine-tuning from a checkpoint created before the compromise. Vector-store recovery rebuilds or restores the retrieval index from a verified source, since a poisoned index can persist even after the model is fixed. Each recovery must confirm the restored artifact's integrity against its recorded hash or signature. Source: PDF Chapter 32 - Recovery strategies; see also NIST SP 800-157 (model recovery) and MITRE ATLAS recovery playbooks.

Recovery strategies must restore service from a verified, trusted state. Trusted model rollback returns to the last verified version; clean checkpoint restoration uses a checkpoint created before the compromise; vector-store recovery rebuilds the retrieval index from a verified source because a poisoned index can persist even after the model itself is fixed. Each recovery step must confirm the restored artifact's integrity against its recorded hash or signature — the exam presents recovery scenarios and asks which step confirms integrity, and the correct answer always references the hash or signature verification. NIST SP 800-157 provides the formal model recovery process, and MITRE ATLAS recovery playbooks cover the specific steps for different incident types.

AI circuit breakers and kill switches: a circuit breaker trips on metrics; a kill switch disables on command. Both must be independent of the system they stop. BC/DR plans and critical AI dependency mapping: map which processes depend on which models and providers, and define fallbacks. Post-incident reviews, lessons learned, and TTP register updates: reviews produce actions with owners; TTP updates record the technique and detection.

Secure decommissioning, disposal, and remediation (machine unlearning, model termination): decommissioning covers credentials, endpoints, artifacts, derived copies, and backups. Model termination includes revoking credentials, removing endpoints, deleting or archiving artifacts according to retention policy, and documenting the closure. Decommissioning is incomplete if copies remain in backups, caches, or derived datasets.

Expect questions on restoring a vector store as well as a model, since poisoned retrieval data can persist. Know that kill switches must be independent of the system they stop. Know that decommissioning covers derived artifacts.

## Practice questions (ISC2 style)

Choose the BEST answer. Difficulty tags are for pacing practice.

**Q1 (Easy)** A model is suspected of being poisoned. Which action is the BEST first step?

A. Isolate the affected endpoint and snapshot weights, configurations, and logs before any rollback
B. Roll back the model immediately and delete the logs to save storage
C. Retrain immediately on the same dataset
D. Publicly announce the incident before investigating

**Q2 (Easy)** Which property MUST a kill switch have to be effective?

A. It is located inside the model's own code
B. It is independent of the system it is meant to stop
C. It is available only in the development environment
D. It requires manual approval through the same pipeline it stops

**Q3 (Medium)** An attacker places instructions inside a web page that an agent retrieves during a task, causing the agent to take an unauthorized action. How should responders classify this?

A. Jailbreak
B. Model extraction
C. Indirect prompt injection
D. Membership inference

**Q4 (Medium)** After a poisoned model is rolled back, the system still gives incorrect answers. What is the MOST likely cause?

A. The model rollback was not valid
B. The GPU driver is outdated
C. The context window is too small
D. The retrieval index was not cleaned or restored, so poisoned content still surfaces

**Q5 (Medium)** A content filter's reject rate is set so high that almost nothing is rejected. What does this MOST likely indicate?

A. The filter is not effectively catching problematic content
B. The system is highly secure
C. The model is fully aligned
D. The logs are incomplete

**Q6 (Hard)** An investigator must reconstruct an attack in which poisoned public data led to a backdoored model that was later triggered in production. Which records are MOST useful?

A. CPU temperature logs for the training cluster
B. Dataset lineage and version records, training run records, model registry history, and production telemetry
C. Only the final model file
D. Marketing campaign logs

**Q7 (Medium)** A provider's automated update changed agent behavior overnight without a change ticket. What is the MOST significant control gap?

A. Insufficient GPU capacity
B. The model is too accurate
C. Change management and configuration tracking that does not cover automated vendor updates
D. Logs are too detailed

**Q8 (Hard)** A legacy model cannot be patched or replaced in the near term. Which response is MOST appropriate?

A. Continue operating it without changes
B. Delete its training data
C. Remove all logging to reduce load
D. Apply compensating controls, restrict its use case, monitor it, and document the accepted residual risk with an owner

**Q9 (Medium)** A single identity shows a new prompt pattern, an unusual tool call, and a 40-fold token spike within ten minutes. Which capability turns these signals into one incident?

A. Model watermarking
B. Differential privacy
C. Data minimization
D. Event correlation across SIEM, SOAR, and identity telemetry

**Q10 (Medium)** Why should AI logs be hash-chained or written to write-once storage?

A. To reduce storage cost
B. To improve model accuracy
C. To make them tamper-evident for investigation and legal use
D. To enforce rate limits

**Q11 (Medium)** An agent with HR read access begins calling a finance tool it has never used. Which detection category does this BEST illustrate?

A. AI access and agency misuse
B. Data poisoning at training time
C. Model extraction
D. Prompt jailbreaking

**Q12 (Medium)** A critical vulnerability affects an internal test model, while a moderate vulnerability affects the public credit-decision model. How should they be prioritized?

A. The critical one first, by severity score alone
B. The credit model first, based on business impact, data sensitivity, and reachability
C. Both deferred until the next quarter
D. The internal model first, because it is easier to patch

**Q13 (Medium)** An attacker is extracting a model through one abusive API key. Which containment is LEAST disruptive while still stopping the harm?

A. Shut down the entire model service
B. Delete all logs
C. Retrain the model
D. Rate limit and revoke that key, preserving service for other users

**Q14 (Hard)** A model produced harmful output after a user prompt, but the investigation finds that the retrieval index accepted unreviewed documents. What is the ROOT CAUSE?

A. The user's prompt
B. The model's temperature setting
C. The ingestion control that allowed unvetted documents into the index
D. The output filter's latency

**Q15 (Hard)** Before returning a model to production after an injection fix, which test is MOST important?

A. Confirm the attack now fails and legitimate requests still succeed
B. Confirm the model card was updated
C. Confirm the marketing site is unchanged
D. Confirm the replacement model is larger

## Answers and rationale

**Q1 (Easy) answer: A.** Containment limits harm, and preservation prevents loss of the artifacts needed for forensics. Rollback or retraining before snapshotting can destroy evidence.

**Q2 (Easy) answer: B.** A kill switch that depends on the system it controls can fail with that system. Independence is the design requirement.

**Q3 (Medium) answer: C.** The instructions arrive through retrieved content rather than the user's direct input, which is indirect prompt injection. Jailbreaking targets safety behavior through direct prompting.

**Q4 (Medium) answer: D.** A poisoned vector store persists after model rollback. Recovery must cover the index, not only the model.

**Q5 (Medium) answer: A.** Reject-rate thresholds reveal filter behavior. An unrealistically low rate is a warning sign, not evidence of safety.

**Q6 (Hard) answer: B.** Kill chain reconstruction needs lineage linking dataset versions to training runs, artifacts, deployments, and runtime events. Final artifacts alone do not explain how the poison entered.

**Q7 (Medium) answer: C.** Automated updates are changes and must be governed like any other. Configuration drift tracking exists to detect changes that bypass approval.

**Q8 (Hard) answer: D.** Compensating controls, usage restriction, and documented risk acceptance are the standard response when remediation is not immediately possible.

**Q9 (Medium) answer: D.** Correlation combines separate AI, identity, and network signals into one incident. Watermarking, differential privacy, and minimization serve other purposes.

**Q10 (Medium) answer: C.** Hash chaining and write-once storage make alteration detectable, which is required for evidence. Cost, accuracy, and rate limiting are unrelated to log integrity.

**Q11 (Medium) answer: A.** An agent using a tool outside its role is agency misuse. Poisoning targets training data, extraction clones a model, and jailbreaking targets safety behavior.

**Q12 (Medium) answer: B.** Prioritization weighs business impact, data sensitivity, and reachability, not only severity. A moderate flaw in a public credit model can outrank a critical flaw in an isolated test system.

**Q13 (Medium) answer: D.** Revoking the abusive key and rate limiting stops the extraction with minimal impact on other users. Full shutdown is more disruptive, and deleting logs or retraining does not contain the attack.

**Q14 (Hard) answer: C.** Root cause is the underlying condition that allowed the harm, here an ingestion control gap. The prompt is the trigger, and temperature or filter latency does not explain how unvetted documents entered the index.

**Q15 (Hard) answer: A.** Safety regression testing confirms the attack is blocked and legitimate use still works, including checking for over-blocking. Documentation and unrelated changes do not validate the fix.