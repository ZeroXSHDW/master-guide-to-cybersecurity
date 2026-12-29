# Cybersecurity Book Sources — identity-access-management

Domain description: Identity & Access Management — IAM, OAuth/OIDC, SAML, MFA, PAM, zero trust
Gathered at: 2026-12-29T00:14:26Z
Source: FreeLLMAPI (http://127.0.0.1:3002/v1)

## Sources

*   **Title:** NIST SP 800-63 Digital Identity Guidelines
    *   **Type:** Standard/Guideline
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://www.nist.gov/publications/guidelines-federal-agencies-registration-evaluation-identity-proofing-identity](https://www.nist.gov/publications/guidelines-federal-agencies-registration-evaluation-identity-proofing-identity)
    *   **Description:** This foundational document provides the federal framework for identity proofing, authentication, and digital identity lifecycle management. It defines the levels of assurance (IAL, AAL, FAL) used to evaluate identity systems.

*   **Title:** OWASP ASVS (Application Security Verification Standard) - Authentication & Access Control Sections
    *   **Type:** Standard/Checklist
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** [https://owasp.org/www-project-application-security-verification-standard/](https://owasp.org/www-project-application-security-verification-standard/)
    *   **Description:** While broader than just IAM, sections 2 (Authentication Services) and 3 (Access Control) of the ASVS provide specific, verifiable requirements for implementing secure session management, credential handling, and role-based access control in web applications.

*   **Title:** CIS Controls v8: Identity and Access Management (Control 5)
    *   **Type:** Framework/Control
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** [https://www.cisecurity.org/controls/](https://www.cisecurity.org/controls/)
    *   **Description:** Control 5, "Manage User Accounts," and related sub-controls in the CIS Controls provide a practical, risk-prioritized approach for managing user accounts, privileges, and access rights across the enterprise.

*   **Title:** MITRE ATT&CK: Credential Access (T1552) & Lateral Movement (T1021)
    *   **Type:** Knowledge Base/Tactic
    *   **Author/Org:** MITRE
    *   **URL:** [https://attack.mitre.org/matrix/](https://attack.mitre.org/matrix/)
    *   **Description:** This resource maps specific techniques adversaries use to steal credentials and move laterally within a network. It is invaluable for understanding the threats that robust IAM strategies must mitigate, such as pass-the-hash and token manipulation.

*   **Title:** SANS IAM Reading List & Best Practices
    *   **Type:** Course Materials/Best Practices
    *   **Author/Org:** SANS Institute
    *   **URL:** [https://www.sans.org/reading-list/](https://www.sans.org/reading-list/)
    *   **Description:** SANS offers a curated collection of articles, whitepapers, and presentation materials focused on Identity and Access Management. Topics range from SSO implementation to Zero Trust architecture, providing expert-driven insights and actionable advice.

*   **Title:** NIST SP 800-207: Zero Trust Architecture
    *   **Type:** Standard/Guideline
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-207.pdf](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-207.pdf)
    *   **Description:** This document defines the principles and components of a Zero Trust approach to security. It emphasizes strict access controls, identity-centric authentication, and continuous monitoring, which are central to modern IAM strategies.

*   **Title:** Okta Identity Governance Best Practices
    *   **Type:** Vendor Documentation
    *   **Author/Org:** Okta
    *   **URL:** [https://www.okta.com/identity/](https://www.okta.com/identity/) (See "Resources" section for specific guides)
    *   **Description:** As a leading IAM vendor, Okta publishes detailed guides on implementing User Lifecycle Management, Access Reviews, and Certifications. Their documentation often includes real-world configuration examples and architectural patterns.

*   **Title:** CyberArk Identity Security Whitepaper
    *   **Type:** Whitepaper/Vendor Guidance
    *   **Author/Org:** CyberArk
    *   **URL:** [https://www.cyberark.com/resources/](https://www.cyberark.com/resources/)
    *   **Description:** CyberArk provides extensive resources on Privileged Access Management (PAM) and broader identity security. Their whitepapers often delve into the specific technical challenges of securing service accounts and privileged human access.

*   **Title:** Microsoft Secure Identity Management Blog & Docs
    *   **Type:** Vendor Documentation/Blog
    *   **Author/Org:** Microsoft
    *   **URL:** [https://learn.microsoft.com/en-us/identity/](https://learn.microsoft.com/en-us/identity/)
    *   **Description:** Microsoft's Identity platform documentation covers Azure Active Directory (now Entra ID), Conditional Access, and MFA. Their "Identity Security" blog frequently highlights new threats and how to configure IAM tools to counter them.

*   **Title:** OWASP Top 10:2021 - Broken Authentication and Broken Access Control
    *   **Type:** Vulnerability List
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** [https://owasp.org/Top10/](https://owasp.org/Top10/)
    *   **Description:** This concise list highlights the most critical web application security risks. "Broken Authentication" and "Broken Access Control" are top concerns for IAM systems, providing a quick reference for common misconfigurations and vulnerabilities.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
