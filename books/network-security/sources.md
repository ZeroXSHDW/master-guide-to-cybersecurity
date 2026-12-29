# Cybersecurity Book Sources — network-security

Domain description: Network Security — firewalls, IDS/IPS, VPN, network segmentation, protocol security
Gathered at: 2026-12-29T03:58:06Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

Here are 10 publicly available cybersecurity resources focused on network security, drawn from NIST, OWASP, CIS, MITRE, SANS, and major vendor documentation:

*   **NIST SP 800-53 Revision 5: Security and Privacy Controls for Information Systems and Organizations**
    *   **Type:** Federal Standard / Framework
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://csrc.nist.gov/pubs/sp/800/53/r5/upd1/final](https://csrc.nist.gov/pubs/sp/800/53/r5/upd1/final)
    *   **Description:** The core catalog of security controls for U.S. federal systems, including specific network boundary protection, intrusion prevention, and network monitoring controls essential for robust network security architectures.

*   **OWASP Top 10:2021**
    *   **Type:** Web Application Security Standard
    *   **Author/Org:** The Open Web Application Security Project (OWASP)
    *   **URL:** [https://owasp.org/www-project-top-ten/](https://owasp.org/www-project-top-ten/)
    *   **Description:** While primarily focused on web applications, it is critical for network security involving web services. It identifies risks like Broken Access Control and Cryptographic Failures that directly impact network-level security for web assets.

*   **CIS Network Device Benchmark (Cisco IOS)**
    *   **Type:** Security Configuration Benchmark
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** [https://www.cisecurity.org/cis-benchmarks](https://www.cisecurity.org/cis-benchmarks)
    *   **Description:** A step-by-step methodology to harden network infrastructure. This specific benchmark provides secure configuration settings for Cisco routers and switches, reducing the attack surface of the network perimeter.

*   **MITRE ATT&CK® Enterprise Matrix**
    *   **Type:** Adversary Tactic and Technique Knowledgebase
    *   **Author/Org:** MITRE Corporation
    *   **URL:** [https://attack.mitre.org/](https://attack.mitre.org/)
    *   **Description:** A globally accessible knowledge base of adversary tactics and techniques based on real-world observations. Network security teams use it to map threat intelligence, test network defenses, and identify gaps in network detection coverage (e.g., Exfiltration over C2, Cloud API Abuse).

*   **SANS Cybersecurity Awareness: Phishing and Social Engineering**
    *   **Type:** Training Course / Educational Resource
    *   **Author/Org:** SANS Institute
    *   **URL:** [https://www.sans.org/cyber-security-awareness-training/](https://www.sans.org/cyber-security-awareness-training/)
    *   **Description:** Focuses on the human element of network security. Since many network breaches begin with social engineering (phishing, vishing), this resource provides training to help employees identify and report these threats before they compromise the network.

*   **IETF RFC 7991: The Security Category of the Security Protocol (IPSec)**
    *   **Type:** Internet Standard / Protocol Specification
    *   **Author/Org:** Internet Engineering Task Force (IETF) – Referenced in Vendor Docs (e.g., Cisco, Fortinet)
    *   **URL:** [https://www.rfc-editor.org/rfc/rfc7991](https://www.rfc-editor.org/rfc/rfc7991)
    *   **Description:** A foundational document for understanding how Internet Protocol Security (IPSec) is negotiated and implemented. Crucial for engineers configuring secure site-to-site VPNs and understanding security associations in network infrastructure.

*   **NIST SP 800-115: Technical Guide to Industrial Control System (ICS) Security**
    *   **Type:** Technical Guide
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** [https://csrc.nist.gov/pubs/sp/800/115/final](https://csrc.nist.gov/pubs/sp/800/115/final)
    *   **Description:** Provides security guidance specifically for operational technology (OT) and ICS networks. It addresses the unique challenges of securing network segments that control physical infrastructure, emphasizing segmentation and monitoring without disrupting operational processes.

*   **Cisco Secure Firewall Management Center: Configuration Guide**
    *   **Type:** Vendor Documentation
    *   **Author/Org:** Cisco Systems
    *   **URL:** [https://documentation.cisco.com/](https://documentation.cisco.com/) (Search "Secure Firewall Management Center")
    *   **Description:** Official vendor documentation for configuring and managing Cisco's modern firewall and IPS/IDS solutions. Essential for network administrators to correctly deploy policies, manage threat intelligence feeds, and monitor network traffic for intrusions.

*   **SANS SEC501: Ethical Hacking and Offensive Security**
    *   **Type:** Training Course / Certification Prep
    *   **Author/Org:** SANS Institute
    *   **URL:** [https://www.sans.org/cyber-security-courses/sec501-ethical-hacking-offensive-security/](https://www.sans.org/cyber-security-courses/sec501-ethical-hacking-offensive-security/)
    *   **Description:** Teaches hands-on offensive security techniques, including network scanning, vulnerability assessment, and penetration testing. Understanding these attack vectors helps network defenders strengthen firewalls, segmentation, and monitoring.

*   **OWASP Cloud Security Guide**
    *   **Type:** Framework / Guide
    *   **Author/Org:** The Open Web Application Security Project (OWASP)
    *   **URL:** [https://cloud.owasp.org/guide/cloud-security-guide/](https://cloud.owasp.org/guide/cloud-security-guide/)
    *   **Description:** As networks extend into the cloud, this guide provides security recommendations for cloud architectures, covering topics like network access control, API security, and data protection in hybrid/multi-cloud environments.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
