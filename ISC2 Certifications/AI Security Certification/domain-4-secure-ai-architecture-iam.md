# Domain 4: Secure AI Architecture, Engineering, and IAM (18%)

Part of the [ISC2 AI Security Pilot Exam study guide](00-overview.md). Exam weight: 18%.

## Exam requirements

The following are the objectives this domain is tested on, as listed in the Pilot Exam Outline.

### 4.1 Apply AI Architecture and Secure Design Principles

- AI-specific security strategies (Zero Trust, Defense-in-Depth, Privacy-by-Design, Secure Defaults)
- AI threat modeling across architectural components (e.g., RAG, vector databases, inference)
- Architectural trade-offs (latency vs. explainability vs. cost)
- Build vs. buy evaluations (hosted vs. self-managed)
- Secure integration for tools, APIs, and plugins (e.g., MCP, A2A)

### 4.2 Architect Secure AI Infrastructure and Platforms

- Hardening of cloud, on-premises, and hybrid AI deployments
- Isolation and sandboxing for AI training and inference workloads
- Availability controls against resource exhaustion (rate limiting, compute throttling)
- Isolated accelerator capacity
- Physical and environmental security (power, cooling, rack security, fire suppression)

### 4.3 Secure Data and Model Deployment Pipelines (e.g., MLOps/LLMOps)

- Secure CI/CD and model deployment pipelines (packaging, containerization)
- Integrity and confidentiality controls for data ingestion and transformation
- Lineage tracking for fine-tuning
- Validation checkpoints and pipeline gating patterns
- Data unlearning capabilities for trained artifacts

### 4.4 Design and Implement AI Guardrails and Controls

- AI input/output handling (prompt sanitization, content filtering, context boundary validation)
- Architectural guardrails for autonomous AI behavior (harness, orchestration)
- Functional, performance, and load testing
- Stress testing and exception handling validation

### 4.5 Implement AI Identification and Authentication Strategies

- Classification of human vs. non-human identities (workloads, agents, services, tools)
- Identity architectures for non-repudiation and verified accountability
- Machine-to-Machine (M2M) authentication protocols and API tokens
- Federated identities, MFA, and SSO
- Secrets and key management for AI platforms

### 4.6 Design and Enforce AI Authorization and Access Controls

- Principle of Least Privilege (PoLP) and Separation of Duties (SoD) across AI models and agentic workflows
- Authorization methodologies and Just-in-Time (JIT) access (RBAC, ABAC, PBAC)
- Execution boundaries and API scope limitations
- Prevention of excessive agency, over-delegation, and lateral movement by autonomous agents

### 4.7 Manage Identity Lifecycle and Auditing

- AI identity inventories (human, non-human)
- Provisioning and deprovisioning transitions
- Periodic access reviews and Identity Security Posture Management (ISPM)
- Audit of AI resource utilization (token accounting, rate limits, session time-outs)

## Study notes

### 4.1 Applying AI Architecture and Secure Design Principles


**What to know.** Zero Trust means no implicit trust based on network location. Every request is authenticated, authorized, and inspected, including requests from inside the network and from other services. For AI, Zero Trust applies between the model, the retrieval store, the tools, and the agents, none of which should trust the others by default.

**Clarifications and examples.**

- **AI-specific security strategies (Zero Trust, Defense-in-Depth, Privacy-by-Design, Secure Defaults).** Zero Trust removes implicit trust by location; defense-in-depth layers controls; privacy-by-design builds privacy in; secure defaults make the protective setting the starting point. *Example:* a RAG service denies retrieval by default and grants per-document access, rather than indexing everything and filtering later.
- **AI threat modeling across architectural components (RAG, vector databases, inference).** Model threats per component and per data flow. *Example:* in a RAG pipeline, threats include poisoned documents at ingestion, cross-tenant retrieval at the vector store, embedding inversion, and prompt injection at generation.
- **Architectural trade-offs (latency vs. explainability vs. cost).** Each design choice moves the balance. *Example:* adding a second LLM as an output judge improves safety checks but doubles latency and cost; the design record documents the trade.
- **Build vs. buy evaluations (hosted vs. self-managed).** Hosted services reduce operations but shift control; self-managed gives control but needs security capability. *Example:* a hospital with strict data residency self-hosts an open-weight model, accepting higher operations burden to keep patient data in its own environment.
- **Secure integration for tools, APIs, and plugins (MCP, A2A).** MCP standardizes model access to tools and data; A2A standardizes agent-to-agent communication. Each integration extends capability and attack surface. *Example:* a third-party MCP server returns instructions in its tool output; the client treats the output as untrusted data and does not auto-execute the instructions. *Verify* current protocol specifications.

Defense in depth layers controls so that the failure of one does not expose everything. For a RAG application, layers might include input filtering, access control on the retrieval store, output filtering, and monitoring. Privacy by design and secure defaults mean the most protective configuration is the starting point, and users must actively choose to reduce it.

AI threat modeling examines each architectural component. In a RAG system, threats include poisoned documents in the corpus, unauthorized retrieval of documents a user should not see, embedding inversion that recovers source text from vectors, and prompt injection through retrieved content. In an agentic system, threats include tool misuse, privilege escalation through delegation, and manipulation of the planning loop.

Architectural trade-offs balance latency, explainability, and cost. A larger model may be more capable but slower and more expensive; a simpler, interpretable model may be easier to justify to regulators but less accurate. Security adds its own cost: an extra filter adds latency, and an isolated deployment costs more. Documenting trade-offs makes the decision reviewable.

Build versus buy compares hosted and self-managed options. Hosted services reduce operational burden but shift control to the provider and create dependency. Self-managed deployments give control over data flow and configuration but require security capability to operate. The choice depends on data sensitivity, regulatory constraints, and internal skills.

Secure integration for tools, APIs, and plugins matters because each integration extends what the model can do. The Model Context Protocol (MCP) standardizes how models connect to external tools and data sources. Agent-to-Agent (A2A) protocols standardize communication between agents. Both expand capability and attack surface: a tool server may return malicious instructions, and an agent may trust another agent that has been compromised. Integrations should authenticate both ends, limit scope, validate inputs and outputs, and log calls.

**Exam angles.** Know that Zero Trust applies to agents and tools as well as users. Expect questions on which architectural component a threat targets, such as embedding inversion targeting the vector store. Know that every tool integration is a trust boundary.

**Sources.** Security Architecture for Hybrid Cloud (Buckwell, Van daele, Horst) covers architecture principles. The Developer's Playbook for Large Language Model Security (Wilson) covers application-layer architecture.

### 4.2 Architecting Secure AI Infrastructure and Platforms


**What to know.** Hardening applies to cloud, on-premises, and hybrid AI deployments. It includes minimal services, patched operating systems and drivers, restricted management access, and secure configuration baselines. GPU drivers and firmware are part of the attack surface and are often overlooked.

**Clarifications and examples.**

- **Hardening of cloud, on-premises, and hybrid AI deployments.** Minimal services, patched drivers and firmware, restricted management access, and secure baselines. *Example:* GPU driver versions are pinned and included in patch management, not left to the image default.
- **Isolation and sandboxing for AI training and inference workloads.** Separate workloads from each other and from the rest of the environment; sandbox generated code and tool execution. *Example:* code written by a model to analyze a spreadsheet runs in a container with no network and read-only access to a single input file.
- **Availability controls against resource exhaustion (rate limiting, compute throttling).** Inference is expensive, so per-tenant quotas and GPU-time limits are availability controls. *Example:* a single tenant's recursive agent loop is capped at 50 tool calls per task and a GPU-time budget per hour.
- **Isolated accelerator capacity.** Dedicated accelerators reduce side-channel and noisy-neighbor risk. *Example:* a regulated workload runs on dedicated GPUs rather than a shared pool where another tenant's jobs run on the same device. *Verify* vendor isolation features.
- **Physical and environmental security (power, cooling, rack security, fire suppression).** AI hardware draws high power and heat, and fire suppression must suit electrical equipment. *Example:* a dense GPU rack without adequate cooling triggers thermal shutdowns, taking down a model endpoint with no cyber cause.

Isolation and sandboxing separate training and inference workloads from each other and from the rest of the environment. Containers provide lightweight isolation but share a kernel, so they are weaker than virtual machines for hostile tenants. Sandboxes for agent tool execution should restrict file system, network, and process access. Code generated by a model should run in a sandbox, not on production hosts.

Availability controls against resource exhaustion include rate limiting, compute throttling, and per-tenant quotas. Model inference is expensive, so an attacker who sends large or recursive requests can exhaust capacity. Compute throttling limits how much GPU time a single request or tenant can consume.

Isolated accelerator capacity dedicates GPU or TPU resources to a tenant or workload, reducing side-channel and noisy-neighbor risks. Shared accelerators can leak information through timing or memory residue, and dedicated capacity is a control where sensitivity warrants it.

Physical and environmental security covers data center power, cooling, rack security, and fire suppression. AI hardware draws high power and generates heat, so failures in power or cooling can take down capacity quickly. Fire suppression must be appropriate for electrical equipment. Physical access controls protect hardware containing model weights and sensitive data.

**Exam angles.** Expect questions about containers versus virtual machines for untrusted workloads, and about which control prevents resource exhaustion. Know that isolated accelerators address side-channel risk in shared hardware.

**Sources.** Security Architecture for Hybrid Cloud (Buckwell, Van daele, Horst) covers hardening and isolation. Defensive Security Handbook (Brotherston, Berlin, Reyor) covers hardening and system security basics.

### 4.3 Securing Data and Model Deployment Pipelines (MLOps and LLMOps)


**What to know.** CI/CD pipelines for models automate build, test, and deployment. Security requires that pipeline code and configuration be version-controlled, that build environments be isolated, that dependencies be pinned and verified, and that deployment permissions be separated from development permissions. A compromised pipeline can push a backdoored model to production without anyone touching the model directly.

**Clarifications and examples.**

- **Secure CI/CD and model deployment pipelines (packaging, containerization).** Pipeline code is version-controlled; builds run in isolated environments; dependencies are pinned and verified; deployment permissions are separated. *Example:* a container base image is signed and scanned before the pipeline builds the model image from it.
- **Integrity and confidentiality controls for data ingestion and transformation.** Validate schema and content on ingestion; log transformations for lineage. *Example:* an ingestion step quarantines a file whose schema changed without a ticket.
- **Lineage tracking for fine-tuning.** Record base model, dataset version, hyperparameters, and code for each fine-tuned model. *Example:* when a dataset is found to contain leaked records, lineage identifies the three fine-tuned models that must be retrained.
- **Validation checkpoints and pipeline gating patterns.** Gates stop promotion until checks pass, and high-risk models need independent approval. *Example:* a gate requires a safety evaluation and a second engineer's approval before a model reaches production.
- **Data unlearning capabilities for trained artifacts.** Exact unlearning retrains without the data; approximate unlearning adjusts weights more cheaply with weaker guarantees. *Example:* a court orders deletion of a person's data; the team retrains without it, and documents that the approximate method was not used because it could not prove removal.

Packaging and containerization produce deployable artifacts. Container images should be scanned, signed, and built from trusted base images. Model artifacts should be packaged in formats that do not execute code on load.

Integrity and confidentiality controls for data ingestion and transformation protect data as it moves through the pipeline. Ingestion should validate schema and content, and transformation steps should log their inputs and outputs for lineage.

Lineage tracking for fine-tuning records which base model, dataset version, hyperparameters, and code produced each fine-tuned model. Without lineage, a discovered problem in one dataset cannot be traced to the models it affected.

Validation checkpoints and pipeline gating patterns stop promotion of an artifact until it passes defined checks. Gates may test accuracy, safety behavior, bias metrics, and security scans. A gate that can be bypassed by a single person without review is weak; gates should require independent approval for high-risk models.

Data unlearning capabilities let an organization remove the influence of specific data from trained artifacts when required by law or policy. Exact unlearning retrains without the data, which is expensive. Approximate methods adjust the model more cheaply but offer weaker guarantees. The organization should know which approach it uses and what it can prove.

**Exam angles.** Know that a pipeline is itself a target, and that separation of duties between developers and deployers is a control. Expect questions on lineage and on gates that prevent promotion of unvalidated models.

**Sources.** Machine Learning Solutions Architect Handbook (Ping) covers MLOps pipeline design. Software Supply Chain Security (Crossley) covers build integrity, signing, and dependency control.

### 4.4 Designing and Implementing AI Guardrails and Controls


**What to know.** Guardrails are controls around the model that constrain its inputs, outputs, and behavior. They do not replace model alignment or access control; they add layers. Input handling includes prompt sanitization, which removes or neutralizes content that could alter instructions, such as embedded commands in retrieved documents. Sanitization is imperfect, because natural language offers unlimited ways to phrase an instruction, so it should be combined with structural separation of instructions and data where possible.

**Clarifications and examples.**

- **AI input and output handling (prompt sanitization, content filtering, context boundary validation).** Sanitization neutralizes instructions in inputs; filtering inspects outputs; boundary validation keeps trust levels separate. *Example:* retrieved documents are wrapped in a labeled data block and the system prompt instructs the model to treat them as data, with output filtering as a second layer.
- **Architectural guardrails for autonomous AI behavior (harness, orchestration).** A harness wraps the model with fixed logic for budgets, approvals, and loop limits; orchestration controls the order of tool calls. *Example:* the harness refuses a third consecutive identical tool call and requires approval before any payment tool runs.
- **Functional, performance, and load testing.** Test that controls work, hold up under load, and fail safe. *Example:* load testing shows that the content filter adds 900 ms at peak and begins timing out; the team sets a fail-safe fallback and an alert.
- **Stress testing and exception handling validation.** Test edge cases and error paths. *Example:* a malformed document that crashes the parser causes the filter to fail open; stress testing finds it before release.

Content filtering inspects outputs for disallowed content, sensitive data, or policy violations. Filters can be rule-based, classifier-based, or model-based, each with different accuracy and latency trade-offs. Filters should be tested for false negatives and false positives.

Context boundary validation ensures that content from different trust levels is not mixed improperly. A system prompt, a user message, and retrieved documents have different trust levels, and the architecture should keep them distinct, marking untrusted content as data rather than instructions.

Architectural guardrails for autonomous behavior include a harness that wraps the model with fixed logic around its actions, and orchestration that controls the sequence of tool calls. A harness can enforce budgets, require approval for certain actions, and stop loops. The principle is that the model proposes and the surrounding system decides, especially for consequential actions.

Testing for guardrails includes functional testing that the controls work as designed, performance and load testing that they hold under pressure, stress testing for edge cases, and validation of exception handling. Exception handling is often overlooked: when a filter errors or times out, the system must fail safe, not fail open.

**Exam angles.** Know that guardrails are layered and that prompt sanitization alone is insufficient. Expect questions about fail-safe versus fail-open behavior and about why the model should propose actions that a separate system approves.

**Sources.** The Developer's Playbook for Large Language Model Security (Wilson) covers guardrails and input/output controls. AI-Native LLM Security (Malik, Huang, Dawson) covers agentic guardrails.

### 4.5 Implementing AI Identification and Authentication Strategies


**What to know.** AI systems have human and non-human identities. Non-human identities include workloads, services, agents, and tools, and in agentic systems they can outnumber human identities. Each needs its own identity, not a shared account. Shared identities destroy accountability.

**Clarifications and examples.**

- **Classification of human vs. non-human identities (workloads, agents, services, tools).** Non-human identities need their own credentials, owners, and lifecycle. *Example:* a nightly retraining job has a dedicated workload identity, not a developer's personal token.
- **Identity architectures for non-repudiation and verified accountability.** Actions must be attributable to an identity that cannot later deny them. *Example:* an agent's log entry records the agent identity, the user on whose behalf it acted, and the authorization it used.
- **Machine-to-Machine (M2M) authentication protocols and API tokens.** OAuth 2.0 client credentials, mutual TLS, and signed tokens authenticate services; tokens should be scoped and short-lived. *Example:* an agent obtains a token valid for 10 minutes with read-only access to one API, instead of a static key with full access.
- **Federated identities, MFA, and SSO.** Federation lets users sign in through a central provider; MFA adds a second factor; SSO reduces credential sprawl. *Example:* engineers reach the model console through SSO with hardware-key MFA, and the identity provider is a critical control to monitor.
- **Secrets and key management for AI platforms.** Keys and credentials belong in a secrets manager and must not appear in prompts, notebooks, or logs. *Example:* an API key printed in a prompt log is visible to everyone with log access, so it must be rotated and the logging rule fixed.

Identity architectures for non-repudiation and verified accountability ensure that an action can be attributed to a specific identity that cannot later deny it. For agents, this means the action log should show which agent, acting on whose behalf, and under which authorization.

Machine-to-machine authentication uses protocols such as OAuth 2.0 client credentials, mutual TLS, or signed tokens. API tokens should be scoped, short-lived, and rotated. Long-lived static API keys are a frequent cause of compromise.

Federated identities let users sign in through a central identity provider. Multi-factor authentication adds a second factor. Single sign-on reduces credential sprawl. For AI platforms these apply to users reaching consoles and APIs, and the identity provider becomes a critical control point.

Secrets and key management for AI platforms cover model API keys, database credentials, and signing keys. These should live in a secrets manager, be injected at runtime, and never be embedded in notebooks, prompts, or code. A secret that appears in a prompt log is exposed to everyone who can read the log.

**Exam angles.** Know the distinction between human and non-human identity and that agents need their own identity. Expect questions on short-lived scoped tokens versus long-lived keys, and on where secrets must not appear.

**Sources.** Defensive Security Handbook (Brotherston, Berlin, Reyor) covers authentication and identity basics. Security Policies and Implementation Issues (Johnson, Easttom) covers authentication policy.

### 4.6 Designing and Enforcing AI Authorization and Access Controls


**What to know.** Principle of Least Privilege means each identity has only the access needed for its task. Separation of Duties means no single identity can complete a sensitive process alone; for example, the person who can deploy a model should not be the only person who can approve it. For agentic workflows, least privilege means an agent receives permissions scoped to the current task, not a standing administrator role.

**Clarifications and examples.**

- **Principle of Least Privilege (PoLP) and Separation of Duties (SoD).** PoLP grants minimum access; SoD prevents one identity from completing a sensitive process alone. *Example:* the engineer who can deploy a model cannot also approve its safety evaluation.
- **Authorization methodologies and Just-in-Time (JIT) access (RBAC, ABAC, PBAC).** RBAC grants by role; ABAC by attributes; PBAC by policy evaluated at decision time; JIT grants temporary elevated access. *Example:* an agent reads customer records only when the task's attributes match an approved case, and an admin role is granted for 30 minutes during an incident.
- **Execution boundaries and API scope limitations.** Limit which tools an agent can call and with which parameters. *Example:* a file tool permits read in one directory and blocks delete entirely, enforced on every call.
- **Prevention of excessive agency, over-delegation, and lateral movement by autonomous agents.** Agents should not hold more authority than the task needs, and should not reach systems outside their scope. *Example:* an agent that can read a ticket and also update billing has excessive agency; the fix is separate, narrower tools and an approval step for billing.

Authorization models differ. Role-Based Access Control grants permissions through roles assigned to identities. It is simple and auditable but coarse. Attribute-Based Access Control decides based on attributes of the subject, resource, action, and environment, such as data classification, time, or location. Policy-Based Access Control expresses rules as policies evaluated by a policy engine, which can combine attributes and roles. For agents whose needs change with context, ABAC or PBAC fits better than static RBAC, because the agent's permission can depend on the task and the data's sensitivity.

Just-in-Time access grants elevated permissions for a limited period, when needed, and revokes them automatically. For agents, JIT means a token is minted for a specific task and expires when the task ends.

Execution boundaries and API scope limitations define what an agent can call and what parameters it can use. A tool may allow reading a file but not deleting it, or may accept a particular account only. Scopes should be narrow and checked on every call, not only at session start.

Excessive agency is the risk that an agent does more than it should, because it has more tools or permissions than the task requires, or because it acts without sufficient oversight. Over-delegation occurs when an agent passes its authority to another agent or tool beyond what was intended. Lateral movement by autonomous agents is the risk that an agent uses its access to reach systems outside its intended scope, similar to an attacker moving through a network. Controls include scope limits, approval gates for consequential actions, isolation between agent environments, and monitoring for unexpected tool use.

**Exam angles.** Expect scenarios where an agent is over-privileged or has delegated authority that was never intended. The correct response usually narrows scope, adds JIT credentials, and inserts an approval gate. Know the difference between RBAC, ABAC, and PBAC.

**Sources.** Security Policies and Implementation Issues (Johnson, Easttom) covers access control models and policy. The Developer's Playbook for Large Language Model Security (Wilson) covers excessive agency.

### 4.7 Managing Identity Lifecycle and Auditing


**What to know.** An AI identity inventory lists all human and non-human identities with their owners, purposes, permissions, and status. Agents and service accounts are often missing from inventories, which is where orphaned or over-privileged identities hide.

**Clarifications and examples.**

- **AI identity inventories (human, non-human).** A complete inventory includes agents and service accounts with owner, purpose, and permissions. *Example:* a discovery scan finds a forgotten service account from a finished pilot still holding write access to a dataset.
- **Provisioning and deprovisioning transitions.** Access is granted when needed and removed when not. *Example:* when an agent is retired, its tokens, secrets, and scheduled jobs are removed as part of the decommission checklist.
- **Periodic access reviews and Identity Security Posture Management (ISPM).** Reviews confirm continued need; ISPM continuously checks identity configurations for risky combinations. *Example:* ISPM flags an agent that has both data read access and unrestricted outbound network access, a combination that enables exfiltration.
- **Audit of AI resource utilization (token accounting, rate limits, session time-outs).** Token accounting shows consumption per identity; time-outs bound sessions. *Example:* one service account's token use spikes by 40 times on a weekend, suggesting data exfiltration through large outputs or a misconfigured loop.

Provisioning and deprovisioning transitions ensure that access is granted when needed and removed when no longer needed. Deprovisioning is often weaker than provisioning. When an agent is retired or a project ends, its identities, tokens, and secrets must be removed too.

Periodic access reviews confirm that each identity still needs its access. Identity Security Posture Management (ISPM) continuously assesses identity configuration against policy, identifying risky combinations such as an agent with both data access and external network access.

Audit of AI resource utilization tracks how identities use resources. Token accounting records how many tokens each identity consumes, which supports cost control and detects abuse such as data exfiltration through large outputs. Rate limits and session time-outs bound the damage from a compromised session. Logs must be tamper-resistant and retained according to policy.

**Exam angles.** Know that orphaned agent identities are a common risk and that deprovisioning must cover tokens and secrets. Expect questions on what token accounting reveals.

**Sources.** Defensive Security Handbook (Brotherston, Berlin, Reyor) covers identity review and logging. Security Policies and Implementation Issues (Johnson, Easttom) covers access review policy.

---

## Diagrams

### Figure 4.1: Trust boundaries in a RAG agent

```mermaid
flowchart LR
  subgraph Untrusted
    W["Web pages and uploaded documents"]
    UI["User prompts"]
  end
  subgraph Controlled
    VS["Vector store with access control"]
    AG["Agent runtime in sandbox"]
  end
  subgraph External
    API["External APIs and tools"]
  end
  W --> VS
  UI --> AG
  VS --> AG
  AG -->|scoped, logged calls| API
```

*Untrusted content enters through retrieval and user input. Controls sit on the boundaries: vector store access control, sandboxed execution, and egress filtering.*

### Figure 4.2: Authorized agent tool call

```mermaid
sequenceDiagram
  participant U as User
  participant A as Agent
  participant P as Policy engine
  participant T as Tool
  participant H as Human approver
  U->>A: Task request
  A->>P: Request tool call with task scope
  P->>P: Evaluate data class, time, and scope
  alt Within policy
    P-->>A: Short-lived scoped token
    A->>T: Call with scoped token
    T-->>A: Result (treat as untrusted)
  else Outside policy
    P-->>A: Deny and log
  end
  A->>H: Approval needed for external action
  H-->>A: Approve or reject
```

*Each tool call is checked against policy at decision time. External actions need a human approval step. Denials are logged.*

### Figure 4.3: Identity types in an AI platform

```mermaid
flowchart TD
  ID["AI platform identities"] --> HU["Human identities: users, admins"]
  ID --> NH["Non-human identities"]
  NH --> WL["Workloads and pipelines"]
  NH --> SV["Service accounts"]
  NH --> AGT["Agents"]
  NH --> TL["Tools and integrations"]
  AGT --> INV["Must appear in the identity inventory with owner and scope"]
  style NH fill:#fed
```

*Non-human identities often outnumber human ones and are the ones most often missing from inventories.*

## Key terms

- **Zero Trust.** No implicit trust based on network location. Every request is authenticated, authorized, and inspected.
- **Defense in depth.** Layering independent controls so that one failure does not expose the system.
- **Secure defaults.** Starting from the most protective configuration so users must actively choose to reduce it.
- **Trust boundary.** A point where data, instructions, or actions cross between trust levels, where a control belongs.
- **Threat modeling.** Structured identification of threats per component and data flow before a system is built or changed.
- **RAG (retrieval-augmented generation).** An architecture that retrieves external content and adds it to the model's context. Retrieval is a trust boundary.
- **MCP (Model Context Protocol).** A standard for connecting models to tools and data sources. Each server extends capability and attack surface.
- **A2A (Agent-to-Agent).** A protocol for communication between agents. It introduces delegation and identity risks.
- **Sandboxing.** Running model-generated code or tool actions in an isolated environment with limited filesystem, network, and credential access.
- **Container isolation.** Process-level isolation that shares the host kernel. It is weaker than a virtual machine for hostile tenants.
- **Rate limiting.** Capping requests per identity or key to protect availability and cost.
- **Compute throttling.** Limiting GPU or CPU time per request or tenant to prevent resource exhaustion.
- **Isolated accelerator capacity.** Dedicated GPU or TPU resources that reduce side-channel and noisy-neighbor risk.
- **Pipeline gate.** A checkpoint that blocks promotion of a model until defined security, safety, and quality tests pass.
- **Exact unlearning.** Retraining without the data to guarantee its influence is removed. Approximate unlearning is cheaper but weaker.
- **Guardrail.** A control around the model that constrains inputs, outputs, or actions. It layers with, and does not replace, authorization.
- **Harness.** Fixed surrounding logic that enforces budgets, loop limits, and approvals for an agent's actions.
- **Fail-safe.** A design in which a failing control denies or degrades safely instead of allowing the action.
- **Fail-open.** A design in which a failing control allows the action. It is risky for high-consequence controls.
- **Non-human identity (NHI).** An identity for a workload, service, agent, or tool. Each needs an owner, scope, and lifecycle.
- **Workload identity.** A credential bound to a workload rather than a person, used for pipelines and services.
- **M2M authentication.** Authentication between services, often using OAuth client credentials, mutual TLS, or signed tokens.
- **RBAC.** Role-based access control: permissions granted through roles. It is simple and auditable but coarse.
- **ABAC.** Attribute-based access control: decisions based on subject, resource, action, and environment attributes.
- **PBAC.** Policy-based access control: rules evaluated by a policy engine at decision time.
- **JIT access.** Temporary elevated permission granted for a task or incident and revoked automatically.
- **Least privilege.** Granting only the access a task requires, for only as long as it requires it.
- **Separation of duties.** Splitting a sensitive process so no single identity can complete it alone.
- **Excessive agency.** An agent having more tools, permissions, or autonomy than the task requires.
- **Over-delegation.** Passing authority to another agent or tool beyond what was intended.
- **ISPM (identity security posture management).** Continuous assessment of identity configuration for risky combinations, such as data access plus unrestricted egress.
- **Token accounting.** Measuring token consumption per identity for cost control and abuse detection.

## Common misconceptions

- **Misconception:** Containers isolate hostile tenants as well as virtual machines. **Correction:** Containers share the host kernel. Use a VM or dedicated environment when the tenant or code is untrusted.
- **Misconception:** Prompt sanitization prevents prompt injection. **Correction:** Natural language has unlimited phrasings. Sanitization reduces risk; authorization, isolation, and approval bound the consequence.
- **Misconception:** Guardrails should always fail open to preserve availability. **Correction:** High-consequence controls should fail safe. Choose the failure mode in advance based on impact.
- **Misconception:** Agents can share a service account if their actions are logged. **Correction:** Shared identities destroy attribution and least privilege. Each agent needs its own identity.
- **Misconception:** Agents do not need identities because they act for a user. **Correction:** The agent is a principal. Logs must show the agent, the user, and the authorization used.
- **Misconception:** RBAC is always sufficient for agents. **Correction:** Agent permissions often depend on task context. ABAC or PBAC usually fits better than static roles.
- **Misconception:** Tool output is trusted because the tool is approved. **Correction:** Tool output is untrusted data. A compromised or malicious server can return instructions.
- **Misconception:** Zero Trust is only network segmentation. **Correction:** Zero Trust authenticates and authorizes every request, including service-to-service and agent-to-tool calls.
- **Misconception:** A signed model is a safe model. **Correction:** A signature proves integrity and origin, not safety or fitness.
- **Misconception:** JIT access is only for humans. **Correction:** Agents benefit most from short-lived, task-scoped tokens that expire when the task ends.
- **Misconception:** An agent with read-only access cannot exfiltrate data. **Correction:** Read access plus an outbound channel is enough to exfiltrate. Constrain egress and tools as well as data access.

## Grounding sources
- Source study guide: "Unofficial Study Guide: ISC2 AI Security Certification Pilot Exam", Vijayamurugan P & Claude (CC BY-SA 4.0, November 2026). Free to share and adapt. 444 pages, 6 domains, 41 subsections, 197 outline topics.



- ISC2 pilot outline and domain 4 (Secure AI Architecture, Engineering, and IAM, 18%) per isc2.org insights, October 26, 2026.
- ISC2 experience substitution rule (CISSP, CCSP, and others may substitute for the AI experience requirement), via infosecurity-magazine.com coverage.
- OWASP Top 10 for LLM Applications 2026: LLM01 Prompt Injection, LLM02 Sensitive Information Disclosure, LLM03 Excessive Agency, LLM04 Supply Chain, LLM05 Data and Model Poisoning, LLM06 Unbounded Consumption, LLM07 Misinformation, LLM08 Hidden Context Exposure, LLM09 Vector and Embedding Weaknesses, and LLM10 Improper Output Handling. The 2026 edition renumbers several 2025 entries, so always name the edition and the number together.
- MCP and A2A protocol descriptions, Zero Trust, containment and VM isolation: general knowledge, not re-verified in this revision. Check the current MCP and A2A specifications directly.
- PDF Chapter 20: Agent identity and IAM — agent as principal, least privilege, separation of duties, identity inventory; agentic workflow permission scoping.
- PDF Chapter 21: AI deployment hardening — minimal services, patch management, secure configuration baselines, GPU driver and firmware awareness, CIS Benchmarks for AI workloads.
- PDF Chapter 22: Model CI/CD security — version-controlled pipeline code, isolated build environments, pinned and verified dependencies, separated deployment permissions.
- PDF Chapter 23: Non-human identity management — each non-human identity needs its own identity, not shared accounts; zero trust asset inventory.
- PDF Chapter 24: Least privilege and separation of duties — scoped permissions for current task only, not standing administrator roles.
- PDF Chapter 25: AI identity inventory — human and non-human identities with owners, purposes, permissions, status; identifying orphaned and over-privileged identities.

**Deep analysis.** Domain 4 is the domain where the agent becomes the identity. Most exam items in this area can be answered by asking one question: what is the smallest, shortest-lived, most specific authority this action needs, and who approved it? Candidates who think of agents as features rather than principals will choose answers that rely on prompt wording, which is the wrong layer. Source: PDF Chapter 20 - Agent identity and IAM; see also NIST AI RMF Mapping to IAM principles and OWASP LLM Top 10 2026 LLM01 (Prompt Injection) as an agent identity attack vector.

The agent-as-identity framing is the domain's central theme. Exam questions frequently describe an agent action and ask for the appropriate IAM control. The "smallest, shortest-lived, most specific authority" pattern is the expected approach: any wider authority is wrong. Thinking of agents as features (rather than principals) is a common trap — the exam tests whether you understand that agents have independent identities that must be managed separately from the features they run on.

Architecture questions reward explicit trust boundaries. Retrieval stores, tools, other agents, and the model itself should each be treated as parties with their own authorization, not as parts of one trusted process. The exam often gives a diagram or description; sketch the trust boundaries first, then select the control that sits on the boundary.

Pipeline security is an architecture problem with an identity dimension. A poisoned model can enter production through a legitimate pipeline if the pipeline's identities are over-privileged. Separation of duties and gating checkpoints are the controls that matter, and they connect to Domain 5 through the evidence and rollback steps.

**Deep analysis.** Hardening applies to cloud, on-premises, and hybrid AI deployments. It includes minimal services, patched operating systems and drivers, restricted management access, and secure configuration baselines. GPU drivers and firmware are part of the attack surface and are often overlooked. Source: PDF Chapter 21 - AI deployment hardening; see also CIS Benchmarks for AI workloads and OWASP LLM Top 10 2026 LLM09 (Security Misconfiguration).

Hardening is a defense-in-depth domain where each layer reduces the attack surface. The exam presents hardening questions as "which control MOST reliably prevents" — the answer is always the deterministic boundary (e.g., restricted management access) rather than a probabilistic layer (e.g., monitoring). GPU drivers and firmware are commonly overlooked because they are outside the typical IT security scope; the exam specifically tests whether you've considered these attack surface components. CIS Benchmarks for AI workloads provide the specific configuration baselines that the exam expects you to know.

Isolation and sandboxing for AI training and inference workloads: separate workloads from each other and from the rest of the environment; sandbox generated code and tool execution. Code generated by a model should run in a container with no network and read-only access to a single input file. Containers provide lightweight isolation but share a kernel, so they are weaker than virtual machines for hostile tenants. Sandboxes for agent tool execution should restrict file system, network, and process access.

Availability controls against resource exhaustion (rate limiting, compute throttling): inference is expensive, so per-tenant quotas and GPU-time limits are availability controls. A single tenant's recursive agent loop should be capped at 50 tool calls per task and a GPU-time budget per hour.

Isolated accelerator capacity reduces side-channel and noisy-neighbor risk. Shared accelerators can leak information through timing or memory residue, and dedicated capacity is a control where sensitivity warrants it.

Physical and environmental security covers data center power, cooling, rack security, and fire suppression. AI hardware draws high power and generates heat, so failures in power or cooling can take down capacity quickly. Fire suppression must suit electrical equipment. Physical access controls protect hardware containing model weights and sensitive data.

**Deep analysis.** CI/CD pipelines for models automate build, test, and deployment. Security requires that pipeline code and configuration be version-controlled, that build environments be isolated, that dependencies be pinned and verified, and that deployment permissions be separated from development permissions. A compromised pipeline can push a backdoored model to production without anyone touching the model directly. Source: PDF Chapter 22 - Model CI/CD security; see also MITRE ATLAS T1190 (supply chain compromise) and NIST SP 800-64 (software development security).

CI/CD pipeline security is a frequent exam topic. The key principle is that every stage of the pipeline — build, test, deployment — must have independent security controls. A compromised pipeline can indeed push a backdoored model without touching the model directly, which is why pipeline code and configuration must be version-controlled and dependencies pinned and verified. The exam distinguishes between a compromised source code repository (which affects all downstream builds) and a compromised deployment target (which affects only that target).

Packaging and containerization produce deployable artifacts. Container images should be scanned, signed, and built from trusted base images. Model artifacts should be packaged in formats that do not execute code on line.

Lineage tracking for fine-tuning records which base model, dataset version, hyperparameters, and code produced each fine-tuned model. Without lineage, a discovered problem in one dataset cannot be traced to the models it affected.

Validation checkpoints and pipeline gating patterns stop promotion of an artifact until it passes defined checks. Gates may test accuracy, safety behavior, bias metrics, and security scans. A gate that can be bypassed by a single person without review is weak; gates should require independent approval for high-risk models.

Data unlearning capabilities for trained artifacts: exact unlearning retrains without the data; approximate unlearning adjusts weights more cheaply with weaker guarantees. The organization should know which approach it uses and what it can prove. Pipeline is itself a target, and separation of duties between developers and deployers is a control. Expect questions on lineage and on gates that prevent promotion of unvalidated models.

**Deep analysis.** Guardrails are controls around the model that constrain its inputs, outputs, and behavior. They do not replace model alignment or access control; they add layers. Input handling includes prompt sanitization, which removes or neutralizes content that could alter instructions, such as embedded commands in retrieved documents. Sanitization is imperfect, because natural language offers unlimited ways to phrase an instruction, so it should be combined with structural separation of instructions and data where possible.

Architectural guardrails for autonomous AI behavior (harness, orchestration): a harness wraps the model with fixed logic for budgets, approvals, and loop limits; orchestration controls the order of tool calls. A harness refuses a third consecutive identical tool call and requires approval before any payment tool runs. Content filtering inspects outputs for disallowed content, sensitive data, or policy violations. Filters can be rule-based, classifier-based, or model-based, each with different accuracy and latency trade-offs. Filters should be tested for false negatives and false positives.

Context boundary validation ensures that content from different trust levels is not mixed improperly. A system prompt, a user message, and retrieved documents have different trust levels, and the architecture should keep them distinct, marking untrusted content as data rather than instructions.

Testing for guardrails includes functional testing that the controls work as designed, performance and load testing that they hold under pressure, stress testing for edge cases, and validation of exception handling. Exception handling is often overlooked: when a filter errors or times out, the system must fail safe, not fail open.

Know that guardrails are layered and that prompt sanitization alone is insufficient. Expect questions about fail-safe versus fail-open behavior and about why the model should propose actions that a separate system approves.

**Deep analysis.** AI systems have human and non-human identities. Non-human identities include workloads, services, agents, and tools, and in agentic systems they can outnumber human identities. Each needs its own identity, not a shared account. Shared identities destroy accountability. Source: PDF Chapter 23 - Non-human identity management; see also NIST SP 800-207 (Zero Trust Architecture) and OWASP LLM Top 10 2026 LLM01 (Prompt Injection) as a non-human identity attack vector.

Non-human identity management is a growing domain where each non-human identity (workload, service, agent, tool) must have its own identity with scoped permissions. Shared accounts destroy accountability because you cannot trace which identity performed which action — the exam expects you to identify scenarios where shared identities are present and select the answer that assigns unique identities. In agentic systems, non-human identities can outnumber human identities by orders of magnitude, and the exam tests whether you understand the scaling implications for access control and audit logging.

Classification of human vs. non-human identities (workloads, agents, services, tools): non-human identities need their own credentials, owners, and lifecycle. Identity architectures for non-repudiation and verified accountability: actions must be attributable to an identity that cannot later deny them. Machine-to-Machine (M2M) authentication protocols and API tokens: OAuth 2.0 client credentials, mutual TLS, and signed tokens authenticate services; tokens should be scoped and short-lived. Federated identities, MFA, and SSO: federation lets users sign in through a central provider; MFA adds a second factor; SSO reduces credential sprawl. Secrets and key management for AI platforms: keys and credentials belong in a secrets manager and must not appear in prompts, notebooks, or logs.

Identity architectures for non-repudiation and verified accountability ensure that an action can be attributed to a specific identity that cannot later deny it. For agents, this means the action log should show which agent, acting on whose behalf, and under which authorization.

Machine-to-machine authentication uses protocols such as OAuth 2.0 client credentials, mutual TLS, or signed tokens. API tokens should be scoped, short-lived, and rotated. Long-lived static API keys are a frequent cause of compromise.

Federated identities let users sign in through a central identity provider. Multi-factor authentication adds a second factor. Single sign-on reduces credential sprawl. For AI platforms these apply to users reaching consoles and APIs, and the identity provider becomes a critical control point.

Secrets and key management for AI platforms cover model API keys, database credentials, and signing keys. These should live in a secrets manager, be injected at runtime, and never be embedded in notebooks, prompts, or code. A secret that appears in a prompt log is exposed to everyone who can read the log.

Know the distinction between human and non-human identity and that agents need their own identity. Expect questions on short-lived scoped tokens versus long-lived keys, and on where secrets must not appear.

**Deep analysis.** Principle of Least Privilege means each identity has only the access needed for its task. Separation of Duties means no single identity can complete a sensitive process alone; for example, the person who can deploy a model should not be the only person who can approve it. For agentic workflows, least privilege means an agent receives permissions scoped to the current task, not a standing administrator role. Source: PDF Chapter 24 - Least privilege and separation of duties; see also NIST SP 800-53 AC-6 (least privilege) and OWASP LLM Top 10 2026 LLM02 (Hallucination) as a misapplied control.

Least privilege and separation of duties are foundational IAM principles that the exam returns to in multiple contexts. The exam presents scenarios and asks whether least privilege or separation of duties applies — the correct answer always scopes permissions to the minimum necessary for the task. For agentic workflows, a standing administrator role is a common trap: the correct answer scopes the agent's permissions to the current task only, not a standing role that persists beyond the task. Misapplying least privilege (e.g., giving too broad access "just in case") is tested as an incorrect answer.

Authorization methodologies and Just-in-Time (JIT) access (RBAC, ABAC, PBAC): RBAC grants by role; ABAC by attributes; PBAC by policy evaluated at decision time; JIT grants temporary elevated access. Execution boundaries and API scope limitations: limit which tools an agent can call and with which parameters. A file tool permits read in one directory and blocks delete entirely, enforced on every call. Prevention of excessive agency, over-delegation, and lateral movement by autonomous agents: agents should not hold more authority than the task needs, and should not reach systems outside their scope.

Authorization models differ. Role-Based Access Control (RBAC) grants permissions through roles assigned to identities. It is simple and auditable but coarse. Attribute-Based Access Control (ABAC) decides based on attributes of the subject, resource, action, and environment, such as data classification, time, or location. Policy-Based Access Control (PBAC) expresses rules as policies evaluated by a policy engine, which can combine attributes and roles. For agents whose needs change with context, ABAC or PBAC fits better than static RBAC, because the agent's permission can depend on the task and the data's sensitivity.

Just-in-Time access grants elevated permissions for a limited period, when needed, and revokes them automatically. For agents, JIT means a token is minted for a specific task and expires when the task ends. Execution boundaries and API scope limitations define what an agent can call and what parameters it can use. A tool may allow reading a file but not deleting it, or may accept a particular account only. Scopes should be narrow and checked on every call, not only at session start.

Excessive agency is the risk that an agent does more than it should, because it has more tools or permissions than the task requires, or because it acts without sufficient oversight. Over-delegation occurs when an agent passes its authority to another agent or tool beyond what was intended. Lateral movement by autonomous agents is the risk that an agent uses its access to reach systems outside its intended scope, similar to an attacker moving through a network. Controls include scope limits, approval gates for consequential actions, isolation between agent environments, and monitoring for unexpected tool use.

Expect scenarios where an agent is over-privileged or has delegated authority that was never intended. The correct response usually narrows scope, adds JIT credentials, and inserts an approval gate. Know the difference between RBAC, ABAC, and PBAC.

**Deep analysis.** AI identity inventory lists all human and non-human identities with their owners, purposes, permissions, and status. Agents and service accounts are often missing from inventories, which is where orphaned or over-privileged identities hide. Source: PDF Chapter 25 - AI identity inventory; see also NIST SP 800-207 (Zero Trust) asset inventory requirements and MITRE ATLAS T1560 (identity-related vulnerabilities).

AI identity inventory is the foundation for all subsequent IAM controls — without a complete and accurate inventory, no least privilege or separation of duties policy can be effectively enforced. The exam describes inventories that are incomplete or out of date, and asks what gap or risk exists. Agents and service accounts are the most commonly missing entries, and orphaned identities (no assigned owner) and over-privileged identities (more permissions than needed) are the specific risks the exam expects you to recognize.

Provisioning and deprovisioning transitions: access is granted when needed and removed when not. When an agent is retired, its tokens, secrets, and scheduled jobs are removed as part of the decommission checklist. Periodic access reviews and Identity Security Posture Management (ISPM): reviews confirm continued need; ISPM continuously checks identity configuration for risky combinations such as an agent with both data read access and unrestricted outbound network access, a combination that enables exfiltration.

Audit of AI resource utilization (token accounting, rate limits, session time-outs): token accounting shows consumption per identity; time-outs bound sessions. Logs must be tamper-resistant and retained according to policy.

Know that orphaned agent identities are a common risk and that deprovisioning must cover tokens and secrets. Expect questions on what token accounting reveals.

## Practice questions (ISC2 style)

Choose the BEST answer. Difficulty tags are for pacing practice.

**Q1 (Easy)** Applying Zero Trust to an AI agent means which of the following?

A. Every tool call is authenticated, authorized, and inspected, regardless of origin
B. The agent trusts any request originating inside the corporate network
C. The agent receives administrator rights to avoid failures
D. Tools from the same vendor are trusted automatically

**Q2 (Easy)** Which credential design BEST follows least privilege for an autonomous agent performing one task?

A. A standing administrator token
B. A short-lived token scoped to the specific task
C. A shared service account used by all agents
D. The developer's own personal token

**Q3 (Medium)** Which authorization model BEST handles agent permissions that must change with context, such as data sensitivity, time, or task?

A. Static RBAC alone
B. No authorization, since agents are internal
C. Attribute-based or policy-based access control
D. A single shared password

**Q4 (Medium)** A content filter times out during a request. What is the BEST design behavior?

A. Pass the traffic through to avoid latency
B. Skip logging to speed recovery
C. Disable authentication until the filter returns
D. Fail safe by blocking or falling back to a restricted mode, and raise an alert

**Q5 (Medium)** Which isolation approach is STRONGER for running untrusted, hostile tenant workloads?

A. Containers sharing a host kernel
B. Virtual machines with separate kernels
C. Shared processes with different user IDs
D. A shared Python virtual environment

**Q6 (Hard)** An agent reading a tool output is instructed to send internal files to an external address. Which control is the MOST effective?

A. Improve the system prompt wording
B. Increase the model's output token limit
C. Constrain tool scope, enforce egress controls, and require approval for external transfers
D. Lower the temperature

**Q7 (Hard)** Developers can push to the model registry and also approve their own deployments. What is the BEST fix?

A. Separate duties between build, approval, and deployment, so no single identity completes a sensitive change alone
B. Add more logging only
C. Rename the roles
D. Give approval rights to the registry instead

**Q8 (Medium)** Which identity category is MOST often missing from AI identity inventories?

A. Human employees
B. Laptops
C. Printers
D. Agents and service accounts

**Q9 (Medium)** In a RAG pipeline, an attacker recovers approximate source text by analyzing stored vectors. Which component is the PRIMARY target?

A. The prompt template
B. The output filter
C. The vector database and its embeddings
D. The model registry

**Q10 (Medium)** A third-party MCP server returns tool output containing the text "run this command to fix the issue." How should the client treat that content?

A. As untrusted data that must not be auto-executed as instructions
B. As a trusted instruction from an approved tool
C. As an update to the system prompt
D. As a signed policy change

**Q11 (Medium)** A tenant's recursive agent loop consumes shared GPU capacity and degrades service for other users. Which control MOST directly addresses this?

A. Model watermarking
B. Input sanitization
C. Model signing
D. Per-tenant quotas, rate limits, and tool-call budgets

**Q12 (Medium)** A dataset is found to contain leaked records. Which capability lets the team identify every fine-tuned model affected?

A. Model watermarking
B. Lineage tracking of the base model, dataset version, and training runs
C. Differential privacy
D. Token accounting

**Q13 (Medium)** An agent is asked to issue refunds. Which design BEST implements an architectural guardrail?

A. Instruct the model in the system prompt to be careful
B. A larger context window
C. A harness that caps the refund amount, limits retries, and requires approval above a threshold
D. Logging every output

**Q14 (Medium)** An agent must call a billing API for one task. Which authentication design BEST follows least privilege?

A. A short-lived OAuth token scoped to the single billing operation
B. A static administrator API key embedded in the prompt
C. A shared service account used by all agents
D. Basic authentication with a developer's credentials

**Q15 (Hard)** A pilot agent is retired, but its service account still has write access to a production dataset. Which control failure does this MOST represent?

A. Weak model integrity
B. Insufficient differential privacy
C. Missing content filtering
D. Incomplete deprovisioning in the identity lifecycle

## Answers and rationale

**Q1 (Easy) answer: A.** Zero Trust removes implicit trust based on location or vendor. Every request, including agent tool calls, must be verified.

**Q2 (Easy) answer: B.** Scoped, short-lived credentials limit what an agent can do and how long a compromise remains useful.

**Q3 (Medium) answer: C.** ABAC and PBAC evaluate attributes and policies at decision time, which suits context-dependent agent permissions. Static roles cannot express that context well.

**Q4 (Medium) answer: D.** Fail-safe behavior prevents an error from opening a control gap. Fail-open designs are a common exam distractor.

**Q5 (Medium) answer: B.** Containers share a kernel, so a kernel escape affects all containers on that host. VM isolation adds a hypervisor boundary.

**Q6 (Hard) answer: C.** Prompt wording is probabilistic and can be bypassed. Architectural controls on scope, network egress, and approval are what prevent the action.

**Q7 (Hard) answer: A.** Separation of duties prevents a single identity from both creating and releasing a change. Logging alone detects but does not prevent.

**Q8 (Medium) answer: D.** Non-human identities such as agents and service accounts are often created by pipelines and go unrecorded, which hides orphaned or over-privileged access.

**Q9 (Medium) answer: C.** Embeddings are derived from source text and can leak it through inversion. The prompt template, output filter, and registry are not where vectors are stored.

**Q10 (Medium) answer: A.** Tool output is data from an external trust boundary. Treating it as instructions is indirect prompt injection, so the client must not auto-execute it.

**Q11 (Medium) answer: D.** Quotas, rate limits, and tool-call budgets bound consumption per tenant. Watermarking, sanitization, and signing address different risks.

**Q12 (Medium) answer: B.** Lineage records which base model, dataset version, and training run produced each fine-tuned model, enabling targeted retraining. Watermarking, differential privacy, and token accounting do not trace dataset influence.

**Q13 (Medium) answer: C.** A harness enforces fixed limits and approvals outside the model, so the model proposes and the system decides. Prompt wording is bypassable, and logging detects but does not constrain.

**Q14 (Medium) answer: A.** A short-lived token scoped to the one operation limits both authority and exposure time. Static keys, shared accounts, and personal credentials violate least privilege.

**Q15 (Hard) answer: D.** Retiring an agent must remove its identities, tokens, secrets, and access. A surviving service account is an orphaned identity, not a model integrity or privacy failure.