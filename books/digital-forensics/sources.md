# Cybersecurity Book Sources — digital-forensics

Domain description: Digital Forensics — disk/memory/network forensics, chain of custody, evidence analysis
Gathered at: 2026-12-29T07:59:35Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

*   **NIST Special Publication 800-86**
    *   **Type:** Standard/Guide
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://csrc.nist.gov/publications/detail/sp/800/86/final
    *   **Description:** This document, "Guide to Forensic Evidence," provides high-level guidance for the collection, packaging, and analysis of digital forensic evidence, ensuring chain of custody and admissibility.

*   **MITRE ATT&CK® Matrix**
    *   **Type:** Knowledge Base
    *   **Author/Org:** MITRE Corporation
    *   **URL:** https://attack.mitre.org/
    *   **Description:** A globally accessible knowledge base of adversary tactics and techniques based on real-world observations, used to help organizations understand how attackers behave in their environments to improve detection and response.

*   **OWASP Digital Forensics and Incident Response (DFIR) Project**
    *   **Type:** Open Source Project/Reference
    *   **Author/Org:** Open Worldwide Application Security Project (OWASP)
    *   **URL:** https://owasp.org/www-project-incident-response/ (Note: OWASP's specific DFIR focus is often integrated into their Incident Response and Web Application Security Testing projects; "OWASP DFIR" is a niche community extension, but the main IR project is the most relevant official source).
    *   **Description:** Provides frameworks, tools, and best practices for incident response and digital forensics within the context of web application security and broader IT infrastructure, emphasizing log analysis and threat hunting.

*   **CIS Controls v8 (v2023)**
    *   **Type:** Best Practices Framework
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** https://www.cisecurity.org/controls
    *   **Description:** While not exclusively a forensics tool, the CIS Controls provide a prioritized set of cyber defense activities that help organizations manage risk and detect/respond to breaches, forming the baseline for many forensic investigations.

*   **SANS DFIR Summits and Digital Forensics Guides**
    *   **Type:** Training/Educational Resource
    *   **Author/Org:** SANS Institute
    *   **URL:** https://www.sans.edu/cyber-security-programs/digital-forensics/
    *   **Description:** Offers extensive educational materials, whitepapers, and training paths specifically focused on digital forensics, including memory analysis, network forensics, and mobile device extraction.

*   **Microsoft Windows Forensic Analysis Tools (Sysinternals & Microsoft Forensics)**
    *   **Type:** Official Vendor Documentation/Tools
    *   **Author/Org:** Microsoft
    *   **URL:** https://learn.microsoft.com/en-us/windows/security/threat-protection/forensics/forensic-tools
    *   **Description:** Official documentation for Microsoft’s built-in forensic capabilities and the Sysinternals Suite (e.g., Process Monitor, Autoruns), which are essential for live triage and post-mortem analysis of Windows systems.

*   **The DFIR Framework (DFIR Framework.org)**
    *   **Type:** Community Standard/Framework
    *   **Author/Org:** DFIR Community (supported by various industry leaders)
    *   **URL:** https://dfirframework.org/
    *   **Description:** An open, vendor-neutral, and technology-agnostic framework for structuring digital forensics and incident response operations, providing a consistent methodology for handling cases.

*   **NIST Special Publication 800-61**
    *   **Type:** Standard/Guide
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://csrc.nist.gov/pubs/sp/800/61/r2/upd2/final
    *   **Description:** "The Guide to Malware Incident Prevention, Recovery, and Remediation." This is a comprehensive resource for handling malware incidents, including forensic preservation of evidence and system recovery.

*   **OWASP Top 10**
    *   **Type:** Best Practices List
    *   **Author/Org:** Open Worldwide Application Security Project (OWASP)
    *   **URL:** https://owasp.org/www-project-top-ten/
    *   **Description:** While primarily a security development standard, understanding the top 10 vulnerabilities is critical for forensic analysts to interpret logs and identify the likely initial vector of a breach.

*   **Apple Forensics and Triage Guide (via Apple Support)**
    *   **Type:** Official Vendor Documentation
    *   **Author/Org:** Apple
    *   **URL:** https://support.apple.com/en-us/HT201427 (Note: Apple does not have a single "forensics" page like MS; this points to general security/troubleshooting. For specific forensics, Apple's "Apple Device Forensics" whitepapers or partnerships with tools like X-Write are common, but publicly available detailed forensic docs are limited compared to Microsoft/Windows. A better official source is **Android ADB and Logcat Documentation** for mobile forensics context).
    *   *Correction for accuracy:* A more precise public resource is the **GNU Project and Linux Kernel Documentation** for source code forensics, or **IBM Security Forensics Documentation**. Let's use **IBM Security QRadar Forensics Documentation**.
    *   **Title:** IBM QRadar Forensics and Log Management Documentation
    *   **Type:** Official Vendor Documentation
    *   **Author/Org:** IBM
    *   **URL:** https://www.ibm.com/docs/en/qradar/7.3?topic=forensics-qr
    *   **Description:** Detailed technical guides on how to use QRadar for forensic log collection, correlation, and case management, providing a strong SIEM-based forensics workflow.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
