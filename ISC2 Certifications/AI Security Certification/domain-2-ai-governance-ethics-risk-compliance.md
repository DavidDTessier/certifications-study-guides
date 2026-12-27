# Domain 2: AI Governance, Ethics, Risk, and Compliance (17%)

Part of the [ISC2 AI Security Pilot Exam study guide](00-overview.md). Exam weight: 17%.

## Study notes

### 2.1 Establishing AI Governance, Frameworks, and Policies

- Core AI regulations and standards (e.g., EU AI Act, NIST AI RMF, ISO/IEC 42001, GDPR)
- Differences between AI governance and traditional IT governance
- AI policies, standards, and procedures
- Centralized AI use-case inventories
- Organizational roles (e.g., Chief AI Officer, AI Champions, AI Ethics Officer)

#### Core AI regulations and standards

- **Core Concepts - The Four Governance Instruments**
  - Understanding the distinction between these four core instruments is essential before analyzing any specific legislation, as compliance exams frequently test how they differ in authority and enforceability.
  - **Law or Regulation (Binding Authority)**:
    - A legally enforceable rule enacted by a government. Non-compliance carries direct legal consequences, such as fines, sanctions, or other penalties.
    - Example: EU AI Act
  - **Regulator Guidance (Interpretive Authority)**:
    - An official explanation of how a regulatory body interprets and applies an existing law. While not a new law itself, regulators use it as a benchmark to evaluate organizational conduct.
  - **Framework (Voluntary Guidance)**:
    - A structured collection of industry best practices designed to manage risk or achieve specific goals. Voluntary frameworks carry no legal force, and their issuing bodies do not grant certifications against them.
    - Example: NIST AI RMF
  - **Standard (Certifiable Consensus)**:
    - A formal document established through consensus by an accredited standards body. Certain standards are specifically designed to be auditable, allowing an independent third party to certify an organization's compliance.
    - Example: ISO/IEC 42001
- **Core Frameworks & Standards**
  - [**EU AI Act**](https://artificialintelligenceact.eu/ai-act-explorer/)
    - European Regulation which sets the rules for AI systems according to the risk they pose
    - Applies to any entity that develops, deploys, or uses AI within the EU, or even a company (outside the EU) when its AI system is placed on the EU market or its outputs are used in the EU
    - Risk-based approach and sorts AI systems in four groups based on the level of risk they pose to health, safety, and fundamental rights.
    - The higher the risk, the stricter the rules.
    - EU commission adds that general-purpose AI models, the large models that sit under many applications, have their own duties, including documentation and copyright compliance, with extra duties for models that carry systemic risk.
    - The EU AI Act consists of 13 chapters, and each chapter contains a set of Articles
    - **Exceptions**:
      - Military, Defense, and National Security
      - Personal, Non-Professional Activity
      - Open-source AI systems released under free and open-source licenses, unless placed on the market or put into service as high-risk systems, prohibited practices (Article 5), or systems subject to Article 50 transparency obligations
      - Public authorities in non-EU countries, international organizations
      - Research and Development (R&D)
    - **Goals**:
      - Regulate AI by ensuring development and deployment of AI is:
        - Safe, trustworthy, transparent
        - Respect for fundamental rights
      - Promote AI literacy (Article 4)
      - Address risk and potential harms
      - Provide certainty to foster innovation
      - Bans certain AI practices
      - Imposes obligations on AI operations
    - **Basics**:
      - **_Articles_**:
        - 113 Articles
        - Establishes key rules, rights, and obligations
        - Legally binding across the EU
        - Core enforceable section of the law
      - **_Annexure_**:
        - 13 annexes
        - Include extra details and technical specs
        - Linked to main articles
        - Legally equivalent to articles
        - Covers information that may require updates
      - **_Recital_**:
        - 180 recitals
        - Outline the reasons, context, and goals of the legislation
        - Not legally binding
        - Guide interpretation of the articles’ intent
    - **Penalties**:
      - Under [**Article 99**](https://artificialintelligenceact.eu/article/99/), administrative fines are organized into three main penalty tiers based on the severity of the violation, with separate regime for General-Purpose AI (GPAI) model providers under [**Article 101**](https://artificialintelligenceact.eu/article/101/)
      - **_Tiers_**:
        - **Tier 1**
          - Non-compliance with **prohibited AI practices** (Article 5)
          - Max-Fine: €35 million or 7% of total worldwide annual turnover
        - **Tier 2**
          - Breaching most other obligations including **_high-risk AI_** duties (providers, deployers, importers, distributors, notified bodies) and **_transparency rules_**
          - Max-Fine: €15 million or 3% of total worldwide annual turnover
        - **Tier 3**
          - Supplying _**incorrect, incomplete, or misleading information**_ to notified bodies or national authorities
          - Max-Fine: €7.5 million or 1% of total worldwide annual turnover
        - **Separate GPAI regime (Article 101)**
          - Non-compliance by _**General-Purpose AI model providers**_ (or failing to cooperate with Commission requests/evaluations)
          - Max-fine: €15 million or 3% of total worldwide annual turnover (enforced directly by the European Commission)
      - **Key Rules**:
        - **"Whichever is higher" (Large organizations)**:
          - For standard undertakings, the penalty ceiling is whichever figure is higher—the fixed euro amount or the percentage of the preceding financial year's global annual turnover.
        - **SME and startup cap ("Whichever is lower")**:
          - To protect smaller businesses, the rule flips for SMEs and startups—their maximum fine is capped at whichever figure is lower. For small mid-caps (SMCs), the "whichever is lower" rule applies to Tiers 2 and 3, while Tier 1 remains "whichever is higher".
        - **EU Institutions (Article 100)**:
          - EU institutions, bodies, offices, and agencies face fixed caps with no turnover percentage—up to €1.5 million for prohibited practices or €750,000 for other breaches.
    - **Categories** :
      - _**Unacceptable Risk (Prohibited)**_:
        - Most severe and Banned in the EU, cannot be placed on the market or put into service
        - AI systems considered a clear threat to people's safety, livelihoods, and rights are banned outright.
        - Examples include social scoring systems, manipulative AI designed to exploit vulnerabilities, and most forms of untargeted facial recognition scraping, and biometric categorization (using sensitive characteristics) and identification (by law enforcement in public, except in limited, preauthorized situations)
        - **Exceptions**:
          - Law enforcement of real-time, biometric ID in public spaces
          - Targeted search for victims (e.g., abduction, trafficking)
          - Prevention of specific, imminent threats
          - Detection, prosecution of serious crimes
            - E.g., terrorism, murder, drug trafficking
      - _**High Risk (Strictly Regulated)**_:
        - Mandatory requirements
        - systems are those that can significantly affect people’s health, safety, or fundamental rights
        - AI systems used in critical areas—such as healthcare, education, employment/hiring, law enforcement, critical infrastructure, and credit scoring. These systems are allowed, but must meet strict requirements before and after hitting the market, including risk management, high-quality training data, human oversight, transparency, and conformity assessments.
        - Criteria are defined in Article 6(1) and Annex III
          - An AI system is high-risk if it meets both conditions in Article 6(1), or
          - Is explicitly listed as high-risk in Annex III
        - **_Subcategories_**:
          - **Product safety**
            - AI is a component of a product covered by EU legislation
            - E.g., Machinery, medical devices, transportation
          - **Systems with significant risk of harm** to health, safety or fundamental rights
      - _**Limited Risk (Transparency Obligations)**_:
        - Transparency requirements
          - Article 50 of the EU AI Act defines:
            - Transparency obligations for providers and deployers of certain AI systems
        - AI systems that carry specific risks of manipulation or deception, such as chatbots, emotion recognition tools, and AI-generated content (like deepfakes).
        - Developers and deployers must ensure transparency so users know they are interacting with AI or viewing synthetic media, mark AI-generated content / outputs in a machine readable format so they can be detected and identified
      - _**Minimal or Low or No Risk (Unregulated)**_:
        - Voluntary requirements
        - The vast majority of AI systems currently used in the EU, such as AI-enabled video games or spam filters.
        - These face no new legal obligations under the Act, though developers are encouraged to follow voluntary codes of conduct.
    - **Timeline**:
      - **_August 2024_**: **Entry into force** of the EU AI Act
      - **_February 2025_**: **Prohibition** of certain AI systems
      - **_August 2025_**: Requirements for **new GPAI models**
      - **_August 2026_**: General application of the Act, including **Article 50 transparency obligations** (with a transitional marking deadline of **December 2, 2026** for generative systems placed on the market before August 2, 2026)
      - **_December 2, 2026_**: New **Article 5 prohibitions** (including non-consensual sexual deepfakes and CSAM) and end of the Article 50(2) marking transition for legacy systems
      - **_August 2027_**: Requirements for **existing GPAI models** placed on the market before August 2, 2025
      - **_December 2, 2027_**: Requirements for high-risk AI systems classified under **Article 6(2) and Annex III** (postponed by the Digital Omnibus)
      - **_August 2, 2028_**: Requirements for high-risk AI systems classified under **Article 6(1) and Annex I** (postponed by the Digital Omnibus)
      - **_August 2030_**: Requirements for certain existing high-risk AI systems intended to be used by public authorities
      - **EU AI Act, high-risk duties**: postponed by [Regulation (EU) 2026/1744](https://eur-lex.europa.eu/eli/reg/2026/1744/oj), the Digital Omnibus on AI (published in the Official Journal on July 24, 2026; in force July 27, 2026), to **December 2, 2027** for stand-alone (Annex III) high-risk systems and **August 2, 2028** for AI built into regulated products (Annex I).
    - **Concepts**
      - **Providers**
        - any person or organization that develops an AI system and puts it on the market (free or fee based)
        - can also be a _deployer_
      - **Deployers**
        - any person or organization that uses an AI system in any professional capacity
        - can also be a _provider_
  - **ISO/IEC**
    - refers to international standards published jointly by the [International Organization for Standardization (ISO)](https://www.iso.org/) and the [International Electrotechnical Commission (IEC)](https://www.prd.iec.ch/homepage), most famously ISO/IEC 27001 for information security management
      - **ISO**: Covers broad management systems, processes, quality, safety, and operations across industries (like quality or environmental management).
      - **IEC**: Focuses on electrotechnology—electrical and electronic gear, power systems, medical devices, semiconductors, and related hardware.
      - **Joint ISO/IEC standards**: Team up on overlapping areas—especially IT, cybersecurity, AI governance, and testing/conformity—so companies don't have to juggle conflicting rules.
    - **AI Standards**
      - [**ISO/IEC 22989:2022**](https://www.iso.org/standard/74296.html)
        - Framework for Artificial Intelligence concepts and terminology
        - Defines a common framework, key concepts, terminology related to AI
        - **Goal**: Enable effective communication
        - **Requirements for Standardization**
          - Focuses on the need for common AI standards
          - Different global regulations use inconsistent AI language
          - Clear and universal standards help create a more consistent approach to AI governance
          - A shared vocabulary makes it easier for stakeholders to collaborate on responsible AI development and use
          - Provides foundational AI resource guidelines
      - [**ISO/IEC 23894:2023**](https://www.iso.org/standard/77304.html)
        - Information technology — Artificial intelligence — Guidance on risk management
        - a non-certifiable international standard providing guidance on integrating AI-specific risk management into an organization's existing risk framework.
        - **Core Goal**: Help organizations identify, analyze, evaluate, and treat risks unique to AI systems throughout their lifecycle.
        - **Foundation**: Built directly on ISO 31000 (the general risk management standard), adapting its principles and processes to AI contexts.
        - **AI-Specific Risks**: Covers issues such as bias (linking to TR 24027), lack of transparency/explainability, data quality, robustness, security, privacy, and societal/ethical impacts.
        - **How It Fits**: Often used as a companion to ISO/IEC 42001 (the certifiable AI management system standard) to structure its required risk assessment and treatment processes.
      - [**ISO/IEC 38507**](https://www.iso.org/standard/56641.html)
        - Cover the governance implications of AI use
      - [**ISO/IEC TR 24027**](https://www.iso.org/standard/77607.html)
        - non-certifiable international technical report offering a practical framework for identifying, measuring, and managing unwanted bias in AI systems and AI-aided decision-making.
        - **Core Goal**: Help teams manage unwanted bias relative to defined fairness objectives across the entire AI lifecycle (design, data, training, evaluation, and deployment).
        - **Sources of Bias**: Covers human cognitive bias, data bias (unrepresentative or historical), and engineering/algorithmic bias.
        - **Metrics & Mitigation**: Recommends quantitative testing using context-appropriate fairness metrics rather than a one-size-fits-all formula, with ongoing monitoring for drift.
        - **How It Fits**: Often used as a supporting reference for certifiable or broader standards like ISO/IEC 42001 (AI management systems), ISO/IEC 23894 (AI risk management), and ISO/IEC 5259 (data quality).
      - [**ISO/IEC 42001:2023**](https://www.iso.org/standard/81230.html)
        - international standard and AI Management System (AIMS)
        - **Voluntary Standard** which covers guidance on ethical use, transparency and accountability, and it sets requirements for establishing, implementing, maintaining and continually improving an AI management system.
        - Applicable across industries and jurisdictions
        - It’s a **Type A** standard (means it can be certified by a third party)
          - Accreditation is required for certifying body
        - It is one of several ISO/IEC documents on AI. Related ISO/IEC documents cover the governance implications of AI use ([ISO/IEC 38507](https://www.iso.org/standard/56641.html)), AI concepts and terminology (ISO/IEC 22989) and bias in AI systems ([ISO/IEC TR 24027](https://www.iso.org/standard/77607.html), a technical report).
        - **Key Requirements**
          - AI management system should be integrated into the organization’s processes and overall management framework
          - AI-specific issues should be considered in designing the processes, information systems, and controls, including:
            - Setting organizational objectives, engaging stakeholders, and defining policies
            - Managing risks & opportunities
            - Processes for managing of concerns related to trustworthiness in AI system (E.g., security, safety, fairness, transparency, data quality)
            - Processes to manage suppliers, partners, and third-party AI providers or deployers
        - Follows the standardized ISO High-Level Structure:
          - **Clause 4 (Context of Organization)**: Determine external/internal issues, stakeholder expectations, and AIMS boundaries.
          - **Clause 5 (Leadership)**: Management commitment, AI policy establishment, and organizational roles/authorities.
          - **Clause 6 (Planning)**: Actions to address AI risks and opportunities, establishing AI objectives.
          - **Clause 7 (Support)**: Resources, competency training, awareness, and documented information.
          - **Clause 8 (Operation)**: Operational planning, AI risk assessments, AI risk treatment, and AI system impact assessments.
          - **Clause 9 (Performance Evaluation)**: Monitoring, measurement, internal audit, and management review.
          - **Clause 10 (Improvement)**: Nonconformity, corrective action, and continual improvement of AI models.
  - [**HUDERIA**](https://www.coe.int/en/web/artificial-intelligence/huderia-risk-and-impact-assessment-of-ai-systems)
    - Human Rights, Democracy, and the Rule of Law Risk and Impact Assessment
    - a non-binding methodology (approved in 2025) and companion model (approved in 2026) developed by the Council of Europe to assess the societal and rights-based impacts of AI systems.
    - **Core Goal**: Help public and private actors identify, assess, prevent, and mitigate AI risks to human rights, democracy, and the rule of law across the entire system lifecycle.
    - **Four Key Elements**:
      - _**Context-Based Risk Analysis (COBRA)**_: Maps risk factors (application, design, and deployment) and triages high-risk systems.
      - _**Stakeholder Engagement Process (SEP)**_: Involves potentially affected groups to uncover blind spots and build trust.
      - _**Risk and Impact Assessment (RIA)**_: Evaluates harms using scale, scope, reversibility, and likelihood.
      - _**Mitigation Plan (MP)**_: Establishes targeted safeguards, access to remedies, and ongoing iterative reviews.
    - **How It Fits**: Acts as an optional, complementary reference aligned with the Council of Europe Framework Convention on AI, and is designed to be interoperable with technical standards like ISO/IEC frameworks.
- **GDPR**
  - [General Data Protection Regulation, Regulation (EU) 2016/679](https://eur-lex.europa.eu/eli/reg/2016/679/oj/eng) is a binding European Union data privacy law that heavily governs any AI system processing personal data—from training models to making automated decisions. Unlike voluntary frameworks, non-compliance carries severe statutory penalties.
  - **Core Goal**: Ensure personal data used in AI training, inference, and decision-making is processed lawfully, fairly, transparently, and securely while protecting individuals' fundamental rights.
  - **Automated Decision-Making (Article 22)**: Prohibits solely automated decisions (including profiling) that produce legal or similarly significant effects (e.g., hiring, loan approvals) unless necessary for a contract, authorized by law, or based on explicit consent—with safeguards for meaningful human intervention and the right to contest. (Note: The UK diverged from this strict prohibition in February 2026 under Articles 22A–22D, shifting to a safeguards-based permission model for most personal data.)
  - **Key AI Challenges**: Requires identifying a valid lawful basis (Article 6), conducting Data Protection Impact Assessments (DPIAs) for high-risk AI before deployment, ensuring data minimization/accuracy, and fulfilling data subject rights (like erasure/"right to be forgotten" and transparency).
  - **How It Fits**: Operates alongside the EU AI Act as a parallel legal requirement; the AI Act does not create new legal grounds for processing personal data, meaning organizations must satisfy both GDPR and AI Act obligations.
  - **Seven core GDPR (Article 5) principles restated for AI systems**:
    - **_Lawfulness, Fairness, and Transparency_**: Have a valid legal basis (e.g., consent or legitimate interest) to collect training data, prevent discriminatory or unjust automated outcomes, and clearly disclose when individuals are interacting with AI or having their data used to train it.
    - **_Purpose Limitation_**: Only use personal data for the specific AI use case you declared—you generally cannot repurpose existing customer data to train unrelated models without a new legal basis.
    - **_Data Minimization_**: Train and run models using only the personal data strictly necessary for the task, avoiding indiscriminate scraping or hoarding oversized datasets.
    - **_Accuracy_**: Keep training inputs and model outputs factually accurate and up to date, with mechanisms to correct errors or mitigate hallucinations affecting individuals.
    - **_Storage Limitation_**: Retain personal data in training datasets, prompts, and logs only as long as needed, and delete or anonymize it once the purpose is fulfilled.
    - **_Integrity and Confidentiality (Security)_**: Protect training data, model weights, and inference pipelines against breaches, unauthorized access, and AI-specific attacks (e.g., data poisoning, model inversion, or prompt injection).
    - **_Accountability_**: Document and prove compliance—maintaining records of data lineage, Data Protection Impact Assessments (DPIAs), fairness testing, and human oversight controls.
  - For AI decisions, key GDPR provisions that matter most are:
    - **Article 22 (Automated Individual Decision-Making, Including Profiling)**:
      - Prohibits solely automated decisions that produce legal or similarly significant effects on individuals (e.g., loan rejections, automated hiring/firing, insurance pricing) unless strictly necessary for a contract, authorized by law, or based on explicit consent.
      - Even when an exception applies, organizations must provide safeguards: the right to meaningful human intervention, to express one's point of view, and to contest the decision. (Rubber-stamping an AI's recommendation does not count as meaningful human review.)
    - **Article 35 (Data Protection Impact Assessment — DPIA)**:
      - Requires a formal data protection impact assessment (DPIA, a structured assessment of privacy risk before processing starts) for processing likely to be high-risk, and a systematic and extensive evaluation of people based on automated processing, including profiling, is a named example.
    - **Articles 13–15 (Transparency and Right to Explanation)**:
      - Specifically `Articles 13(2)(f)`, `14(2)(g)`, and `15(1)(h)` require organizations to inform individuals when automated decision-making is taking place and provide "meaningful information about the logic involved," along with the significance and envisaged consequences of the processing for the individual.
  - **Note on Jurisdiction**: While the EU GDPR maintains the strict prohibition under `Article 22`, the **UK GDPR diverged in February 2026 (replacing Article 22 with Articles 22A–22D)**, shifting to a safeguards-based model that permits solely automated decisions for most personal data as long as transparency, human review, and appeal rights are enforced.
    - The UK also takes a principles-based, sector-led approach to AI regulation. Rather than creating a single AI law or regulator, existing bodies—including the ICO, FCA, Ofcom, and CMA—apply shared cross-sector principles within their respective domains.
      - **Core Legal Framework**: AI processing personal data is governed by UK GDPR and the Data Protection Act 2018, as amended by the Data (Use and Access) Act 2025, which updated rules on automated decision-making.
      - **ICO Guidance**: The Information Commissioner's Office offers AI and data protection guidance structured around core data protection principles, covering accountability and governance, transparency, fairness, and individual rights.
      - **Current Status**: Because of the 2025 Act, the ICO notes its guidance is under review—always verify you are referencing the latest version.
- **Other Regulatory Snapshots**
  - **United States**
    - lacks a single, comprehensive federal AI law. Instead, it relies on a fragmented, multi-layered approach combining voluntary standards, sector-specific oversight, consumer protection enforcement, and rapidly evolving state legislation.
    - **Federal Oversight & Voluntary Standards**: Federal guidance centers on voluntary frameworks like the NIST AI RMF, paired with active enforcement from existing agencies—such as the FTC policing unfair or deceptive AI claims and practices.
    - **Patchwork of State Laws (and Federal Pushback)**:
      - Individual states are enacting their own rules, creating overlapping compliance obligations for multi-state organizations.
      - The landscape is shifting rapidly:
        - May 2026, Colorado passed [SB 26-189](https://leg.colorado.gov/bills/sb26-189), replacing its original AI Act ([SB 24-205 - Colorado Anti-Discrimination in AI Act](https://coag.gov/ai/)) (before it ever took effect) with a narrower automated decision-making law starting January 1, 2027.
          - NOTE: Colorado was the first state to pass a **dedicated AI law**
        - **California**
          - [Generative Artificial Intelligence Training Data Transparency Act (AB 2013)](https://legiscan.com/CA/text/AB2013/id/3023192)
            - took effect on Jan 1 2026, for generative systems released since 2022
            - Mandates public website summaries detailing 12 enumerated categories of training data (the list is non-exhaustive)
            - Requires transparency on data sources, total volume, and intellectual property status
            - **Who It Covers & Exemptions**
              - _**Covered developers**_: Entities that design, code, produce, or substantially modify a generative AI system or service made publicly available to residents of California.
              - _**Narrow exemptions**_: Systems whose sole purpose is security and integrity or aircraft operation in the national airspace, or that were developed for national security, military, or defense purposes and made available only to a federal entity.
          - [Transparency in Frontier Artificial Intelligence Act (SB 53)](https://legiscan.com/CA/text/SB53/id/3270002)
            - Took effect January 1, 2026, after being signed into law in September 2025.
            - Authored by Senator Scott Wiener, it requires transparency, risk management, incident reporting, and whistleblower protections for high-compute AI models, with the strictest obligations aimed at major AI developers.
            - Under SB 53, major frontier AI developers must publish annual risk-management and security frameworks, issue transparency reports before deploying new or modified models, and report critical safety incidents—such as safeguard evasion or loss of control—to state emergency officials within 15 days (or 24 hours if danger is imminent). These safeguards target catastrophic risks capable of causing the death of, or serious injury to, more than 50 people or more than $1 billion in damage to or loss of property (including CBRN weapons and autonomous cyberattacks), while also establishing whistleblower protections for workers who report violations and creating the CalCompute public compute consortium.
            - **Who It Covers**
              - _**Frontier models**_: AI models trained using more than `10²⁶ FLOPS` (including fine-tuning and reinforcement learning, and covering unreleased internal models).
              - _**Large frontier developers**_: Companies with over $500 million in gross annual revenue.
              - Most obligations require both thresholds to be met, though baseline transparency and incident-reporting rules apply more broadly to frontier developers, and the California Department of Technology is slated to review thresholds starting in 2027.
          - [AI Transparency Act (SB 942)](https://leginfo.legislature.ca.gov/faces/billNavClient.xhtml?bill_id=202320240SB942)
            - A state law requiring covered generative AI providers to embed disclosures in AI-generated media and offer free public verification tools. Signed in September 2024, amended by AB 853 (2025), SB 1000 (2026), and AB 2713 (2026), and operative beginning August 2, 2026, with SB 1000's urgency amendments effective September 30, 2026.
            - Under SB 942 as amended, covered generative AI providers must embed permanent, hidden provenance watermarks (identifying the provider, system name and version, timestamp, unique ID, and whether the system created or altered the content) into generated images, video, and audio, and provide a free, privacy-preserving disclosure verification tool (with API access). If a provider knows an identifiable third-party licensee modified a licensed system so it no longer complies, the provider must terminate the licensee's authorization or notify the licensee within 72 hours; the licensee then has 96 hours to restore compliance or cease use and report back. Violations carry civil penalties of up to $5,000 per violation, plus up to $50,000 per violation for falsely presenting a system as assistive technology (through January 1, 2029), enforced by the California Attorney General, city attorneys, or county counsel.
            - **What it covers**
              - **Covered Providers**
                - Entities that create or produce a publicly accessible generative AI system made available in California. SB 1000 removed the prior 1,000,000 monthly visitor/user threshold.
              - **Covered Content**
                - Applies to AI-generated or altered images, video, and audio—it does not apply to text-only systems (such as chatbots or writing assistants).
              - **Platform Duties**
                - Following the AB 853 amendments (as refined by AB 2713 for large online platforms), related provenance and disclosure obligations also extend to large online platforms and generative AI hosting platforms (platform duties begin January 1, 2027). AB 853 also added duties for makers of capture devices beginning January 1, 2028.
      - At the federal level, [Executive Order 14365 (December 11, 2025)](https://www.whitehouse.gov/presidential-actions/2025/12/eliminating-state-law-obstruction-of-national-artificial-intelligence-policy/) directed the Attorney General to challenge state laws that conflict with federal policy and to propose a uniform federal framework that would preempt them. However, no federal statute currently overrides state AI laws.
      - **Existing Sector Rules Still Apply (Banking Example)**: Long before modern AI laws, U.S. banking regulators (the Federal Reserve and OCC) issued [SR 11-7 supervisory guidance on model risk management](https://www.federalreserve.gov/boarddocs/srletters/2011/sr1107.pdf)—requiring model inventories, risk ratings, validation, governance, and clearly defined roles (mirroring similar European Central Bank guidance).
  - [**India's Digital Personal Data Protection (DPDP) Act**](https://www.dpdpa.com/):
    - Operating rules were notified in late 2025 and the main duties switch on in phases, with the full set due in 2027.
    - Built around a data fiduciary (the organization that decides why and how personal data is processed, similar to a GDPR controller) and a data principal (the person the data is about, similar to a GDPR data subject). It covers consent-based processing, rights to correction and erasure, duties to keep data accurate and secure and to limit it to a stated purpose, and a controlled approach to transfers outside India.
    - DPDP Act and GDPR share the same ideas (consent, purpose, minimization, accountability, rights) under different names.
  - US software bill of materials (SBOM) minimum elements: the first national baseline was published in 2021 and the [2026 Minimum Elements for a Software Bill of Materials (SBOM)](https://www.cisa.gov/sites/default/files/2026-07/2026_cisa_sbom_minimum_elements_508c.pdf) followed in July 2026, so check the current edition.
  - [**OECD AI Principles**](https://oecd.ai/en/ai-principles)
    - (part of the OECD Recommendation on Artificial Intelligence, first intergovernmental standard of its kind; initially adopted May 2019 and updated May 2024) are a non-binding global baseline designed to guide trustworthy, innovative AI that respects human rights and democratic values.
    - 47 adherents have committed to them (including OECD members such as Canada, the US, the UK, and Japan, the EU, and several non-members).
    - **Core Definition & Scope:**
      - Defines an AI system as a machine-based system that infers from inputs how to generate outputs (predictions, content, recommendations, or decisions) influencing physical or virtual environments—a definition and lifecycle framing widely reused in international AI laws and frameworks.
    - **Five Values-Based Principles (for AI actors)**:
      - Inclusive growth, sustainable development, and well-being
      - Human rights and democratic values, including fairness and privacy
      - Transparency and explainability
      - Robustness, security, and safety
      - Accountability
    - **Five Policy Recommendations (for governments)**:
      - Investing in AI research and development
      - Fostering an inclusive AI-enabling ecosystem
      - Shaping an enabling, interoperable governance and policy environment
      - Building human capacity and preparing for labour market transition
      - International co-operation for trustworthy AI

#### Differences between AI governance and traditional IT governance

##### Governance and management

- AI governance extends traditional IT governance rather than replacing it: traditional IT governance focuses on deterministic systems, predictable lifecycles, and confidentiality/integrity/availability controls, whereas AI governance must manage probabilistic behavior, continuous model drift, data lineage, intellectual property/licensing risks, and ethical or regulatory accountability across both build and runtime phases.
  - *Example:* an IT change review can verify a patch; an AI change review must also ask whether the retrained model still meets fairness thresholds.
- **Where Traditional Controls Break Down**
  - _**Change management vs. non-stationary models**_: A CAB approval can verify a container image digest, but it cannot freeze real-world semantics. Retrieval corpora, third-party API weights, and user prompts shift behavior without a traditional deployment ticket.
  - _**Asset inventories vs. supply chains**_: Traditional CMDBs track servers and SaaS tenants poorly enough; AI adds training sets, synthetic data, LoRA adapters, MCP servers, and autonomous tool chains where upstream poisoning can propagate silently.
  - _**Privacy & IP boundaries**_: Classic DLP looks for known patterns (PII, keys). AI governance must also address memorization, cross-tenant context leakage, training/inference consent, and licensing exposure in generated code or artifacts.
  - _**Auditability & explainability**_: Log aggregation proves who called what endpoint, not why a model weighted a feature or whether a recommendation satisfies fairness or regulatory thresholds. (Bias)
- A related general point applies:
  * **Due diligence** means planning, with a documented structure of policy, standards and procedures.
  * **Due care** means applying that structure continuously.
  - Senior management shows both to avoid being found negligent after a loss.
  - Restated for AI, a board that approves an AI policy has shown **due diligence only on paper**. It shows **due care** when it asks for evidence that AI systems are inventoried, assessed, monitored and reviewed.

> **Exam Alert**: governance versus management Governance sets direction, decision rights and acceptable risk, and checks the results. _Management_ carries the direction out and reports back. _Accountability_ stays with the governing body even when work is delegated to a committee, an AI lead or a vendor.
> **Decision point**: when a question asks who should decide the acceptable error rate or the acceptable use of an AI system, choose the governance body. When it asks who implements and monitors the control, choose management.

- **Security analogy**: a board signs the annual accounts even though the finance team prepared them.
- **Security relevance**: when an AI system harms customers, _"the vendor built it"_ or _"the data science team chose it"_ does not move the accountability. Clear named owners and records show that it was exercised.
- **Exam takeaway**: responsibility can be shared. Accountability stays with a named senior owner.

#### AI policies, standards, and procedures

##### The Governance Document Hierarchy

Rather than dumping every rule into a single playbook, organizations structure governance documentation in layers—moving from high-level intent down to day-to-day execution. Borrowed directly from established security practice, this same tiered model applies cleanly to AI governance:

- **Policy (Intent & Mandate)**:
  - The overarching directive approved by senior leadership. It defines the organization’s goals, scope, and accountability, and compliance is strictly mandatory.
- **Standard (Uniform Requirements)**:
  - Specific, binding rules that translate a policy into consistent, enforceable criteria across the organization.
  - **_Approver_**: Security and risk owners.
- **Baseline (Minimum Floor)**:
  - The non-negotiable security or operational configuration that every system of a given category must satisfy before deployment. Process owners.
- **Guideline (Recommended Practice)**:
  - Actionable advice and best practices meant to inform judgment. Unlike policies or standards, guidelines are advisory rather than mandatory.
  - **_Approver_**: Process owners.
- **Procedure (Step-by-Step Execution)**:
  - Detailed, repeatable instructions explaining exactly how to complete a specific task or workflow.
  - **_Approver_**: Security or the AI Lead.

- **How this applies to AI**:
  - A policy dictates that confidential data must never be shared with unapproved AI tools. The supporting standard identifies which AI platforms are sanctioned and specifies the exact data classifications permitted for each. A baseline establishes the minimum guardrail and logging configurations required for any production AI deployment. A procedure walks a team through the intake workflow to request approval for a new tool, while a guideline offers practical tips on crafting safe, effective prompts.
  - *Example:* the policy says "AI must be fair"; the standard requires subgroup error rates within a set band; the procedure specifies how the test is run and who signs off.

##### Policy Contents

An AI Policy usually starts with an introduction stating why it exists, followed by a principles section and operational hooks (often rolled out first as an acceptable use policy to curb shadow AI before full governance matures):

- **Introduction & Scope**: Purpose, applicability, and acceptable-use rules—typically written first because staff adopt AI tools ahead of formal governance.
- **Authorized Use Tiers**: Explicit split into prohibited, prior-authorization required, and pre-approved uses.
- **Responsible Use & Ethics**: Human oversight, fairness/bias controls, and transparency around AI-assisted decisions.
- **Security & Data Protection**: Safeguards, data boundaries, and IP/privacy controls.
- **Third-Party Governance**: Vetting vendors, embedded AI features, and supply-chain obligations.
- **Governance, Supervision & Training**: Ownership, oversight structures, and role-based literacy/awareness.
- **Compliance, Review & Maintenance**: Ongoing monitoring, last-reviewed date, and scheduled updates.

A policy alone won't stop unapproved use. It requires visible executive backing, alignment with strategy and regulation, consistent phrasing across policies, pre-approval stakeholder input, active training/culture, regular compliance checks, and review at least annually or after major changes.

##### From Policy to Enforcement

A written policy offers zero protection on its own. Every rule needs a clear operational chain to work in practice: Policy → Control → Enforcement → Monitoring. Without an enforcement point and active verification, even well-drafted rules will be bypassed or forgotten.

- **Confidential data to unapproved AI**: Approved list + data classification → Browser blocks, DLP, SSO → Alert reviews
- **Approved models only in prod**: Approval gate + model registry → API/model gateway → Log-to-registry checks
- **Human approval for high-impact decisions**: Risk-tiered oversight → Reviewer workflow gate → Sampled approval/override logs
- **Record every AI use**: Use-case inventory + owner → Owner access controls + discovery scans → Inventory-vs-scan checks
- **Least-privilege data access**: Least privilege → IAM roles (incl. RAG) → Regular access reviews

> **Decision point**: when a gap is reported, such as staff pasting client data into a public chatbot, ask which layer is missing. A missing policy needs senior approval. A missing standard needs defined approved tools. A missing procedure needs an approval route.

#### Centralized AI use-case inventories

A single register of every AI system (**use-case inventory**) in use or being built with owner, purpose, data, license, costs, deployment methodology and risk tier. It is the main way to find shadow AI and to scope governance. The same model, such as a language model, can power an internal writing aid and also a customer-facing loan assistant. The two have very different risk, so each use must be recorded separately.

Should start from the AI Usage Policy, contain a model catalog or registry, link to asset management, and be updated regularly.

- **Examples:**
  - a procurement team discovers that a vendor's CRM has an AI summarization feature enabled by default; the inventory forces a review before data flows further.
  - A bank's fraud team uses a vendor model. Its inventory record shows: name and version of the vendor model, purpose (flag suspicious card payments), deployment (vendor API), data used (transaction history, restricted), accountable owner (head of fraud operations), vendor (named, with contract date), human review (analyst reviews every block), and risk tier (assigned under section 2.3). Each field is there for a reason. The owner answers "who is accountable", the data field feeds privacy reviews, the vendor field feeds supplier reviews and the tier decides how much oversight is required.

#### Organizational roles

AI governance breaks down when accountability is unclear. Organizations typically rely on a core set of governance bodies and roles—plus three additional ones named in the ISC2 syllabus that aren't defined in the standard reference texts—summarized side by side in the table at the end of this section:

- **Governing Body**: The board or equivalent. It holds ultimate accountability, sets overall risk appetite, and receives governance reporting.
- **AI Steering Committee**: A cross-functional group providing strategic oversight. It aligns AI initiatives with organizational goals, makes major decisions on budget, scope, and risk, ensures legal and ethical compliance, and reviews AI, data-handling, and bias policies. It typically meets monthly or quarterly (plus ad hoc for critical decisions). Initiatives are formally launched using an AI charter—a concise, signed document capturing purpose, objectives, scope, stakeholders, governance, timeline, resources, risks, and success measures.
- **AI Oversight Committee**: A closely related body reporting to the technology or digital trust board. Typical members include a technology leader (chair), AI governance officer, ethics and compliance lead, data protection officer, service owner, risk and audit representative, and optionally legal counsel. It approves AI policies, risk thresholds, and pre-release model changes; maintains an accountability register (tracking each model’s owner, purpose, and decision impact); and monitors bias and performance indicators.
- **Ethical Review Board**: The body that asks "should we?" once technology can answer "can we?". It assesses new AI projects and major updates for ethical impact, investigates reported harm, and can recommend suspending or rolling back systems that violate ethical standards. Suggested members include a chief ethics officer (chair), AI governance officer, legal/compliance counsel, people and culture lead, an external ethics adviser, and a business representative.
- **AI Lead:** While mature organizations may eventually establish a C-level AI executive, a practical starting point is assigning an analyst or project manager to track AI developments and build an initial plan alongside a diverse, cross-functional stakeholder group.
- **Model Owners**: The accountable individuals responsible for specific AI solutions day to day including risk profile, and operational cycle of a specific AI model
- **Data Steward**: Responsible for data quality, provenance, licensing, PII scrubbing, and lineage tracking of training datasets
- **Named Roles**:
  - **Chief AI Officer**: Owns AI strategy and risk at executive level
  - **AI Champions**: Promote practice within business units
  - **Ethics Officer**: Advises on sensitive use.

*Example:* the Ethics Officer can advise that a hiring tool is high-impact, but the Chief AI Officer or designated owner must accept the residual risk and approve deployment.

- **Governance Maturity Five stages**
  - **Ad hoc**: Teams use AI as they see fit; no inventory; few rules
  - **Repeatable**: Some teams follow good habits, but they are not common practice
  - **Defined**: Written policy, an inventory, named owners and a risk tiering method used across the organization
  - **Managed**: Controls are measured, logs and audits show whether they work, and exceptions are tracked
  - **Optimizing**: Lessons from incidents and audits regularly improve the rules, tools and training

### 2.2 Applying Responsible AI Principles and Ethics

- Core Responsible AI principles (e.g., fairness, reliability, safety, privacy, inclusiveness, transparency)
- Algorithmic bias mitigation and fairness across protected groups
- AI transparency and explainability
- Systemic impacts, sustainability, and societal tradeoffs of AI deployments

#### Core Responsible AI principles

- translate abstract ethics into operational requirements across the AI lifecycle—ensuring systems behave reliably, protect people, and remain accountable to human oversight. While naming varies slightly across frameworks (e.g., NIST AI RMF, ISO/IEC 42001, OECD, Microsoft’s Responsible AI Standard, Google's SAIF), they consistently converge on six core pillars plus accountability:
  - **Fairness**
    - **_Goal_**: Treat people and groups equitably without unjust discrimination or amplifying historical bias.
    - **_In practice_**: Test training data and outputs across demographic segments, measure disparate impact, and apply bias mitigation before and after deployment.
  - **Reliability & Safety**
    - **_Goal_**: Perform consistently, accurately, and safely—including under unexpected inputs, edge cases, or adversarial pressure.
    - **_In practice_**: Set pre-release evaluation thresholds, run red-teaming and stress tests, monitor for model drift, and build tested fallback or kill-switch procedures.
  - **Privacy & Security**
    - **_Goal_**: Protect personal, confidential, and proprietary data while defending against AI-specific threats.
    - **_In practice_**: Enforce data minimization, least-privilege access (including in retrieval/RAG systems), encryption, no-training clauses for vendors, and defenses against prompt injection, data poisoning, and model extraction.
  - **Inclusiveness**
    - **_Goal_**: Empower and engage everyone without excluding people based on language, disability, geography, or socioeconomic status.
    - **_In practice_**: Involve diverse stakeholders during design and testing, check accessibility standards, and evaluate performance on underrepresented groups and languages.
  - **Transparency & Explainability**
    - **_Goal_**: Make clear when AI is being used, how it reaches outputs, and what its limitations are.
    - **_In practice_**: Disclose AI-generated content or decisions, maintain model/dataset cards documenting known limits, and provide understandable explanations—especially for high-impact decisions.
  - **Accountability (the anchor principle)**
    - **_Goal_**: Keep named humans responsible for the system’s behavior and outcomes—never the model or vendor alone.
    - **_In practice_**: Assign clear system/data/model owners, maintain an AI inventory and audit trail, enforce risk-tiered human-in-the-loop sign-offs, and establish escalation and redress paths.
- **Putting them together**:
  - Principles only matter when paired with measurable controls and enforcement (e.g., Fairness → disparity metrics; Transparency → model cards and user disclosures; Reliability & Safety → eval gates and stop procedures).
- **Human oversight** doesn't live in a single role or document—it sits across three layers: governance (who is accountable), operational workflow (how humans intervene at runtime), and frameworks/policy (where the requirement is codified).

- **NIST’s 7 Characteristics of Trustworthy AI**
  The framework defines seven properties that risk management efforts aim to uphold:
  - **Valid and Reliable**
    - **_Goal_**: Perform as intended and deliver consistent, accurate results over time.
    - **_In practice_**: Pre-release benchmarking and continuous production monitoring for drift.
  - **Safe**
    - **_Goal_**: Avoid endangering human life, health, property, or the environment—even at edge cases.
    - **_In practice_**: Stress testing, operational guardrails, human overrides, and kill switches.
  - **Secure and Resilient**
    - **_Goal_**: Resist attacks and recover quickly from failures or adversarial manipulation.
    - **_In practice_**: Defenses against prompt injection and data poisoning, plus tested incident response and rollbacks.
  - **Accountable and Transparent (foundational)**
    - **_Goal_**: Keep named humans responsible and clearly disclose when and how AI is used.
    - **_In practice_**: Assigned owners, AI inventories, user disclosures, and audit trails.
  - **Explainable and Interpretable**
    - **_Goal_**: Clarify why an output was reached and what it means in real-world context.
    - **_In practice_**: Plain-language reasoning, feature importance, or source citations (e.g., RAG grounding).
  - **Privacy-Enhanced**
    - **_Goal_**: Protect personal and sensitive data from training through inference.
    - **_In practice_**: Data minimization, strict access controls, vendor no-training clauses, and PII leakage prevention.
  - **Fair — with Harmful Bias Managed**
    - **_Goal_**: Avoid unjust discrimination and manage systemic or algorithmic bias.
    - **_In practice_**: Testing across demographic segments, tracking disparity metrics, and mitigating bias pre- and post-deployment.

*Example:* "fairness" becomes a documented metric, a threshold, and a review cadence for a loan model.

- **Ethical impact assessment (EIA)**
  - a process that evaluates the design, development and deployment of an AI system and assesses risk before and after release.
  - An EIA is expected for every newly proposed AI solution and for every change to one.
  - Three design aims apply to AI solutions
    - minimize bias and ensure fairness,
    - be transparent and explainable,
    - and promote trust and safety for people and data.
  - Solutions that fail these aims may cause harm and should not be built.

A maturity matrix can describe a responsible AI program. At the lowest stage there is little or no understanding and no documented policy. The next stages add foundational policies, risk assessments for the systems in scope, and attention to fairness, privacy, security, accuracy, oversight, transparency and accountability. At the highest stages the organization has ongoing risk assessment, targeted staff education and diverse stakeholder feedback, and the aim is to keep improving. Use the matrix to judge where an organization stands, not as a target to reach in one step.

> **How to read a maturity question**. If a scenario describes an organization that has written principles but has no assessments, no owners and no training, it is at an early stage. The right next step is usually the cheapest control that creates evidence, such as requiring an impact assessment before any new AI use goes live. It is not a major new tool.

#### Algorithmic bias mitigation and fairness across protected groups

- refers to the technical, statistical, and governance practices used to ensure that automated decision-making and machine learning (ML) systems do not systematically disadvantage individuals based on legally or ethically protected attributes—such as race, gender, age, disability, ethnicity, or religion.
- **Sources of Algorithmic Bias**
  - Bias rarely stems from explicit coding errors; instead, it typically enters the ML lifecycle through:
    - **_Historical Bias / Systemic Bias_**: Training data reflects existing societal inequities (e.g., biased hiring or lending histories), which the model learns and perpetuates.
    - **_Representation / Sampling Bias_**: Certain protected groups are underrepresented or missing from the training dataset, leading to poorer model performance for those populations.
      - Also known as _Statistical Bias_
      - A 2018 study of facial recognition products from leading technology companies found an error rate of 0.8 percent for white men and up to 34.7 percent for Black women. A more diverse training set would have helped.
    - **_Measurement Bias_**: Proxies used to measure an outcome (e.g., using arrest records to predict "criminality" or healthcare costs to predict "medical need") distort reality unequally across groups.
    - **_Aggregation Bias_**: A single model is fit to heterogeneous populations without accounting for subgroup differences, optimizing for the majority group.
    - **_Proxy Attributes_**: Even when protected attributes are removed ("fairness through unawareness"), models often infer them from correlated features like postal codes, purchasing habits, or linguistic patterns.
    - **_Human Bias_**: comes from systematic errors in human thinking, such as anchoring and confirmation bias. Different users can write prompts that lead to very different results. Training and cited, explainable output help.
- **Core Definitions of Fairness**
  - Fairness is mathematically multifaceted, and choosing a metric depends on the domain and context:
    - **_Demographic Parity (Statistical Parity)_**: Positive outcome rates are equal across protected groups, regardless of underlying base rates.
    - **_Equal Opportunity_**: True positive rates (TPR) are equal across groups—meaning qualified individuals have the same chance of receiving a favorable outcome regardless of group membership.
    - **_Equalized Odds_**: Both true positive rates and false positive rates (FPR) are equal across groups.
    - **_Calibration (Predictive Parity)_**: A given predicted probability score corresponds to the same actual outcome likelihood across all groups.
    - **_Individual Fairness_**: Similar individuals (with respect to the task) receive similar predictions.
    - **_Four-fifths rule_**: Comes from the Uniform Guidelines on Employee Selection Procedures (1978). It says that when the selection rate for a group is less than four-fifths (80 percent) of the rate for the group with the highest selection rate, US federal enforcement agencies generally regard it as evidence of adverse impact.

> **The Fairness Trade-Off**: Theoretical results (such as the Kleinberg/Chouldechova impossibility theorems) show that when base rates differ across groups, a model generally cannot simultaneously satisfy calibration, equalized odds, and demographic parity. Practitioners must explicitly choose and justify which definition aligns with their risk and policy goals.

- **Fairness Worked Example**
  - **Scenario**:
    - A company uses a model to shortlist job applicants. The figures below are invented to show how the measures work and how they conflict.
      - Applicants:
        - Group A = 200, Group B = 150
      - Qualified Applications:
        - Group A = 100, Group B = 60
      - Qualified and shortlisted (true positives):
        - Group A = 80, Group B = 36
      - Unqualified but shortlisted (false positives):
        - Group A = 20, Group B = 9
      - Total Shortlisted:
        - Group A = 100, Group B = 45
  - **Calculations**:
    - **_Selection Rate_**:
      - shortlisted / applicants
      - Group A: 100 / 200 = 50%, Group B = 45 / 150 = 30%
    - **Four-fifths check**:
      - lower rate / higher rate = 30% / 50% = 0.60
      - 0.60 is below 0.80, so the result is flagged for investigation
    - **True Positive rate (equal opportunity)**:
      - qualified & shortlisted / qualified
      - Group A: 80 / 100 = 80%, Group B: 36 / 60 = 60%
        - The gap is 20 percentage points
    - **False positive rate**
      - unqualified but shortlisted / unqualified
      - Group A: 20 / 100 = 20%, Group B: 9 / 90 = 10%
    - **Precision (predictive parity)**:
      - qualified and shortlisted / shortlisted
      - Group A: 80 / 100 = 80%, Group B: 36 / 45 = 80%
  - Predictive parity holds, since a shortlisted person is equally likely to be qualified in both groups. Demographic parity, equal opportunity and equalized odds all fail. This is the conflict in action. The base rates differ (50 percent of Group A is qualified, but only 40 percent of Group B), so fixing one measure tends to break another. The data scientists cannot settle which measure to prefer, because that is a question of values and law. It belongs to the governance body.

- **Mitigation Strategies Across the ML Lifecycle**
  - Mitigation techniques are generally categorized by when they are applied:
    - **Pre-processing** — Fix bias in the training data before modeling.
      - **_Common Techniques_**: Reweighing/resampling under- or overrepresented groups, synthetic data augmentation, disparate impact removal, and removing/transforming skewed proxy features.
    - **In-processing** — Modify the learning algorithm to optimize for both accuracy and fairness.
      - **_Common Techniques_**: Adding fairness constraints/regularization penalties to the loss function, adversarial debiasing (training an adversary to predict the protected attribute from the model's representations), and exponentiated gradient reductions.
    - **Post-processing** — Adjust model outputs after training without altering the underlying model.
      - **_Common Techniques_**: Group-specific decision threshold optimization, calibrated equalized odds adjustment, and reject option classification (favoring disadvantaged groups near the decision boundary).
- **Governance, Auditing, and Monitoring**
  - Technical fixes alone are insufficient to guarantee fairness in production.
  - Robust programs pair mathematical mitigation with operational controls:
    - **Disaggregated Evaluation**: Regularly evaluate accuracy, error rates, and calibration across all relevant subgroups and intersectional groups (e.g., race and gender combined), rather than relying solely on aggregate metrics.
    - **Transparency & Documentation**: Use standardized artifacts such as Model Cards and Datasheets for Datasets to document intended use cases, demographic coverage, known limitations, and fairness trade-offs.
    - **Drift & Feedback Loop Monitoring**: Track production predictions over time to detect distribution shifts or compounding feedback loops (e.g., skewed policing or credit denials generating even more biased future data).
    - **Human-in-the-Loop & Redress**: Establish meaningful human oversight for high-stakes decisions, alongside clear appeal and remediation mechanisms for affected individuals.

#### AI transparency and explainability

AI transparency and explainability are complementary pillars of trustworthy AI: transparency sets honest expectations upfront about what the system is and where it can fail, while explainability provides inspectable evidence behind individual outputs so humans can verify, challenge, or override them.

- **Why Both Are Required**
  - **_Disclosure without rationale is insufficient_**: Telling a user "an AI denied your application" satisfies basic notice, not contestability.
  - **_Rationale without disclosure is misleading_**: Showing plausible feature weights or citations still hides system scope, training limits, or synthetic-media provenance if the user doesn't know how the tool operates.
  - **_Governance bridges the two_**: Standards and regulations (such as risk-based regimes like the EU AI Act, alongside governance practices like model registries and audits) push teams to pair clear notices with lifecycle documentation and evaluation.

- **Tools by Function**
  - **Local & Global Model Explainability (Open-Source)**
    - [**_SHAP_**](https://shap.readthedocs.io/en/latest/): Computes game-theoretic (Shapley Additive exPlanations) feature contributions for tabular, text, and vision models.
    - [**_LIME_**](https://github.com/marcotcr/lime):
      - Local Interpretable Model-agnostic Explanations
      - Fits interpretable local surrogate models around individual predictions to approximate decision boundaries.
      - Paper describing this can be found [here](https://arxiv.org/abs/1602.04938)
    - [**_InterpretML_**](https://interpret.ml/):
      - Unifies glassbox models and post-hoc explainers with interactive inspection workflows.
    - [**_ELI5_**](https://eli5.readthedocs.io/en/latest/overview.html):
      - Helps debug classifiers/regressors via weight inspection and prediction explanations.
    - [IBM AI Explainability 360 (AIX360)](https://github.com/trusted-ai/aix360):
      - Broad toolkit covering multiple explainability algorithms across ML lifecycles.

*Example:* a customer is told an AI reviewed their application (transparency) and receives the top three factors that drove the decision (explainability).

> **Decision point**: for a high-stakes decision about people, prefer a design that gives a reason for each decision and a record that can be audited. If a vendor offers only a black box, require documentation and testing evidence before approval, or choose another option.

#### Systemic impacts, sustainability, and societal tradeoffs

Systemic impact includes environmental cost of training and inference, labor displacement, concentration of market power, and effects on public information ecosystems. Sustainability and societal tradeoffs are framed as considerations to weigh and document, not as problems with a single correct answer.

*Example:* a content generator that floods a platform with plausible but false articles has a systemic impact even if each output is accurate-looking.

- An ethical impact assessment looks at fairness and harm, a DPIA looks at privacy risk, and a FRIA looks at fundamental rights. They overlap but are not the same.
- Trade-offs between fairness, accuracy, privacy, security and sustainability are normal and must be decided by an accountable owner, within risk appetite, and recorded.

> **Decision point**: when two good aims conflict, do not hide the conflict. Escalate it to the owner with authority, record the decision and the reasons, and set a review date.

### 2.3 Implement AI Risk Management and Assessments

- AI-specific risk quantification and mapping
- Impact assessments (e.g., algorithmic risk, blast radius, autonomous actions)
- Use-case risk tiers based on human impact and technical complexity
- Risk treatments for AI components
- Reassessment triggers (e.g., model updates, behavioral drift, vulnerability disclosures)

#### AI-specific risk quantification and mapping

Map the system's context, actors, data, and decision impact, then score likelihood and impact with AI factors such as opacity and automation.

**Example:** an internal summarizer and a clinical triage model may have similar technical risk but very different impact scores.

Risk manager has to answer **four questions** for every AI use:

- **1. How serious could the harm be?**
- **2. How much care does this use deserve?**
- **3. What will we do about the risk?**
- **4. When must we look again?**

Risk Management covers general ideas such as (asset value, exposure, annual loss, safeguards, residual risk) which still apply. However for AI we add what is new:

- risks that are silent,
- impacts on people and rights,
- systems that act on their own,
- and models that change after release.

- **Core Terms**
  - **Risk Appetite**:
    - Level of risk an organization is willing to accept to achieve its objectives
    - How much uncertainty or potential harm is acceptable for benefits like automation or efficiency?
    - **Example**: A hospital may have a low-risk appetite for AI in diagnostics, requiring strong validation, while a retail company may accept more risk in customer segmentation tools
  - **Risk Tolerance**
    - Acceptable variation in performance or outcomes before corrective action is needed
    - Defines thresholds where AI system performance still aligns with business and ethical standards
    - **Example**: Allowing a fraud detection model to flag 2% false positives, but requiring review if it exceeds 5%

##### AI Risk Cycle

- **1. Identify and Rate**
  - Score likelihood and impact
- **2. Classify use case**
  - Assign a risk tier
- **3. Choose treatment**
  - Accept, avoid, mitigate, transfer
- **4. Reassess on change**
  - New data, model or law

Risks arise at every stage of the AI lifecycle, from defining the business problem to using the system. Each stage has its own associated risks:

- **Early Stages**:
  - Risks: Regulatory compliance, ethics, misuse, missing risk calculation and missing security and privacy requirements
- **Data Acquisition**:
  - Risks: Data selection, quality, labeling, regulatory data checks (.i.e. data sovereignty) and privacy

Assessing severity and likelihood for each, decide on a mitigation against the organization's risk tolerance, and move forward only when key risks are understood, mitigated, or accepted.

The **governing body** sets risk appetite and tolerance, and this is the owners' and governing body's responsibility. A **risk owner** is the person responsible for managing a specific risk area, and the process should be guided and signed off by that person. Everyone else supplies facts and does not decide acceptability.

###### Strategies for Risk Assessment

Common risk assessment strategies for AI systems:

- **Probability / Severity Harm Matrix**
  - Used to assess and prioritize risks by scoring the severity of potential harm and the likelihood of occurrence
  - The scores are combined and plotted in a matrix to categorize risks from low to high
  - **Example**: A data breach with high severity and moderate probability would rank higher on the matrix than a minor error with low probability
- **Benchmarking**
  - Standardized method for evaluating and comparing the performance of AI systems, models, and algorithms
  - Using specific criteria and metrics
  - **Example**:
    - Comparing the accuracy and processing speed of different machine learning models using the same dataset and evaluation metrics
- **Use Case Evaluation**
  - Structured process to assess and evaluate the practicality and potential benefits of the AI application
  - Assess alignment with organizational goals, data readiness, and potential risks
  - Helps to ensure AI systems are developed responsibly and comply with regulatory compliance requirements
  - **Example**:
    - Evaluating the use of AI for customer support by considering available data, technical capability, and alignment with business objectives
  - **_When is the right time to conduct a use case assessment?_**
    - Before starting an AI initiative to confirm business fit, feasibility, and key risks
    - Early in the lifecycle to categorize the use case as a foundation for risk management
    - Repeat it whenever a new AI system is proposed, especially if impacts could be significant or higher-risk
    - At governance checkpoints throughout the lifecycle as risks and performance evolve
    - Reassess regularly to stay aligned with emerging AI regulations and reduce legal and reputational risk
- **Stakeholder Mapping**
  - Identify and analyze business functions to understand their needs, risks, and influence on a project
  - Helps align priorities, resolve conflicts, and engage stakeholders effectively
  - **Example**:
    - Mapping stakeholders for an AI project may include leadership (goals), legal (compliance), IT (infrastructure), and HR (workforce) to address risks like resource limits and regulations
- **Pre-Deployment Pilot**
  - A controlled, small-scale implementation conducted before full production
  - To evaluate real-world performance, identify issues, and validate the model's effectiveness
  - **Example**:
    - Running an AI chatbot with a limited user group to test response accuracy and user satisfaction before a full rollout

##### AI RISK FRAMEWORKS

- [**NIST AI RMF**](https://www.nist.gov/itl/ai-risk-management-framework)
  - NIST AI RMF 1.0 (Artificial Intelligence Risk Management Framework, published January 2023)
  - a voluntary, non-certifiable U.S. framework designed to help organizations incorporate trustworthiness considerations into the design, development, use, and evaluation of AI products, services, and systems.
  - An organization can only show, with evidence, that its practices follow the framework.
  - **Core Goal**: Manage risks to individuals, organizations, and society across the AI lifecycle by minimizing negative impacts while maximizing positive ones.
  - **Four Core Functions**:
    - _**Govern**_: Establish organizational policies, culture, accountability structures, and risk registers (cuts across all other functions).
    - _**Map**_: Define system context, intended use, stakeholders, data flows, and potential failure modes.
    - _**Measure**_: Evaluate and track identified risks quantitatively and qualitatively (e.g., testing for bias, drift, and security/resilience).
    - _**Manage**_: Prioritize and respond to measured risks through mitigations, incident response, and ongoing monitoring.
  - **Trustworthiness Characteristics**:
    - Covers validity and reliability, safety, security and resilience, accountability and transparency, explainability and interpretability, privacy enhancement, and fairness with harmful bias managed.
  - **Four Key Steps (TEVV)**
    - Four essential steps to ensure AI systems are functioning as intended and managing risks effectively:
      - **Test**: Assess AI performance under various conditions
      - **Evaluation**: Analyze outcomes against defined metrics and goals
      - **Verification**: Confirm the AI system meets design specifications &  requirements
      - **Validation**: Ensure the AI system performs correctly in real-world scenarios and aligns with its intended purpose
  - **How It Fits**:
    - Widely used as a flexible, voluntary complement to ISO/IEC 42001 (certifiable management system), ISO/IEC 23894, and [NIST Cybersecurity Framework (CSF) 2.0](https://nvlpubs.nist.gov/nistpubs/CSWP/NIST.CSWP.29.pdf).
  - **Resource**:
    - [NIST AI RMF Playbook](https://airc.nist.gov/AI_RMF_Knowledge_Base/Playbook)
    - [NIST Generative AI Profile](https://nvlpubs.nist.gov/nistpubs/ai/NIST.AI.600-1.pdf)
- [NIST ARIA](https://ai-challenges.nist.gov/aria)
  - ARIA means “Assessing Risks and Impacts of AI”
  - Assess models and systems submitted by technology developers from around the world
  - Evaluation environment which is sector and task agnostic
  - **Goal**:
    - ARIA will focus on risks and impacts associated with large language models (LLMs)
  - **Three Evaluation Levels**
    - **Model Testing**
      - Examine the AI Model or system components functionality and capabilities
    - **Red Teaming**
      - Identify possible harmful effects of the AI system
      - Understand how they might happen, and test the system's safeguards
    - **Field Testing**
      - How people understand and respond to AI generated information in their everyday use of technology
  - ARIA 0.1 was the initial pilot evaluation; the pilot report is NIST AI 700-2 (November 2025), and the ARIA Evaluation Planning Manual is NIST AI 200-3 (September 2026).
  - Test the NIST ARIA environment
  - Focuses on risks related to generative AI.

##### FAIR and FAIR-AIR

- [**FAIR (Factor Analysis of Information Risk)**](https://www.fairinstitute.org/what-is-fair)
  - An international standard quantitative model for understanding, analyzing, and expressing cyber, operational, and technology risk in financial terms rather than subjective "High / Medium / Low" heat maps. Maintained as an open standard (Open FAIR™) by The Open Group, it does not prescribe which controls to deploy—instead, it provides the analytical engine to measure how much risk a scenario carries and how much money specific controls will save.
  - **Core Architecture of the FAIR model**
    - Defines risk as the _probable frequency and probable magnitude of future loss_.
    - Rather than guessing a single number, it decomposes a specific scenario `(asset + threat actor + loss event)` into measurable sub-factors using ranges (`minimum`, `most likely`, `maximum`) and runs simulations (such as [Monte Carlo](https://riskonnect.com/reporting-analytics/monte-carlo-analysis-a-powerful-tool-for-risk-management/)) to generate a [Loss Exceedance Curve](https://www.onek.ai/learn/loss-exceedance-curve):
      - **Loss Event Frequency (LEF)**: How often a loss event is expected to occur in a given period.
        - **_Threat Event Frequency (TEF)_**: Contact frequency × probability of action.
        - **_Vulnerability (Vuln)_**: Probability that a threat event becomes a loss event, comparing threat capability against resistance strength (your controls).
      - **Loss Magnitude (LM)**: The financial cost when the event occurs, split into Primary Loss (direct costs like incident response, downtime/productivity loss, and asset replacement) and Secondary Loss (downstream costs like regulatory fines, legal fees, and reputational damage).
- [**FAIR-AIR**](https://www.fairinstitute.org/blog/fair-artificial-intelligence-ai-cyber-risk-playbook)
  - Traditional compliance checklists and qualitative ratings struggle with AI because model behavior is probabilistic and business adoption moves fast. The FAIR Institute extends the model via FAIR-AIR™ (a FAIR-inspired approach for AI) to translate novel AI exposures into executive-ready business decisions.
  - **Five Exposure Core Vectors**
    - **_Shadow GenAI_**: Employees using unauthorized or unmonitored AI tools (e.g., pasting proprietary source code or customer data into a public LLM).
    - **_Foundational LLM_**: Building and training your own foundation models from scratch (e.g., training on unpermitted or biased datasets that corrupt output integrity).
    - **_Hosting on LLMs_**: Self-hosting open-weight models and fine-tuning them for internal use cases (e.g., poorly defined success criteria or tuning leading to unexpected/unreliable outputs).
    - **_Managed LLMs_**: Consuming third-party LLM APIs or services to build business applications (e.g., prompt injection leaking sensitive enterprise data through an integrated app).
    - **_Active Cyber Attack_**: Adversaries using AI to attack your organization (e.g., attackers using LLMs to automate hyper-personalized phishing or discover zero-days).
  - **5-Step FAIR-AIR Playbook**
    - Instead of blocking AI adoption with blanket policies, FAIR-AIR walks teams through five steps:
      - **_1. Contextualize_**: Align on the business decision being supported and select which of the 5 vectors apply.
      - **_2. Scope_**: Break the chosen vector into testable FAIR scenarios using Asset + Threat + Effect (focusing on probable causes of harm rather than purely hypothetical sci-fi risks).
      - **_3. Quantify_**: Use internal telemetry and industry data with FAIR (and FAIR-MAM, the Materiality Assessment Model, for loss magnitude) to calculate frequency and financial loss ranges.
        - _Example output_: "There is a 5% probability in the next year that employees will leak sensitive company data via an open-source LLM, resulting in $5M in losses".
      - **_4. Prioritize & Treat_**: Rank scenarios by dollar exposure and pinpoint the key risk drivers (e.g., how many employees have unmonitored exceptions to public AI tools, or phishing click rates among high-access staff).
      - **_5. Decision Making_**: Compare the cost of specific controls against the loss reduction they deliver, so security enables business needs instead of acting as a roadblock.

##### Qualitative Risk Scoring

- Many AI risks cannot be given reliable money values, so most organizations start with a scoring scale.
- Simplest form is `risk score = likelihood x impact`
- Choose one scale and document it; common choices are `1` to `5` (score `1` to `25`) or `1` to `10` (score `1` to `100`).
- The overall level—`Low`, `Medium`, `High`, and `Critical` where used—comes from a defined matrix or score bands:
  - On a `1` to `5` grid (as in Fig. 1), combined scores are often banded as `1–6 = Low`, `7–14 = Medium`, and `15–25 = High`.
  - On a `1` to `10` scale, factor-level bands are often `1–2.5 = Low`, `2.6–5 = Medium`, `5.1–7.5 = High`, and `7.6–10 = Critical`, with the two factor bands mapped to an overall level through the risk matrix.
- Numbers are arbitrary and subjective and can be misread
- Assumes a linear spread of risk
- Four key items to weigh risk:
  - impact, likelihood, scale, and reversibility
    - if harm is hard to reverse, risk tolerance should be low
- **Example Scenario 1 (1–10 factor scale).**:
  - A team rates a customer-facing AI assistant that could reveal another customer's data. They score likelihood `4` and impact `9` out of `10`. The score is `4 × 9 = 36` out of `100`. On the factor bands, impact is `Critical` and likelihood is `Medium`; the risk matrix maps that combination to a `High` overall level. On a low-tolerance matrix, the combination can also be rated `High` or higher. The point for a manager is not the number but the conversation it forces: who agreed that likelihood is 4, and who owns the impact score?
- **Example Scenario 2 (1–5 grid shown in Fig. 1)**:
  - Four risks in one register:
    - (A) prompt injection in the support assistant (`likelihood 4, impact 4, score 16, High`);
    - (B) a biased screening model (`3 × 5 = 15, High`);
    - (C) stale training data in a forecasting tool (`4 × 2 = 8, Medium`);
    - (D) an unapproved note-taking add-in (`2 × 2 = 4, Low`).
  - The manager funds the first two, schedules the third and logs the fourth. For the first two, a money estimate (the method in the next part) would support the budget request.

![Qualitative Risk](./images/ai-qualitative-risk-map.png)
<sub> Fig. 1. - A 1–5 risk heat map with four sample risks (Low 1–6, Medium 7–14, High 15–25), for illustrative purposes. </sub>

##### Quantitative Risk Analysis

- The classic loss formulas for general security risk (from CISSP study material) apply as follows.
- Take the asset (the thing that could be harmed), the threat (what could harm it) and the pair of the two.
  - **Asset value (AV)** is the value of what is at risk in the pairing.
  - **Exposure factor (EF)** is the share of that value that would be lost in one event, as a percentage.
  - **Single loss expectancy (SLE)** `SLE = AV × EF`. This is the loss from one event.
  - **Annualized rate of occurrence (ARO)** is how many times a year the event is expected.
    - A value of `0.2` means once in five years.
  - **Annualized loss expectancy (ALE)** `ALE = SLE × ARO`, which is also  `AV × EF × ARO`.
    - This is the expected loss per year.
- To determine which is the biggest issue to address first, we need to sort all the `ALEs` from largest to smallest
  - High number should be address first
  - However the `ALE` is not an absolute number, since it multiplies a value that mixes tangible and intangible items by a forecast, and has value mainly in ranking.
- **Safeguard Controls ROI**
  - Calculate the ALE before it (`ALE1`) and after it is applied (`ALE2`) and the annual cost of the safeguard (`ACS`) which includes purchase, implementation, running, testing and any lost productivity. The value of the safeguard is:
    - `(ALE1 − ALE2) − ACS`
  - If the result is negative, then the safeguard is not a sensible financial decision.
  - If the annual safeguard cost (ACS) is more than `ALE1`, it cannot pay for itself
  - Cost is not the only test:
    - Legal responsibility and due care can also justify a safeguard that loses money
- **Example Scenario**:
  - An AI assistant can reach customer records.
  - The records exposed through it are valued at `AV = $2,000,000`. A leak would expose about `30 percent of that value (EF = 0.30)`. So `SLE = 2,000,000 × 0.30 = $600,000`. The team expects such a leak once every five years (`ARO = 0.2`). So `ALE1 = 600,000 × 0.2 = $120,000` per year.
    - **Option 1**: output filtering and per-user access limits, `ACS = $40,000`. They cut the likelihood to once in twenty years (`ARO = 0.05`) and reduce the exposure to `20` percent (`EF = 0.20`). `ALE2 = 2,000,000 × 0.20 × 0.05 = $20,000`. Value = `(120,000 − 20,000) − 40,000 = +$60,000`. This is worth doing.
    - **Option 2**: a human checks every answer, `ACS = $150,000`, which removes nearly all the risk (`ALE2 close to $0`). Value = `(120,000 − 0) − 150,000 = −$30,000`. The cost is more than the whole loss it prevents, so it is **not cost-effective** on money alone.

Harm to people, rights and trust does not fit neatly in a dollar value. Prudent practice uses both quantitative and qualitative methods together.

##### Risk Register, Inherit and Residual Risk

- **Risk register**
  - the list that records each risk so it can be owned and tracked.
  - A sample entry has a `risk ID`, `description`, `impact`, `likelihood`, `controls` and a `responsible role`
  - Examples in its sample include bias leading to unfair prioritization, data drift lowering accuracy, lack of explainability during an audit, and retraining that adds privacy risk. Inherent risk (before mitigation) is separated from residual risk (after mitigation)
- **Inherent Risk**
  - The baseline level of risk before any controls or safeguards are applied.
  - helps you decide which threats to tackle first
  - **_Example_**:
    - An internal LLM connected to sensitive HR data has high inherent risk of leaking employee records if exposed directly to users.
- **Residual Risk**
  - The remaining risk after accounting for the controls you have in place.
  - helps you decide whether the proposed controls are good enough
  - **_Example_**:
    - Even with DLP, prompt-injection filters, and human review, a small residual risk remains that subtle data leakage or hallucination slips through.
- **Control Risk**
  - The risk that your controls fail to prevent, detect, or mitigate the threat (due to poor design, misconfiguration, drift, or bypass).
  - A safeguard can itself introduce new risk, such as a filter that is bypassed or that blocks legitimate use.
  - **_Example_**:
    - A prompt-injection filter fails because an attacker uses an encoded jailbreak, or an AI gateway policy isn't applied to a new API endpoint.
- **How They Fit Together**
  - In risk modeling and frameworks like FAIR, these three concepts form a simple chain:
  - $$\text{Residual Risk} = \text{Inherent Risk} - \text{Effective Controls (accounting for Control Risk)}$$

If `Control Risk` is `high`, your safeguards don't meaningfully reduce exposure—leaving `Residual Risk` close to `Inherent Risk`.

**Decision point**: Once you measure _Residual Risk_, you compare it against your organization's `risk appetite`. If it is still too high, you add stronger controls, change the architecture, transfer the risk (e.g., insurance/vendor terms), or avoid the use case.

| Register field | Why it is needed |
| :-----------   | :--------------  |
| Risk ID and plain-language scenario | So everyone discusses the same risk |
| AI use case (link to the inventory) | Ties the risk to a system and an owner |
| Risk owner (a named person) | Accountability for treatment |
| Likelihood and impact (inherent) | Starting score before controls |
| Existing and planned controls | Shows what reduces the risk |
| Residual score | What remains; the basis for acceptance |
| Treatment decision and approver | Records accept, avoid, mitigate or transfer |
| Review date and triggers | Stops the entry going stale |

<sub> Table. 1 - Sample fields for AI Risk Register for illustrative purposes </sub>

##### The Three-Lines Model

Originally established for financial model risk management, the [Three Lines Model (evolved from the "Three Lines of Defense")](https://www.theiia.org/en/content/position-papers/2020/the-iias-three-lines-model-an-update-of-the-three-lines-of-defense/) a governance and risk management framework from The Institute of Internal Auditors (IIA) that clarifies roles across operations, oversight, and independent assurance to help organizations create and protect value. It separates model development, oversight, and assurance into distinct roles:

- **First Line (Business Operations)**: Teams that build, deploy, and use the models. They document assumptions, behavior, and performance; test and register models; and monitor for issues, bias, and drift in production.
- **Second Line (Risk Function)**: Independent oversight that reviews and validates the first line's work, ensuring documentation is self-contained and results are reproducible.
- **Third Line (Internal Audit)**: Independent assurance that verifies both the first and second lines are following agreed-upon processes.
- **External assurance providers**: Complement internal oversight with outside audits or specialized reviews when needed.
- **Important boundary**: Model risk management alone does not cover scalability, unauthorized access, denial of access, or third-party failures. To close those gaps, it must be integrated with enterprise technology, cybersecurity, and third-party risk management.

Rather than treating risk purely as a defensive barrier or siloed wall, the model emphasizes value creation alongside risk protection, plus active coordination and communication across lines so roles don't duplicate work or leave gaps.

#### Impact Assessments

- A family of reviews rather than a single form.
- Different laws, frameworks, and risk functions use specialized assessments to look at the same AI system through different lenses—such as privacy, human rights, security, or broader societal harm.
- Because they share the same core lifecycle (done before deployment and updated whenever the system, data, or context changes), their scopes often overlap. In exams and governance practice, the key is matching the specific trigger or harm to the right assessment.
- Typically performed by the **deployer (the organization using the AI)** or both parties
- Impact assessment is normally performed during the “Design”
phase
- **Core Family of Assessments**
  - **_EIA (Ethics Impact Assessment)_**
    - Often called an AI Ethics Impact Assessment in governance and exam prep—evaluates whether an AI system aligns with moral principles, societal values, and stakeholder welfare beyond the minimum baseline of legal compliance.
    - Triggered by a new AI use case or system being implemented
    - Ethics body with business owner
    - performed before deployment and re-run after material changes (new model version, shifted training/RAG data, expanded autonomy, or observed harm).
    - On exams, look for value conflicts, "legal but questionable" use cases, stakeholder consultation, or non-statutory moral harms as the cue for an EIA.
  - **_PIA / DPIA (Privacy / Data Protection Impact Assessment)_**:
    - Focuses on personal data and privacy rights (collection, consent, retention, re-identification, data minimization)
    - Triggered when processing personal or sensitive data, profiling individuals, large-scale monitoring, or automated decision-making affecting privacy (e.g., GDPR Article 35, PIPEDA/Law 25).
    - Owner: Privacy Officer with Data Owner
  - **_AIA (Algorithmic Impact Assessment)_**:
    - Focuses on end-to-end automated system impact (bias, fairness, transparency, explainability, human oversight, due process).
    - Triggered when deploying an automated or AI system that makes or assists decisions affecting people—often used by public-sector bodies (e.g., Canada's Directive on Automated Decision-Making) and enterprise AI governance.
  - **_FRIA / HRIA (Fundamental Rights / Human Rights Impact Assessment)_**:
    - Focuses on constitutional and human rights (non-discrimination, freedom of expression, dignity, worker rights, access to justice).
    - Triggered by high-risk AI systems affecting vulnerable groups, public services, employment, or civil liberties (explicitly required for certain deployers under the EU AI Act).
  - **_Model Risk Assessment (MRM Tiering)_**:
    - Focuses on financial, operational, and model performance risk (accuracy, drift, assumptions, reproducibility, business loss).
    - Triggered by regulated financial models or high-materiality business models—focuses on the model itself rather than strictly privacy or civil rights.
  - **_BIA (Business Impact Analysis)_**:
    - Focuses on availability and operational continuity (downtime, RTO/RPO, revenue loss, dependencies).
    - Triggered when planning for outages, vendor failure, or disaster recovery—asks "What breaks if this system goes down?" rather than "What harm does it cause when it works?"
  - **_Cybersecurity / Threat Risk Assessment_**:
    - Focuses on adversarial attacks and technical security (prompt injection, data poisoning, unauthorized access, model inversion).
    - Triggered when assessing how attackers can compromise the confidentiality, integrity, or availability of the AI stack.
    - May include a threat model also
- **Why They Overlap (and How Not to Mix Them Up)**
  - **Same inputs, different questions**:
    - Imagine an HR team deploying an AI resume screener. You would use a **DPIA** to check how applicant resumes are stored and protected, an **AIA** to test the scoring algorithm for fairness and explainability, a **FRIA** to evaluate non-discrimination and workers' rights, and a Security Assessment to test against prompt injection hidden inside PDFs.
  - **The "Before & Updated" Rule**:
    - Regardless of which assessment applies, it is a gate before deployment (pre-use) and a living document. Major triggers for re-assessment include:
      - Upgrading or switching the underlying model (e.g., moving from one LLM version to another).
      - Expanding the use case to a new population or higher-autonomy decision.
      - Feeding in a new data source (e.g., connecting a RAG pipeline to sensitive internal docs).
      - Observing drift, bias, or a security incident in production.
- [ISO/IEC 42005:2025](https://www.iso.org/standard/42005)
  - Provides structured guidance for conducting AI system impact assessments
  - It supports trust by helping organizations identify, evaluate, and document impacts across the AI lifecycle
  - It reinforces governance goals such as transparency, accountability, and traceable decision-making

> **Exam tip**: Don't pick an assessment just because it mentions "AI." Look at what is being protected in the scenario: personal data → PIA/DPIA; automated decision fairness/oversight → AIA; civil/human rights → FRIA/HRIA; downtime/continuity → BIA; model accuracy/materiality → MRM.

#### Conformity Assessment

- The formal verification step that proves an AI system actually meets mandatory legal or standard requirements before it is placed on the market or put into service.
- While the impact assessments ask `"What could go wrong and how do we manage it?"`, a conformity assessment asks `"Does this system demonstrably comply with the rules?"`—and results in formal compliance documentation (such as an [EU Declaration of Conformity and CE marking](https://europa.eu/youreurope/business/product-rules-compliance/general-product-compliance/signing-declaration-conformity/index_en.htm) under the EU AI Act).
- Typically performed by **the provider (the organization developing/placing the AI on the market)**
- **How It Works**
  - Verifying technical compliance against a binding standard or law—covering risk management systems, data governance, technical documentation, logging, transparency, human oversight, accuracy, robustness, and cybersecurity.
  - Triggered for high-risk AI systems before they enter the EU market or are put into service (EU AI Act, Article 43), and re-triggered whenever the system undergoes a substantial modification (e.g., major retraining, new intended purpose, or architectural change).
- **Who Performs It (Two Paths)**:
  - **_Internal Control (Self-Assessment)_**:
    - The provider audits its own quality management system and technical documentation against legal requirements (the default path for most high-risk AI systems under the EU AI Act).
  - **_Third-Party Assessment (Notified Body)_**:
    - An independent, accredited body performs the audit and issues a certificate (required for specific high-risk systems, such as certain biometric systems or AI embedded in already-regulated products like medical devices).

> **Exam tip**- If a scenario asks about CE marking, a Declaration of Conformity, a notified body, or proving compliance before placing a high-risk AI system on the market, the answer is conformity assessment—not an impact assessment.

#### Blast Radius and Autonomous Actions

- **Blast radius** measures how far and how fast damage spreads when an AI system fails, hallucinates, or is compromised (e.g., via prompt injection).
- **Autonomous actions (agentic AI)** dramatically expand blast radius because the model doesn't just advise—it directly executes actions using tools, APIs, databases, or external communications.
- **Key risk**:
  - An isolated prompt or model error can instantly trigger irreversible, cascading harm—such as deleting records, issuing unauthorized refunds, sending sensitive emails, or modifying production configs—before a human sees it.
- **Core controls**:
  - Enforce least privilege on tool permissions, isolate execution environments (sandboxing), set hard rate/spend limits, add circuit breakers, and require human-in-the-loop (HITL) approval for high-impact or irreversible actions.

#### Algorithmic Risk

- **Definition**:
  - The risk that an AI model's underlying logic, training data, or optimization behavior produces inaccurate, unfair, unstable, or harmful outcomes.
- **Primary drivers**:
  - **_Bias & unfairness_**: Historical or unrepresentative training data causing disparate impact across groups.
  - **_Errors & unreliability_**: Hallucinations, misclassifications, or edge-case failures.
  - **_Drift & decay_**: Model performance degrading over time as real-world data or user behavior shifts.
  - **_Opacity ("black box")_**: Inability to explain or reproduce why a specific decision was made, undermining auditability and contestability.
- **Core controls**: Rigorous pre-deployment testing and red-teaming, ongoing drift and bias monitoring, explainability/grounding checks, reproducible documentation (model cards), and clear fallback or human-override paths.
(algorithmic risk, blast radius, autonomous actions).

#### Use-case risk tiers based on human impact and technical complexity

Use-case risk tiers classify AI applications into proportionate oversight levels so high-stakes systems receive strict governance while low-risk tools move quickly. Rather than treating every model the same, effective tiering scores each use case across two primary axes: human impact and technical complexity.

- **The Two Scoring Axes**
  - **_Human Impact (Severity & Scope)_**: Measures how badly people are affected if the system fails, discriminates, or hallucinates.
  - **_Factors_**: Safety or physical harm, legal/financial consequences, fundamental rights, vulnerability of affected groups, reversibility of the decision, and scale of users reached.
  - **_Technical Complexity (Blast Radius & Opacity)_**: Measures how difficult the system is to predict, verify, contain, and audit.
  - **_Factors_**: Autonomy level (advisory vs. autonomous/agentic tool execution), model opacity ("black box" vs. interpretable), data sensitivity and lineage, external exposure (untrusted inputs), and frequency of retraining/drift.
- **4-tier AI risk matrix**
  - **Tier 1 - Minimal / Low**:
    - **_Human Impact_**: Negligible; easily reversed; no rights or safety impact.
    - **_Technical Complexity_**: Simple, isolated, read-only, or human-drafted; no sensitive data.
    - **_Examples_**: Internal meeting summarization, spam filtering, grammar checks.
    - **_Typical Governance & Controls_**: Basic inventory logging, standard acceptable-use policy, lightweight monitoring.
  - **Tier 2 - Limited / Moderate**:
    - **_Human Impact_**: Indirect or manageable inconvenience; clear human review path.
    - **_Technical Complexity_**: Standard APIs/RAG on internal non-sensitive docs; limited tool access.
    - **_Examples_**: Customer-service FAQ bot, internal knowledge search, marketing copy assistance.
    - **_Typical Governance & Controls_**: Transparency notices, grounding/evaluation checks, periodic spot audits, feedback loops.
  - **Tier 3 - High**:
    - **_Human Impact_**: Significant impact on rights, finances, employment, health, or access to services.
    - **_Technical Complexity_**: Complex, opaque, or fine-tuned models; sensitive data; or semi-autonomous workflows.
    - **_Examples_**: Resume screening, credit/insurance scoring, medical triage, automated fraud blocking.
    - **_Typical Governance & Controls_**: Formal Impact Assessments (DPIA/AIA/FRIA), bias/drift monitoring, mandatory HITL override, second-line validation, audit logging.
  - **Tier 4 - Critical / Unacceptable**:
    - **_Human Impact_**: Severe, irreversible physical, societal, or fundamental-rights harm.
    - **_Technical Complexity_**: Fully autonomous/agentic execution with broad blast radius or unverified emergent behavior.
    - **_Examples_**: Autonomous safety-critical control, unreviewed legal/clinical decisions, prohibited manipulation/surveillance.
    - **_Typical Governance & Controls_**: Executive/board gatekeeping, strict sandboxing and circuit breakers, conformity/third-party audits—or prohibited outright under frameworks like the EU AI Act.
- **How the Two Axes Interact (Promotion Rule)**
  - In practice, human impact usually sets the floor:
    - A technically _simple_ rule-based or _linear model_ that denies someone a loan or medical care is still High Risk because the human harm is severe.
    - A technically _complex_ agentic LLM used only in a sandboxed internal lab with synthetic data may sit at **Moderate Risk**—until it gets connected to production APIs or real customer records, which immediately expands its blast radius and pushes it up a tier.
- **Lifecycle cue**:
  - Risk tiers are not permanent
  - Adding autonomous tool permissions, feeding in sensitive data, or expanding a pilot to external customers requires re-tiering the use case before release.

#### Risk treatments for AI components

- Follow the four classic response strategies:
  - **Avoid (Eliminate the Risk)**:
    - Stop the risky activity, remove the feature, or exclude the exposure entirely so the failure mode cannot occur.
    - **AI controls**:
      - Removing sensitive inputs (e.g., stripping PII or protected attributes before inference), blocking unauthorized Shadow GenAI tools, disallowing autonomous tool execution on production databases, or declining to deploy a high-risk use case altogether.
    - **Reduce / Mitigate (Lower Likelihood or Impact)**:
      - Apply technical, operational, and governance safeguards to shrink either the probability of failure or its blast radius.
      - **AI controls:**
        - Adding human-in-the-loop (HITL) review before consequential outputs take effect, grounding LLMs with RAG, deploying prompt-injection filters and AI gateway DLP, enforcing least-privilege API scopes, sandboxing agents, and monitoring continuously for bias or drift.
    - **Transfer / Share (Shift Financial or Operational Burden)**:
      - Reassign part of the loss exposure to a third party through agreements or coverage (note: legal liability and reputational damage can rarely be transferred completely).
      - **AI controls**:
        - Vendor contracts with IP/data-leakage indemnities, strict zero-data-retention (ZDR) and SLA clauses, purchasing cyber/AI liability insurance, or relying on a vetted third-party provider for compliance-heavy infrastructure.
    - **Accept (Retain the Risk)**:
      - Consciously retain remaining residual risk when it falls within risk tolerance or when the cost of further controls outweighs the expected loss reduction.
      - **AI controls**:
        - Issuing a formal, signed risk exception by an accountable executive, documenting the business rationale and residual exposure in the AI risk register, and setting an expiration date or review trigger (e.g., model upgrade or incident).
- These strategies should be applied directly to models, data pipelines, prompts, and agentic actions to bring residual risk within your organization's risk appetite.

> **Exam cue**: Look for what actually changed in the scenario—removing the input or feature is Avoid; adding guardrails or human review is Reduce; using contracts, indemnities, or insurance is Transfer; and documenting a signed exception is Accept. If the cost of a control exceeds the loss it prevents and no law requires it, accepting the residual risk with a signed decision is reasonable. If law or tier requires the control, cost does not decide.

#### Reassessment triggers (model updates, behavioral drift, vulnerability disclosures)

- Event-driven checkpoints that invalidate a previous AI approval and force teams to re-evaluate risk, controls, and impact assessments. Because AI systems are dynamic rather than static software, approval only applies to the exact model, data, context, and dependency state that was originally tested.
- **Core Categories of Reassessment Triggers**
  - **Model Updates & Version Changes**: Upgrading to a new foundation model, fine-tuning, re-quantizing, or a vendor silently retraining or swapping weights behind an API.
    - **_Why it matters_**: New weights can introduce regressions, shift tone/safety behavior, weaken prompt-injection resistance, or break existing guardrails.
  - **Behavioral Drift & Performance Decay**: Measurable shifts in accuracy, hallucination rates, refusal rates, latency, or fairness/bias metrics over time.
    - **Why it matters**: Even without a code change, real-world inputs evolve (data/concept drift), eroding model reliability and pushing residual risk above tolerance.
  - **Data, RAG, & Dependency Changes**: Connecting a new knowledge base, ingesting sensitive/regulated data, modifying system prompts, or updating third-party libraries, plugins, or APIs.
    - **_Why it matters_**: Alters data lineage, confidentiality exposure, and supply-chain attack surfaces.
  - **Scope, Population, & Autonomy Expansion**: Moving from an internal pilot to external customers, applying the model to a vulnerable group, or granting autonomous tool/API execution rights (expanding blast radius).
    - **_Why it matters_**: Often bumps the use case into a higher risk tier requiring stricter impact assessments and human oversight.
  - **Vulnerability Disclosures & Security Incidents**: Newly published CVEs in ML frameworks/serving stacks, novel jailbreak or prompt-injection techniques, red-team findings, or a real-world near-miss.
    - **_Why it matters_**: Immediately increases threat capability and control risk, invalidating prior assumptions about resistance strength.
- **Operational Rule**
  - **_Tie triggers to the AI risk register_**: Every trigger should automatically pause or flag the system's existing approval, route the change through the appropriate review (DPIA, AIA, FRIA, security assessment, or conformity reassessment), and require fresh sign-off before the updated configuration stays in production.

> **Exam cue**: If a scenario describes silent vendor retraining, new tool permissions, a newly disclosed exploit, or drifting outputs after launch, the core governance concept being tested is a reassessment trigger—proving that prior approval does not carry forward automatically.

### 2.4 Ensuring Data Privacy, Protection, and Intellectual Property Rights

- Regulated and sensitive data types (e.g., PII, PHI, financial, export-controlled)
- IP, copyright compliance, and fair use of training data
- Risks of data derivation and regulatory contamination
- Data retention and deletion management
- Consent mechanisms for data collection and public data usage

#### Regulated and sensitive data types (PII, PHI, financial, export-controlled)

Different categories of regulated and sensitive data trigger distinct legal regimes, vendor requirements, and technical guardrails. When building or using AI—whether training models, grounding RAG pipelines, or prompting third-party APIs—the same dataset can fall under completely different laws depending on geography and use case.

- **Core regulated and sensitive data types**:
  - **PII (Personally Identifiable Information)**
    - **_Examples_**: Names, emails, ID numbers, IP addresses, biometrics, customer profiles.
    - **_Primary Legal Regimes_**: GDPR (EU), CCPA/CPRA (California), PIPEDA / Law 25 (Canada).
    - **_Key AI Handling Rules_**: Data minimization, pre-LLM redaction (stripping PII before it reaches the model), Data Processing Agreements (DPAs), zero data retention (no training on prompts), and supporting deletion/erasure requests.
  - **Special Category Data**
    - **_Examples_**: Health data, genetic data, biometric data for unique identification, racial or ethnic origin, political opinions, religious or philosophical beliefs, trade union membership, sex life or sexual orientation.
    - **_Primary Legal Regimes_**: GDPR Article 9 (EU) and UK GDPR.
    - **_Key AI Handling Rules_**:
      - Prohibited by default unless a "two-lock" requirement is met—a standard Article 6 lawful basis plus a specific Article 9(2) condition (such as explicit consent or substantial public interest).
      - Requires a mandatory DPIA for large-scale processing or profiling, strict controls against inferring protected traits from indirect/proxy data (e.g., browsing history, location, postal code), and no ingestion into unvetted Shadow GenAI tools.
  - **PHI (Protected Health Information)**
    - **_Examples_**: Medical notes, diagnoses, prescriptions, lab results, patient identifiers.
    - **_Primary Legal Regimes_**: HIPAA (US), GDPR special-category data (EU), provincial health privacy laws (Canada).
    - **_Key AI Handling Rules_**: Signed Business Associate Agreement (BAA) with AI vendors (verify tier availability), minimum necessary access, encryption at rest and in transit, breach-notification terms, and human-in-the-loop gates for clinical/patient actions.
  - **Financial & Payment Data**
    - **_Examples_**: Credit card numbers (PANs), bank accounts, credit scores, trading/ledger records.
    - **_Primary Legal Regimes_**: PCI DSS, SOX, GLBA (US), OSFI guidelines (Canada).
    - **_Key AI Handling Rules_**: Never store full card numbers in AI prompts or conversation logs; enforce tokenization, strict RBAC/least privilege, audit logging, and approved data residency.
  - **Export-Controlled & National Security Data**
    - **_Examples_**: Dual-use technical designs, defense blueprints, encryption specs, restricted source code.
    - **_Primary Legal Regimes_**: ITAR & EAR (US), Export Control List (Canada), EU Dual-Use Regulation.
    - **_Key AI Handling Rules_**: Strict data residency and "deemed export" controls (restricting which regions/cloud servers and which foreign nationals—or vendor support staff—can access the data), often requiring air-gapped or sovereign self-hosted models.
  - **Confidential Business Information and Trade Secrets**
    - **_Examples_**: Source code, business strategy, customer lists, product designs, financial plans.
    - **_Primary Legal Regimes_**: Contracts (NDAs, employment and vendor agreements) and trade secret law.
    - **_Key AI Handling Rules_**:
      - Strictly prohibit staff from pasting confidential material or trade secrets into public or unvetted AI tools (Shadow GenAI), as exposure can destroy trade secret status and breach contractual confidentiality.
      - Restrict sensitive processing to approved internal or enterprise-tier AI platforms with zero data retention and no training on prompts, backed by DLP/input guardrails and clear acceptable-use policies.
  - **Copyrighted Works**
    - **_Examples_**: Text, images, source code, music, creative media.
    - **_Primary Legal Regimes_**: Copyright law (see the IP and fair use subsection below).
    - **_Key AI Handling Rules_**:
      - Both model training and AI-generated outputs risk reproducing protected expression and triggering infringement claims.
      - Prohibit prompting tools to replicate third-party copyrighted works or brand assets, verify vendor IP indemnification terms during procurement, run human review and disclosure checks before publishing outputs, and remember that purely AI-generated content may lack copyright protection itself.

Each type has its own legal regime and handling rule. *Example:* a model trained on medical notes handles PHI under HIPAA in the US; the same notes in the EU fall under GDPR special-category rules.

#### IP, copyright compliance, and fair use of training data

Intellectual property issues have three parts. Training data may be copyrighted, and the legal status of training on copyrighted material varies by jurisdiction and is actively litigated; the exam is unlikely to require a legal ruling, but it will test awareness of the risk. Model outputs may reproduce training material. Ownership of generated content and of fine-tuned models depends on the contract and jurisdiction. Fair use is a legal doctrine specific to some jurisdictions and should be treated as a question for counsel.

##### Four primary types of Intellectual Property (IP)

- **Copyright**
  - **_What it protects_**: Original creative expression fixed in a tangible medium—text, source code, images, music, video, and documentation.
  - **_AI risk / cue_**: Protects expression, not underlying ideas. Relevant to training data (scraped books, articles, code), model outputs (reproducing protected text or code), and whether purely AI-generated works qualify for protection without human authorship.
- **Patents**
  - **_What it protects_**: Novel, non-obvious, useful inventions, technical processes, algorithms implemented as systems, hardware designs, and chemical compositions. Grants a time-limited monopoly in exchange for public disclosure.
  - **_AI risk / cue_**: Covers novel AI architectures, inference optimizations, or applied hardware/software methods. Also raises inventorship questions (most patent offices require a human inventor, not an AI system).
- **Trademarks**
  - **_What it protects_**: Source identifiers—brand names, logos, slogans, product names, and distinctive packaging—that prevent consumer confusion in the marketplace.
  - **_AI risk / cue_**: AI image or copy generators can accidentally reproduce or mimic competitor logos, brand names, or trade dress, creating infringement or brand-dilution exposure.
- **Trade Secrets**
  - **_What it protects_**: Confidential, commercially valuable information that provides a competitive edge specifically because it is kept secret—such as proprietary model weights, private training datasets, system prompts, pricing formulas, and business strategies.
  - **_AI risk / cue_**: Has no expiration as long as confidentiality is maintained, but pasting it into a public or unvetted AI tool (Shadow GenAI) can immediately destroy trade secret protection.

> **Exam cue**: Look at what is being protected—creative work / code = Copyright, novel invention / process = Patent, brand / logo = Trademark, secret formula / weights / confidential data = Trade Secret.

###### What Is New with AI: Three Core IP Problems

- **Unclear Ownership**:
  - Who owns AI outputs (user, vendor, or training-data owners) is often uncertain, especially when generated from a provider's dataset.
  - **Fix:** Define ownership in contracts and consult legal counsel.
- **Protected Training Data**:
  - Models trained on public web data may ingest copyrighted works, patents, or proprietary research—risking downstream infringement claims.
  - **Fix**: Vet data provenance/licenses and scan outputs before use.
- **Active Litigation:**
  - Lawsuits over unlicensed training data are already underway (e.g., artists vs. image generators), while some developers now sign licensing deals with publishers.
  - **Fix**: Check vendor licensing transparency and IP indemnification, and update internal IP policies.

###### The Three Core IP Risks

- **Training Data (Inputs)**:
  - Datasets scraped from the web or third-party repositories often contain copyrighted text, images, music, or licensed source code.
  - The legality of training on copyrighted material varies by jurisdiction and remains actively litigated.
  - **_Fair use_** (and related doctrines like fair dealing or text-and-data-mining exceptions) is jurisdiction-specific and should always be escalated to legal counsel rather than assumed by engineering teams.
- **Model Outputs (Memorization & Reproduction)**:
  - Models can inadvertently memorize and reproduce protected expression—such as verbatim text, copyrighted imagery, or code snippets with restrictive open-source licenses (e.g., GPL/copyleft).
  - **_Practical example_**: A code-generation model trained on public repositories with restrictive licenses may emit code that triggers those license terms inside proprietary software, exposing the organization to compliance violations or litigation.
- **Ownership (Generated Content & Fine-Tuned Models)**:
  - Who owns AI-generated outputs—and who owns the weights of a custom fine-tuned model—depends on vendor contracts (Terms of Service, enterprise agreements) and local copyright law (many jurisdictions restrict or deny copyright protection for purely AI-generated works lacking human authorship).

##### Practical Governance & Controls

- **License & Provenance Review**:
  - Vet training and RAG datasets before ingestion, tracking source licenses in your AI-BOM and data lineage records.
- **Output Filtering & Scanning**:
  - Deploy similarity/memorization checks and software composition analysis (SCA) / license scanners on AI-generated code before it merges into production repositories.
- **Contractual Protections**:
  - Use enterprise agreements that clarify output ownership, exclude customer data from retraining, and include vendor IP indemnification clauses where available.
- **Human-in-the-Loop (HITL) Review**:
  - Require human review and editorial contribution before publishing customer-facing or commercial outputs, helping reduce infringement risk and support authorship documentation.

> **Exam cue**: You will not be asked to issue a definitive legal ruling on whether training is "fair use." Instead, expect questions testing whether you recognize the three risks (input legality, output reproduction/licensing, ownership), route fair-use questions to legal counsel, and apply license reviews, output filtering, and contractual indemnities.

#### Risks of data derivation and regulatory contamination

Derived data by definition is _"anything produced from source data: summaries, features, embeddings (numerical representations of text or images), synthetic data, model weights and model outputs"_. A common mistake is to assume that derived data is a new thing with no ties to its source. In practice the source data's obligations and risks often travel with it.

Data derivation and regulatory contamination describe how AI systems can create legal liability downstream—even when teams never directly collected sensitive attributes or realized a dataset carried legal taint.

Models can infer sensitive attributes that were never collected, and unlawfully collected training data can taint every model trained on it.

**Example:** a purchasing model infers pregnancy from shopping patterns, creating a sensitive inference the company never collected.

- **Risks of Data Derivation (Sensitive Inferences)**
  - **_What it is_**: AI models can combine seemingly harmless, non-sensitive inputs (e.g., purchase history, browsing behavior, location pings, voice tone, or writing style) to infer sensitive or protected attributes—like pregnancy, health conditions, race, religion, or political opinions—that the organization never explicitly collected.
  - **_Example_**: A retail purchasing model analyzes shopping patterns and infers a customer is pregnant, creating sensitive health/special-category data out of ordinary transaction logs.
  - **_Why it matters_**: Under regimes like GDPR Article 9 and modern privacy laws, inferred sensitive attributes can still trigger heightened legal obligations (lawful basis, explicit consent, notice, and DPIA requirements) once created or acted upon.
- **Risks of Regulatory Contamination ("Data Taint")**
  - **_What it is_**: When unlawfully collected, improperly consented, or restricted data enters a training pipeline, it can taint every model, fine-tune, and downstream system built from it.
  - **_Why it matters_**: Unlike deleting a single row from a traditional database, you cannot easily "un-train" a model after the fact. Regulators can order algorithmic disgorgement (forced deletion of the trained model weights itself), turning one upstream data violation into a total loss of the AI asset and its business dependencies.

##### Core Controls & Mitigations

- **Inference restrictions**: Explicitly prohibit models from inferring protected or special-category attributes unless legally justified, authorized, and disclosed.
- **Data provenance & lineage**: Verify lawful collection, consent scope, and licensing before any dataset enters training or fine-tuning, and record sources in your AI-BOM. Shows which exact models must be removed or rebuilt if a dataset is later discovered to be tainted.
- **Prefer RAG over retraining**: Keep sensitive or fast-changing records in external retrieval stores rather than baking them into model weights so records can be cleanly revoked or erased.
- **Audit & DPIA**: Run privacy and bias assessments to detect unintended proxy correlations or hidden inferences before deployment.
- **Data Acquisition Standard**: Requires documented origin, legal basis, and permitted use before any dataset is approved for use. Stops unlawful data from entering the pipeline in the first place (preventive gate).
- **Vendor Warranties and Audit Rights**: Contract clauses covering data legality, compliance representations, and vendor cooperation during investigations. Transfers part of the risk contractually and guarantees verifiable evidence when regulators or auditors ask.
- **Clean-Room Rebuild Plan**: Maintains the technical capability and verified "clean" datasets needed to retrain a model from scratch. Makes algorithmic disgorgement (forced model deletion) survivable without permanently breaking business operations.
- **Classification of Derived Data**: Automatically propagates the source data's sensitivity label to embeddings, vector stores, logs, and model outputs. Prevents the common "it's only embeddings/math" mistake—ensuring derived artifacts keep the same access controls and legal protections as the original record.
- **Quarantine on Discovery**: Immediately isolates both the suspected dataset and any models trained on it while legal and security reviews run. Limits blast radius and spread, preventing tainted data or weights from propagating into additional fine-tunes or production deployments.

> **Exam cue 1**: Look for inferred sensitive traits (e.g., pregnancy from shopping habits) as the cue for data derivation, and unlawfully collected training data forcing deletion of the model as the cue for regulatory contamination / algorithmic disgorgement.
> **Exam cue 2**: Notice the lifecycle order—Acquire (standard) → Track (lineage) → Protect derived artifacts (classification) → Contract (warranties/audits) → Contain (quarantine) → Recover (clean-room rebuild).

#### Data retention and deletion management

- Keep only what you need, for only as long as you need it
- A **retention policy** states how long each kind of data is kept and when it is destroyed.
  - Retention policies keep data usable while needed and destroy it afterwards, laws often set minimum periods, and where no law applies the organization sets the period in policy. It makes two points that a manager should hold together.
    - **Keeping data too long creates risk**
      - An example is a manufacturer that had to restore and review thousands of backup tapes in a class action and settled for a very large sum, with analysts suggesting that the outcome might have been different if the tapes had not existed. Many firms set short retention for email and delete automatically.
    - **Never delete when litigation is reasonably expected**
      - A company that expects legal action has a duty to preserve data and to suspend automated deletion. This is often called a legal hold.

Data retention and deletion management in AI systems extends far beyond wiping a single database row. Because AI pipelines copy, transform, and compress information across multiple layers, incomplete deletion leaves regulated data alive in secondary artifacts—violating privacy laws such as GDPR's _right to erasure_.

- **Where Deletion Must Reach (Full AI Data Lifecycle)**
  - **Raw Source Data**: Primary databases, data lakes, object storage, and uploaded prompt files.
  - **Derived Datasets & Fine-Tuning Sets**: Cleaned training splits, curated JSONL files, feature stores, and cached intermediate tables.
  - **Embeddings & Vector Indexes**: Chunks and vector representations stored in RAG databases—removing the source document alone is not enough if the vector index still retrieves the person's text.
  - **Logs, Prompts, & Outputs**: Inference logs, conversation histories, evaluation traces, feedback queues, and observability platforms.
  - **Backups & Snapshots**: Archived copies and disaster-recovery snapshots (either purged on schedule or flagged with a tombstone/suppression list so deleted records are not silently restored).
  - **Model Weights (Machine Unlearning / Retraining)**: When personal or restricted data was baked into trained or fine-tuned weights, deletion may require machine unlearning, targeted weight editing, or a clean-room retrain.
- **Key Operational Practices**
  - **Prefer RAG over retraining for volatile or regulated data**: Deleting an entry from a vector index and source table is fast and verifiable; removing it from model weights is expensive and often imprecise.
  - **Set strict retention limits & Zero Data Retention (ZDR)**: Automatically expire prompt/response logs and require contractual ZDR terms so external vendors do not retain or train on submitted data.
  - **Propagate deletion via lineage**: Use provenance and lineage records to trigger cascading deletes across every downstream table, index, cache, and log tied to a user ID or document ID.
  - **Verify deletion end-to-end**: Re-query RAG indexes, caches, and logs after processing an erasure request to confirm the data is no longer retrievable.

> **Exam cue**: A classic trap is partial deletion—wiping the source database while leaving the vector embedding, inference log, or trained model weight intact. Complete deletion must span the entire lifecycle, from raw inputs to derived artifacts and unlearning/retraining where necessary.

#### Consent mechanisms for data collection and public data usage

Consent is purpose-specific, and public availability data does not equal permission to scrape or train on. Using personal data outside the exact scope it was collected for—or assuming "online" equals "permission"—is one of the fastest ways to trigger regulatory contamination across every downstream model.

Regulatory contamination occurs when training data introduces obligations the organization did not plan for. If a dataset contains personal data collected without a lawful basis, every model trained on it inherits that problem, and removing the data later may not remove its influence on the model.

- **Core Rules - Consent & Public Data Usage**
  - **_Consent Is Purpose-Specific (Purpose Limitation)_**:
    - Data collected for one stated purpose (e.g., uploading photos for account recovery or customer support) **cannot be repurposed** for AI model training without a separate, valid legal basis.
    - Valid consent (such as under GDPR) must be freely given, specific, informed, unambiguous, and explicitly name AI training at the point of collection—and users can withdraw it at any time.
  - **_Public Availability ≠ Permission to Train_**:
    - Posting information publicly online does not waive privacy rights or grant consent to scrape it for AI training.
    - Under [**EDPB Guidelines 03/2026**](https://www.edpb.europa.eu/documents/guideline/guidelines-032026-on-web-scraping-in-the-context-of-generative-ai_en) on web scraping for generative AI, consent is generally not viable at scale for scraped data; organizations relying on legitimate interest instead must pass a strict three-part test (legitimate interest, necessity, and balancing against individual rights).
    - **_Technical signals matter_**:
      - Websites using robots.txt, ai.txt, CAPTCHAs, paywalls, or login walls establish reasonable expectations against scraping and directly affect whether processing is lawful.
  - **Why This Causes Regulatory Contamination**
    - If a dataset contains personal data collected without a lawful basis, every model, fine-tune, and downstream system trained on it inherits that legal taint.
    - Because simply deleting the raw data later does not erase its influence from model weights, contamination can force costly machine unlearning, clean-room retraining, or complete model deletion (algorithmic disgorgement).
- **Key Operational Controls**
  - **_Pre-collection legal gating_**:
    - Document the exact lawful basis (consent, legitimate interest assessment, or contract) and permitted purpose before any dataset enters training.
  - **_Respect opt-out & scraping signals_**:
    - Honor robots.txt, ai.txt, terms of service, and pre-collection opt-out mechanisms.
  - **_Provenance & lineage tracking_**:
    - Link each model version to the specific datasets and consent scopes that trained it so tainted sources can be isolated or rebuilt quickly.
  - **_Minimize & filter early_**:
    - Strip personal identifiers, avoid sources likely to contain sensitive or children's data, and use synthetic data where feasible before training

> **Exam cue**: Watch for purpose creep (e.g., account-recovery photos reused to train a facial-recognition model) and the "it was public online" fallacy—both indicate a missing lawful basis and downstream regulatory contamination.

**Example:** a user consented to share photos for account recovery; that consent does not cover training a face model.

### 2.5 Managing Third-Party and AI Supply Chain Risks

- Third-party AI due diligence and provider security controls
- Procurement controls, security SLAs, and incident notification rights
- AI component dependency tracking (e.g., SBOM, AIBOM)
- Shared responsibility models
- Data center security considerations (e.g., TEEs, confidential computing)

#### Third-party AI due diligence and provider security controls

- Third-party AI due diligence evaluates whether an external model, API, or agentic platform meets your security, privacy, and governance bar before customer data or workflows are exposed to it.
- Standard cloud attestations alone are insufficient:
  - Assessors must verify both foundational infrastructure controls and AI-specific supply-chain, data-lineage, and change-management guarantees (such as those mapped in the CSA AI Controls Matrix / AI-CAIQ and OWASP LLM supply-chain guidance).
- **Decision rule (from example)**: If a provider defaults to training on customer prompts or completions, treat that as a blocking finding—require a binding contractual opt-out / zero-data-retention (ZDR) API tier, or reject the service.
- **Third-party AI due diligence domains**
  - **Provider security & assurance**
    - **_Verify_**:
      - Tenant isolation, sandboxing, KMS/BYOK encryption, RBAC/least privilege, and independent assurance (e.g., SOC 2 Type II, ISO/IEC 42001, CSA STAR for AI), including auditor accreditation.
    - **_Red flags / disqualifiers_**:
      - Unverified self-assertions, shared inference environments without strong isolation, or unvetted "AI badges."
  - **Data handling & retention**
    - **_Verify_**:
      - Training opt-out by default, prompt/completion logging, abuse-monitoring retention windows, residency/sovereignty, and deletion SLAs.
    - **_Red flags / disqualifiers_**:
      - Opt-in-only privacy toggles, ambiguous ToS/DPA terms, or human-in-the-loop review without masking.
  - **Subprocessors & AI supply chain**
    - **_Verify_**: Current subprocessor registry, change-notification SLAs, model/adapter provenance (signing, hash pinning), and plugin/extension vetting.
    - **_Red flags / disqualifiers_**: Hidden downstream model routing, unpinned/unsigned weights or adapters, or lax third-party connector permissions.
  - **Model update practices**
    - **_Verify_**:
      - Version pinning, advance deprecation notices, regression/safety eval disclosures, and rollback or shadow-testing options.
      - **_Red flags / disqualifiers_**:
        - Silent auto-upgrades to mutable aliases, breaking safety/behavior drift, or zero notice before weight/quantization swaps.
  - **Incident history**
    - **_Verify_**:
      - Prior breaches, cross-tenant leaks, prompt/context exposure, supply-chain compromises, SLA outages, and verified post-mortem remediation.
    - **_Red flags / disqualifiers_**:
      - Repeat undisclosed incidents, evasive disclosures, or missing notification timelines in the contract.
- **Practical Gatekeeping Checklist**
  - **_Contractual controls:_** Lock in DPA/BAA terms, explicit no-training clauses, breach-notification SLAs, and right-to-audit or report-access provisions.
  - **_Architectural backstops:_** Pair vendor review with egress controls, DLP/PII redaction before inference, pinned model endpoints, and continuous drift/telemetry monitoring.
  - **_Re-assessment triggers:_** Re-score the vendor on material subprocessor changes, M&A, new agentic/tool permissions, or security incidents.
- The main concerns when evaluating a third-party AI solution are:
  - Lack of transparency and explainability in the model.
  - Unacceptable ethical risk.
  - A high chance of privacy violations.
  - Vendor lock-in.
  - Immature or unproven technology where health or safety is affected.
  - No risk management framework that covers AI.
  - Inability to meet your AI security requirements.
  - No content provenance for generative AI.
  - Resistance to due diligence, audits and security assessments.

#### Procurement controls, security SLAs, and incident notification rights

Procurement controls, security SLAs, and incident notification rights translate due diligence findings into binding contractual obligations before any contract is signed or data flows to a third-party AI provider. Without explicit legal teeth—covering breach timelines, remediation windows, and exit guarantees—security teams have little leverage when a model drifts, a subprocessor leaks prompts, or an incident goes undisclosed.

> **Decision rule**: Never sign a provider's standard click-through terms for production or sensitive data. Require explicit SLA remedies, a firm incident-notification clock, and zero-training / data-deletion guarantees directly in the MSA, DPA, or security addendum.

- **Core Contractual Domains**
  - **Procurement gates & onboarding controls**
    - **_Verify_**: Mandatory security review sign-off before Purchase Order (PO) issuance, scope-limited pilots, explicit permitted-use boundaries, and documented exceptions with executive risk acceptance.
    - **_Red flags / disqualifiers_**: Shadow-IT/credit-card onboarding bypassing security review, broad click-through ToS, or indefinite waivers with no expiry date.
  - **Security SLAs & remediation timelines**
    - **_Definitions_**:
      - A service level agreement (SLA) sets the performance you expect and often attaches penalties
      - A memorandum of understanding (MOU), by contrast, records the intention to cooperate but is less formal and carries no money penalty
      - For AI suppliers the exam point is that an MOU is a weak control, and an SLA with measurable terms is a stronger one.
    - **_Verify_**:
      - Severity-tiered vulnerability patching SLAs (e.g., critical/high), uptime and availability commitments, model-safety/behavior regression thresholds, and financial or termination remedies for missed SLAs.
      - Commonly quoted periods are 30 days for critical and 90 days for high-risk issues, but these are market habits and not a rule, so treat them as examples to negotiate.
    - **_Red flags / disqualifiers_**: "Best-effort" patching language, no distinction between security incidents and standard support tickets, or SLA credits that serve as the sole remedy for chronic failures.
  - **Incident notification rights & cooperation**
    - **_Verify_**:
      - Defined notification window (e.g., within 24–72 hours of discovery, not just "confirmation"), clear definition of what constitutes a security incident (including cross-tenant prompt leaks and model-weight compromises), required details (root cause, affected data, containment), and cooperation for regulatory reporting.
      - **_Red flags / disqualifiers_**:
        - Vague "without undue delay" phrasing without a hard cap, notification triggered only after legal review completes, or gag clauses restricting your ability to notify regulators or affected customers.
  - **Audit, assurance & right to verify**
    - **_Verify_**:
      - Annual delivery of updated independent audit reports (SOC 2 Type II, ISO/IEC 42001), material change notifications, right to issue annual security questionnaires, and triggered audit rights following a breach or regulatory inquiry.
      - **_Red flags / disqualifiers_**: Refusal to share unredacted audit summaries under NDA, no obligation to report failed controls, or audit clauses capped in a way that blocks post-incident verification.
  - **Exit, data return & deletion guarantees**
    - **_Verify_**:
      - Exportable data and configuration formats, certified deletion of prompts, fine-tuned weights, embeddings, and logs within a fixed SLA (e.g., 30 days), and transition assistance upon termination.
    - **_Red flags / disqualifiers_**:
      - Retention of customer-derived model weights or fine-tunes after termination, punitive exit/egress fees, or no written attestation of permanent deletion.
- **Practical Gatekeeping Checklist**
  - **_Pre-signature alignment_**:
    - Tie procurement approval directly to closure of blocking security findings—no PO until the DPA, no-training addendum, and SLA schedule are executed.
  - **_Incident playbook mapping_**:
    - Ensure the contract's notification contacts and escalation paths plug directly into your internal incident response runbook.

- **Exam Alert - AI procurement and contracts**
  - A contract silent on AI risk is weak governance. Add data use, provenance, change notice, incident notification, audit rights and IP terms.
  - An SLA has measurable terms and penalties. An MOU does not. Choose the SLA for a control.
  - Assessments show a point in time. The agreement keeps the supplier accountable afterwards.
  - Plan for termination: continued support, data return and escrow.
  - The supplier's notice window must fit inside your own legal reporting clock (for example 72 hours under the GDPR). A 30-day promise does not.
  - Certification is not assurance. A supplier's certificate covers its own management system on the date it was audited. It does not show that your use of the service is safe, so you still need your own testing, contract terms and monitoring.

> **Decision point**: when a supplier refuses a clause on notification, audit or data use, do not sign and hope. Record the gap as a risk, decide with the risk owner whether to mitigate it with other controls, accept it formally or choose another supplier.

#### AI component dependency tracking (SBOM, AIBOM)

AI component dependency tracking builds a verifiable inventory of everything inside an AI system so teams can trace blast radius, licensing, and integrity issues across both classical code and machine-learning artifacts. A product is built from components, and many components are built from smaller ones.

- **Direct dependency**
  - A component placed straight into your product
- **Transitive dependency**
  - A dependency of a dependency: a library that one of your libraries uses.
  - Transitive dependencies are where surprises hide, because nobody in your team chose them.

- **Software Bill of Materials (SBOM)**
  - Catalogs traditional packages, containers, and libraries
  - The US minimum elements for an SBOM ask that every top-level dependency carries enough detail for its own dependencies to be found.
  - A simple SBOM may show a handful of components, while a real product can list a thousand or more once subcomponents are counted. Some SBOM formats also record derivation, which means a component was modified from its original version, and dynamic dependencies such as third-party services that the application calls while it runs.
- **AI Bill of Materials (AIBOM)**
  - Extends that lineage to foundation/fine-tuned models, adapters, datasets, prompts/evals, and training/inference runtimes.

> **Decision rule**: Treat SBOMs and AIBOMs as linked graphs, not silos. When a critical serialization or runtime vulnerability drops (such as unsafe pickle/deserialization paths), an AIBOM lets you immediately query which weights, adapters, and serving endpoints loaded through the affected path—enabling targeted quarantine rather than blind rollbacks.

- **Core Dependency Domains**
  - **Traditional software & runtime (SBOM)**
    - **_Verify:_**
      - OS packages, base container images, Python/Node dependencies, compilers, inference servers, and transitive lockfiles mapped to CycloneDX/SPDX formats.
    - **_Red flags / disqualifiers:_**
      - Unpinned transitive packages, floating latest container tags, or missing build-time vs. runtime separation.
  - **Models, weights & adapters (AIBOM)**
    - **_Verify:_**
      - Base model IDs, fine-tunes, LoRA/QLoRA adapters, quantization formats, cryptographic digests/hashes, and signing/attestation provenance.
    - **_Red flags / disqualifiers:_**
      - Mutable model aliases without digest pinning, unsigned weight downloads, or unverified third-party checkpoints.
  - **Datasets & lineage**
    - **_Verify:_**
      - Training, RAG/vector, and evaluation dataset versions, source/license terms, PII/red-teaming checks, and snapshot hashes.
    - **_Red flags / disqualifiers:_**
      - Untracked scraped corpora, conflicting redistribution licenses, or no link between a deployed model and its training cut.
  - **Training & serving pipelines**
    - **_Verify:_**
      - CI/CD runners, distributed training frameworks, data loaders, serialization/deserialization libraries, and agentic tool/MCP connectors.
      - **_Red flags / disqualifiers:_**
        - Ungated deserializers on untrusted artifacts, opaque third-party plugins, or lack of SLSA-style build provenance.
  - **Blast-radius & lifecycle operations**
    - **_Verify:_**
      - Automated CVE/advisory correlation across both SBOM and AIBOM edges, SBOM/AIBOM freshness on every release, and signed retention for audits.
    - **_Red flags / disqualifiers:_**
      - Point-in-time spreadsheets created only for compliance audits, or inability to answer "which endpoints use X?" within minutes.
- **Practical Gatekeeping Checklist**
  - **Build-time generation**: Emit SBOMs and AIBOMs automatically during CI/CD and model-registry promotion—attach digests and signatures to release manifests.
  - **Admission & runtime gates**: Block deployment if an artifact lacks provenance metadata, carries an unwaived critical advisory, or uses an unapproved loader.
  - **Change-driven regeneration**: Regenerate and re-index AIBOMs on weight updates, quantization changes, dataset refreshes, or subprocessor/connector swaps.
- **Vulnerability Exploitability eXchange (VEX)**
  - A machine-readable security document that tells you whether a known vulnerability (like a CVE) inside a product or component is actually exploitable in that specific deployment—not just whether it happens to be present.
  - Think of it as the practical filter that sits next to an SBOM or AIBOM:
    - **SBOM / AIBOM answers**: "Is this vulnerable component in my stack?"
    - **VEX answers**: "Can an attacker actually reach and exploit it here?"
  - **Why it matters**
    - Modern software and AI stacks trigger hundreds of CVE alerts from transitive libraries that are never loaded, configured, or exposed at runtime.
    - Without VEX, security teams waste time chasing false-positive noise instead of fixing real risk.
  - **Four Standard VEX Status**
    Standard formats (such as OpenVEX, CSAF, and CycloneDX VEX) classify each vulnerability into one of four states:
    - `not_affected` — The vulnerability is present, but not exploitable (e.g., the vulnerable code path isn't compiled in, isn't reachable, or is blocked by a control). Requires a brief justification.
    - `affected` — The product is vulnerable and exploitable; action or remediation is required.
    - `fixed` — The vulnerability has been patched or mitigated in this version.
    - `under_investigation` — Analysis is still underway; treat as unconfirmed until updated.
  - **Quick example**
    - Using the serialization library scenario from your AIBOM section:
      - Your **SBOM/AIBOM** shows that Service A and Service B both include a library with a critical deserialization CVE.
      - A **VEX statement** from your team or vendor marks `Service A` as `affected` (it deserializes untrusted user-uploaded weights) and `Service B` as `not_affected` (it only uses safetensors and never invokes the vulnerable loader).
      - Your team immediately prioritizes patching `Service A` without halting `Service B` unnecessarily.
- **OWASP Controls**
  - OWASP addresses supply chain risk across three complementary layers:
    - AI/LLM-specific (`LLM04:2026 Supply Chain`), component & build verification (`SCVS` and `CycloneDX`), and application/platform baselines (`Top 10:2025 A03: Software Supply Chain Failures`, replacing older vulnerable-component framing).
  - **AI & LLM Supply Chain Controls (OWASP LLM04:2026)**:
    - **Provenance, signing & hash pinning:**
      - Pull models, weights, LoRA/QLoRA adapters, connectors, and code only from verified publishers; enforce digital signatures, cryptographic digests/hashes (not floating aliases), and verification checks at every automated promotion boundary rather than relying on model cards or repository reputation.
    - **Dependency & slopsquatting protection:**
      - Validate all AI-suggested and transitive package names against internal allowlists and verified registries to prevent *slopsquatting* (malicious pre-registration of hallucinated packages), and track AI/ML framework CVEs alongside standard application dependencies.
    - **Staging, private registries & build-pipeline integrity:**
      - Ingest external weights in isolated environments with no production credentials or egress, pair safe loaders/format scanners as layered defenses (not guarantees), and promote approved artifacts into an internal registry. Harden internal CI/CD and artifact build pipelines so compromised runners cannot sign backdoored artifacts with trusted keys.
    - **BOM & license governance:**
      - Maintain signed SBOM/AIBOM/ML-BOM inventories (e.g., CycloneDX) tracking base models, adapters, datasets, frameworks, serving runtimes, connectors, and commercial/redistribution licenses.
    - **Collaborative pipeline, merge & conversion controls:**
      - Audit and restrict model-merge, format-conversion (e.g., Safetensors conversion bots), and fine-tuning workflows; run automated scanners and monitor shared build environments.
    - **Post-quantization & pre-adoption evaluations:**
      - Run use-case-specific red teaming and behavioral/safety evaluations (not benchmark scores alone) before onboarding, after updates, and on the _final deployed_ quantized or merged artifact—do not assume full-precision evals transfer. Pin supported API/model versions.
    - **Supplier & T&C vetting:**
      - Review vendor security posture, data-use/training clauses, and privacy-policy changes regularly.
    - **Edge, serving-stack & runtime hardening:**
      - Patch and restrict inference/orchestration runtimes (e.g., Ray, Ollama) and shared containers to prevent RCE and container escapes. Encrypt models at rest on edge/on-device targets, apply hardware/vendor attestation APIs to detect tampered apps or weights, reject untrusted device states, isolate inference IAM/network access, and keep secrets out of artifact loaders.
  - **Software Component & Build Verification (OWASP SCVS)**
    - The Software Component Verification Standard organizes controls into six families (across Levels 1–3) that map cleanly to CI/CD and vendor evidence:
      - **_V1 — Inventory:_**
        - Complete, accurate tracking of components and units of analysis.
      - **_V2 — SBOM:_**
        - Machine-readable, release-linked component bills of materials.
      - **_V3 — Build Environment:_**
        - Hardened CI/CD runners, permissions, configuration controls, and checksum checks.
      - **_V4 — Package Management:_**
        - Repository trust, publication controls, retrieval policies, and integrity verification.
      - **_V5 — Component Analysis:_**
        - Vulnerability, currency, maintenance, and license analysis across dependencies.
      - **_V6 — Pedigree and Provenance:_**
        - Verifiable origin, modification history, and chain of custody.
  - **Adjacent OWASP Standards & Practices**
    - **_OWASP Top 10:2025 (A03: Software Supply Chain Failures):_**
      - Baseline app/platform risk coverage for upstream packages, build/distribution paths, and third-party dependencies.
    - **_OWASP CycloneDX:_**
      - Standard BOM format used to exchange SBOM, AIBOM/ML-BOM, and VEX attestations in automated pipelines.
    - **_Controls to treat as insufficient on their own:_**
      - Model cards, public leaderboard/benchmark scores, and static file checks alone do not prove origin or absence of backdoors/poisoning.

> Decision point: before an external model or dataset goes into a project, record it in the signed inventory with its source, version and license, verify its integrity, and test it for the intended use. Refuse components whose origin you cannot verify.

#### Shared responsibility models

In a Shared Responsibility Model, security is divided between the Cloud or AI provider (who secures the underlying platform and serving infrastructure) and the customer (who secures how the model is used—specifically prompts, retrieval permissions, and output handling). Misunderstanding where one party's duty ends and the other's begins is a frequent root cause of security incidents.

- **Cloud vs. AI: How the Split Maps**
  - **Provider Owns**
    - **_Cloud (IaaS / PaaS / SaaS):_** Physical datacenters, hardware, hypervisor, host OS, and core network fabric (with more managed layers in PaaS/SaaS).
    - **_AI:_** Serving infrastructure, model hosting, tenant isolation, base platform patching, and provider-level retention/encryption controls.
  - **Customer Owns**
    - **_Cloud (IaaS / PaaS / SaaS):_** IAM policies, VPC/security groups, guest OS/app configs (in IaaS), data classification, and encryption keys.
    - **_AI:_** Prompt design and input validation, retrieval/RAG access permissions, tool/agent scopes, output handling, and evaluation/monitoring.
- **Classic Failure Mode**
  - **_Cloud (IaaS / PaaS / SaaS):_** Public S3 buckets, overly permissive IAM roles, and unpatched app code.
  - **_AI:_** Prompt injection, RAG leaking unauthorized documents, and unchecked outputs triggering XSS or rogue tool actions.

- **Tying Both Back to AI Security and Governance**
  - **_Governance & Accountability:_**
    - In both cloud and AI, you can outsource operations, not accountability.
    - Governance matrices (such as RACI/control mappings) must explicitly assign compliance, audit logging, and incident response across the cloud provider, AI provider, and internal teams.
  - **_Compound Blast Radius:_**
    - AI systems inherit cloud misconfigurations and add application-layer risks.
    - Even if the cloud provider secures the compute nodes and the AI provider hardens the inference endpoint, weak IAM on a vector store or missing output sanitization turns a minor boundary gap into a breach.
  - **_Vendor Risk & Assurance:_**
    - Effective governance requires validating contracts and attestations at both layers—confirming data residency, logging, and isolation in the cloud while documenting compensating controls (guardrails, least-privilege retrieval, human-in-the-loop gates) above the line.

#### Data center security considerations (TEEs, confidential computing)

Data center security considerations for protecting workloads from the infrastructure operator center on two related approaches:

- **Trusted Execution Environments (TEEs)**:
  - Hardware-protected enclaves that isolate code and data from the rest of the system.
- **Confidential computing**:
  - Extends the TEE hardware isolation to data in use, protecting active workloads in memory rather than just data at rest or in transit.

Together, these matter whenever model weights or sensitive inputs must stay hidden from the cloud or infrastructure provider. For example, a customer running AI inference inside a TEE prevents the cloud operator from reading either the model weights or the user prompts during execution. Because hardware features, GPU support, and regional availability continue to evolve, verify current vendor support before committing to a deployment.

- **Core Mechanics & Trade-offs**
  - **_Memory encryption & isolation:_**
    - CPUs (and supporting GPUs) encrypt protected memory with hardware-bound keys and block host tampering, replay, or register inspection.
  - **_Attestation & key release:_**
    - Measured boot and signed remote attestation verify the hardware and software stack before releasing decryption keys or weights—without attestation, isolation is mostly policy.
    - **Common Vocabulary from Internet Engineering Task Force's Remote ATtestation procedureS (RATS) architecture, RFC 9334**
      - **_Attester_**:
        - The environment being checked
      - **_Verifier_**:
        - Principal (person or organization) which examines the evidence the attester produces and issues a result.
      - **_Relying Party_**
        - The data owner or a key service which decides whether to trust the environment
        - Uses rules it sets in advance.
  - **_Trust boundary trade-offs:_**
    - Process/app enclaves (e.g., SGX-style models) shrink the trusted base at the cost of code changes; confidential VMs (e.g., SEV-SNP, TDX) lift-and-shift existing stacks while pulling the guest OS into your trusted computing base.
  - **_Remaining gaps:_**
    - TEEs do not automatically stop denial-of-service, side-channel leaks, or supply-chain/key-management trust assumptions.

##### What a trusted execution environment promises

- **Definition (CCC):**
  - The Confidential Computing Consortium (Linux Foundation) defines confidential computing as protecting data in use by running computations inside a hardware-based, attested Trusted Execution Environment (TEE).
- **Hardware root of trust:**
  - Protection must start in the processor itself—purely software-based roots of trust are excluded—removing the need to trust the OS, drivers, platform, or provider administrators.
- **Scope:**
  - Covers cloud services, on-premises servers, edge devices, smartphones, and non-CPU processors such as GPUs.
- **Threat model:**
  - Protects against unauthorized parties including co-located applications, the host OS and hypervisor, administrators, service providers, infrastructure owners, and anyone with physical access.
  - **In Scope**
    - **_Software attacks:_**
      - Compromise of host software and firmware—including the OS, hypervisor, BIOS, software stacks, and co-located workloads.
      - **_Protocol attacks:_**
        - Flaws in attestation, workload/data transport, or provisioning and placement protocols.
      - **_Cryptographic attacks:_**
        - Vulnerabilities in ciphers or algorithms (with the caveat that updating hardware-embedded cryptography is difficult, requiring defense-in-depth and regular firmware updates).
      - **_Basic physical attacks:_**
        - Cold boot attacks, bus/cache snooping, and plugging malicious devices into existing ports (e.g., PCIe or USB).
      - **_Basic upstream supply-chain attacks:_**
        - Obvious or "gross" physical tampering with TEE components, such as adding unauthorized debugging ports.
  - **Out of Scope**
    - **_Sophisticated physical attacks:_**
      - Invasive, long-term hardware access such as chip scraping (de-capping) or electron microscope probing.
    - **_Upstream hardware supply-chain attacks:_**
      - Compromises introduced into TEE-providing silicon (such as the CPU) during chip manufacturing or key generation/injection. (Attacks on non-TEE host components are separate from this exclusion.)
    - **_Availability attacks:_**
      - Denial-of-Service (DoS) or Distributed Denial-of-Service (DDoS) attacks. Because the host controls hardware scheduling and power, current hardware TEEs do not guarantee uptime.
- **Three core guarantees:**
  - **_Data confidentiality:_**
    - Unauthorized parties cannot read data while in use.
  - **_Data integrity:_**
    - Unauthorized parties cannot add, remove, or alter data.
  - **_Code integrity:_**
    - Unauthorized parties cannot add, remove, or modify executing code.
- **Combined outcome:**
  - Lets the data owner verify that results were computed accurately, not just kept private.
- **Additional TEE capabilities:**
  - Code confidentiality (hiding sensitive algorithms from view)
  - Pre-launch authorization checks
  - Programmability (supporting arbitrary programs rather than fixed operations)
  - Attestability (producing third-party verifiable proof of system state)
  - Recoverability (returning to a safe state after flaws are patched)

##### TEE Attestation Flow

In a TEE / Confidential Computing architecture, remote attestation is the cryptographic proof that a workload is actually running inside an authorized, untampered hardware enclave, and key release (often called Attestation-Gated Key Release or Secure Key Release) is the policy gate that hands decryption keys or secrets only to verified environments. Memory isolation alone does not prove to a data owner who or what holds a secret—attestation gates that trust.

- **End-to-End Flow**
  - **_Launch & Measurement:_**
    - The workload initializes inside a TEE (enclave, confidential VM, or confidential container/GPU stack). Hardware and platform layers record measurements of the silicon profile, firmware/BIOS, boot chain, and—where applicable—workload digests or launch state.
  - **_Evidence Generation:_**
    - The TEE packages those measurements (typically with a freshness nonce or ephemeral session key binding) into an attestation report/quote signed by a hardware-protected root-of-trust key that cannot be extracted by the host OS or hypervisor.
  - **_Signature & Policy Verification:_**
    - A Verifier (attestation service) validates the hardware signature chain against manufacturer certificates and evaluates the claims against expected allowlists/policies (approved TCB/firmware versions, image digests, security flags).
  - **_Policy-Gated Key Release:_**
    - A Key Management Service (KMS) or secret broker checks the verification result (or signed attestation token) against the key's release policy. If—and only if—the policy passes, it wraps/releases the decryption key (or model weights/secrets) directly into the attested TEE.
  - **_In-Memory Decryption & Execution:_**
    - The workload decrypts data or weights inside the protected boundary and runs; if attestation fails or a post-boot state changes, keys are withheld or revoked.
- **Key Roles & Security Boundaries**
  - **Attester (TEE):**
    - Generates signed evidence; must not be trusted on its own without cryptographic proof.
  - **Verifier:**
    - Evaluates evidence against policy; may be operated by the cloud provider, a third party, or the data owner—so its authenticity and integrity must also be verifiable.
  - **Key Release Authority (KMS / Secret Broker):**
    - Enforces binding (e.g., tying the released key to the attested workload's ephemeral public key so a replay or MITM cannot redirect secrets) and logs release decisions for audit.
  - **Multi-device / AI nuance:**
    - With confidential GPUs, CPU-to-GPU mutual attestation and coordinated key exchange are required before sensitive tensors or weights move across the boundary.

> **Decision point:** for sensitive training or inference on third-party infrastructure, require the strongest isolation your data class justifies, ask for attestation evidence and key control terms in the contract, and accept the cost only where regulatory or contract terms demand it.

### 2.6 Enforcing Accountability, Human Oversight, and Auditing

- Human-in-the-Loop (HITL) and Human-on-the-Loop (HOTL) oversight
- Intervention, override, and sign-off authorities
- Shadow AI detection and management
- Governance artifacts (e.g., model documentation, decision logs, exception records)
- AI interaction labeling (e.g., synthetic content, deepfake disclosure)
- Internal and external audits for compliance, bias, drift, and business outcomes

#### Human-in-the-Loop (HITL) and Human-on-the-Loop (HOTL) oversight

Human-in-the-Loop (HITL) and Human-on-the-Loop (HOTL) are two core governance patterns for keeping humans accountable over automated and AI systems. The distinction comes down to when a human intervenes:

- **HITL** requires approval before action
- **HOTL** allows action with monitoring and override.

**Key Implementation Considerations**:

- **Risk-tiered blending:** Most production deployments combine both—using HOTL for routine, low-risk decisions (e.g., confidence score >95%) and escalating edge cases or high-impact actions to HITL.
- **Automation bias:** Both models fail if operators "rubber-stamp" recommendations without critical review. Effective oversight requires giving humans enough context (reasoning, confidence, evidence) and explicit authority to override the system.
- **Clear stop/override mechanisms:** Especially in HOTL, operators need reliable alerting, kill switches, and rollback paths so they can intervene quickly when drift or anomalies occur.

**Example:** a drug-dosing recommendation requires HITL approval; a spam filter that moves messages to quarantine with a daily review is HOTL.

Choosing between Human-in-the-Loop (HITL), Human-on-the-Loop (HOTL), or full automation depends on the blast radius of a mistake, how easily an action can be undone, and how fast the system needs to act.

- **Low Risk (Full Auto / Light HOTL)**
  - **_Impact of Error:_**Minor inconvenience; negligible financial, legal, or safety impact.
  - **_Reversibility:_** Instantly and completely reversible.
  - **_Model Confidence:_** High, stable, and well-validated on similar inputs.
  - **_Speed Requirement:_** Milliseconds to seconds at high volume.
  - **_Typical Examples:_** Spam filtering, internal tagging, recommendation sorting.
- **Medium Risk (HOTL)**
  - **_Impact of Error:_** Noticeable disruption, reputational hit, or contained cost.
  - **_Reversibility:_** Reversible with effort or post-hoc correction.
  - **_Model Confidence:_** Moderate, or operating in a changing environment (drift risk).
  - **_Speed Requirement:_** Near-real-time with room for rapid intervention.
  - **_Typical Examples:_** Automated fraud alerts, content moderation flags, SOC tier-1 triage.
- **High Risk (HITL)**
  - **_Impact of Error:_** Severe safety, legal, regulatory, financial, or rights impact.
  - **_Reversibility:_** Irreversible or very costly to unwind.
  - **_Model Confidence:_** Low, ambiguous, or novel edge cases.
  - **_Speed Requirement:_** Minutes to days; accuracy outweighs latency.
  - **_Typical Examples:_** Wire transfers, medical treatment changes, hiring/credit denials, production firewall/infra changes.

**Practical Ways to Apply This**:

- **Map by action, not by system:** A single AI agent can use HOTL to draft a summary or query logs, auto-execute low-risk read-only steps, and switch to HITL before sending an external email, modifying permissions, or issuing a refund.
- **Use confidence thresholds as tripwires:** Route high-confidence, routine outputs through HOTL while forcing low-confidence or out-of-distribution inputs to HITL.
- **Treat novelty as higher risk:** New models, newly onboarded domains, or high-value customers should start in HITL until error rates and calibration are proven, then gradually relax to HOTL.
- **Factor in oversight fatigue:** Overusing HITL for low-risk steps trains reviewers to rubber-stamp approvals—leaving high-risk steps less protected than intended. Reserve synchronous blocking gates for decisions where human judgment genuinely changes the outcome.

**Standard three-tier autonomy spectrum**:

- **Human-in-the-Loop (HITL) — Human decides**
  - **_Control:_**
    - Active, synchronous gatekeeper. The system pauses and cannot act without explicit human approval.
  - **_Best for:_**
    - High-risk, irreversible, or regulated decisions (e.g., wire transfers, medical interventions, production infrastructure changes).
  - **_Trade-off:_**
    - Strongest oversight, lowest speed and scalability.
- **Human-on-the-Loop (HOTL) — Human supervises**
  - **_Control:_**
    - Passive, asynchronous monitor. The system executes autonomously while a human watches alerts, audits samples, and can intervene or halt execution if needed.
  - **_Best for:_**
    - Medium-risk, time-sensitive, or high-volume tasks where errors can be caught and corrected (e.g., fraud alerts, automated SOC triage, content moderation flags).
  - **_Trade-off:_**
    - Good balance of speed and safety, but relies on effective alerting and override controls.
- **Human-out-the-Loop (HOOTL) — System decides**
  - **_Control:_**
    - Full autonomy. The system runs end-to-end with no human involvement in individual decisions or real-time monitoring (humans only set initial rules/models and review aggregate metrics later).
  - **_Best for:_**
    - Low-risk, high-volume, instantly reversible tasks where latency matters and mistakes are harmless (e.g., spam filtering, auto-tagging, recommendation sorting, routine telemetry routing).
  - **_Trade-off:_**
    - Maximum speed and scale, but zero real-time human catch if the system drifts or behaves unexpectedly.

#### Intervention, override, and sign-off authorities

Intervention, override, and sign-off authorities turn oversight policies from theory into action by assigning explicit, named roles—not vague committees—the documented right to halt, alter, or approve an AI system.

**Core Requirements**:

- **_Named accountability:_**
  - Tie authority to specific roles (e.g., on-call security lead, incident commander, system owner) with clear backups for 24/7 coverage.
- **_Documented mandate:_**
  - Write down the exact actions each role can take—suspending an endpoint, rolling back a model version, overriding a decision, or approving a release—so responders don't hesitate during an incident.
- **_Pre-authorized speed:_**
  - Empower designated roles to act immediately when thresholds are breached without waiting for committee sign-off or management escalation.
  - **_Example:_**
    - The on-call security lead holds written authority to suspend a compromised or misbehaving model endpoint immediately, then brief leadership afterward.
- **_Audit & review trail:_**
  - Log every intervention, override, and sign-off (who acted, when, why, and what changed) to satisfy post-incident reviews and compliance requirements.
- **_Separation of duties (SoD)_**
  - In terms of risk acceptance this ensures that the person who builds, owns, or deploys an AI system—and is incentivized to ship it—cannot also be the sole authority who approves its residual risk or signs off on known vulnerabilities.
  - Without SoD, delivery pressure creates a conflict of interest:
    - teams facing deadlines may downplay model bias, hallucination rates, or security gaps just to get a release out the door.
  - Separating building from accepting risk keeps accountability independent.

**Typical Role Split**:

- **_Proposer / System Owner (Requests acceptance):_**
  - Documents the risk, its potential impact, compensating controls (e.g., HITL review, rate limits), and why shipping with the risk is justified. Cannot approve their own request.
- **_Assessor / Risk & Security Team (Evaluates):_**
  - Validates the severity, checks whether the proposed compensating controls actually work, and recommends approval, remediation, or rejection.
- **_Approver / Accountable Executive (Accepts):_**
  - A named role outside the direct delivery chain (e.g., CISO, VP of Risk, Business Unit Head) with formal authority and budget ownership to accept residual risk on behalf of the organization.

**Typical Authority Breakdown**:

- **_Intervention (Stop/Contain):_**
  - Authority to pause, throttle, isolate, or kill-switch a running system or endpoint.
- **_Override (Change/Bypass):_**
  - Authority to manually alter an automated decision or route around a model output.
- **_Sign-off (Approve/Resume):_**
  - Authority to approve initial deployment, accept residual risk, or authorize restarting a system after an intervention.

**Core Guardrails**:

- **_No self-approval:_**
  - Technical enforcement (in ticketing, GRC, or CI/CD pipelines) blocks the requester from clicking approve.
- **_Tiered thresholds:_**
  - Low risks can be accepted by a director-level risk owner; high or regulatory risks escalate to executive leadership or a risk committee.
- **_Time-bound exceptions:_**
  - Accepted risks should have an expiration date (e.g., 30–90 days) requiring re-review or remediation—never permanent sign-offs.
- **_Emergency bypass with retro-review:_**
  - If an on-call lead has to push an urgent fix or override outside normal SoD, the action is logged and reviewed afterward by an independent approver.

#### Shadow AI detection and management

**Definition**:

- **_Shadow AI detection and management:_**
  - Finding unsanctioned AI tools, extensions, APIs, and local models—then moving usage into approved, governed channels.
- **_Key difference from shadow IT:_**
  - Shadow AI ingests and may retain sensitive data, making leaks hard to trace or undo.

**Detection Layers**:

- **_Network telemetry:_** DNS logs, CASB/SSE, and API metadata catch unapproved AI domains and endpoints.
- **_Browser & endpoint inventories:_** Surfaces extensions, desktop apps, local LLMs, and embedded AI inside approved SaaS.
- **_Identity & access logs:_** Flags SSO bypasses, personal logins, and risky OAuth grants.
- **_Expense reviews:_** Spots unvetted SaaS subscriptions and token spend on corporate cards.
- **_Interviews & Surveys:_**
  - Surveys
    - can be efficient
    - Some anonymity helps people answer truthfully, especially if they know they will not be disciplined for honesty, but fully anonymous surveys reduce accountability, since people have less reason to complete them. Structured questions produce better data.
  - Interviews
    - need standard questions with predetermined response options so the answers can be aggregated, and follow-up questions so that, for example, different products that people loosely call "ChatGPT" are told apart.

**Why "Ban Only" Fails**:

- Blanket bans push usage onto personal devices and unmanaged accounts, reducing visibility.
- Shadow AI usually signals a productivity gap or slow procurement, not malicious intent.

**Governance Loop (e.g., unvetted contract summarization extension)**:

- **_Risk-score:_** Check data training terms, retention policies, compliance (SOC 2/ISO 27001), SSO, and permissions.
- **_Tier & enforce:_** Label approved, restricted, or prohibited; revoke excessive OAuth access and block high-risk tools.
- **_Offer an alternative:_** Provide a sanctioned enterprise tool with zero-data-retention terms and SSO.
- **_Update policy & coach:_** Clarify acceptable data tiers and use inline browser nudges instead of silent blocks.
- **_Fast-track intake:_** Review new AI requests in days and track sanctioned vs. shadow usage.

#### Governance artifacts (model documentation, decision logs, exception records)

**Definition**:

- **_Governance artifacts:_**
  - Structured, auditable records that document what an AI system is, how it behaves in production, and any approved deviations from policy.
- **_Core purpose:_**
  - Turns verbal agreements and ad-hoc decisions into traceable accountability for audits, incident investigations, and regulatory reviews.

**Core Artifacts**:

- **_Model documentation (Model Cards):_**
  - Standardized summaries covering a model’s purpose, architecture, training data, evaluation metrics, known limitations, and intended/out-of-scope uses.
- **_Impact and risk assessments:_**
  - Was the risk examined before launch?
  - Assessments PIA, EIA, etc
- **_Model registry:_**
  - Versions, metrics, training data sources, approvals
- **_Decision logs:_**
  - Chronological records of system outputs, inputs or context, confidence scores, reasons/rationale, and any human overrides or approvals.
- **_Exception records:_**
  - Formal documentation of approved policy deviations—capturing what rule is bypassed, why, the named owner, compensating controls, and an expiration date.

**Why They Matter Together**:

- **_Without model cards:_**
  - Teams lose track of what a model was built for and where it fails—fueling misuse and drift.
- **_Without decision logs:_**
  - You cannot explain a disputed outcome, debug anomalies, or prove oversight worked after an incident.
  - **_Without exception records:_**
    - Temporary shortcuts quietly become permanent, undocumented technical debt and unaccepted risk.

**Operational Loop (e.g., legacy model lacking subgroup testing)**:

- **_Document the baseline:_**
  - Maintain a current model card flagging the missing subgroup test as a known limitation.
- **_Log the deviation:_**
  - Open an exception record naming the risk owner, justifying why the legacy model must remain live, and citing the independent approver.
- **_Apply compensating controls:_**
  - Pair the exception with stricter monitoring (e.g., periodic output audits, bias drift alerts, or HITL spot checks) and capture results in decision logs.
- **_Enforce expiry:_**
  - Set a hard expiration date (e.g., 90 days) requiring either completed subgroup testing, retirement, or formal re-approval—never open-ended waivers.

#### AI interaction labeling (synthetic content, deepfake disclosure)

**Definition**:

- **_AI interaction labeling:_**
  - Informing users transparently when they are interacting with an AI system, consuming AI-generated text/audio/images/video (synthetic content), or viewing altered/deepfake media.
- **_Core purpose:_**
  - Preserves user trust, prevents deception and impersonation, and supports compliance with transparency mandates (such as the EU AI Act and platform disclosure policies).

**Core Disclosure Layers**:

- **_Interaction disclosure:_**
  - Upfront, unambiguous notice before or at the start of a chat, voice call, or avatar session stating the counterpart is an AI, not a human.
- **_Visible content labels:_**
  - Clear badges, watermarks, captions, or overlays on synthetic images, videos, audio, and generated text so humans can recognize AI origin at a glance.
- **_Machine-readable provenance:_**
  - Embedded metadata and cryptographic standards (e.g., C2PA Content Credentials, invisible watermarks) that let platforms, browsers, and downstream tools verify origin automatically.

**Why Multiple Layers Matter**:

- Interaction notices alone don't travel with exported content—once a user downloads an image or shares a clip, context is lost.
- Visible labels alone can be cropped out, obscured, or spoofed.
- Machine-readable metadata alone isn't visible to everyday users unless their viewer surfaces it, and some platforms strip metadata on upload.

**Operational Loop (e.g., AI customer service avatar & generated product images)**:

- **_Label at entry:_**
  - Display a persistent badge or greeting from the customer service avatar disclosing it is an AI (plus how to reach a human).
- **_Embed provenance at generation:_**
  - Tag generated product images with machine-readable metadata (e.g., C2PA) at creation time before publishing.
- **_Apply visible disclosure where risk warrants:_**
  - Add a clear label or caption on realistic synthetic media, deepfakes, or promotional visuals where users might reasonably assume it's a real photograph.
- **_Test & audit durability:_**
  - Periodically check that disclosures render cleanly across mobile/web UIs and survive resizing, compression, or third-party distribution.

**Core Regulations Requiring AI Transparency**:

- **EU AI Act (Article 50 — Effective August 2, 2026)**
  - **_AI interactions (Art. 50(1)):_**
    - Providers of chatbots, voice assistants, and AI agents must inform users upfront that they are interacting with an AI (unless obvious).
  - **_Machine-readable marking (Art. 50(2)):_**
    - Providers of generative AI systems must mark synthetic audio, image, video, and text in a detectable, machine-readable format (deadline extended to December 2, 2026 for legacy systems placed on the market before August 2026).
  - **_Deepfakes & public-interest text (Art. 50(4)):_**
    - Deployers must visibly disclose AI-generated/manipulated deepfakes (audio, image, video) and AI-generated text on matters of public interest (unless human-reviewed with editorial responsibility).
  - **_Timing & Penalties:_**
    - Disclosures must be clear, accessible, and shown at or before the first interaction/exposure. Violations carry fines up to €15 million or 3% of global annual turnover.
  - **_Voluntary Compliance Tool:_**
    - The European Commission's Code of Practice on Transparency of AI-generated Content (finalized June 2026) provides an industry framework to demonstrate compliance.
- **Companion EU Frameworks (Article 50(6) overlap)**
  - **_Digital Services Act (DSA):_**
    - Requires large online platforms to mitigate systemic risks from deceptive/synthetic media and maintain transparency around automated moderation and ads.
  - **_Consumer Protection & Data Protection Law (GDPR):_**
    - Prohibits misleading commercial practices (e.g., realistic AI-altered product images that misrepresent actual goods) and requires transparency when AI processes personal data.
- **Technical Standards (Supporting Compliance)**
  - **_C2PA (Content Credentials):_**
    - Not a law itself, but the leading open technical standard for embedding cryptographically signed, machine-readable provenance metadata ("digital nutrition labels") to help meet watermarking and labeling obligations.
- **Notable Regional & State Laws (Verify Current Status)**
  - **_US State Laws:_**
    - Several states require disclosure of automated bots and political/commercial deepfakes (bot/AI disclosure laws and deepfake election laws), while generative AI transparency acts such as California's AI Transparency Act (SB 942, as amended by AB 853 and SB 1000) require provenance labeling for AI-generated media.
  - **_China (CAC Regulations):_**
    - Provisions on Deep Synthesis require both visible and implicit/metadata labeling on AI-generated media.
  - **_National Criminal Statutes:_**
    - Separate penalties apply to non-consensual or harmful deepfakes (for example, Italy's criminal statute for harmful non-consensual deepfakes).

#### Internal and external audits (compliance, bias, drift, business outcomes)

An **audit** is an evaluation done to demonstrate to a third party that controls work. The people who design, run and monitor controls have an inherent conflict of interest when judging them, and auditors provide an impartial view, with reports for audiences such as the board of directors, regulators and other third parties. Three types exist.

- **Internal audits** are done by the organization's own audit staff. In many organizations the chief audit executive reports directly to the chief executive or the governing board, which protects independence.
- **External audits** are done by an outside firm with no conflict of interest and carry high external credibility.
- **Third-party audits** are conducted by or for another organization, such as a regulator, which usually chooses the auditors and sets the scope.

> **General security concept, restated here for AI:** the team that builds or runs an AI system should not be the only one that judges whether it is fair, safe or compliant.

**Why Both Internal & External Matter**:

- Internal alone risks blind spots, organizational bias, or pressure to rubber-stamp flagship initiatives.
- External alone is typically periodic (e.g., annual snapshots)—missing rapid drift, model updates, or shadow changes between audit cycles.
- **_Combined:_**
  - Internal audits drive continuous readiness and fast remediation; external audits validate objectivity and build external trust.

**Core Audit Dimensions**:

- **Compliance:**
  - Verifies alignment with applicable laws, contracts, and standards (e.g., EU AI Act, GDPR, NIST AI RMF, ISO/IEC 42001), including documentation, transparency notices, and data governance.
- **Bias & fairness:**
  - Tests outputs across protected and relevant subgroups to detect disparate impact, skewed error rates, or exclusionary outcomes—confirming model behavior matches policy.
- **Drift & performance:**
  - Monitors for data drift (shifting input distributions) and concept drift (changing relationships between inputs and outcomes) that silently degrade accuracy or safety in production.
- **Business outcomes:**
  - Checks whether the model still solves the problem it was funded for—tracking ROI, error/rework costs, user override rates, and unintended side effects (e.g., approving fewer valid claims or driving customer churn).

**Operational Loop (e.g., production underwriting or hiring model)**:

- **_Define scope & cadence:_**
  - Set continuous/quarterly internal checks alongside annual or milestone-triggered external audits based on system risk tier.
- **_Pull immutable evidence:_**
  - Gather model cards, decision logs, override rates, training/evaluation datasets, and open exception records—not just team interviews.
- **_Test against thresholds:_**
  - Re-run fairness/subgroup metrics, check drift indicators against baselines, and compare actual business KPIs to deployment goals.
- **_Track findings to closure:_**
  - Assign named owners, severity ratings, and hard remediation deadlines (or temporary exception records with compensating controls) and re-verify fixes before closing.

### 2.7 Developing AI Security Education and Awareness

- Skills assessments and gap analyses for AI operator competence
- Role-based AI security and ethics training programs
- Metrics for training program effectiveness and risk-aware culture

Building an effective AI security education and awareness program requires moving beyond generic cybersecurity modules. Because AI introduces probabilistic failure modes, novel attack surfaces, and unique governance challenges, organizations must systematically assess competence, tailor training to specific operational roles, and measure actual behavioral change rather than mere completion rates.

#### Skills assessments and gap analyses for AI operator competence

Before designing training curricula, security leaders must establish a baseline of organizational readiness. Traditional IT and security certifications rarely cover the nuances of machine learning lifecycles or generative AI vulnerabilities.

- **Establishing Competence Frameworks:**
  - Map required competencies against recognized standards (such as the NICE Framework or NIST AI RMF roles). Core AI security domains typically include:
    - **_AI Fundamentals:_**
      - Understanding model architectures, training data pipelines, and the distinction between deterministic software and probabilistic systems.
    - **_Adversarial Security:_**
      - Recognizing prompt injection, data poisoning, model inversion, and evasion attacks.
    - **_Data Governance & Privacy:_**
      - Managing sensitive data ingestion, PII redaction, and intellectual property boundaries in model interactions.
    - **_Operational Safety:_**
      - Implementing human-in-the-loop (HITL) controls, output validation, and incident response for AI failures.
- **Assessment Methodologies:**
  - Combine theoretical evaluation with practical validation to uncover real-world blind spots:
    - **_Knowledge Surveys & Self-Assessments:_**
      - Useful for gauging baseline confidence and identifying obvious terminology gaps across large populations.
    - **_Practical Labs & Capture-the-Flag (CTF) Exercises:_**
      - Hands-on environments (e.g., red-teaming a sandboxed LLM) to test whether technical staff can actually identify and mitigate prompt injections or insecure plugin configurations.
    - **_Tabletop Exercises:_**
      - Scenario-based walkthroughs involving security, legal, and AI engineering teams responding to an AI-driven data leak or severe hallucination event.
- **Conducting the Gap Analysis:**
  - **_Define the Target State:_**
    - Specify the required proficiency level (e.g., Awareness, Practitioner, Expert) for each role interacting with AI systems.
  - **_Measure the Current State:_**
    - Aggregate assessment scores, incident root-cause analyses, and audit findings.
  - **_Prioritize Gaps by Risk:_**
    - Focus remediation efforts first on high-impact gaps—such as developers integrating third-party AI APIs without output sanitization, or privileged users lacking data classification awareness.

#### Role-based AI security and ethics training programs

A "one-size-fits-all" awareness video fails to address the vastly different risk profiles across an enterprise. Training must be segmented by how each persona or role that interacts with AI systems.

**General Workforce / End Users**:

- **Primary Risk Exposure:** Shadow AI usage, accidental data leakage, falling for deepfakes/AI-generated phishing.
- **Core Training Curriculum Focus:** Approved AI tool lists, acceptable use policies (AUP), identifying synthetic media, verifying AI outputs before acting on them (combating automation bias).

**Developers & AI Engineers**:

- **Primary Risk Exposure:** Insecure integrations, prompt injection, supply chain risks (poisoned weights/datasets), model theft.
- **Core Training Curriculum Focus:** OWASP Top 10 for LLMs, secure API integration, input/output sanitization, retrieval-augmented generation (RAG) access controls, adversarial testing.

**Data Scientists & ML Ops**:

- **Primary Risk Exposure:** Training data poisoning, privacy leakage (membership inference), model drift, embedded bias.
- **Core Training Curriculum Focus:** Data provenance and sanitization, differential privacy, bias/fairness auditing, securing ML pipelines (MLSecOps), model registry security.

**Business Leaders & Executives**:

- **Primary Risk Exposure:** Strategic/reputational damage, regulatory non-compliance, over-reliance on unvalidated AI ROI.
- **Core Training Curriculum Focus:** AI governance frameworks, regulatory landscapes (e.g., EU AI Act, ISO 42001), risk appetite setting, ethical AI principles, third-party vendor risk.

**Legal, Compliance & Privacy**:

- **Primary Risk Exposure:** Copyright infringement, algorithmic discrimination, non-compliance with data residency laws.
- **Core Training Curriculum Focus:** Intellectual property boundaries for generated content, algorithmic impact assessments, explainability requirements, consent and transparency obligations.

**Security Engineers & Architects**:

- **Primary Risk Exposure:** Misconfigured AI guardrails, overly permissive autonomous agents, unmonitored API connections, and expanding the enterprise attack surface through insecure RAG pipelines.
- **Core Training Curriculum Focus:** Designing zero-trust architectures for AI systems, implementing AI gateways and firewalls, configuring model context protocol (MCP) and tool-use permissions, and threat modeling AI-specific failure modes.

**SOC Analysts & Incident Responders**:

- **Primary Risk Exposure:** Failing to detect AI-specific attacks (e.g., indirect prompt injection, data exfiltration via chat interfaces), alert fatigue from poorly tuned AI security tools, and misinterpreting probabilistic logs.
- **Core Training Curriculum Focus:** Recognizing AI attack indicators in telemetry and SIEM logs, conducting incident response for model compromises or data leaks, forensic analysis of prompt histories, and validating AI-assisted triage outputs.

**Helpdesk & IT Support Staff**:

- **Primary Risk Exposure:** Falling victim to AI-driven social engineering (e.g., real-time voice cloning or deepfake video calls requesting password resets/MFA bypasses), and accidentally ingesting sensitive user tickets into unapproved AI troubleshooting tools.
- **Core Training Curriculum Focus:** Out-of-band identity verification protocols, recognizing synthetic voice/video artifacts during support calls, safe use of approved AI co-pilots for ticket resolution, and escalating suspected AI-assisted phishing or deepfake attempts.

**Other Frontline Personnel (Customer Service, Sales, Operations)**:

- **Primary Risk Exposure:** Exposing customer PII or proprietary pricing data in public AI tools, sending unverified AI-hallucinated promises or inaccurate advice to clients, and facing deepfake impersonation attacks.
- **Core Training Curriculum Focus:** Strict boundaries on entering customer data into AI prompts, mandatory human review of AI-generated external communications, recognizing AI-generated scams (e.g., spoofed executive voice messages), and disclosing AI interaction when required by policy or law.

#### Metrics for training program effectiveness and risk-aware culture

Completion numbers only show that training was delivered; they do not show that behavior changed. While the share of teams completing governance-awareness training is a useful baseline trust indicator, one-time attendance does not create operational readiness. To evaluate whether a program actually reduces risk, security leaders need two distinct categories of measures:

- **Leading Indicators (Readiness & Early Signals)**
  - **_What They Measure:_** Conditions that change before an incident occurs, reflecting organizational preparedness and engagement.
  - **_Key Examples:_** Completion rates segmented by role, pre- and post-training assessment results, phishing or deepfake simulation results, early AI concerns reported by staff, and time to approve new AI tool requests (a proxy for how smoothly employees can follow official channels rather than resorting to shadow AI).
- **Lagging Indicators (Outcomes & Impact)**
  - **_What They Measure:_** Events that change after something happens, reflecting real-world security outcomes.
  - **_Key Examples:_** AI-related incidents caused by misuse or accidental leakage, policy violations caught by Data Loss Prevention (DLP) or audits, near misses, and repeat incidents sharing the same root cause.

**Core Formulas for Tracking Effectiveness**:

- **Completion Rate** = $\frac{\text{Staff in role who finished training}}{\text{Total staff in role}}$
- **Simulation Pass Rate** = $\frac{\text{People who correctly verified or reported a simulated deepfake or phishing request}}{\text{Total people tested}}$
- **Reporting Rate** = $\text{AI concerns reported per 100 staff per quarter}$
- **Repeat-Incident Rate** = $\frac{\text{Incidents with the same root cause as an earlier incident}}{\text{Total AI incidents}$

**Worked Example: Delivery vs. Effectiveness**:

> A firm has 400 users of an internal AI assistant. Training completion is 98% (392 of 400). However, when a simulated "CEO voice" payment request is sent to 100 staff, only 40 verify it through a second channel—a simulation pass rate of 40%. Meanwhile, three sensitive data-entry incidents occurred during the same quarter.
> On paper, completion looks excellent, yet the simulation exposes weak day-to-day behavior and incidents continue. The takeaway: training was delivered, but it was not effective. Rather than repeating the same slide deck, the firm should redesign training around realistic scenarios, pair it with a concrete process control (mandatory call-back verification), and retest the following quarter with an explicit target to raise the pass rate.

**Evaluating Maturity: [The Kirkpatrick Model](https://www.kirkpatrickpartners.com/the-kirkpatrick-model/)**:

- A standard framework for structuring these metrics is the Kirkpatrick Model of Training Evaluation, which progresses across four levels:
  - **Reaction:** Did participants find the training relevant and useful? (Measured via post-training pulse surveys.)
  - **Learning:** Did they actually acquire the intended knowledge or skill? (Measured via quizzes, hands-on labs, and retention checks.)
  - **Behavior:** Do they act differently on the job? (Measured via simulation pass rates, reporting rates, and design-phase security consultations.)
  - **Results:** Did the organization see measurably better outcomes? (Measured via reduced shadow AI, lower repeat-incident rates, and fewer policy violations.)

Most programs stop at Levels 1 and 2 because they are easy to collect. Mature AI security programs invest the extra effort to track Levels 3 and 4, recognizing that a risk-aware culture is evidenced by staff raising concerns early and changing how they work—not by hitting a 100% completion rate.

---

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

- Source study guide: "Unofficial Study Guide: ISC2 AI Security Certification Pilot Exam", Vijayamurugan P & Claude (CC BY-SA 4.0, November 2026). Free to share and adapt. 444 pages, 6 domains, 41 subsections, 197 outline topics.
- NIST AI 100-1, AI Risk Management Framework 1.0 (released January 26, 2023): four functions and voluntary status, confirmed through secondary coverage at jdsupra.com and casrai.org. Govern described as cross-cutting. Its GenAI Profile is NIST AI 600-1 (July 2024).
- EU AI Act risk tiers (unacceptable, high, limited, minimal): confirmed across several secondary guides, including seers.ai and scytale.ai. Prohibitions applied from February 2, 2025; GPAI from August 2025.
- EU AI Act timeline: Regulation (EU) 2026/1744 (Digital Omnibus on AI), published in the Official Journal on July 24, 2026 and in force July 27, 2026, moved high-risk duties to December 2, 2027 (Annex III) and August 2, 2028 (Annex I); Article 50 transparency applies from August 2, 2026, with legacy marking by December 2, 2026. Confirmed on EUR-Lex and the AI Act Service Desk.
- ISC2 AI Security Pilot Exam domain 2 (AI Governance, Ethics, Risk, and Compliance, 17%): per the outline coverage and isc2.org insights.
- ISO/IEC 42001 clause summaries are based on public overviews; the full standard text is paywalled and was not independently re-checked.
- PDF Chapter 6: Governance frameworks — EU AI Act binding obligations vs. NIST AI RMF voluntary guidance vs. ISO/IEC 42001 certifiable management system; tiered approval workflows by risk category.
- PDF Chapter 7: Responsible AI principles — operationalizing fairness, reliability, safety, privacy, inclusiveness, transparency; bias mitigation metrics and trade-offs; transparency vs. explainability distinction.
- PDF Chapter 8: AI risk quantification — system mapping, AI-specific risk factors (model opacity, automation degree, scale), blast-radius analysis, reversibility for autonomous systems, risk tiers and treatment options.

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

**Q16 (Easy)** A bank plans to deploy an AI model that denies loan applications. The ethics officer has reviewed the use case and recommends additional testing. Who should accept the residual risk and approve deployment?

A. A named accountable business executive with authority over the risk
B. The ethics officer, because the officer completed the review
C. The data science team, because it built and tested the model
D. The AI vendor, because it supplies the underlying model

**Q17 (Medium)** A vendor presents an ISO/IEC 42001 certificate as proof that its high-risk AI system complies with the EU AI Act. Which interpretation is MOST accurate?

A. The certificate proves compliance because ISO/IEC 42001 is an EU harmonized standard for the Act.
B. ISO/IEC 42001 certifies an AI management system, not the use-specific conformity obligations of the AI Act; separate AI Act assessment is still required.
C. ISO/IEC 42001 applies only to general-purpose model providers, so it is irrelevant to this system.
D. The certificate replaces the need for technical documentation and human-oversight controls.

**Q18 (Medium)** A bank already records a hosted LLM for an internal writing assistant. The fraud team now wants to use the same model to flag suspicious card transactions and block accounts. What should the AI use-case inventory show?

A. One entry for the LLM, because the model and vendor are unchanged.
B. One entry, updated only if the model's weights change.
C. No entry, because the bank is only a deployer of a vendor model.
D. A separate use-case entry covering purpose, data, owner, human review, and risk tier for the fraud use.

**Q19 (Easy)** A hiring model uses neighborhood ZIP code as a stand-in for commuting distance. Because ZIP code correlates with race, the model produces unequal outcomes. Which source of algorithmic bias does this BEST illustrate?

A. Historical bias from biased training labels
B. Measurement or proxy bias, where a proxy distorts the intended construct
C. Aggregation bias from fitting one model to heterogeneous groups
D. Random label noise during annotation

**Q20 (Medium)** A team keeps a trained model unchanged but sets different decision thresholds for one demographic group so the false positive rates align. Which bias mitigation stage is this?

A. Pre-processing data reweighting
B. In-processing fairness regularization
C. Post-processing output adjustment
D. Label correction during dataset curation

**Q21 (Hard)** A lender provides applicants with post-hoc feature-importance explanations for denials. The model is trained on proxy data and has not been tested for subgroup errors. Executives argue the explanations make the system responsible and compliant. What is the MOST accurate assessment?

A. The explanations prove the model is fair because each decision is explained.
B. Post-hoc explanations make the model fully transparent and eliminate the need for subgroup testing.
C. Feature-importance explanations are required only for unsupervised models.
D. Explanations support transparency for individual decisions but approximate the model's reasoning; they do not establish fairness, validity, or compliance, so subgroup testing and governance review are still required.

**Q22 (Easy)** An AI team proposes preventing a known risk by removing sensitive customer identifiers from the data so the risky condition cannot occur at all. Which risk treatment strategy is this?

A. Avoid
B. Reduce
C. Transfer
D. Accept

**Q23 (Medium)** An AI assistant has an asset value of $500,000, an exposure factor of 0.20, and an annualized rate of occurrence of 0.50. A safeguard costs $20,000 per year and is expected to reduce the annualized loss expectancy to $15,000. What is the net value of the safeguard using the course formula?

A. The safeguard has no value because $20,000 is greater than the $15,000 residual ALE.
B. The safeguard creates net value of $35,000 per year.
C. The safeguard creates net value of $15,000 per year.
D. The safeguard creates net value of $50,000 per year.

**Q24 (Medium)** A public benefits agency plans an AI system to prioritize benefit claims. Its review focuses on risks to non-discrimination, dignity, access to justice, and other fundamental rights. Which assessment BEST matches?

A. Business Impact Analysis (BIA)
B. Data Protection Impact Assessment (DPIA)
C. Model Risk Management (MRM) review
D. Fundamental / Human Rights Impact Assessment (FRIA/HRIA)

**Q25 (Easy)** A team wants to train a face-recognition model on user photos that were uploaded for account recovery and shared only with the user's friends. Which statement is MOST accurate?

A. Consent is purpose-specific; using account-recovery photos for face-recognition training requires a separate lawful basis and appropriate notice or consent.
B. The existing consent covers any future AI use because the photos are online.
C. Sharing the photos with friends removes privacy obligations and allows training.
D. Deleting the original photos later automatically removes their influence from the trained model.

**Q26 (Medium)** After a customer exercises an erasure request, a team deletes the customer's row from its primary database. What is the BEST next step to ensure the AI system has actually deleted the personal data?

A. Nothing; deleting the source row satisfies erasure because derived data is not personal data.
B. Retrain the model on the remaining rows without checking logs, embeddings, or backups.
C. Delete only the row again from a read replica and close the request.
D. Propagate deletion across derived datasets, embeddings and vector indexes, logs and caches, and backups using lineage, then verify the data is no longer retrievable; consider unlearning or retraining if weights were affected.

**Q27 (Hard)** An investigation finds that a training dataset used in a vendor's model was collected without the required legal basis. The model is deployed in several business processes. Which response BEST reflects regulatory contamination and algorithmic-disgorgement risk?

A. Delete the raw dataset from the vendor's files; the trained weights are unaffected and can continue in production.
B. Claim the model is safe because it does not store rows verbatim and the data is now only numbers.
C. Quarantine the suspect dataset and affected models, stop further propagation, assess lineage, and prepare to remediate through unlearning, clean-room retraining, or model withdrawal as required.
D. Wait for a regulator to order deletion before taking any internal action.

**Q28 (Hard)** A code-generation model trained on public repositories emits a large block of code that matches a copyleft-licensed project, and the team plans to merge it into proprietary software. What is the MOST appropriate governance response?

A. Treat the match as harmless because the model, not a human, generated the code.
B. Scan and block or review the output for restricted-license reproduction, document provenance and human contribution, and escalate the licensing question to legal counsel before use.
C. Assume all AI-generated code is owned by the vendor and carries no license obligations.
D. Delete the license headers from the output so proprietary distribution is safe.

**Q29 (Easy)** A cloud customer wants to run inference on a sensitive model so that even the cloud operator cannot read the model weights or prompts in memory during processing. Which technology BEST fits, provided it is supported and properly attested?

A. Trusted execution environment (TEE) with confidential computing
B. Public CDN cache
C. Client-side web browser storage
D. Software source-code escrow

**Q30 (Medium)** A vendor's MOU promises to "cooperate promptly" on incidents, while its standard terms allow 30 days for breach notice. The customer has a 72-hour regulatory reporting obligation. What is the BEST procurement action?

A. Sign the MOU and rely on the vendor's reputation.
B. Accept the 30-day notice because the MOU is a binding contract.
C. Require a contract or SLA with a defined incident-notification window short enough to meet the 72-hour duty, plus cooperation and audit remedies, before signing.
D. Reject all vendor AI services and ban AI use across the organization.

**Q31 (Hard)** A vendor offers a current SOC 2 Type II report and an ISO/IEC 42001 certificate, but its API defaults to training on customer prompts and offers only an opt-in privacy toggle. What is the BEST assessment for a bank planning to send customer data?

A. Approve without conditions because the reports and certificate prove the AI service is secure for the bank's use.
B. Treat default prompt training as a blocking finding and require a binding no-training or zero-data-retention contract term or reject the service; also verify report scope and retain the bank's own controls over retrieval, output handling, and monitoring.
C. Accept the default because SOC 2 Type II covers all AI-specific controls and customer configurations.
D. Rely on the ISO certificate alone because it guarantees compliance with the GDPR and EU AI Act.

**Q32 (Easy)** An automated support-ticket router assigns and closes routine tickets on its own. A human monitors dashboards asynchronously and can reverse assignments when anomalies appear, but does not approve each ticket first. Which oversight model is this?

A. Human-in-the-loop (HITL)
B. Human-out-of-the-loop (HOOTL)
C. Fully manual review
D. Human-on-the-loop (HOTL)

**Q33 (Medium)** A data engineer wants to ship a legacy model with a known missing subgroup test and proposes approving their own 12-month waiver in a ticket. Which approach BEST follows separation-of-duties and exception-management guidance?

A. Record an exception with a named risk owner, documented justification, compensating controls, and a bounded expiration; an independent approver outside the delivery chain must approve it.
B. The engineer may self-approve because the model is internal and the waiver expires in 12 months.
C. The team should avoid documenting the gap so auditors do not flag it.
D. No owner is needed if the team promises to monitor the model informally.

**Q34 (Easy)** A company wants to know whether its hiring model treats demographic groups fairly and whether its controls operate as designed. The same team that designed, built, and operates the model proposes auditing its own work. Which statement is MOST accurate?

A. Self-audit is ideal because the team knows the model best and has no conflict of interest.
B. An audit is unnecessary if the model passed pre-deployment testing.
C. The team that designs, runs, and monitors controls has an inherent conflict of interest; independent internal or external audit is needed for an impartial view, complementing continuous internal checks.
D. Only an external regulator can audit an AI system, so internal audit has no value.

**Q35 (Easy)** A security team wants to test whether developers can recognize and mitigate prompt injection rather than just remember terminology. Which assessment method BEST fits?

A. A multiple-choice quiz on definitions
B. A hands-on lab or capture-the-flag exercise using a sandboxed LLM and plugin configuration
C. An annual completion report from the HR learning system
D. A vendor brochure about AI threats

**Q36 (Medium)** Helpdesk staff are receiving AI-generated voice calls that impersonate executives and ask for urgent MFA resets or payment approvals. Which training focus BEST matches their primary risk exposure?

A. OWASP Top 10 for LLM Applications and secure API integration
B. Training-data provenance, differential privacy, and bias auditing
C. Board-level AI strategy, regulatory landscape, and risk appetite
D. Out-of-band identity verification and recognition of synthetic voice or video artifacts during support calls, plus escalation of suspected AI-assisted social engineering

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

**Q16 (Easy) answer: A.** The ethics officer advises on ethical risk but does not own final risk acceptance. A named accountable business owner or executive with authority accepts residual risk and approves deployment; self-approval by the delivery team or vendor violates separation of duties.

**Q17 (Medium) answer: B.** ISO/IEC 42001 is a certifiable management-system standard covering policy, roles, risk treatment, and continual improvement. It does not prove conformity with the EU AI Act, whose obligations are use-specific and depend on the system's risk tier.

**Q18 (Medium) answer: D.** The inventory records each use of an AI system, not only each underlying model. The same model can power both a low-risk writing aid and a high-risk transaction-blocking workflow, so each use needs its own purpose, data, owner, review, and risk-tier record.

**Q19 (Easy) answer: B.** A proxy feature such as ZIP code stands in for the intended construct and can encode protected attributes, producing unequal outcomes even without explicit use of race. Historical bias concerns biased labels or past inequities; aggregation bias comes from ignoring subgroup differences.

**Q20 (Medium) answer: C.** Post-processing adjusts model outputs or decision thresholds after training without changing the underlying model. Group-specific threshold tuning and calibrated equalized-odds adjustment are post-processing techniques.

**Q21 (Hard) answer: D.** Post-hoc explanation techniques such as SHAP or LIME approximate why a model produced an output, but they can be unfaithful and do not measure group harm. Fairness requires disaggregated testing, review of proxy effects, and accountable governance decisions.

**Q22 (Easy) answer: A.** Avoiding risk eliminates the exposure, such as removing sensitive inputs or declining the use case. Reducing risk adds controls that lower likelihood or impact; transferring shifts financial exposure through contracts or insurance; accepting retains residual risk with a signed exception.

**Q23 (Medium) answer: C.** SLE is `$500,000 × 0.20 = $100,000`, and ALE1 is `$100,000 × 0.50 = $50,000`. Safeguard value is `(ALE1 − ALE2) − ACS = ($50,000 − $15,000) − $20,000 = $15,000`.

**Q24 (Medium) answer: D.** A FRIA/HRIA focuses on civil, human, and fundamental-rights impacts. A DPIA addresses personal-data processing and privacy, a BIA examines availability and business continuity, and MRM covers model accuracy, commercial loss, and reliability within a sector.

**Q25 (Easy) answer: A.** Consent and other lawful bases attach to a stated purpose. Account-recovery photos cannot be repurposed for training without a separate legal basis, and public or semi-public availability is not permission. Deleting source files later may not remove their influence on model weights.

**Q26 (Medium) answer: D.** Complete deletion spans raw data, derived datasets, embeddings, logs, backups, and sometimes model weights. Lineage is needed to find every copy and verify that retrieved content or logs no longer surface the person's data; unlearning or retraining may be required for memorized weights.

**Q27 (Hard) answer: C.** Unlawfully collected data can taint every model and fine-tune trained on it, and deleting the raw data may not remove its influence. Quarantine, lineage analysis, and a clean-room rebuild or withdrawal plan contain the blast radius and prepare for possible algorithmic disgorgement.

**Q28 (Hard) answer: B.** Training data and generated outputs can reproduce protected expression, including code under restrictive licenses. Use license and memorization scanning, document provenance and human contribution, and escalate license questions to counsel rather than assuming ownership or stripping headers.

**Q29 (Easy) answer: A.** A TEE with confidential computing encrypts and isolates data in use, and remote attestation verifies the hardware and software stack before releasing keys or weights. It does not eliminate denial-of-service, side-channel, or key-management assumptions, but it addresses the in-memory exposure described.

**Q30 (Medium) answer: C.** An MOU records intentions without enforceable penalties, while an SLA defines measurable obligations and remedies. The supplier's notification clock must fit inside the customer's own reporting deadline, with clear incident definitions, cooperation duties, and audit rights.

**Q31 (Hard) answer: B.** Certifications and SOC 2 reports are point-in-time assurance about a provider's controls, not proof that your use is safe or that the report covers the AI service. Default training on prompts is a blocking finding unless a binding no-training or zero-data-retention term changes it, and the customer still owns retrieval permissions, output handling, and monitoring.

**Q32 (Easy) answer: D.** Human-on-the-loop lets the system act autonomously while a person monitors and can intervene or reverse decisions. HITL blocks action until a human approves; HOOTL runs without real-time human monitoring; manual review is not the described model.

**Q33 (Medium) answer: A.** Self-approval conflicts with separation of duties for risk acceptance. An exception record should name the risk owner, state the reason, pair the gap with compensating controls, set an expiry, and be approved by someone outside the delivery chain.

**Q34 (Easy) answer: C.** An audit provides an impartial evaluation for third parties and the board. Internal audit can complement external audit, but the people who build and run controls should not be the only judges of whether they work.

**Q35 (Easy) answer: B.** Practical labs and CTFs test whether technical staff can actually identify and mitigate attacks such as prompt injection in a safe environment. Knowledge quizzes and completion reports measure awareness or attendance, not applied skill.

**Q36 (Medium) answer: D.** Helpdesk and IT support staff face AI-driven social engineering such as voice cloning and deepfake video calls. Their training should focus on out-of-band identity verification, recognizing synthetic artifacts, and escalating suspected attacks, not developer, data-science, or board-level topics.
