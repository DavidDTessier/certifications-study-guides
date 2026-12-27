# Revision Sheets

One-page-per-domain compression for the final week. Each row gives a topic, the one thing to remember, and the trap that exam items use to separate candidates.

Use these after you have read the domain and attempted its questions, not as a first pass. The sheets assume the vocabulary in [GLOSSARY.md](GLOSSARY.md) and the coverage map in [COVERAGE.md](COVERAGE.md).

Suggested order: Domains 3 and 5 first (19% each), then Domain 4 (18%), then Domains 2 and 6 (17%), then Domain 1 (10%). These are study heuristics, not ISC2 standards or official answer guidance.

## Domain 1: AI Concepts and Security Fundamentals (10%)

| Topic | Remember | Typical trap |
|---|---|---|
| AI, ML, and deep learning | AI contains ML, which contains deep learning. Rule-based systems are AI but not ML. | Treating every AI system as a machine-learning system. |
| ML paradigms | Supervised uses labels; unsupervised finds structure; reinforcement learns from reward. | Calling reinforcement learning a form of unsupervised learning. |
| RAG and trust boundaries | Retrieval is a trust boundary. Enforce the caller's document permissions before similarity ranking and generation. | Accepting "the model only sees what it retrieves" as an access control. |
| Limitations versus vulnerabilities | Hallucination and drift are reliability limits. A vulnerability needs an attacker and a path to harm. | Calling every bad output an attack, or every attack a model limitation. |
| Drift | Model drift is accuracy decay, data drift changes inputs, concept drift changes the input-to-output relationship, behavioral drift changes execution without a deliberate internal update. | Assuming retraining fixes every drift without finding the cause. |
| Privacy techniques | Tokenization is vault-reversible, k-anonymity is linkable, differential privacy gives a formal bound. | Treating k-anonymity or tokenization as anonymization. |
| Attack timing | Poisoning acts at training or tuning, backdoors can arrive with the artifact and trigger at inference, RAG poisoning acts at runtime. | Assuming all poisoning requires a training run. |
| Guardrails versus boundaries | Filters and classifiers are probabilistic. Authorization, schema checks, sandboxes, rate limits, and human approval are the deterministic boundary. | Answering a high-consequence question with a stronger prompt or filter. |
| Use-case risk | Population, consequence, regulation, and autonomy set the risk tier. | Assuming more parameters or cloud hosting raises the tier. |

## Domain 2: AI Governance, Ethics, Risk, and Compliance (17%)

| Topic | Remember | Typical trap |
|---|---|---|
| Binding versus voluntary | The EU AI Act and GDPR are law. The NIST AI RMF is voluntary. ISO/IEC 42001 is a certifiable management-system standard. | Answering a legal-obligation question with NIST, or equating 42001 certification with AI Act compliance. |
| Policy hierarchy | Policy states principles and scope, standards set mandatory requirements, procedures describe the steps. | Letting a procedure define the governing principle. |
| Use-case inventory and shadow AI | The inventory is the main discovery control. Bans drive use underground; provide an approved alternative. | Assuming a ban eliminates shadow AI. |
| Accountability | A named owner accepts residual risk. The Ethics Officer advises; the accountable executive or owner decides. | Assigning final risk acceptance to a committee or an advisory role. |
| Risk tiers and blast radius | Human impact, reversibility, autonomy, and complexity set the tier. Blast radius measures how far an error spreads. | Assuming one model carries the same risk in every use. |
| Reassessment triggers | Model updates, drift, new populations, new data sources, vulnerability disclosures, and incidents restart review. | Treating approval as permanent. |
| Data derivation and contamination | A model can infer sensitive attributes never collected. Unlawfully collected data taints every model trained on it. | Assuming no collection means no privacy obligation. |
| Deletion | Deletion must reach derived datasets, embeddings, logs, and backups, and may require unlearning. | Assuming deleting the source rows removes the data from the model. |
| Oversight modes | HITL approves before action. HOTL acts with monitoring and override. Both need real authority, time, and information. | Calling a quick glance at the output human-in-the-loop. |
| Training effectiveness | Measure behavior change, early escalation, and reduced violations. | Using completion rates as proof that training worked. |

## Domain 3: AI Data Management, Privacy, and Model Security (19%)

| Topic | Remember | Typical trap |
|---|---|---|
| Ownership roles | The information owner is accountable for value and classification, the steward for quality and metadata, the controller for purpose and means under the GDPR. | Letting a steward make the controller's purpose decision. |
| Sovereignty versus residency | Sovereignty is the legal jurisdiction; residency is the storage location. Cross-border transfer needs a legal mechanism. | Checking only where data is stored and ignoring the applicable law. |
| Provenance versus lineage | Provenance is origin and license; lineage is the transformation history to the model. | Treating provenance as a record of every transformation. |
| Synthetic data | Synthetic data can memorize, leak, and carry bias. It needs its own provenance and validation. | Assuming synthetic data is automatically safe to share or train on. |
| Tokenization, pseudonymization, anonymization | Tokenization is reversible with the vault. Pseudonymization is reversible with a key and remains personal data. Anonymization must resist re-identification. | Using the three terms as synonyms. |
| Hashing | Hashing is pseudonymization, vulnerable to dictionary and brute-force attacks. | Calling a hash anonymization. |
| Privacy technique selection | Choose by the guarantee the scenario needs: controlled re-identification, bounded record influence, or practical anonymity. | Choosing differential privacy when the requirement is later re-identification. |
| DSPM, DLP, semantic filtering | DSPM finds and classifies sensitive data. DLP blocks boundary crossings. Semantic filtering catches meaning that patterns miss. | Assuming DLP only matches known patterns such as card numbers. |
| Encryption states | At rest protects storage, in transit protects traffic, in use needs confidential computing or a TEE. | Assuming at-rest encryption protects data while it is processed. |
| Key management and BYOK | BYOK lets the customer control the key, so revoking it cuts off the provider. Rotation limits exposure. | Assuming BYOK removes the provider from the trust boundary entirely. |
| Media sanitization | Overwriting is unreliable on flash. Cryptographic erasure destroys the key; micro-shredding destroys the media. | Assuming a delete or overwrite reliably erases SSD or cloud data. |
| Training-data integrity | Hash datasets, sign manifests, restrict write access, and pin immutable versions before every run. | Treating dataset versioning as optional bookkeeping. |
| Poisoning, evasion, extraction | Poisoning changes training data, evasion changes inference input, extraction queries the model to copy it. | Confusing extraction with theft of the weight files. |
| Backdoors | A backdoor behaves normally on clean inputs and needs trigger-based testing. | Concluding a model is clean because ordinary tests pass. |
| Model confidentiality, integrity, availability | Watermarking and fingerprinting prove and deter but do not prevent. Signing and hashing protect integrity. Rate limits and quotas protect availability. | Believing a watermark prevents model theft. |
| Model supply chain | A model download is a software install. Pin an immutable revision, verify hash and signature, check the license, and load in a sandbox. | Trusting a model card or a public hub as proof of integrity. |

## Domain 4: Secure AI Architecture, Engineering, and IAM (18%)

| Topic | Remember | Typical trap |
|---|---|---|
| Zero Trust | Every request is authenticated, authorized, and inspected, including service-to-service and agent-to-tool calls. The model is not an authorization engine. | Reducing Zero Trust to network segmentation. |
| Trust boundaries | RAG stores, tools, other agents, and the model are separate parties with their own authorization. | Treating the model and its tools as one trusted process. |
| Container versus VM isolation | Containers share the host kernel. Use a VM or dedicated environment for hostile tenants or untrusted code. | Assuming containers isolate hostile tenants as well as VMs. |
| Resource exhaustion | Rate limits, compute throttling, and per-tenant quotas are availability controls. | Treating availability as uptime only and ignoring denial of wallet. |
| Pipeline as a target | Version pipeline code, isolate builds, pin and verify dependencies, and separate deploy from develop. | Assuming a compromise requires touching the model directly. |
| Gates and lineage | Gates block promotion until tests pass. Lineage records base model, dataset version, hyperparameters, and code. | Deploying a model without an independent gate or lineage record. |
| Unlearning | Exact unlearning retrains without the data. Approximate methods are cheaper but cannot prove removal. | Claiming an approximate method proves the data is gone. |
| Guardrails | Guardrails layer with authorization and schema checks. Prompt sanitization alone does not prevent injection. | Answering an injection question with sanitization only. |
| Failure mode | High-consequence controls should fail safe, not fail open. Choose the mode in advance. | Assuming availability always outranks safety. |
| Harness and orchestration | The model proposes; the surrounding system decides. Budgets, loop limits, and approvals live outside the model. | Letting the model approve its own consequential actions. |
| Non-human identity | Every agent, service, and workload needs its own identity, owner, scope, and lifecycle. Logs show agent, user, and authorization. | Sharing a service account because actions are logged. |
| M2M authentication and secrets | Use short-lived scoped tokens, OAuth client credentials, or mTLS. Keep secrets in a manager, never in prompts or notebooks. | Accepting long-lived static API keys for convenience. |
| Authorization models | RBAC is coarse; ABAC and PBAC use context; JIT grants temporary elevation. | Assuming RBAC is always sufficient for context-dependent agents. |
| Excessive agency | Three roots: too-broad identity, too-broad tool scope, and a missing human gate. | Assuming read-only access prevents exfiltration; read plus egress is enough. |
| Identity lifecycle | Inventory agents and service accounts, deprovision tokens and secrets, run access reviews, use ISPM, and audit token accounting. | Deprovisioning the human user but leaving the agent identity live. |

## Domain 5: Secure AI Operations and Incident Response (19%)

| Topic | Remember | Typical trap |
|---|---|---|
| Operational roles | The model owner is accountable for behavior and changes; the data owner for the data used. | Assigning model changes to SecOps because it operates the endpoint. |
| Release requirements | Define human override baselines and reject-rate thresholds before launch. | Assuming a very low reject rate always means the filter is working. |
| Configuration drift | A provider's automatic update is a change. Track it against the approved baseline. | Treating vendor updates as outside change management. |
| Telemetry | Capture prompts, completions, embeddings activity, tool calls, and API traffic. Each has security value and privacy cost. | Assuming internal logs have no privacy risk. |
| Log integrity and masking | Use WORM storage, hash chains, signing, and time sync. Mask or tokenize at collection. | Storing full prompts because "logs are internal". |
| Runtime detection | Monitor inputs, prompts, retrieval, outputs, and resource use, then correlate. | Relying on an output filter alone. |
| Exposure versus vulnerability | Exposure is reachability in your environment. Prioritize by context and consequence, not CVSS alone. | Ranking a critical test-environment flaw above a moderate production flaw. |
| Legacy models | When patching is impossible, restrict use, add monitoring and filters, document, and get owner sign-off. | Accepting residual risk without a technical restriction or owner. |
| Triage taxonomy | Classify the incident first: prompt injection, jailbreaking, poisoning, model theft, availability, or safety failure. | Applying one generic playbook to every AI incident. |
| Preserve before containment | Snapshot weights, configurations, logs, and dataset versions before rollback or retraining overwrites them. | Restoring service first and investigating afterwards. |
| Containment scope | Choose the narrowest action that stops harm: rate limit, isolate endpoint, suspend pipeline, terminate agent, roll back. | Taking a customer-facing service offline when one key could be rate-limited. |
| Root cause analysis | The trigger is the prompt or alert; the root cause is the control that failed. | Naming the technique and stopping there. |
| Eradication | Sanitize data, retrain from a verified source, and patch the cause. Verify before return to service. | Deleting poisoned rows without retraining or fixing ingestion. |
| Recovery scope | Verify every stateful component: model, vector index, prompts, tool permissions, and agent memory. | Rolling back the model and leaving the poisoned index in place. |
| Circuit breaker versus kill switch | A breaker trips on a metric; a kill switch disables on command. Both must be independent and tested. | Running the kill switch on the platform it is meant to stop. |
| In-flight actions | Actions already underway may complete after a stop command. Account for that gap in containment. | Assuming a kill switch stops every action instantly. |
| BC/DR | Map critical AI dependencies to business processes and define fallbacks. | Discovering the dependency only during a provider outage. |
| Decommissioning | Revoke credentials, remove endpoints, delete or archive artifacts, and cover backups, caches, and derived data. | Deleting the weights and leaving tokens or embeddings live. |
| Post-incident review | Produce actions with owners and dates, and update the TTP register. | Treating a blameless review as a review without actions. |

## Domain 6: AI Threats, Testing, and Lifecycle Management (17%)

| Topic | Remember | Typical trap |
|---|---|---|
| Threat-modeling methodologies | STRIDE covers per-component threats but misses poisoning, injection, and excessive agency. Pair it with ATLAS, OWASP, or MAESTRO. | Treating STRIDE as sufficient for an AI system. |
| Threat actors | Include external attackers, insiders, and non-human actors such as compromised agents. | Modeling only external attackers. |
| Attack classes | Evasion acts at inference, poisoning at training, extraction by querying, inversion by reconstructing data, backdoors by trigger. | Using evasion and poisoning interchangeably. |
| Availability attacks | Compute exhaustion, token exhaustion, and denial of wallet are first-class AI risks. | Limiting the threat model to confidentiality and integrity. |
| Change management | Version the model, dataset, prompts, retrieval index, and embeddings together. | Changing one artifact and calling it a model update. |
| Environment separation | Separate environments by account, network, identity, and data, and apply least privilege to services and agents. | Sharing development and production credentials. |
| Supply-chain evidence | The ladder is claim, document, signed artifact, independent test. Check the certificate's scope against the service bought. | Assuming a SOC 2 report covers the AI service you purchased. |
| Provenance | Verify hash, signature, and attestation, and pin an immutable revision. | Treating a model card as provenance. |
| Testing types | A scan, penetration test, red team, and purple team answer different questions. Require written authority, scope, and a stop rule. | Concluding a probabilistic system is safe because a scan was clean. |
| Findings | Triage on severity, exploitability, reproducibility, and business impact. Separate vulnerability from model limitation and name the framework edition. | Ranking findings by CVSS score alone. |
| Mitigation | Match the control to the threat class, regression-test the exact technique, and assign residual risk. | Declaring a fix complete without a regression test or residual-risk owner. |

## Related

- [Study guide README](README.md)
- [Glossary](GLOSSARY.md)
- [Outline coverage matrix](COVERAGE.md)
- [Case study](CASE-STUDY.md)
- [Exam blueprint](EXAM-BLUEPRINT.md)
- [Study plan and verification status](00-overview.md)
