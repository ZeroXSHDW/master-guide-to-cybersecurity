# Cybersecurity Book Sources — application-security

Domain description: Application Security — OWASP Top 10, secure coding, SAST/DAST, web/app vulns
Gathered at: 2026-12-29T03:29:41Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

Here are 10 publicly available cybersecurity resources focused on application security, drawn from NIST, OWASP, CIS, MITRE, SANS, and official vendor documentation.

*   **OWASP Top 10**
    *   **Type:** Industry Standard/Document
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://owasp.org/Top10/
    *   **Description:** A regularly updated document that outlines the top ten most critical web application security risks, including injection, broken authentication, and cross-site scripting. It serves as a foundational benchmark for developers and security teams.

*   **NIST SP 800-53 (Revision 5): Security and Privacy Controls**
    *   **Type:** Federal Standard/Document
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://csrc.nist.gov/pubs/sp/800/53/r5/final
    *   **Description:** A comprehensive catalog of security and privacy controls for federal systems. While broad, it includes specific families of controls relevant to application development, secure coding, and data protection.

*   **MITRE ATT&CK Framework**
    *   **Type:** Knowledge Base/Framework
    *   **Author/Org:** MITRE Corporation
    *   **URL:** https://attack.mitre.org/
    *   **Description:** A matrix of tactics and techniques used by threat actors. The "Application" layer and specific software behaviors are increasingly relevant for understanding post-exploitation movements within compromised application environments.

*   **CIS Controls (v8)**
    *   **Type:** Best Practices Framework
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** https://cis.asia/cis-controls/
    *   **Description:** A prioritized set of safeguards that can reduce a wide range of attacks. Control 15 (Securely Configured Applications) and Control 11 (Data Protection) specifically address application security configuration and handling.

*   **OWASP Coding Guidelines**
    *   **Type:** Technical Guidelines
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://owasp.org/www-project-coding-guidelines/
    *   **Description:** Language-specific coding guidelines (for Java, .NET, PHP, Python, etc.) that provide developers with specific examples of how to write secure code to avoid common vulnerabilities.

*   **SANS Internet Storm Center (ISC) Advisories**
    *   **Type:** Blog/Advisories
    *   **Author/Org:** SANS Technology Institute
    *   **URL:** https://isc.sans.edu/
    *   **Description:** While broader than just app sec, the ISC provides daily technical insights, incident analyses, and vulnerability assessments that often highlight application-layer exploits and misconfigurations.

*   **NIST SP 800-160: Cybersecurity for DoD Applications**
    *   **Type:** Federal Standard/Document
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://csrc.nist.gov/pubs/sp/800/160
    *   **Description:** This publication specifically addresses the full lifecycle of application security, emphasizing a "shift left" approach, secure development lifecycle (SDL) integration, and application-specific threat modeling.

*   **OWASP ZAP (Zed Attack Proxy)**
    *   **Type:** Tool/Documentation
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://www.zaproxy.org/
    *   **Description:** The official documentation and source for this free dynamic web application scanner. It is a key resource for understanding automated security testing, integration into CI/CD pipelines, and identifying low-hanging fruit in web apps.

*   **CIS Benchmarks for Web Servers (e.g., Apache/Nginx)**
    *   **Type:** Benchmark/Configuration Guide
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** https://www.cisecurity.org/benchmarks
    *   **Description:** Although hosted servers are infrastructure, these benchmarks provide specific hardening steps for the application layer (e.g., disabling unused modules, securing HTTP headers, configuring TLS versions) which directly impact application security.

*   **Microsoft Secure Coding Practices**
    *   **Type:** Vendor Documentation
    *   **Author/Org:** Microsoft
    *   **URL:** https://learn.microsoft.com/en-us/security/developer-security/
    *   **Description:** Official documentation covering secure coding for various Microsoft technologies (.NET, Azure). It includes guidelines on input validation, error handling, and protecting against common application vulnerabilities in Microsoft stacks.

*   **OWASP Testing Guide v4.2**
    *   **Type:** Testing Methodology
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://owasp.org/www-project-web-security-testing-guide/
    *   **Description:** A comprehensive reference for security testers, detailing how to test for specific weaknesses in web applications. It covers both manual testing procedures and automation integration for application security assessments.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
