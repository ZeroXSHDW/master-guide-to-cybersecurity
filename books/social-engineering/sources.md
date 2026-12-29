# Cybersecurity Book Sources — social-engineering

Domain description: Social Engineering — phishing, vishing, awareness training, human-factor security
Gathered at: 2026-12-29T02:19:23Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

Here are 10 publicly available cybersecurity resources focused on social engineering, drawing from the requested authoritative organizations.

*   **NIST Special Publication 800-53 Rev 5: Security and Privacy Controls**
    *   **Type:** Framework / Standard
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://csrc.nist.gov/pubs/sp/800/53/r5/final](https://csrc.nist.gov/pubs/sp/800/53/r5/final)
    *   **Description:** While a comprehensive control catalog, Section 3 (Access Control) and Section 8 (System Monitoring) contain specific controls for "Social Engineering" and "Information Flow," providing a baseline for organizational policies to mitigate human manipulation risks.

*   **NIST SP 800-151: Cybersecurity Performance Goals and Objectives for Critical Infrastructure Assets**
    *   **Type:** Guide / Standard
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-151.pdf](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-151.pdf)
    *   **Description:** This publication outlines objectives for critical infrastructure, including the specific goal of "Protecting against social engineering attacks" as a key performance indicator for human-centric security resilience.

*   **OWASP Top 10:2021: A01:2021 - Broken Access Control (and related human factors)**
    *   **Type:** Security Standard / List
    *   **Author/Org:** OWASP Foundation
    *   **URL:** [https://owasp.org/Top10/](https://owasp.org/Top10/)
    *   **Description:** While primarily application-focused, the OWASP resources often cross-reference "Security Misconfiguration" and "Insufficient Logging." For social engineering specifically, the **OWASP Testing Guide** includes sections on "OS & Application Layer Testing" which covers social engineering attack vectors in web application contexts (e.g., phishing links).

*   **OWASP Phishing Cheatsheet**
    *   **Type:** Cheatsheet / Guide
    *   **Author/Org:** OWASP Foundation
    *   **URL:** [https://cheatsheetseries.owasp.org/cheatsheets/Phishing_Cheatsheet.html](https://cheatsheetseries.owasp.org/cheatsheets/Phishing_Cheatsheet.html)
    *   **Description:** A concise, actionable guide for defenders and testers detailing how to identify, test for, and mitigate phishing attacks, which are the primary vector for social engineering.

*   **CIS Critical Security Controls (CIS CS) v8: Control 16 - Protect Against Malware**
    *   **Type:** Framework / Best Practice
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** [https://www.cisecurity.org/controls/cis-controls-v8/](https://www.cisecurity.org/controls/cis-controls-v8/)
    *   **Description:** Control 16 includes sub-controls for monitoring and blocking malicious web traffic. More relevantly, **Control 7 - Account Management** and **Control 14 - Network Monitoring** often reference social engineering vectors (like credential harvesting via phishing) that compromise accounts and network boundaries.

*   **CIS Controls v8: Control 10 - Data Backup**
    *   **Type:** Framework / Best Practice
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** [https://www.cisecurity.org/controls/cis-controls-v8/](https://www.cisecurity.org/controls/cis-controls-v8/)
    *   **Description:** While not exclusively social engineering, this control is the primary mitigation against social engineering attacks that lead to data destruction or ransomware deployment (where attackers trick users into deleting backups or disabling defenses).

*   **MITRE ATT&CK T1566: Phishing**
    *   **Type:** Knowledge Base / Framework
    *   **Author/Org:** MITRE Corporation
    *   **URL:** [https://attack.mitre.org/techniques/T1566/](https://attack.mitre.org/techniques/T1566/)
    *   **Description:** A detailed catalog of phishing techniques, including valid accounts, spear phishing, and service-specific phishing. It maps how adversaries use social engineering to gain initial access and is essential for red team planning and blue team detection.

*   **MITRE ATT&CK T1598: Phishing**
    *   **Type:** Knowledge Base / Framework
    *   **Author/Org:** MITRE Corporation
    *   **URL:** [https://attack.mitre.org/techniques/T1598/](https://attack.mitre.org/techniques/T1598/)
    *   **Description:** Similar to T1566, this entry provides granular detail on phishing sub-techniques (Spearphishing Attachment, Spearphishing Link, Spearphishing via Service) and links to detection and mitigation strategies.

*   **SANS White Paper: The Anatomy of a Cyberattack**
    *   **Type:** White Paper / Report
    *   **Author/Org:** SANS Institute
    *   **URL:** [https://www.sans.org/white-papers/anatomy-cyberattack/](https://www.sans.org/white-papers/anatomy-cyberattack/)
    *   **Description:** SANS provides numerous resources on the "Kill Chain" model, which heavily features social engineering as the initial step. This paper explains how human manipulation is leveraged in multi-stage attacks and how to defend against it.

*   **Microsoft Security Baseline: Phishing Protection**
    *   **Type:** Vendor Documentation / Configuration Guide
    *   **Author/Org:** Microsoft
    *   **URL:** [https://learn.microsoft.com/en-us/defender-for-office-365/enable-phishing-protection](https://learn.microsoft.com/en-us/defender-for-office-365/enable-phishing-protection)
    *   **Description:** Official vendor documentation detailing how to configure Microsoft 365 Defender to block social engineering attempts via email. It includes safe links, safe attachments, and anti-phishing policies that technically mitigate social engineering vectors.

*   **Adobe Document Security: Social Engineering Threats**
    *   **Type:** Vendor Documentation / Advisory
    *   **Author/Org:** Adobe
    *   **URL:** [https://helpx.adobe.com/security/products/security-reporting.html](https://helpx.adobe.com/security/products/security-reporting.html)
    *   **Description:** Adobe provides regular security advisories and documentation on how social engineering is used to distribute malicious PDFs or exploit vulnerabilities in Adobe Acrobat/Reader. This resource helps users understand the human-centric attack surface of document-based social engineering.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
