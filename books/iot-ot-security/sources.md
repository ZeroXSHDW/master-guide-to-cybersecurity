# Cybersecurity Book Sources — iot-ot-security

Domain description: IoT / OT Security — embedded security, SCADA, ICS, industrial control systems
Gathered at: 2026-12-29T02:16:22Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

*   **NIST Internet of Things (IoT) Cybersecurity Improvement Act (CISA) Recommendations**
    *   **Type:** Government Advisory / Framework
    *   **Author/Org:** National Institute of Standards and Technology (NIST) / Cybersecurity and Infrastructure Security Agency (CISA)
    *   **URL:** https://www.nist.gov/news-events/news/2021/03/nist-releases-iot-cybersecurity-improvement-act-cisa-recommendations
    *   **Description:** This resource details the baseline requirements for IoT cybersecurity under the IoT Cybersecurity Improvement Act (ICA), providing a list of specific security requirements that manufacturers of connected devices must meet to ensure they have a baseline level of security.

*   **NIST SP 800-193: IoT Security Framework**
    *   **Type:** Special Publication / Framework
    *   **Author/Org:** NIST
    *   **URL:** https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-193.pdf
    *   **Description:** A comprehensive framework for assessing and improving IoT security. It defines a hierarchy of security requirements and guides users in creating a security profile for their specific IoT use cases, making it essential for both industrial (OT) and consumer IoT environments.

*   **OWASP IoT Security Assurance Project**
    *   **Type:** Project / Checklist / Documentation
    *   **Author/Org:** The Open Web Application Security Project (OWASP)
    *   **URL:** https://owasp.org/www-project-iot-security-assurance/
    *   **Description:** OWASP provides a set of security checklists, best practices, and resources specifically tailored for IoT device development. This includes guidelines on secure boot, data encryption, firmware updates, and supply chain security, which are critical for securing embedded systems.

*   **CIS Controls v8: Benchmark for OT/IoT Security**
    *   **Type:** Implementation Benchmark
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** https://www.cisecurity.org/controls
    *   **Description:** While primarily focused on IT, CIS Controls v8 includes specific benchmarks and controls that can be adapted for Operational Technology (OT) environments. The "CIS OT Security Benchmark" (often part of the ICS-specific documentation or derived from CIS SANS) provides a prioritized list of 18 controls for mitigating the most critical OT threats.

*   **MITRE ATT&CK: Operational Technology (OT) Matrix**
    *   **Type:** Knowledge Base / Framework
    *   **Author/Org:** MITRE
    *   **URL:** https://attack.mitre.org/matrices/enterprise/
    *   **Description:** MITRE ATT&CK provides a matrix of observed adversary tactics and techniques. The specific **OT** variant (often found under `https://attack.mitre.org/matrices/ics/` or within the ICS365 dataset) details how threat actors target industrial control systems, providing a framework for mapping threats to ICS environments.

*   **SANS ICS Security White Papers**
    *   **Type:** White Paper / Technical Article
    *   **Author/Org:** SANS Institute
    *   **URL:** https://www.sans.org/white-papers/
    *   **Description:** SANS publishes numerous free white papers specifically on ICS/OT security, including topics on Purdue Model implementation, protocol security, and threat analysis. These are highly practical resources for OT security practitioners looking for detailed technical guidance.

*   **IEC 62443 Series (Industrial Network Security)**
    *   **Type:** International Standard / Documentation
    *   **Author/Org:** International Electrotechnical Commission (IEC) / NIST
    *   **URL:** https://www.nist.gov/ics (See NIST’s ICS resources for IEC 62443 alignment)
    *   **Description:** Although NIST does not host the IEC standard directly, NIST and other bodies frequently reference IEC 62443 as the global benchmark for OT security. It provides a framework for securing industrial automation and control systems, including security levels and evaluation criteria.

*   **CISA ICS Advisory (ICSA) Archive**
    *   **Type:** Security Advisory
    *   **Author/Org:** CISA (Cybersecurity and Infrastructure Security Agency)
    *   **URL:** https://www.cisa.gov/ics
    *   **Description:** CISA publishes frequent ICS Advisories (ICSAs) that disclose vulnerabilities in specific OT vendors’ products (like Siemens, Schneider Electric, Rockwell). These advisories include detailed mitigation steps, CVE numbers, and exploit status, making them a critical source for patch management in OT environments.

*   **NIST Special Publication 800-82 Rev. 3: Guide to Industrial Control Systems (ICS) Security**
    *   **Type:** Special Publication / Guide
    *   **Author/Org:** NIST
    *   **URL:** https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-82r3.pdf
    *   **Description:** This is the definitive NIST resource for ICS security. It outlines a process for developing ICS security policies, risk management, and incident response, specifically tailored to the unique constraints of OT environments (e.g., availability over confidentiality).

*   **vendor-specific ICS Security Portals (e.g., Siemens, Schneider Electric, Rockwell)**
    *   **Type:** Official Vendor Documentation
    *   **Author/Org:** Major OT Vendors (Siemens, Schneider Electric, Rockwell Automation)
    *   **URL:**
        *   Siemens: https://industrial-sec-sys.support.industry.siemens.com/
        *   Schneider: https://www.se.com/en/ww/offer/hardware/ics-security-portal/
        *   Rockwell: https://www.rockwellautomation.com/en-us/support/security-notices/
    *   **Description:** These official vendor portals provide security notices, patch updates, and specific hardening guidelines for their respective industrial equipment. Accessing these is essential for addressing specific vulnerabilities in OT hardware and software, often before they are widely publicized.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
