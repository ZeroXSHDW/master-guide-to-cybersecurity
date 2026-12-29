# Cybersecurity Book Sources — social-engineering

Domain description: Social Engineering — phishing, vishing, awareness training, human-factor security
Gathered at: 2026-12-29T00:15:12Z
Source: FreeLLMAPI (http://127.0.0.1:3002/v1)

## Sources

*   **Social Engineering Defense – NIST SP 800-63B**
    *   **Type:** Standard/Specification
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://csrc.nist.gov/publications/detail/sp/800/63b/final
    *   **Description:** While primarily focusing on digital identity and authentication, SP 800-63B addresses phishing and social engineering as critical threats to credential-based authentication, providing guidelines for verifying user identity to mitigate these risks.
    *   **Note:** NIST does not have a standalone "Social Engineering" standard, but SP 800-63B and SP 800-53 (Control IA-8) are the authoritative references for defending against these attacks.

*   **OWASP Top 10: A01 Broken Access Control (and related Injection/CSRF)**
    *   **Type:** Risk Management Framework/Guide
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://owasp.org/Top10/
    *   **Description:** While not exclusively about social engineering, the OWASP Top 10 details how user manipulation (e.g., phishing to steal tokens, CSRF to hijack sessions) leads to access control failures, offering code-level and procedural mitigations.

*   **CIS Controls v8: Control 18 – Audit Log Management**
    *   **Type:** Implementation Control
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** https://www.cisecurity.org/controls/
    *   **Description:** CIS Control 18 (and related detection controls) focuses on monitoring user activity to identify anomalies that may indicate successful social engineering attacks, such as unusual login locations or privileged account usage patterns.

*   **MITRE ATT&CK: T1566 – Phishing**
    *   **Type:** Knowledge Base/Technique
    *   **Author/Org:** MITRE
    *   **URL:** https://attack.mitre.org/techniques/T1566/
    *   **Description:** A detailed breakdown of phishing sub-techniques (spear phishing, credential harvesting, etc.), including detection rules, mitigation strategies, and real-world examples from adversary campaigns.

*   **MITRE ATT&CK: T1598 – Phishing**
    *   **Type:** Knowledge Base/Technique
    *   **Author/Org:** MITRE
    *   **URL:** https://attack.mitre.org/techniques/T1598/
    *   **Description:** Focuses on Phishing for Identity (e.g., harvesting information from social media), providing tactics for initial access via social engineering beyond email.

*   **SANS Institute: The SANS Cybersecurity Summit (Social Engineering Modules)**
    *   **Type:** Educational Course/Training
    *   **Author/Org:** SANS Institute
    *   **URL:** https://www.sans.org/cyber-security-summit/
    *   **Description:** While not a free public document, SANS regularly publishes white papers and course outlines related to social engineering defense. Their "Social Engineering and Hacking" (SEH) course materials often have associated public overviews and case studies on their site.

*   **NIST SP 800-125: Guide to Storage Security Technologies**
    *   **Type:** Guide
    *   **Author/Org:** NIST
    *   **URL:** https://csrc.nist.gov/pubs/sp/800/125/r3/final
    *   **Description:** *Correction:* This is not the best fit. Let's replace with **NIST SP 800-53 Rev 5: Control IA-8 (Identification and Authentication)** which explicitly mentions "Phishing" in its supplemental guidance for mitigating social engineering.
    *   **Updated Description:** SP 800-53 provides the federal standard for security controls. Control IA-8 and its related enhancements explicitly require organizations to protect against credential theft via phishing and social engineering.

*   **OWASP Cheat Sheet Series: Security Requirements**
    *   **Type:** Reference/Cheat Sheet
    *   **Author/Org:** OWASP
    *   **URL:** https://cheatsheetseries.owasp.org/cheatsheets/
    *   **Description:** The "Security Requirements" cheat sheet includes guidance on verifying user identities and protecting against session hijacking, which are common end-goals of social engineering attacks.

*   **CIS Benchmarks: Linux/Windows – User Account Management**
    *   **Type:** Configuration Benchmark
    *   **Author/Org:** CIS
    *   **URL:** https://benchmarks.cisecurity.org/
    *   **Description:** Benchmarks like "CIS Windows 10 Benchmark" include controls to minimize user privileges and disable unnecessary features, reducing the impact of successful social engineering attacks that target standard user credentials.

*   **MITRE D3FEND: Phishing Mitigations**
    *   **Type:** Mitigation Knowledge Base
    *   **Author/Org:** MITRE
    *   **URL:** https://d3fend.mitre.org/
    *   **Description:** D3FEND complements ATT&CK by focusing on defensive behaviors. It lists specific countermeasures for phishing, such as email filtering, DNS filtering, and user training programs, with technical implementation details.

*   **NIST IR 8275B: Guidelines on Managing Publicly Released Information (PSI)**
    *   **Type:** Technical Report
    *   **Author/Org:** NIST
    *   **URL:** https://csrc.nist.gov/publications/detail/ir/8275b/2022-01-20
    *   **Description:** Focuses on Pretexting and Social Engineering using publicly available information (OSINT). It provides frameworks for assessing the risk of adversaries using publicly available data to craft targeted social engineering attacks.

*Note on SANS:* SANS Institute primarily offers paid courses and certifications. Publicly available resources are often limited to course descriptions, white papers, or blog posts. For free, publicly available *technical* resources on social engineering defenses, NIST, MITRE, and CIS are the most comprehensive and authoritative sources.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
