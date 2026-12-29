# Cybersecurity Book Sources — digital-forensics

Domain description: Digital Forensics — disk/memory/network forensics, chain of custody, evidence analysis
Gathered at: 2026-12-29T00:32:07Z
Source: FreeLLMAPI (http://127.0.0.1:3002/v1)

## Sources

*   **NIST Special Publication 800-86: Guide to Forensic Data Collection for Digital Evidence**
    *   **Type:** Federal Standard / Publication
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-86.pdf](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-86.pdf)
    *   **Description:** This document provides detailed guidance on forensic data collection, including media preservation, acquisition, and documentation, serving as a foundational reference for establishing legally defensible digital forensic procedures.

*   **MITRE ATT&CK Framework (Digital Forensics & Incident Response)**
    *   **Type:** Threat Intelligence / Adversarial Tactics
    *   **Author/Org:** MITRE Corporation
    *   **URL:** [https://attack.mitre.org/](https://attack.mitre.org/)
    *   **Description:** While primarily a threat knowledge base, MITRE ATT&CK is critical for digital forensics as it provides the "TTPs" (Tactics, Techniques, and Procedures) used by adversaries. Forensics practitioners use it to correlate findings with known attack behaviors and prioritize artifacts.

*   **CIS Controls v8: Controlled Use of End User Privileges**
    *   **Type:** Best Practice / Control Framework
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** [https://www.cisecurity.org/controls](https://www.cisecurity.org/controls)
    *   **Description:** The CIS Controls provide a risk-based approach to information security. Forensic teams use these controls to identify misconfigurations and privilege abuse during post-incident investigations, particularly focusing on account management and system hardening.

*   **OWASP Web Security Testing Guide (DAST) & OWASP Application Security Verification Standard (ASVS)**
    *   **Type:** Testing Methodology / Standard
    *   **Author/Org:** OWASP Foundation
    *   **URL:** [https://owasp.org/www-project-web-security-testing-guide/](https://owasp.org/www-project-web-security-testing-guide/)
    *   **Description:** When investigating web-based incidents, forensic analysts rely on OWASP standards to understand application vulnerabilities, session handling, and data flows. This helps in determining the root cause of data breaches or unauthorized access at the application layer.

*   **SANS DFIR (Digital Forensics and Incident Response) Training Materials / DFIRIR Blog**
    *   **Type:** Training / Professional Development
    *   **Author/Org:** SANS Institute
    *   **URL:** [https://www.sans.org/white-papers/](https://www.sans.org/white-papers/)
    *   **Description:** SANS offers numerous whitepapers and course summaries focused on DFIR. Their "Forensic Science" and "Incident Response" resources are widely cited for advanced techniques in memory forensics, network traffic analysis, and legal admissibility.

*   **Velocidrome: Memory Forensics for Malware Analysis**
    *   **Type:** Vendor Documentation / Tool
    *   **Author/Org:** Mandiant (Google)
    *   **URL:** [https://github.com/fireeye/MemoryHunter](https://github.com/fireeye/MemoryHunter)
    *   **Description:** Mandiant (formerly FireEye) provides open-source tools and documentation for memory analysis. This resource is essential for advanced forensic analysis of volatile data, such as identifying malware persistence and extracting secrets from RAM.

*   **Microsoft Defender Threat Intelligence Documentation**
    *   **Type:** Vendor Documentation / Platform
    *   **Author/Org:** Microsoft
    *   **URL:** [https://learn.microsoft.com/en-us/defender-threat-intelligence/](https://learn.microsoft.com/en-us/defender-threat-intelligence/)
    *   **Description:** Provides comprehensive guides on using Microsoft Defender for Endpoint data for forensic investigations. It details how to query KQL (Kusto Query Language) for hunting threats, analyzing process trees, and tracing lateral movement in enterprise environments.

*   **Elastic Security and Forensics Documentation (Elastic Observability)**
    *   **Type:** Vendor Documentation / Platform
    *   **Author/Org:** Elastic
    *   **URL:** [https://www.elastic.co/docs/en/security-observing-security/](https://www.elastic.co/docs/en/security-observing-security/)
    *   **Description:** Offers resources on integrating ELK stack (Elasticsearch, Logstash, Kibana) for security forensics. It covers building dashboards for incident response, correlating logs, and using machine learning for anomaly detection in security data.

*   **Splunk Enterprise Security User Documentation**
    *   **Type:** Vendor Documentation / Platform
    *   **Author/Org:** Splunk
    *   **URL:** [https://docs.splunk.com/Documentation/ES/latest/User/AboutEnterpriseSecurity](https://docs.splunk.com/Documentation/ES/latest/User/AboutEnterpriseSecurity)
    *   **Description:** Detailed guides on utilizing Splunk Enterprise Security for forensic analysis. It includes tutorials on creating correlation searches, investigating alerts, and exporting forensic data for deeper analysis, which is standard practice in many SOC environments.

*   **FBI Cyber Division: Digital Forensics Investigations and Tools**
    *   **Type:** Government Resource / Tool
    *   **Author/Org:** Federal Bureau of Investigation (FBI)
    *   **URL:** [https://www.fbi.gov/investigate/cyber/digital-forensics](https://www.fbi.gov/investigate/cyber/digital-forensics)
    *   **Description:** The FBI publishes lists of certified digital forensics labs and tools (like EnCase and FTK) that meet their standards. It also provides guidelines for handling electronic evidence in criminal investigations, crucial for legal compliance.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
