# Cybersecurity Book Sources — cryptography

Domain description: Cryptography — encryption, hashing, PKI, TLS/SSL, digital signatures, key management
Gathered at: 2026-12-29T04:27:33Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

Here are 10 publicly available cybersecurity resources focused on cryptography from the specified organizations:

*   **NIST Special Publication 800-57 Part 1: Recommendation for Key Management**
    *   **Type:** Standard/Guide
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://csrc.nist.gov/pubs/sp/800/57/part1/r5/upd2/final
    *   **Description:** Provides detailed guidance on key management strategies, including key generation, distribution, and destruction, which is foundational for implementing secure cryptographic systems.

*   **NIST Post-Quantum Cryptography Standards (FIPS 203, 204, 205)**
    *   **Type:** Standard
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://csrc.nist.gov/Projects/post-quantum-cryptography/selected-algorithms
    *   **Description:** Details the standardized post-quantum cryptographic algorithms selected by NIST, including CRYSTALS-Kyber (KEM), CRYSTALS-Dilithium (Signature), and SPHINCS+ (Signature), ensuring security against future quantum threats.

*   **OWASP Cryptographic Storage Best Practices**
    *   **Type:** Whitepaper/Guide
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://owasp.org/www-community/notes/design/Cryptographic_Storage_Best_Practices.html
    *   **Description:** Offers practical advice on how to securely store cryptographic material, such as keys and passwords, covering encryption at rest, key separation, and protection against physical theft.

*   **OWASP Password Storage Cheat Sheet**
    *   **Type:** Cheat Sheet
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html
    *   **Description:** A concise reference for selecting appropriate hashing algorithms (e.g., Argon2, bcrypt, scrypt) and configuring their parameters to securely store user passwords in applications.

*   **CIS Controls v8: Implement Cryptographic Controls**
    *   **Type:** Security Control Framework
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** https://www.cisecurity.org/controls/
    *   **Description:** Part of the CIS Critical Security Controls, this section outlines baseline requirements for encrypting data in transit and at rest, managing cryptographic keys, and using approved algorithms to protect data integrity and confidentiality.

*   **MITRE ATT&CK: Cryptographic Mishandling**
    *   **Type:** Adversarial Tactics, Techniques, and Common Knowledge (TTP) Framework
    *   **Author/Org:** MITRE
    *   **URL:** https://attack.mitre.org/techniques/TA0043/
    *   **Description:** Maps out techniques adversaries use to exploit weak cryptography or improper key management, such as intercepting unencrypted traffic or using known weak algorithms, helping defenders understand specific cryptographic risks.

*   **SANS Institute: CryptoGraf and Cryptographic Algorithm Selection**
    *   **Type:** Training/Course Material
    *   **Author/Org:** SANS Institute
    *   **URL:** https://www.sans.org/cyber-security-resources/
    *   **Description:** While specific course slides are often behind a paywall, SANS provides public white papers and blog posts on selecting appropriate algorithms for different use cases, distinguishing between symmetric and asymmetric cryptography and hash functions.

*   **RFC 8446: The Transport Layer Security (TLS) Protocol Version 1.3**
    *   **Type:** Internet Standard (Vendor/IETF)
    *   **Author/Org:** Internet Engineering Task Force (IETF) - Often referenced by vendors like Cloudflare, Let's Encrypt
    *   **URL:** https://datatracker.ietf.org/doc/html/rfc8446
    *   **Description:** The official specification for TLS 1.3, detailing modern cryptographic handshake procedures, cipher suite recommendations, and security improvements over previous versions, essential for understanding secure communications.

*   **Let's Encrypt Security Guidelines**
    *   **Type:** Operational Guide (Vendor)
    *   **Author/Org:** Let's Encrypt (ISRG)
    *   **URL:** https://letsencrypt.org/docs/security-guidelines/
    *   **Description:** Provides practical guidance on managing TLS certificates, including key rotation, revocation processes, and using modern cryptographic algorithms (RSA 2048-bit or ECDSA P-256) for domain-validated certificates.

*   **Cloudflare Cryptography Best Practices**
    *   **Type:** Technical Documentation (Vendor)
    *   **Author/Org:** Cloudflare
    *   **URL:** https://developers.cloudflare.com/fundamentals/guides/ssl/
    *   **Description:** Vendor-specific documentation covering how to configure SSL/TLS settings, manage certificate lifecycles, and enforce strong cryptographic policies within the Cloudflare ecosystem, including HSTS and cipher suite configurations.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
