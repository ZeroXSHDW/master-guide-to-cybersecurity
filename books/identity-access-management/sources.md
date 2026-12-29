# Cybersecurity Book Sources — identity-access-management

Domain description: Identity & Access Management — IAM, OAuth/OIDC, SAML, MFA, PAM, zero trust
Gathered at: 2026-12-29T04:18:55Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

Here are 10 publicly available cybersecurity resources focused on Identity and Access Management (IAM), drawn from the requested sources:

*   **NIST Special Publication 800-63-4, Digital Identity Guidelines**
    *   **Type:** Standard/Guideline
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-63-4.pdf
    *   **Description:** The foundational framework for identity management, covering digital identity lifecycle, authentication, and registration processes. It defines levels of assurance (AAL, IAL) for digital identity transactions.

*   **CIS Controls v8, Control 4: Account Management**
    *   **Type:** Control Set
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** https://www.cisecurity.org/controls/
    *   **Description:** Details specific implementation actions for managing user, admin, and service accounts, including provisioning, de-provisioning, and credential management to prevent unauthorized access.

*   **OWASP Authorization Guidance**
    *   **Type:** Guidance/Standard
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://owasp.org/www-project-web-security-testing-guide/latest/4-Web_Application_Security_Testing/05-Authorization_Testing/
    *   **Description:** Focuses on authorization flaws in web applications, providing testing and implementation guidelines to ensure users can only access data and functions permitted to them, preventing privilege escalation and horizontal/vertical misauthorization.

*   **MITRE ATT&CK - T1078: Valid Accounts**
    *   **Type:** Adversary Tactic/Technique
    *   **Author/Org:** MITRE
    *   **URL:** https://attack.mitre.org/techniques/T1078/
    *   **Description:** Describes how adversaries obtain and use valid accounts (cloud, domain, or local) to establish access and move laterally in an environment. It highlights the IAM risks associated with credential theft and excessive privileges.

*   **NIST SP 800-125 Rev. 3, Key Management Guidelines**
    *   **Type:** Standard/Guideline
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-125r3.pdf
    *   **Description:** Provides principles and practices for managing public-key certificates and secret keys, which is critical for cryptographic aspects of identity verification and secure access controls in public key infrastructure (PKI).

*   **SANS Top 25 Security Controls - Account Management**
    *   **Type:** Security Control
    *   **Author/Org:** SANS Institute
    *   **URL:** https://builds.sans.org/security-standards/sans-top-25-security-controls/
    *   **Description:** Outlines best practices for creating, managing, and deleting accounts, emphasizing the separation of duties and the removal of unnecessary accounts to reduce the attack surface.

*   **OAuth 2.0 for the Intergalactic Act of Conquest (and modern IAM implementation)**
    *   **Type:** Protocol/Specification
    *   **Author/Org:** IETF (often referenced in OWASP/OAuth.net contexts)
    *   **URL:** https://datatracker.ietf.org/doc/html/rfc6749
    *   **Description:** The foundational standard for token-based access control, widely used in API security and third-party logins. It defines how clients can obtain limited access to resources via authorization servers.

*   **NIST SP 800-53 Rev. 5, AC-3 Access Enforcement**
    *   **Type:** Control
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-53r5.pdf
    *   **Description:** A specific control within the larger security and privacy controls catalog requiring organizations to enforce system-defined access permissions, ensuring that only authenticated and authorized entities can access resources.

*   **CIS Benchmarks for Active Directory Domain Service**
    *   **Type:** Hardening Benchmark
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** https://www.cisecurity.org/benchmarks/active-directory/
    *   **Description:** Provides recommended configurations for Active Directory to secure the identity infrastructure, including settings for password policies, account lockout, and administrative group memberships, which are central to on-premise IAM.

*   **OWASP Cheat Sheet Series: Authentication Cheatsheet**
    *   **Type:** Guidance/Cheat Sheet
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://cheatsheetseries.owasp.org/cheatsheets/Authentication_Cheat_Sheet.html
    *   **Description:** A practical, concise guide for developers on implementing secure authentication, covering password storage, session management, multi-factor authentication (MFA), and secure cookie settings.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
