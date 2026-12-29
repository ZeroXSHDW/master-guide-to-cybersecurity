# Cybersecurity Book Sources — penetration-testing

Domain description: Penetration Testing — methodology, reconnaissance, exploitation, post-exploitation
Gathered at: 2026-12-29T05:24:36Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

*   **NIST SP 800-115: Technical Guide to Information Security Testing and Assessment**
    *   **Type:** Federal Standard / Technical Guide
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://csrc.nist.gov/pubs/sp/800/115/r2/final
    *   **Description:** The foundational document for government security testing in the US. It defines testing concepts, strategies, and roles (penetration testers vs. vulnerability assessors), establishing the scope and rules of engagement for authorized security assessments.

*   **OWASP Web Security Testing Guide (WSTG)**
    *   **Type:** Community Standard / Testing Guide
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://owasp.org/www-project-web-security-testing-guide/
    *   **Description:** A comprehensive, up-to-date guide on how to test web applications for security vulnerabilities. It is structured around the OWASP Testing Guide v4.2 and provides detailed procedures for identifying common web app flaws like injection, XSS, and broken access control.

*   **CIS Controls (Consolidated ISA 2023 Edition)**
    *   **Type:** Framework / Best Practices
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** https://www.cisecurity.org/controls/
    *   **Description:** While not a penetration testing methodology itself, CIS Controls are a tiered framework of 18 critical safeguards that serve as a baseline for testing. Pentesters often use these to prioritize findings and verify if client systems meet industry-standard security postures.

*   **MITRE ATT&CK Framework**
    *   **Type:** Knowledge Base / Taxonomy
    *   **Author/Org:** MITRE Corporation
    *   **URL:** https://attack.mitre.org/
    *   **Description:** A globally accessible source of information on the tactics, techniques, and procedures (TTPs) used by observed adversaries. It is the de facto standard for mapping attack paths, writing test plans, and reporting results in a standardized, enterprise-recognized format.

*   **SANS Web Application Security (WAS) and Penetration Testing (PEN-200) Course Syllabus**
    *   **Type:** Educational Curriculum / Methodology
    *   **Author/Org:** SANS Institute
    *   **URL:** https://www.sans.org/cyber-security-courses/penetration-testing-pen-200/
    *   **Description:** SANS is the industry leader in advanced security training. This public syllabus outlines their rigorous approach to penetration testing, including planning, execution, and reporting, often cited as a gold standard for professional testing workflows and lab setups.

*   **OWASP Top 10 (2021 Release)**
    *   **Type:** Document / Checklist
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://owasp.org/www-project-top-ten/
    *   **Description:** An industry-wide recognition of the most critical security risks to web applications. It acts as a mandatory starting point for any web pentest, ensuring testers systematically check for the top ten most prevalent vulnerabilities (e.g., Broken Access Control, Cryptographic Failures).

*   **NIST SP 800-53 Rev 5: Security and Privacy Controls**
    *   **Type:** Federal Standard / Control Catalog
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://csrc.nist.gov/pubs/sp/800/53/r5/final
    *   **Description:** A catalog of security controls used by the US government and private sector. Pentesters use this to map vulnerabilities found during testing to specific control failures (e.g., if a tester finds unpatched software, it maps to a control weakness in SA-11, Patching).

*   **OWASP Mobile Security Testing Guide (MASTG)**
    *   **Type:** Testing Guide
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://github.com/OWASP/owasp-mastg
    *   **Description:** Specifically focused on mobile application security testing. It covers Android and iOS platforms, providing techniques for reverse engineering, dynamic instrumentation, and testing for mobile-specific threats like data storage and certificate pinning.

*   **SANS Attack & Defense Research (ADAR) / Blue Team Resources**
    *   **Type:** Research / Blue Teaming
    *   **Author/Org:** SANS Institute
    *   **URL:** https://www.sans.org/white-papers/
    *   **Description:** While SANS is famous for Red Team (attacker) training, their whitepapers and resources on Blue Team (defender) operations are crucial. Pentesters use these to understand how their attacks will be detected by modern SIEMs and EDRs, helping them develop better evasion techniques and report on detection gaps.

*   **Microsoft Threat and Vulnerability Intelligence (TVI) Portal**
    *   **Type:** Vendor Documentation / Intelligence
    *   **Author/Org:** Microsoft
    *   **URL:** https://www.microsoft.com/en-us/security/developer
    *   **Description:** Official vendor documentation and intelligence from Microsoft, the dominant OS in enterprise environments. It provides detailed guidance on vulnerability detection, patch management, and specific security features (like Defender for Endpoint) that pentesters must configure, bypass, or test in controlled lab environments.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
