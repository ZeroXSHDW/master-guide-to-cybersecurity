# Cybersecurity Book Sources — cryptography

Domain description: Cryptography — encryption, hashing, PKI, TLS/SSL, digital signatures, key management
Gathered at: 2026-12-29T03:48:59Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

Here are 10 publicly available cybersecurity resources focused on cryptography, categorized by the requested organizations:

*   **Title:** NIST SP 800-57 Part 1: Recommendation for Key Establishment Methods
    *   **Type:** Official Standard/Guidance
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://csrc.nist.gov/pubs/sp/800/57/part1/r5/final](https://csrc.nist.gov/pubs/sp/800/57/part1/r5/final)
    *   **Description:** A comprehensive publication detailing recommended practices for managing cryptographic keys, including key sizes, usage, and generation methods for asymmetric and symmetric keying material.

*   **Title:** OWASP Cryptographic Storage Cheat Sheet
    *   **Type:** Cheat Sheet/Guideline
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** [https://cheatsheetseries.owasp.org/cheatsheets/Cryptographic_Storage_Cheat_Sheet.html](https://cheatsheetseries.owasp.org/cheatsheets/Cryptographic_Storage_Cheat_Sheet.html)
    *   **Description:** Provides actionable advice on how to securely store sensitive data, focusing on the use of strong hashing algorithms (like Argon2 or bcrypt) and the proper management of salt values.

*   **Title:** CIS Benchmark: CIS Linux Benchmarks (Cryptography Section)
    *   **Type:** Security Configuration Benchmark
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** [https://www.cisecurity.org/benchmarks/linux](https://www.cisecurity.org/benchmarks/linux)
    *   **Description:** While broad, the CIS Linux benchmarks include specific controls for disabling weak cryptographic protocols (e.g., SSLv2, RC4) and enforcing strong cipher suites in system configurations.

*   **Title:** MITRE ATT&CK T1555: Credentials from Password Stores
    *   **Type:** Adversary Tactics and Techniques Matrix
    *   **Author/Org:** MITRE
    *   **URL:** [https://attack.mitre.org/techniques/T1555/](https://attack.mitre.org/techniques/T1555/)
    *   **Description:** Documents how adversaries steal encrypted passwords from various stores (like KeePass, Windows Credential Manager, or browser stores), highlighting the cryptographic protection mechanisms and their vulnerabilities.

*   **Title:** SANS CCE: Cryptographic Protocols & Standards
    *   **Type:** Reference/Training Resource
    *   **Author/Org:** SANS Institute
    *   **URL:** [https://www.sans.edu/cyber-security-programs/](https://www.sans.edu/cyber-security-programs/) *(Note: Specific deep-dive crypto courses often require enrollment, but SANS publishes public whitepapers)*
    *   **Description:** SANS provides public-facing whitepapers and research on modern cryptographic implementations, specifically looking at the transition from RSA to post-quantum cryptography and the risks of legacy protocol support.

*   **Title:** RFC 7539: ChaCha20-Poly1305
    *   **Type:** Internet Standard (IETF)
    *   **Author/Org:** IETF (Widely referenced in vendor docs)
    *   **URL:** [https://www.rfc-editor.org/rfc/rfc7539.html](https://www.rfc-editor.org/rfc/rfc7539.html)
    *   **Description:** The official specification for the ChaCha20-Poly1305 AEAD construction, a critical resource for understanding modern symmetric encryption used in TLS 1.3 and VPN protocols.

*   **Title:** Cloudflare: TLS Configuration Guidelines
    *   **Type:** Vendor Documentation/Blog
    *   **Author/Org:** Cloudflare
    *   **URL:** [https://blog.cloudflare.com/tls-1-3-performance/](https://blog.cloudflare.com/tls-1-3-performance/) & [https://www.cloudflare.com/tls/](https://www.cloudflare.com/tls/)
    *   **Description:** Cloudflare’s engineering team publishes extensive resources on implementing TLS 1.3, certificate pinning, and deprecating weak ciphers in edge computing environments.

*   **Title:** HashiCorp Vault Documentation: Sealed Secrets
    *   **Type:** Vendor Documentation
    *   **Author/Org:** HashiCorp
    *   **URL:** [https://developer.hashcorp.com/vault/docs/](https://developer.hashcorp.com/vault/docs/)
    *   **Description:** Official documentation on how to use Vault to manage cryptographic keys and secrets, detailing the encryption at rest and in transit using AES-GCM and the integration with HSMs.

*   **Title:** Mozilla SSL Configuration Generator (Algorithmic Support)
    *   **Type:** Online Tool/Guideline
    *   **Author/Org:** Mozilla
    *   **URL:** [https://ssl-config.mozilla.org/](https://ssl-config.mozilla.org/)
    *   **Description:** A widely used reference tool that recommends specific cryptographic cipher suites, key exchange algorithms, and TLS versions based on security levels (Modern, Intermediate, Old).

*   **Title:** NIST FIPS 140-2 / 140-3 Documentation
    *   **Type:** Federal Information Processing Standard
    *   **Author/Org:** NIST / CAVP
    *   **URL:** [https://csrc.nist.gov/projects/cryptographic-module-validation-program](https://csrc.nist.gov/projects/cryptographic-module-validation-program)
    *   **Description:** The authoritative source for understanding the security requirements and validation processes for cryptographic modules, essential for anyone implementing or procuring cryptographic hardware/software.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
