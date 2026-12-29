# Cybersecurity Book Sources — iot-ot-security

Domain description: IoT / OT Security — embedded security, SCADA, ICS, industrial control systems
Gathered at: 2026-12-29T02:18:56Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

*   **Title:** NIST SP 800-82 Rev. 2: Guide to Operational Technology (OT) Security
    *   **Type:** Technical Report / Special Publication
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://csrc.nist.gov/pubs/sp/800/82/r2/final
    *   **Short Description:** The primary U.S. government standard for securing Operational Technology environments. It provides a framework for assessing, mitigating, and monitoring cyber risks specific to OT systems, including ICS and IIoT devices, within the context of existing IT security controls.

*   **Title:** MITRE ICS ATT&CK Matrix
    *   **Type:** Threat Matrix / Knowledge Base
    *   **Author/Org:** MITRE Corporation
    *   **URL:** https://attack.mitre.org/matrices/ICS/
    *   **Short Description:** An open knowledge base of adversary tactics, techniques, and procedures specifically observed in Operational Technology environments. It helps defenders map ICS-specific attack paths, such as manipulating PLC logic or exfiltration via HMI sessions.

*   **Title:** CIS Controls for Operational Technology (OT) v8
    *   **Type:** Security Control Framework
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** https://www.cisecurity.org/controls/
    *   **Short Description:** While CIS Controls are primarily IT-focused, the latest versions (v8) include specific "OT Applicability" profiles and implementation details. This resource guides organizations on how to apply the 18 CIS Controls to ICS/OT environments without breaking legacy protocol constraints.

*   **Title:** OWASP IoT Top 10
    *   **Type:** Risk List / Reference Guide
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://owasp.org/www-project-iot-top-10/
    *   **Short Description:** A framework that prioritizes the most critical security risks for Internet of Things applications and devices. Though focused on consumer/edge IoT, its principles regarding secure defaults, authentication, and update mechanisms are widely applied to low-resource OT endpoints.

*   **Title:** SANS White Paper: “Security Requirements for Industrial Control Systems”
    *   **Type:** Industry White Paper
    *   **Author/Org:** SANS Technology Institute
    *   **URL:** https://www.sans.org/white-papers/
    *   **Short Description:** SANS publishes various ICS-specific papers (search SANS White Paper Library for "ICS"). These often provide practical, field-tested checklists for hardening DCS/PLC environments, focusing on network segmentation and physical security of control room interfaces.

*   **Title:** NIST SP 800-133 Rev. 2: Security Considerations for Industrial Control Systems
    *   **Type:** Technical Report / Special Publication
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://csrc.nist.gov/pubs/sp/800/133/r2/final
    *   **Short Description:** A foundational document that outlines security considerations for ICS environments, including specific guidance on user access, system integrity, and the unique challenges of protecting real-time control data.

*   **Title:** Siemens Cyber Security for Industrial Operations (CISO) Documentation
    *   **Type:** Vendor Documentation
    *   **Author/Org:** Siemens AG
    *   **URL:** https://support.industry.siemens.com/cs/ww/en/view/109482521
    *   **Short Description:** Siemens provides detailed security guidelines and hardening checklists for its specific PLC and HMI products (e.g., TIA Portal). This is a critical vendor-specific resource for teams using Siemens OT infrastructure.

*   **Title:** Rockwell Automation ICS Security Guidance
    *   **Type:** Vendor Documentation / Best Practices
    *   **Author/Org:** Rockwell Automation
    *   **URL:** https://www.rockwellautomation.com/en-us/industries/ics-security.html
    *   **Short Description:** Rockwell offers dedicated security resources for their Allen-Bradley PLCs and ControlLogix platforms, including white papers on network segmentation, credential management, and secure communication protocols for OT.

*   **Title:** NIST SP 800-53 Rev. 5: Security and Privacy Controls
    *   **Type:** Control Catalog
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://csrc.nist.gov/pubs/sp/800/53/r5/final
    *   **Short Description:** While general-purpose, this is the baseline control catalog used in the US for federal systems. For IoT/OT, it is often cross-referenced with SP 800-82 to select applicable controls, particularly for access control, audit and accountability, and system and communications protection in constrained environments.

*   **Title:** OWASP IoT Device Top 10 Risks
    *   **Type:** Risk List
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://owasp.org/www-project-iot-device-top-10/
    *   **Short Description:** Specifically targets the risks associated with IoT *devices* themselves (as opposed to IoT applications). It addresses issues like insecure interfaces, lack of device authentication, and supply chain vulnerabilities, which are highly relevant to standalone OT endpoints.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
