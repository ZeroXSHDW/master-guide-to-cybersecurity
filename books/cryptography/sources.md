# Cybersecurity Book Sources — cryptography

Domain description: Cryptography — encryption, hashing, PKI, TLS/SSL, digital signatures, key management
Gathered at: 2026-12-29T00:08:36Z
Source: FreeLLMAPI (http://127.0.0.1:3002/v1)

## Sources

*   **Title:** SP 800-57 Part 1: Recommendation for Key Management
    *   **Type:** Standard/Guide
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://csrc.nist.gov/publications/detail/sp/800-57/rev-1/final
    *   **Description:** Provides a comprehensive framework for the management of cryptographic keys across their lifecycle, including key generation, distribution, storage, and destruction, which is fundamental to secure cryptographic implementation.

*   **Title:** FIPS 140-3 Security Requirements for Cryptographic Modules
    *   **Type:** Federal Information Processing Standard
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://csrc.nist.gov/publications/detail/fips/140/3/final
    *   **Description:** Defines the security requirements for cryptographic modules, which are the building blocks for secure systems. It specifies validation requirements and is essential for organizations deploying certified cryptographic products.

*   **Title:** OWASP Cryptographic Storage Cheat Sheet
    *   **Type:** Cheat Sheet
    *   **Author/Org:** The Open Web Application Security Project (OWASP)
    *   **URL:** https://cheatsheets.owasp.org/cheatsheet/Cryptographic_Storage_Cheat_Sheet
    *   **Description:** Offers practical guidance on how to securely store cryptographic secrets and keys, emphasizing the use of Hardware Security Modules (HSMs) and avoiding hard-coded secrets in application code.

*   **Title:** OWASP Password Storage Cheat Sheet
    *   **Type:** Cheat Sheet
    *   **Author/Org:** The Open Web Application Security Project (OWASP)
    *   **URL:** https://cheatsheets.owasp.org/cheatsheet/Password_Storage_Cheat_Sheet
    *   **Description:** Provides detailed recommendations for the secure storage of user passwords, including the selection of appropriate memory-hard password hashing functions (e.g., bcrypt, scrypt, Argon2) and the use of salt.

*   **Title:** CIS Benchmark: Cryptographic Algorithms
    *   **Type:** Benchmark/Configuration Guide
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** https://www.cisecurity.org/cis-benchmarks
    *   **Description:** While CIS benchmarks vary by operating system, their cryptographic sections provide specific configuration controls to disable weak algorithms (e.g., RC4, DES, MD5) and enforce strong, approved cryptographic protocols on servers and endpoints.

*   **Title:** MITRE ATT&CK Technique: T1557 - Adversary Infiltration
    *   **Type:** Threat Intelligence/Technique
    *   **Author/Org:** MITRE Corporation
    *   **URL:** https://attack.mitre.org/techniques/T1557
    *   **Description:** Although not exclusively a cryptography guide, this MITRE ATT&CK page details techniques adversaries use to infiltrate networks, which often involve the interception or manipulation of encrypted communications, helping defenders understand the attack surface for cryptographic implementations.

*   **Title:** SANS Research Paper: "The State of Cryptography in the Enterprise"
    *   **Type:** Research Paper/Report
    *   **Author/Org:** SANS Institute
    *   **URL:** https://www.sans.org/white-papers/
    *   **Description:** SANS regularly publishes white papers and reports that analyze current enterprise cryptography practices, identifying common misconfigurations, the shift to post-quantum cryptography, and best practices for integrating crypto into broader security strategies.

*   **Title:** AWS KMS (Key Management Service) User Guide
    *   **Type:** Official Vendor Documentation
    *   **Author/Org:** Amazon Web Services (AWS)
    *   **URL:** https://docs.aws.amazon.com/kms/latest/userguide/kms-overview.html
    *   **Description:** Provides a thorough overview of how to manage cryptographic keys in the AWS cloud, including key hierarchies, key policies, and how to use KMS to encrypt and decrypt data, serving as a model for cloud-based key management.

*   **Title:** HashiCorp Vault Architecture and Concepts
    *   **Type:** Official Vendor Documentation
    *   **Author/Org:** HashiCorp
    *   **URL:** https://developer.hashicorp.com/vault/docs/concepts
    *   **Description:** Explains the core concepts of dynamic secret generation, secret leasing, and audit logs in HashiCorp Vault, a widely used open-source tool for securely managing and distributing secrets and cryptographic keys in dynamic environments.

*   **Title:** NIST Post-Quantum Cryptography (PQC) Standardization
    *   **Type:** Standard/Announcement
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://csrc.nist.gov/Projects/post-quantum-cryptography/selected-algorithms
    *   **Description:** Details the process and selected algorithms for post-quantum cryptography, which is critical for long-term data security as quantum computers threaten to break current asymmetric cryptographic schemes like RSA and Elliptic Curve Cryptography.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
