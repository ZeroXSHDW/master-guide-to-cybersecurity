# Cybersecurity Book Sources — cryptography

Domain description: Cryptography — encryption, hashing, PKI, TLS/SSL, digital signatures, key management
Gathered at: 2026-12-29T00:54:41Z
Source: FreeLLMAPI (http://127.0.0.1:3002/v1)

## Sources

*   **Title:** NIST Special Publication 800-131A: Guide to Cryptographic Algorithm and Key Size Transition
    *   **Type:** Federal Standard / Technical Guide
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-131A.pdf](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-131A.pdf)
    *   **Description:** This authoritative document provides guidance on the transition from legacy cryptographic algorithms (like SHA-1 and MD5) to more secure, modern standards (like SHA-2/3). It is essential for compliance and long-term security planning for any organization handling sensitive data.

*   **Title:** OWASP Cryptographic Storage Cheat Sheet
    *   **Type:** Cheat Sheet / Best Practices
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** [https://cheatsheetseries.owasp.org/cheatsheets/Cryptographic_Storage_Cheat_Sheet.html](https://cheatsheetseries.owasp.org/cheatsheets/Cryptographic_Storage_Cheat_Sheet.html)
    *   **Description:** Focused on protecting data at rest, this resource covers best practices for key management, secure hashing, and encryption storage mechanisms. It provides actionable advice for developers and security architects to prevent data leaks from databases and file systems.

*   **Title:** CIS Benchmark: NIST Special Publication 800-53
    *   **Type:** Security Control Framework / Benchmark
    *   **Author/Org:** Center for Internet Security (CIS) & NIST
    *   **URL:** [https://www.cisecurity.org/](https://www.cisecurity.org/) *(Search for "SP 800-53" benchmarks)*
    *   **Description:** While NIST 800-53 is the foundational control catalog, CIS provides industry-specific benchmark implementations of these controls. This resource helps organizations translate abstract cryptographic requirements (e.g., encryption of data in transit/rest) into specific, audit-ready technical configurations for their environment.

*   **Title:** MITRE ATT&CK: Cryptojacking
    *   **Type:** Threat Knowledge Base / Tactic
    *   **Author/Org:** MITRE
    *   **URL:** [https://attack.mitre.org/techniques/T1496/](https://attack.mitre.org/techniques/T1496/)
    *   **Description:** Although primarily focused on threat techniques, this entry and related ATT&CK matrix items illustrate how adversaries misuse cryptographic infrastructure, such as hijacking CPU cycles for mining or exploiting vulnerabilities in cryptographic libraries. It is vital for understanding the offensive side of cryptographic implementation flaws.

*   **Title:** SANS Read: 10 Things to Know About PKI
    *   **Type:** Educational Article / Read
    *   **Author/Org:** SANS Institute
    *   **URL:** [https://www.sans.org/information/10-things-to-know-about-pki/](https://www.sans.org/information/10-things-to-know-about-pki/)
    *   **Description:** A concise, accessible overview of Public Key Infrastructure (PKI), which is the backbone of secure web communications (TLS/HTTPS). It explains key components like CA, CRL, and OCSP, making it a helpful resource for IT professionals needing a refresher on how digital trust is established cryptographically.

*   **Title:** NIST SP 800-57 Part 1: Recommendation for Key Management
    *   **Type:** Federal Standard / Recommendation
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://csrc.nist.gov/pubs/sp/800/57/part1/r4/final](https://csrc.nist.gov/pubs/sp/800/57/part1/r4/final)
    *   **Description:** This is the definitive guide on managing cryptographic keys throughout their lifecycle, from generation to destruction. It details key strength, key derivation functions, and security levels, providing the necessary framework for secure key management in enterprise environments.

*   **Title:** Cloudflare Cryptography Reference
    *   **Type:** Official Vendor Documentation
    *   **Author/Org:** Cloudflare
    *   **URL:** [https://developers.cloudflare.com/fundamentals/understand-http/encryption/](https://developers.cloudflare.com/fundamentals/understand-http/encryption/)
    *   **Description:** This vendor documentation provides practical, up-to-date insights into TLS 1.3, certificate management, and encryption practices at the edge. It is particularly useful for understanding how major web infrastructure providers implement and secure cryptographic protocols in real-world, high-scale scenarios.

*   **Title:** OWASP Cryptographic Key Management Cheat Sheet
    *   **Type:** Cheat Sheet / Best Practices
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** [https://cheatsheetseries.owasp.org/cheatsheets/Cryptographic_Key_Management_Cheat_Sheet.html](https://cheatsheetseries.owasp.org/cheatsheets/Cryptographic_Key_Management_Cheat_Sheet.html)
    *   **Description:** Complements the NIST key management standard with a developer-centric perspective. It offers clear guidelines on how to securely generate, store, and rotate cryptographic keys in application code, helping to prevent common implementation errors that lead to security vulnerabilities.

*   **Title:** NIST SP 800-130: Recommendation for Cryptographic Key Generation
    *   **Type:** Federal Standard / Recommendation
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://csrc.nist.gov/pubs/sp/800/130/final](https://csrc.nist.gov/pubs/sp/800/130/final)
    *   **Description:** This resource details the standards for generating cryptographic keys, including requirements for random number generators and entropy sources. It is critical for ensuring that the foundational input to all cryptographic systems is secure and unpredictable.

*   **Title:** Let's Encrypt Documentation: Getting Started
    *   **Type:** Official Vendor Documentation
    *   **Author/Org:** Let's Encrypt (a joint project of the Electronic Frontier Foundation, ICANN, and others)
    *   **URL:** [https://letsencrypt.org/docs/](https://letsencrypt.org/docs/)
    *   **Description:** While not a cryptographic algorithm document, this resource is indispensable for understanding the deployment and automation of X.509 certificates via ACME protocol. It demonstrates practical cryptographic application, focusing on the issuance and renewal of TLS certificates, which is a core component of modern internet security.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
