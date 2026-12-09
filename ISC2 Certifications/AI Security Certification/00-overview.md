# ISC2 AI Security Pilot Exam: Study Guide Overview

Built from the ISC2 AI Security Pilot Exam Outline (effective October 26, 2026). The guide draws on published books and primary framework documents; each domain file lists its own grounding sources at the end.

## How to use this guide

Each domain is broken into the outline's objective groups (for example, 1.1, 1.2). For every group you will find three things: what you need to know, the angles the exam is likely to take, and the grounding sources to check. Work through the domains in order, since later domains assume the vocabulary of Domain 1. [COVERAGE.md](COVERAGE.md) maps every official objective and topic to the section that teaches it.

Exam format: the official pilot outline specifies a 3-hour exam of 160 multiple-choice items, delivered in English at Pearson Professional Centers. The exam is linear, not adaptive. Confirm current logistics at isc2.org/new-ai-certification before you schedule.

Source caveat: the book-to-objective mapping is based on titles and publisher descriptions. The texts have not been checked against each objective, so confirm chapter coverage in each book's table of contents. Where this guide explains a concept in depth, the explanation comes from general security and ML knowledge and should be cross-checked against the primary framework documents listed in the final section.

## Experience and eligibility

Confirmed by ISC2 coverage: two years must be in cybersecurity and one year must span two or more outline domains. Confirmed: an active CISSP, ISSAP, ISSEP, ISSMP, CCSP, or CSSLP can substitute for the entire experience requirement. The four-year total, the STEM degree waiver, and the internship rule came from general knowledge and are unverified. Candidates need four years of paid full-time experience in cybersecurity or AI-related fields. At least two years must be in cybersecurity, and at least one year must span two or more outline domains. An active CISSP, ISSAP, ISSEP, ISSMP, CCSP, or CSSLP can substitute for the entire experience requirement. A bachelor's or master's degree in a STEM or related field can waive up to one year, and part-time work and internships may count.

Confirm the current substitution rules on ISC2's registration pages before applying, since pilot-exam terms can change.

---

## Diagrams

### Figure 0.1: Domain map and exam weights

```mermaid
flowchart LR
  D1["Domain 1: AI Concepts (10%)"] --> D2["Domain 2: Governance (17%)"]
  D2 --> D3["Domain 3: Data and Model Security (19%)"]
  D3 --> D4["Domain 4: Architecture and IAM (18%)"]
  D4 --> D5["Domain 5: Operations and IR (19%)"]
  D5 --> D6["Domain 6: Threats and Testing (17%)"]
```

*Domains in study order with exam weight. Weights are from the pilot outline as reported in this guide; confirm against the official pilot materials.*

### Figure 0.2: Study loop for each objective group

```mermaid
flowchart TD
  A["Read the chapter in the matched book"] --> B["Write a one-paragraph explanation without notes"]
  B --> C["Answer the exam angles in writing"]
  C --> D["Attempt the domain practice questions"]
  D --> E{"Score on the group at or above target?"}
  E -->|No| F["Reread the gap and retry the questions"]
  F --> B
  E -->|Yes| G["Move to the next objective group"]
```

*Apply the same loop to every objective group. Explaining from memory exposes gaps faster than rereading.*


## Domain files

- [Domain 1: AI Concepts and Security Fundamentals (10%)](domain-1-ai-concepts-security-fundamentals.md)
- [Domain 2: AI Governance, Ethics, Risk, and Compliance (17%)](domain-2-ai-governance-ethics-risk-compliance.md)
- [Domain 3: AI Data Management, Privacy, and Model Security (19%)](domain-3-ai-data-management-privacy-model-security.md)
- [Domain 4: Secure AI Architecture, Engineering, and IAM (18%)](domain-4-secure-ai-architecture-iam.md)
- [Domain 5: Secure AI Operations and Incident Response (19%)](domain-5-secure-ai-operations-incident-response.md)
- [Domain 6: AI Threats, Testing, and Lifecycle Management (17%)](domain-6-ai-threats-testing-lifecycle.md)

## Suggested study sequence

A workable seven-week plan follows the domain order. Spend week one on the two ISC2 codes and Domain 1, week two on Domain 2, week three on Domain 3, week four on Domain 4, week five on Domain 5, and week six on Domain 6. Use week seven for mixed practice and for revisiting the objectives you find hardest. Domains 3, 4, and 5 carry the most weight, so give them an extra session each if time is tight. In the final week, use [REVISION.md](REVISION.md) for the per-domain remember-and-trap sheets, [CASE-STUDY.md](CASE-STUDY.md) for the integrative cases, and the [timed 160-item blueprint](EXAM-BLUEPRINT.md) to rehearse pacing under exam conditions.

For each objective group, a useful loop is to read the relevant chapter, write a one-paragraph explanation without notes, and then answer the exam angles for that group in writing. Explanations written from memory expose gaps faster than rereading does. For an alphabetical term lookup across all domains, use [GLOSSARY.md](GLOSSARY.md).

## Primary sources to read directly

The guide explains concepts and maps them to the outline, but several primary frameworks deserve a direct read because exam writers draw on them: the NIST AI Risk Management Framework (AI 100-1) and its Generative AI Profile (AI 600-1), ISO/IEC 42001, the EU AI Act, the GDPR articles on automated decision-making and data subject rights, MITRE ATLAS, and the OWASP Top 10 for LLM Applications (2026). AIBOM specifics, including the CycloneDX and SPDX AI profiles, are also worth checking. ISC2 publishes a supplementary references page at isc2.org/certifications/references.

## Self-check prompts

Before sitting the exam, be able to answer these without notes. What separates a prompt injection from a hallucination, and why does the distinction change the response? Why should an agent receive a scoped, short-lived token rather than a standing service credential? Which protection fits a dataset that must stay useful for analytics but cannot expose individuals: tokenization, anonymization, or differential privacy? Why might an analyst preserve model weights before rolling back a poisoned model? What should trigger a reassessment of a deployed model besides a scheduled review? Which Chief AI Officer responsibilities overlap with the AI Ethics Officer role, and where do they differ? How does the Code of Ethics guide a decision when a client asks you to deploy a model you believe is biased? Why is pseudonymized data still personal data under the GDPR? How would you verify a pre-trained model downloaded from a public hub before loading it? Why might a SOC 2 report not cover the AI service you are buying?


## Verification status (revision 3)

What has been checked against primary or recent sources, and what has not:

- ISC2 pilot outline, six domains, Pearson Professional Center delivery, pilot launched late 2026 with about 3,000 volunteers, and the experience and CISSP substitution rule: confirmed through ISC2 press coverage (isc2.org insights, October and November 2026).
- ISC2 publishes an AI Security Pilot Exam Suggested References list. This guide's bibliography is not a copy of that list; each domain file names the books and primary sources it drew on. Compare both against ISC2's list before studying.
- OWASP Top 10 for LLM Applications 2026 names and numbering: LLM01 Prompt Injection, LLM02 Sensitive Information Disclosure, LLM03 Excessive Agency, LLM04 Supply Chain, LLM05 Data and Model Poisoning, LLM06 Unbounded Consumption, LLM07 Misinformation, LLM08 Hidden Context Exposure, LLM09 Vector and Embedding Weaknesses, LLM10 Improper Output Handling. The 2026 edition renumbers several 2025 entries, so always name the edition with the number.
- NIST AI RMF 1.0 (NIST AI 100-1, January 26, 2023) and the four functions: confirmed. Govern is cross-cutting. The GenAI Profile is NIST AI 600-1 (July 2024), per a secondary source.
- MITRE ATLAS: confirmed as a living knowledge base modeled on ATT&CK. Counts vary by version (secondary sources cite 14 and 16 tactics). The 2026.05 export lists 16 tactics and 101 techniques.
- EU AI Act four risk tiers and the February 2, 2025 prohibition date: confirmed. GPAI obligations from August 2025: confirmed. High-risk dates: amended by the Digital Omnibus according to several sources, which disagree on the new dates. Check EUR-Lex before relying on any date.
- Not re-verified in this revision: GDPR article numbers, ISO/IEC 42001 clause detail, the ISC2 Code of Ethics canon wording, MAESTRO layers, CycloneDX and SPDX AI profile details, and the book-to-objective mapping. Treat these as unverified until checked.

## How to read the practice questions

Each domain ends with ISC2-style scenario questions. ISC2 items usually ask for the BEST answer, and more than one option may be partly correct. Questions are tagged Easy, Medium, or Hard so you can practice in increasing difficulty. The tags are a study aid; they are not an exam feature. Answers and rationales sit at the end of each domain file so you can attempt the questions first. When you are ready for a full simulation, use [EXAM-BLUEPRINT.md](EXAM-BLUEPRINT.md) to assemble a mixed 160-item mock from the existing items and the reserve-item plan.

## How the domains connect

Five ideas recur across all six domains. Recognizing them is often the fastest way to find the best answer on an unfamiliar question.

- **Trust boundaries.** Wherever data, instructions, or actions cross from one trust level to another, a control belongs there. This appears as the context window in Domain 1, retrieval and tool gates in Domain 4, and ingestion checks in Domain 3.
- **Identity for every actor.** Users, workloads, services, and agents each need their own identity, scope, and lifecycle. Domain 4 covers the mechanics; Domains 2 and 5 cover accountability and incident attribution.
- **Evidence before recovery.** Reproducibility (Domain 1), audit records (Domain 2), artifact preservation (Domain 5), and reproducible testing (Domain 6) all depend on keeping records that a rollback can destroy.
- **Reassessment on change.** Model updates, drift, new populations, new data, and new vulnerabilities each change risk. Approvals are tied to the context they were granted in (Domains 2, 5, and 6).
- **Non-determinism changes the evidence standard.** A single pass or fail means little. Claims about behavior must be stated as rates with the configuration and version that produced them (Domains 1, 2, and 6).

## Scope of this guide

Every domain has objective-level study notes, examples for every objective bullet, a key-terms glossary, a common-misconceptions section, scenario practice questions with rationales, and diagrams. Depth varies: the most exam-relevant concepts have the most detail, and sections marked *verify* should be checked against primary sources before exam day.

## Source note: Columbia AI Primer (Module 2)

The Columbia Module 2 primer adds a teaching framework for Domain 1 (history, training loop, activation functions, and the traditional ML, generative AI, and agentic AI framing) and for Domain 6 (threats by AI type). Its neural-network walkthrough uses illustrative weights, not a real network, and its pyramid and capability matrix are instructional framings rather than ISC2 or framework definitions. Use the primer for intuition and cross-check any term against the ISC2 outline and the framework sources.