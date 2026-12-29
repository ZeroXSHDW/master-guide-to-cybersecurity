# Cybersecurity Book Sources — identity-access-management

Domain description: Identity & Access Management — IAM, OAuth/OIDC, SAML, MFA, PAM, zero trust
Gathered at: 2026-12-29T03:31:06Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

*   **Title:** SP 800-63B - Digital Identity Guidelines: Entity Authentication
    *   **Type:** Technical Standard / Guide
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://csrc.nist.gov/publications/detail/sp/800-63b/final
    *   **Description:** The primary federal standard for digital identity authentication in the U.S. government. It defines authentication assurance levels (AAL) and registration assurance levels (RAL), providing detailed requirements for authenticating individuals and verifying identity for access to federal information systems.

*   **Title:** CIS Controls v8 - Identity and Access Management (Control 5)
    *   **Type:** Framework / Best Practice
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** https://www.cisecurity.org/controls/cis-controls-v8/
    *   **Description:** Provides actionable, priority-ordered safeguards for managing user identification, access control, privilege management, and session management. It offers implementation details for securing identities across various environments, from initial identification to ongoing access review.

*   **Title:** MITRE ATT&CK - Credential Access (T1557)
    *   **Type:** Adversary Framework / Knowledge Base
    *   **Author/Org:** MITRE
    *   **URL:** https://attack.mitre.org/techniques/
    *   **Description:** Maps real-world adversary techniques used to compromise identity and access mechanisms. It details methods like valid accounts, multi-factor authentication bypass, and credential dumping, helping defenders understand how attackers gain and abuse identities to break through security controls.

*   **Title:** OWASP Identity and Authentication Top 10 (2022)
    *   **Type:** Security Checklist / Framework
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://owasp.org/Top10/2022/A01-2022-Broken-Authentication/
    *   **Description:** Focuses on common vulnerabilities in web application identity management, including broken authentication, identification, and session management. It provides guidance on mitigating risks related to session fixation, weak password policies, and inadequate multi-factor authentication (MFA) implementation in web contexts.

*   **Title:** SANS IDIOT (Identity, Authentication, Authorization, and Session Management)
    *   **Type:** Technical Guide / Whitepaper
    *   **Author/Org:** SANS Institute
    *   **URL:** https://www.sans.org/resources/white-papers/
    *   **Description:** While SANS offers various resources, their whitepapers on identity management typically cover the lifecycle of user identities, the implementation of federated authentication (like SAML, OAuth, OIDC), and the secure design of access control lists (ACLs). *Note: Specific deep-dive articles are often behind paywalls, but the SANS Reading Room and public whitepapers provide foundational vendor-agnostic concepts.*

*   **Title:** ISO/IEC 27001:2022 - Information Security Management Systems
    *   **Type:** Standard
    *   **Author/Org:** International Organization for Standardization (ISO)
    *   **URL:** https://www.iso.org/standard/82875.html
    *   **Description:** Although not exclusively IAM, Annex A of ISO 27001 contains specific controls for identity management (e.g., A.5.15 Identity Management, A.5.16 Authentication). It provides a structured approach for organizations to establish, implement, maintain, and continually improve an information security management system, including identity governance.

*   **Title:** NIST SP 800-207 - Zero Trust Architecture
    *   **Type:** Technical Guide
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-207.pdf
    *   **Description:** Defines a model for security that relies on continuously verifying the identity and context of every user and device. It is foundational for modern IAM strategies that move beyond perimeter-based security to micro-segmentation and continuous authorization, emphasizing strong identity as the primary security control.

*   **Title:** CIS Microsoft Azure Benchmarks
    *   **Type:** Configuration Benchmark
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** https://www.cisecurity.org/benchmarks/
    *   **Description:** Provides specific, actionable configuration guidelines for securing identity and access within Microsoft Azure Active Directory (now Entra ID). It covers best practices for privileged roles, MFA enforcement, conditional access policies, and guest user management to reduce the attack surface in cloud identity systems.

*   **Title:** OWASP OpenID Connect Security Implementation Guide
    *   **Type:** Technical Guide
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://cheatsheetseries.owasp.org/cheatsheets/OpenID_Connect_Security_Implementation_Cheat_Sheet.html
    *   **Description:** A developer-focused resource detailing secure implementation practices for OpenID Connect (OIDC). It covers critical security considerations such as state parameter validation, secure token handling, and proper use of nonces to prevent replay and man-in-the-middle attacks in federated identity systems.

*   **Title:** Cisco ISE / Identity-Driven Security Documentation
    *   **Type:** Vendor Documentation
    *   **Author/Org:** Cisco Systems
    *   **URL:** https://www.cisco.com/c/dam/en/us/td/docs/security/ise/
    *   **Description:** Official vendor documentation for Cisco Identity Services Engine, focusing on how to configure network access control (NAC) based on user identity. It includes guides for integrating with Active Directory, implementing 802.1X authentication, and managing dynamic VLAN assignment based on identity attributes.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
