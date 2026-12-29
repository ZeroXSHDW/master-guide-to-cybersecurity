# Cybersecurity Book Sources — iot-ot-security

Domain description: IoT / OT Security — embedded security, SCADA, ICS, industrial control systems
Gathered at: 2026-12-29T03:11:14Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

Here are 10 publicly available cybersecurity resources focusing on IoT/OT security, selected from NIST, OWASP, CIS, MITRE, SANS, and official vendor documentation.

### Publicly Available IoT/OT Security Resources

*   **Title:** NIST Framework for Improving Critical Infrastructure Cybersecurity (NIST CSF 2.0)
    *   **Type:** Framework / Standard
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://www.nist.gov/cyberframework](https://www.nist.gov/cyberframework)
    *   **Description:** While broader than just OT, NIST CSF provides the foundational governance and risk management functions (Identify, Protect, Detect, Respond, Recover) essential for securing critical infrastructure and industrial control systems.

*   **Title:** NIST IR 8421: Industrial Control System Security Guidance
    *   **Type:** Technical Report / Guidance
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://nvlpubs.nist.gov/nistpubs/Legacy/SP/nistspecialpublication80082r2.pdf](https://nvlpubs.nist.gov/nistpubs/Legacy/SP/nistspecialpublication80082r2.pdf) *(Note: NIST SP 800-82 Rev 2 is the primary standard for ICS; IR 8421 provides additional context)*
    *   **Description:** Provides detailed security guidance for securing industrial control systems (ICS), including network segmentation, patch management, and monitoring specific to OT environments.

*   **Title:** OWASP Internet of Things (IoT) Security Verification Standard (IoTSVS)
    *   **Type:** Standard / Checklist
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** [https://owasp.org/www-project-iot-security/](https://owasp.org/www-project-iot-security/)
    *   **Description:** A comprehensive set of security requirements and verification checks for IoT devices, covering hardware, software, communication, and physical security aspects.

*   **Title:** MITRE ATT&CK for Industry (OT/ICS)
    *   **Type:** Knowledge Base / Framework
    *   **Author/Org:** MITRE Corporation
    *   **URL:** [https://attack.mitre.org/industries/ics/](https://attack.mitre.org/industries/ics/)
    *   **Description:** An adaptation of the MITRE ATT&CK® framework that maps adversary tactics and techniques specifically to Operational Technology (OT) and Industrial Control System (ICS) environments, helping defenders understand threat actor behavior in industrial settings.

*   **Title:** CIS Controls (Version 8) – Specific to IoT/OT
    *   **Type:** Best Practice Framework
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** [https://www.cisecurity.org/controls](https://www.cisecurity.org/controls)
    *   **Description:** Although primarily IT-focused, CIS Controls v8 includes specific implementation guidance for IoT devices in "Control 11 (Secure Data)" and "Control 13 (Secure Configuration)." Many organizations use CIS benchmarks to secure the IT/OT convergence layer.

*   **Title:** SANS ICS Security Blog & White Papers
    *   **Type:** White Papers / Article Series
    *   **Author/Org:** SANS Institute
    *   **URL:** [https://www.sans.org/white-papers/](https://www.sans.org/white-papers/) *(Search for "ICS" or "OT")*
    *   **Description:** SANS offers a wide array of public white papers and blog posts detailing OT security challenges, such as the "ICS Security Maturity Model" and specific incident reports that illustrate real-world threats to SCADA and DCS systems.

*   **Title:** IEC 62443 (Industrial Communications Networks – Security)
    *   **Type:** International Standard
    *   **Author/Org:** International Electrotechnical Commission (IEC) / ISA
    *   **URL:** [https://webstore.iec.ch/publication/23136](https://webstore.iec.ch/publication/23136)
    *   **Description:** The leading global standard for security in automation and control networks. While not a "free" document, IEC publishes summaries and related white papers that explain the core concepts of Zone and Conduit architecture, which is the de-facto model for modern OT segmentation.

*   **Title:** Siemens White Paper: Industrial Cybersecurity for Plant & Network
    *   **Type:** Vendor Guidance / White Paper
    *   **Author/Org:** Siemens AG
    *   **URL:** [https://w1.siemens.com/ipcsupport/sisweb/](https://w1.siemens.com/ipcsupport/sisweb/) *(Search for "Industrial Cybersecurity")*
    *   **Description:** Siemens provides extensive public documentation on securing their own ICS products and the surrounding infrastructure. Their "Proactive Security" concept outlines layered security models (STIGs) for OT environments.

*   **Title:** Microsoft ICS Security Resources
    *   **Type:** Vendor Documentation / Blog
    *   **Author/Org:** Microsoft
    *   **URL:** [https://learn.microsoft.com/en-us/security/compliance/microsoft-security-compliance-for-industrial-control-systems](https://learn.microsoft.com/en-us/security/compliance/microsoft-security-compliance-for-industrial-control-systems)
    *   **Description:** Microsoft offers specific guidance on securing Windows-based OT environments, including ICS-specific security compliance checklists, known vulnerabilities affecting ICS devices, and integration with Microsoft Defender for Industrial Automation.

*   **Title:** ICS-CERT (CISA) Industrial Cyber Security Advisories
    *   **Type:** Advisories / Guidance
    *   **Author/Org:** U.S. Cybersecurity & Infrastructure Security Agency (CISA)
    *   **URL:** [https://www.cisa.gov/ics](https://www.cisa.gov/ics)
    *   **Description:** CISA’s ICS-CERT division publishes regular alerts and advisories regarding specific vulnerabilities in ICS components (e.g., PLCs, HMI, RTUs). It is the primary source for government-mandated security guidance for critical infrastructure in the US.

*   **Title:** OWASP Industrial Internet of Things (IIoT) Checklist
    *   **Type:** Checklist / Guidance
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** [https://github.com/OWASP/IoTSVS](https://github.com/OWASP/IoTSVS)
    *   **Description:** A more granular, open-source checklist derived from the IoTSVS, specifically tailored for the "Industrial" IoT sector, focusing on connectivity, data integrity, and physical device security in manufacturing and energy sectors.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
