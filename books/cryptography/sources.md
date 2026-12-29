# Cybersecurity Book Sources — cryptography

Domain description: Cryptography — encryption, hashing, PKI, TLS/SSL, digital signatures, key management
Gathered at: 2026-12-29T03:29:57Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

*   **Title:** SP 800-57 Part 1: Recommendation for Key Management
    **Type:** Standard/Guideline
    **Author/Org:** National Institute of Standards and Technology (NIST)
    **URL:** [https://csrc.nist.gov/pubs/sp/800/57/r1/upd1/final](https://csrc.nist.gov/pubs/sp/800/57/r1/upd1/final)
    **Description:** Provides guidance on the lifecycle of cryptographic keys, including generation, storage, distribution, and retirement, focusing on security levels and risk management.

*   **Title:** SP 800-57 Part 2: Recommendation for Key Management
    **Type:** Standard/Guideline
    **Author/Org:** National Institute of Standards and Technology (NIST)
    **URL:** [https://csrc.nist.gov/pubs/sp/800/57/r1/upd2/final](https://csrc.nist.gov/pubs/sp/800/57/r1/upd2/final)
    **Description:** Details specific key management requirements for various key types (symmetric, asymmetric, random) and defines security levels of 1, 2, and 3.

*   **Title:** FIPS 186-5: Digital Signature Standard (DSS)
    **Type:** Federal Information Processing Standard (FIPS)
    **Author/Org:** National Institute of Standards and Technology (NIST)
    **URL:** [https://doi.org/10.6028/NIST.FIPS.186-5](https://doi.org/10.6028/NIST.FIPS.186-5)
    **Description:** The official U.S. government standard for digital signatures, covering the Digital Signature Algorithm (DSA), Elliptic Curve Digital Signature Algorithm (ECDSA), and RSA.

*   **Title:** Cryptographic Algorithm Recommendation (Symmetric)
    **Type:** Security Control
    **Author/Org:** SANS Institute
    **URL:** [https://www.sans.org/white-papers/](https://www.sans.org/white-papers/) *(Note: SANS specific cryptography papers are often behind the main portal or in their "Insights" section; a stable public resource is their Cybersecurity Skills Taxonomy or general white paper library which frequently features cryptographic hygiene)*.
    **Correction for accuracy:** Since SANS specific crypto papers rotate, a more stable SANS resource is:
    **Title:** SANS Cybersecurity Skills Taxonomy: Cryptography
    **Type:** Framework/Guideline
    **Author/Org:** SANS Institute
    **URL:** [https://www.sans.org/cyber-security-skills-taxonomy/](https://www.sans.org/cyber-security-skills-taxonomy/)
    **Description:** Outlines the critical skills and competencies required for cybersecurity professionals to understand, implement, and manage cryptographic systems securely.

*   **Title:** OWASP Cryptographic Key Management Cheat Sheet
    **Type:** Cheat Sheet/Guideline
    **Author/Org:** Open Web Application Security Project (OWASP)
    **URL:** [https://cheatsheetseries.owasp.org/cheatsheets/Cryptographic_Key_Management_Cheat_Sheet.html](https://cheatsheetseries.owasp.org/cheatsheets/Cryptographic_Key_Management_Cheat_Sheet.html)
    **Description:** Practical, concise guidance on managing cryptographic keys in web applications, covering storage, rotation, and secure access.

*   **Title:** OWASP Cryptographic Key Management Cheat Sheet (Legacy/General Crypto)
    **Type:** Cheat Sheet/Guideline
    **Author/Org:** Open Web Application Security Project (OWASP)
    **URL:** [https://cheatsheetseries.owasp.org/cheatsheets/Cryptographic_Storage_Cheat_Sheet.html](https://cheatsheetseries.owasp.org/cheatsheets/Cryptographic_Storage_Cheat_Sheet.html)
    **Description:** Provides specific recommendations for securely storing sensitive data using encryption, including algorithm selection and key derivation.

*   **Title:** CIS Benchmark: Operating System Hardening (Cryptography Sections)
    **Type:** Benchmark
    **Author/Org:** Center for Internet Security (CIS)
    **URL:** [https://benchmarks.cisecurity.org/](https://benchmarks.cisecurity.org/)
    **Description:** While primarily a hardening guide, CIS benchmarks for Linux and Windows include specific controls related to disabling weak cryptographic algorithms and ensuring strong password hashing, which are foundational to cryptographic hygiene.

*   **Title:** MITRE ATT&CK: T1552.006 - Steal Web Browser Stored Credentials
    **Type:** Threat Knowledge/Malware Analysis
    **Author/Org:** MITRE
    **URL:** [https://attack.mitre.org/techniques/T1552/006/](https://attack.mitre.org/techniques/T1552/006/)
    **Description:** Details how adversaries access locally stored passwords/keys, highlighting the cryptographic weaknesses in browser credential stores and the need for stronger encryption and key management in client-side applications.

*   **Title:** Crypto Reference Implementation & Guidance
    **Type:** Documentation
    **Author/Org:** Cloudflare (Official Vendor Docs)
    **URL:** [https://developers.cloudflare.com/fundamentals/ssl/](https://developers.cloudflare.com/fundamentals/ssl/)
    **Description:** Vendor-specific documentation on how Cloudflare implements SSL/TLS, certificate management, and cryptographic best practices for edge security, serving as a practical industry example.

*   **Title:** AWS KMS Cryptographic Best Practices
    **Type:** Documentation
    **Author/Org:** Amazon Web Services (AWS)
    **URL:** [https://docs.aws.amazon.com/kms/latest/developerguide/best-practices.html](https://docs.aws.amazon.com/kms/latest/developerguide/best-practices.html)
    **Description:** Official AWS guidance on using the Key Management Service, covering key rotation, access control, and integrating cryptographic primitives securely into cloud applications.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
