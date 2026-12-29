# Cybersecurity Book Sources — social-engineering

Domain description: Social Engineering — phishing, vishing, awareness training, human-factor security
Gathered at: 2026-12-29T01:56:21Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

Here are 10 publicly available cybersecurity resources focused on social engineering from the specified organizations. Note that most of these organizations provide frameworks and guidelines that include social engineering as a sub-category rather than a standalone "Social Engineering" guide. I have selected the most relevant general documents that cover social engineering tactics or related identity/authentication attacks.

*   **Title:** NIST Special Publication 800-63B: Digital Identity Guidelines: Authentication
    *   **Type:** Technical Standard / Guideline
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://nvlpubs.nist.gov/nistpubs/Series/NIST.SP.800-63b.pdf
    *   **Short Description:** Defines authentication levels and risk assessment. While not exclusively about social engineering, it details how human-based verification (out-of-band authentication) works and the risks of bypassing these controls through social manipulation of users or support staff.

*   **Title:** NIST Special Publication 800-63A: Digital Identity Guidelines: Enrollment and Identity Proofing
    *   **Type:** Technical Standard / Guideline
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://nvlpubs.nist.gov/nistpubs/Series/NIST.SP.800-63a.pdf
    *   **Short Description:** Covers the process of verifying identity at registration. It discusses the risks of identity fraud and social engineering during the enrollment phase, providing guidelines for robust identity proofing to prevent impersonation.

*   **Title:** OWASP Testing Guide v4.2 (Section 4.11: Business Logic Testing) & A4: Insecure Design
    *   **Type:** Security Testing Framework / Checklist
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://owasp.org/www-project-testing-guide/
    *   **Short Description:** While primarily technical, the OWASP Top 10 (A4 Insecure Design) and Testing Guide highlight how social engineering can exploit logical flaws, such as privilege escalation via impersonation or bypassing non-technical controls. The OWASP Top 10 also serves as a baseline for understanding the vulnerabilities that social engineers target.

*   **Title:** CIS Controls v8: Control 4 - Account Management
    *   **Type:** Best Practices / Control Framework
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** https://www.cisecurity.org/controls
    *   **Short Description:** Provides specific controls for managing user access. It addresses the risks of insider threats and social engineering used to gain unauthorized access or privilege, offering mitigation strategies such as least privilege and rapid de-provisioning.

*   **Title:** MITRE ATT&CK Framework: Initial Access Tactic (T1566, T1185, T1056)
    *   **Type:** Knowledge Base / Adversary Tactics and Techniques
    *   **Author/Org:** MITRE
    *   **URL:** https://attack.mitre.org/tactics/TA0001/
    *   **Short Description:** Documents known adversary techniques, including "Phishing" (T1566), "Supply Chain Compromise" (T1195), and "Spearphishing Attachment" (T1566.002). These entries directly describe social engineering methods used by threat actors for initial access.

*   **Title:** MITRE ATT&CK: Defense Evasion Tactic (T1556, T1558)
    *   **Type:** Knowledge Base / Adversary Tactics and Techniques
    *   **Author/Org:** MITRE
    *   **URL:** https://attack.mitre.org/tactics/TA0005/
    *   **Short Description:** Details techniques used to bypass protective mechanisms, which often rely on social engineering to trick users into providing credentials or executing malicious payloads (e.g., Valid Accounts: T1078). It provides a comprehensive view of how social engineering enables lateral movement and privilege escalation.

*   **Title:** SANS Top 25 Critical Security Controls (Control 3: Data Recovery) & (Control 2: Inventory)
    *   **Type:** Best Practices / Control Framework
    *   **Author/Org:** SANS Institute
    *   **URL:** https://www.sans.org/top25/
    *   **Short Description:** While focused on controls, SANS publications and the Top 25 initiative frequently reference social engineering as a primary vector for initial compromise that bypasses technical controls. This resource provides the baseline for implementing the technical and procedural safeguards that mitigate social engineering effectiveness.

*   **Title:** Microsoft Security Intelligence Report (Periodic) - Social Engineering Section
    *   **Type:** Threat Report / Industry Analysis
    *   **Author/Org:** Microsoft
    *   **URL:** https://www.microsoft.com/en-us/security/blog/category/threat-intelligence/ (Search for "Social Engineering" reports)
    *   **Short Description:** Microsoft regularly publishes threat intelligence reports analyzing top attacks, which almost always include detailed breakdowns of social engineering campaigns, including phishing kits, BEC (Business Email Compromise), and QR Code phishing (Smishing).

*   **Title:** CISA Alerts and Advisories (AA23-227A, AA23-263A, etc.)
    *   **Type:** Alert / Advisory
    *   **Author/Org:** Cybersecurity and Infrastructure Security Agency (CISA)
    *   **URL:** https://www.cisa.gov/news-events/alerts-and-advisories
    *   **Short Description:** CISA issues specific alerts on "Stop the Ransom" and "Protect Against Ransomware," which explicitly detail how ransomware groups use social engineering (phishing, vishing) to deliver initial payloads. These alerts provide real-world examples and mitigation tips.

*   **Title:** NIST Special Publication 800-121: Guide to SMS Security
    *   **Type:** Technical Standard / Guideline
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://nvlpubs.nist.gov/nistpubs/Legacy/SP/nistspecialpublication800-121.pdf
    *   **Short Description:** Although older, this guide is critical for understanding SMS-based social engineering (Smishing). It outlines the risks of SMS being used as a vector for authentication and how attackers manipulate these channels, providing a foundation for modern mobile security awareness.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
