# Cybersecurity Book Sources — social-engineering

Domain description: Social Engineering — phishing, vishing, awareness training, human-factor security
Gathered at: 2026-12-29T02:28:33Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

Here are 10 publicly available cybersecurity resources focused on social engineering, sourced from NIST, OWASP, CIS, MITRE, SANS, and official vendor documentation.

*   **NIST SP 800-63B: Digital Identity Guidelines: Authentication and Lifecycle Management**
    *   **Type:** Federal Standard / Publication
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-63B.pdf](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-63B.pdf)
    *   **Description:** While primarily an identity authentication standard, Section 5.1.1 and related guidance explicitly address the risks of social engineering attacks against password-based authentication and advise on implementing multifactor authentication to mitigate these human-vector threats.

*   **OWASP ASVS (Application Security Verification Standard)**
    *   **Type:** Industry Standard / Framework
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** [https://owasp.org/www-project-application-security-verification-standard/](https://owasp.org/www-project-application-security-verification-standard/)
    *   **Description:** This standard provides verification requirements for application security. It includes specific control points regarding social engineering, such as ensuring that authentication mechanisms are not susceptible to manipulation and that user sessions are properly managed to prevent session hijacking facilitated by social tactics.

*   **CIS Controls v8: Control 6 (Data Recovery)**
    *   **Type:** Cybersecurity Control Framework
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** [https://cisecurity.org/cis-controls](https://cisecurity.org/cis-controls)
    *   **Description:** While CIS Controls are technical, Control 6 (Backup and Recovery) is critical for social engineering resilience. If an attacker uses social engineering to delete data or encrypt files (ransomware), robust, isolated backups are the primary mitigation strategy to recover without paying the attacker.

*   **MITRE ATT&CK® Framework: Initial Access - Phishing**
    *   **Type:** Threat Intelligence / Matrix
    *   **Author/Org:** MITRE Corporation
    *   **URL:** [https://attack.mitre.org/techniques/T1566/](https://attack.mitre.org/techniques/T1566/)
    *   **Description:** This page details the "Phishing" technique (T1566) and its sub-techniques (Spear Phishing Attachment, Link, etc.). It maps the specific adversarial behaviors and tactics used to compromise initial access through social engineering, providing a structured view for defense.

*   **SANS Institute: Social Engineering Red Team Playbook**
    *   **Type:** Technical Report / Playbook
    *   **Author/Org:** SANS Institute
    *   **URL:** [https://www.sans.org/white-papers/39914/social-engineering-red-team-playbook/](https://www.sans.org/white-papers/39914/social-engineering-red-team-playbook/)
    *   **Description:** A detailed playbook that outlines how to conduct social engineering assessments, including pre-assessment planning, attack vectors (phishing, pretexts), and measurement. It provides a practical framework for understanding how social engineering is executed in the wild.

*   **Cisco Security Advisory: Social Engineering and Phishing Threats**
    *   **Type:** Vendor Documentation / Advisory
    *   **Author/Org:** Cisco
    *   **URL:** [https://www.cisco.com/security](https://www.cisco.com/security)
    *   **Description:** Cisco regularly issues advisories and blog posts detailing specific social engineering campaigns targeting their products or users (e.g., fake software update emails). Their security blog provides case studies and indicators of compromise (IoCs) related to ongoing social engineering threats.

*   **Microsoft Threat Intelligence: Social Engineering Attacks**
    *   **Type:** Vendor Blog / Threat Report
    *   **Author/Org:** Microsoft
    *   **URL:** [https://www.microsoft.com/en-us/security/blog/](https://www.microsoft.com/en-us/security/blog/)
    *   **Description:** The Microsoft Security Blog frequently publishes detailed analyses of recent social engineering campaigns, such as typosquatting, fake IT helpdesk calls, and spear-phishing emails targeting enterprise users. These reports provide real-world examples and recommended mitigations.

*   **OWASP Web Security Testing Guide: Authentication Testing**
    *   **Type:** Technical Guide
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** [https://owasp.org/www-project-web-security-testing-guide/](https://owasp.org/www-project-web-security-testing-guide/)
    *   **Description:** The "Authentication Testing" section covers how to test for vulnerabilities that can be exploited via social engineering, such as weak password reset mechanisms or session fixation. It guides security testers on how to validate that the application's auth flows are not easily manipulated by an attacker who has gained social access.

*   **CIS Benchmark: Windows 10/11**
    *   **Type:** Configuration Benchmark
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** [https://benchmarks.cisecurity.org/](https://benchmarks.cisecurity.org/)
    *   **Description:** Specific benchmarks for operating systems include recommendations to disable unused services and configure audit policies. While not exclusively about social engineering, hardening systems according to CIS benchmarks reduces the impact of a successful social engineering attack (e.g., credential theft) by minimizing the attacker's ability to move laterally or maintain persistence.

*   **NIST IR 8321: A Guide for Improving Critical Cybersecurity Practices**
    *   **Type:** NIST Special Publication / Guide
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://csrc.nist.gov/publications/detail/nist-ir/8321/final](https://csrc.nist.gov/publications/detail/nist-ir/8321/final)
    *   **Description:** This guide provides a high-level framework for improving cybersecurity, with dedicated sections on "Human Factors" and "Threat Management." It emphasizes the need for security awareness training and the integration of people-centric controls to mitigate social engineering risks alongside technical controls.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
