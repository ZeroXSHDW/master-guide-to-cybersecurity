# Cybersecurity Book Sources — identity-access-management

Domain description: Identity & Access Management — IAM, OAuth/OIDC, SAML, MFA, PAM, zero trust
Gathered at: 2026-12-29T03:21:40Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

*   **NIST SP 800-63B: Digital Identity Guidelines - Authentication and Lifecycle Management**
    *   **Type:** Federal Standard / Technical Report
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://csrc.nist.gov/publications/detail/sp/800-63b/final](https://csrc.nist.gov/publications/detail/sp/800-63b/final)
    *   **Description:** The foundational U.S. government standard for identity management. It defines authentication assurance levels (IAL), authenticator characteristics, and lifecycle management requirements for digital identities, serving as the basis for many organizational IAA implementations.

*   **OWASP Authorization Cheat Sheet**
    *   **Type:** Technical Guidance / Cheat Sheet
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** [https://cheatsheetseries.owasp.org/cheatsheets/Authorization_Cheat_Sheet.html](https://cheatsheetseries.owasp.org/cheatsheets/Authorization_Cheat_Sheet.html)
    *   **Description:** A practical guide for developers and security architects on implementing authorization controls. It covers role-based access control (RBAC), attribute-based access control (ABAC), and common pitfalls in permission management, directly supporting access control components of IAM.

*   **CIS Controls v8: 5.1 Ensure Unique Identifiers Are Assigned To All Users**
    *   **Type:** Security Control Framework / Best Practice
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** [https://www.cisecurity.org/controls/cis-controls-v8/](https://www.cisecurity.org/controls/cis-controls-v8/)
    *   **Description:** While the full framework is large, Control 5 (Secure Configuration of Enterprise Assets and Software) and specific sub-controls regarding user identifiers are critical for IMA. CIS provides actionable, prioritized controls that translate IAM concepts into verifiable operational tasks for system hardening.

*   **MITRE ATT&CK T1078: Valid Accounts**
    *   **Type:** Adversary Technique
    *   **Author/Org:** MITRE Corporation
    *   **URL:** [https://attack.mitre.org/techniques/T1078/](https://attack.mitre.org/techniques/T1078/)
    *   **Description:** This technique details how attackers abuse valid accounts (including cloud and SaaS accounts) to gain initial access or persistence. It is essential for understanding the threat landscape surrounding identity compromise, highlighting why strong IAM hygiene (like MFA and least privilege) is a primary defense against common attack vectors.

*   **SANS Institute: IAM Training and Certifications (CISSP/GSIA)**
    *   **Type:** Educational Resources / Certification Tracks
    *   **Author/Org:** SANS Institute
    *   **URL:** [https://www.sans.org/cyber-security-training-and-certs/](https://www.sans.org/cyber-security-training-and-certs/)
    *   **Description:** While specific courses are paid, SANS provides free white papers, webcasts, and introductory articles on identity and access management. Their resources offer deep dives into IAM governance, risk assessment, and technical implementation strategies, often bridging the gap between high-level policy and technical execution.

*   **NIST SP 800-207: Zero Trust Architecture**
    *   **Type:** Federal Standard / Technical Report
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://csrc.nist.gov/publications/detail/sp/800-207/final](https://csrc.nist.gov/publications/detail/sp/800-207/final)
    *   **Description:** Defines the core principles of Zero Trust, which is fundamentally an identity-centric security model. It details how access decisions should be made based on identity, device health, and context, providing a modern architectural framework for implementing dynamic access controls in IAM systems.

*   **Microsoft Learn: What Is Identity and Access Management?**
    *   **Type:** Vendor Documentation / Conceptual Guide
    *   **Author/Org:** Microsoft
    *   **URL:** [https://learn.microsoft.com/en-us/entra/fundamentals/what-is-iam](https://learn.microsoft.com/en-us/entra/fundamentals/what-is-iam)
    *   **Description:** Although vendor-specific (focusing on Microsoft Entra ID), this resource provides excellent, neutral explanations of IAM concepts like identity lifecycle, authentication, and authorization. It serves as a clear introductory reference for how a major enterprise platform structures its IAM services and best practices.

*   **CIS Benchmark: Active Directory**
    *   **Type:** Hardening Benchmark
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** [https://www.cisecurity.org/benchmark/active_directory/](https://www.cisecurity.org/benchmark/active_directory/)
    *   **Description:** Active Directory is a cornerstone of on-premises IAM. This benchmark provides specific, testable recommendations for securing AD environments, including configuration of Kerberos, LDAP, and account policies. It is a critical resource for reducing the attack surface of directory services.

*   **OWASP Top 10: A01:2021 - Broken Access Control**
    *   **Type:** Risk Category / Top Vulnerability
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** [https://owasp.org/Top10/A01_Broken_Access_Control/](https://owasp.org/Top10/A01_Broken_Access_Control/)
    *   **Description:** While not exclusively an IAM document, this top-ranked vulnerability category explains the consequences of poor access control implementation. It details common misconfigurations (e.g., insecure direct object references, missing function-level checks) that undermine IAM efforts in web applications and APIs.

*   **NIST IR 8259B: Identity Assurance Framework for the Federal Identity Network**
    *   **Type:** Special Publication / Research Report
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://csrc.nist.gov/publications/detail/ir/8259B/final](https://csrc.nist.gov/publications/detail/ir/8259B/final)
    *   **Description:** This report expands on SP 800-63 by providing a broader framework for identity assurance, including the roles of identity providers, relying parties, and users. It discusses governance, privacy, and operational considerations that extend beyond simple authentication to full identity lifecycle management in distributed systems.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
