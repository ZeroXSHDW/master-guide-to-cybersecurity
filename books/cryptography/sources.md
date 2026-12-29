# Cybersecurity Book Sources — cryptography

Domain description: Cryptography — encryption, hashing, PKI, TLS/SSL, digital signatures, key management
Gathered at: 2026-12-29T03:39:30Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

Here are 10 publicly available cybersecurity resources focused on cryptography, featuring guidelines and documentation from NIST, OWASP, CIS, SANS, and major vendors.

*   **Title:** NIST Special Publication 800-57 Part 1: Recommended Key Management Practices
    *   **Type:** Government Publication / Standard
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://csrc.nist.gov/pubs/sp/800/57/part1/r4/upd1/final](https://csrc.nist.gov/pubs/sp/800/57/part1/r4/upd1/final)
    *   **Description:** Provides a framework for managing cryptographic keys, including key generation, distribution, storage, and destruction. It is a critical resource for understanding the lifecycle of keys in enterprise environments.

*   **Title:** NIST SP 800-63-4: Digital Identity Guidelines
    *   **Type:** Government Publication / Standard
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-63-4.pdf](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-63-4.pdf)
    *   **Description:** While broader than just cryptography, this document heavily influences how cryptographic proofs (like digital signatures and biometrics) are used for identity proofing and authentication levels.

*   **Title:** OWASP Cryptographic Storage Cheat Sheet
    *   **Type:** Technical Guide / Cheat Sheet
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** [https://cheatsheetseries.owasp.org/cheatsheets/Cryptographic_Storage_Cheat_Sheet.html](https://cheatsheetseries.owasp.org/cheatsheets/Cryptographic_Storage_Cheat_Sheet.html)
    *   **Description:** Offers practical advice on storing cryptographic material securely, focusing on protecting keys, certificates, and secrets in development and production environments.

*   **Title:** OWASP Password Storage Cheat Sheet
    *   **Type:** Technical Guide / Cheat Sheet
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** [https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html](https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html)
    *   **Description:** Details best practices for password storage, including the use of adaptive hashing algorithms (like bcrypt, Argon2), salting, and protecting against brute-force attacks.

*   **Title:** CIS Controls v8: Protect the Platform (Control 4)
    *   **Type:** Implementation Framework
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** [https://www.cisecurity.org/controls](https://www.cisecurity.org/controls)
    *   **Description:** The CIS Controls include specific sub-controls for ensuring the use of modern cryptographic algorithms and disabling legacy or weak ciphers on systems and networks.

*   **Title:** SANS Institute: Cryptography and Security Course Materials
    *   **Type:** Educational Resource / Whitepaper
    *   **Author/Org:** SANS Institute
    *   **URL:** [https://www.sans.org/cyber-security-courses/](https://www.sans.org/cyber-security-courses/)
    *   **Description:** SANS offers various free introductory whitepapers and course summaries related to cryptographic protocols, PKI, and applied cryptography for security engineers.

*   **Title:** MITRE ATT&CK: Credential Access Techniques
    *   **Type:** Knowledge Base / Framework
    *   **Author/Org:** MITRE
    *   **URL:** [https://attack.mitre.org/techniques/T1552/](https://attack.mitre.org/techniques/T1552/)
    *   **Description:** Documents how adversaries exploit weak cryptographic implementations or steal cryptographic material (keys, certificates, passwords) to achieve credential access and privilege escalation.

*   **Title:** Cloudflare: Understanding TLS and the Modern Web
    *   **Type:** Vendor Documentation / Educational Blog
    *   **Author/Org:** Cloudflare
    *   **URL:** [https://www.cloudflare.com/learning/security/glossary/what-is-tls/](https://www.cloudflare.com/learning/security/glossary/what-is-tls/)
    *   **Description:** An accessible explanation of the Transport Layer Security protocol, covering handshake processes, certificate validation, and common misconfigurations from an infrastructure provider’s perspective.

*   **Title:** HashiCorp Vault: Secrets Management Documentation
    *   **Type:** Vendor Documentation
    *   **Author/Org:** HashiCorp
    *   **URL:** [https://developer.hashicorp.com/vault/docs/concepts/secrets](https://developer.hashicorp.com/vault/docs/concepts/secrets)
    *   **Description:** Details how to use encryption at rest and in transit for sensitive data, providing practical examples of dynamic secret generation and cryptographic key management in cloud-native environments.

*   **Title:** OpenSSL: The Cryptography Toolkit (Documentation)
    *   **Type:** Software Documentation
    *   **Author/Org:** Open Source Initiative / OpenSSL Project
    *   **URL:** [https://www.openssl.org/docs/](https://www.openssl.org/docs/)
    *   **Description:** The official API reference and man pages for the widely-used OpenSSL library, essential for developers who need to understand the specific functions available for cryptographic operations and the pitfalls of their use.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
