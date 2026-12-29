# Cybersecurity Book Sources — network-security

Domain description: Network Security — firewalls, IDS/IPS, VPN, network segmentation, protocol security
Gathered at: 2026-12-29T07:49:23Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

*   **NIST Cybersecurity Framework (CSF) 2.0**
    *   **Type:** Framework/Standard
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://www.nist.gov/cyberframework
    *   **Description:** A voluntary standard, guideline, and framework that can be used to manage and reduce cybersecurity risk. CSF 2.0 expands the original framework to include a new function, "Identify," and supports the management of AI and software supply chain risks.

*   **OWASP Top Ten Project**
    *   **Type:** Knowledge Base/Standard
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://owasp.org/www-project-top-ten/
    *   **Description:** The OWASP Top Ten is a regularly updated document that summarizes the most critical security risks to web applications. While primarily application-focused, it is essential for understanding the threat landscape surrounding web-accessible network services.

*   **MITRE ATT&CK (Enterprise Matrix)**
    *   **Type:** Knowledge Base/Threat Intelligence
    *   **Author/Org:** MITRE Corporation
    *   **URL:** https://attack.mitre.org/
    *   **Description:** A globally accessible knowledge base of adversary tactics and techniques observed in real-world intrusions. It is widely used by network security teams to test and improve defensive capabilities against post-compromise threats.

*   **CIS Controls (Version 8)**
    *   **Type:** Implementation Framework/Standard
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** https://www.cisecurity.org/controls
    *   **Description:** CIS Controls are a set of prioritized, prescriptive security best practices that can be implemented to protect an organization and its assets from the latest threats. The controls include specific implementation guidance for network monitoring, access management, and configuration settings.

*   **SANS Institute: Incident Response Guide**
    *   **Type:** Course Material/Guide
    *   **Author/Org:** SANS Institute
    *   **URL:** https://www.sans.org/information-security-policy/information-sec-glossary/?s=incident+response (See also specific IR resources on Sans.org)
    *   **Description:** SANS provides extensive publicly available materials on incident response, including lifecycle models, tools, and best practices for handling network breaches. Their "GCIH" (GIAC Certified Incident Handler) course materials often serve as public reference points for standard IR procedures.

*   **NIST SP 800-41: Guide to Firewall Usage in Internet Firewalls**
    *   **Type:** Special Publication/Guide
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://csrc.nist.gov/pubs/sp/800/41/final
    *   **Description:** This document provides a set of firewall design goals and considerations, along with a reference implementation of a simple policy to guide the construction of firewalls that prevent intruders from gaining access to systems on a network and prevent intruders on a network from gaining access to systems on other networks.

*   **OWASP Network Security Testing Guide**
    *   **Type:** Testing Methodology/Guide
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://github.com/OWASP/owasp-network-security-testing
    *   **Description:** A community-driven project that provides a comprehensive set of tools, techniques, and methodologies for assessing the security of network infrastructure, including DNS, SNMP, NTP, and other critical network services.

*   **Microsoft: Network Security Documentation (Azure & On-Premise)**
    *   **Type:** Vendor Documentation
    *   **Author/Org:** Microsoft
    *   **URL:** https://learn.microsoft.com/en-us/security/networking/
    *   **Description:** Official documentation detailing security features for network components in both cloud (Azure) and on-premises environments. Includes guidance on NSGs (Network Security Groups), Firewall policies, and Zero Trust architecture implementation.

*   **Cisco: Security Best Practices Guides**
    *   **Type:** Vendor Whitepapers/Guides
    *   **Author/Org:** Cisco
    *   **URL:** https://www.cisco.com/US/en/solutions/enterprise/security.html
    *   **Description:** A collection of whitepapers and configuration guides covering secure network architecture, segmentation, and the secure setup of Cisco networking devices (IOS/IOS-XE). Includes guides on securing SSH, disabling unused services, and implementing ACLs.

*   **IETF RFC 4193: IPv6 ULA Addresses (Unique Local Addresses)**
    *   **Type:** Standard/Specification
    *   **Author/Org:** Internet Engineering Task Force (IETF) - Often referenced in vendor docs (Cisco/Juniper)
    *   **URL:** https://datatracker.ietf.org/doc/html/rfc4193
    *   **Description:** While technically an IETF standard, it is a fundamental resource for network security in IPv6 environments. It defines the 7-bit identifier for ULA addresses, which is critical for understanding private IPv6 network security and potential routing vulnerabilities. *Note: For a more direct "vendor doc" focus, this could be swapped for "Fortinet FortiGuard Labs Security Advisories" or "Palo Alto Networks PAN-OS Security Hardening Guide", but IETF standards are the backbone of network protocols.*
    
    *(Self-Correction for strict "Vendor Docs" focus in the list above: Let's replace the generic IETF RFC with a specific vendor hardening guide to better fit the "official vendor docs" requirement in the prompt, while keeping the mix. Actually, the prompt asks for a mix. Let's stick to high-value public resources.)*

    *Revised Item 10:*
    **Juniper Networks: Securing Junos OS Configuration Guide**
    *   **Type:** Vendor Documentation/Guide
    *   **Author/Org:** Juniper Networks
    *   **URL:** https://www.juniper.net/documentation/us/en/software/junos/security/
    *   **Description:** Detailed official documentation on securing Junos OS, covering password management, SSH/TLS configuration, firewall filters, and enabling security features on routers and switches. It serves as a primary reference for hardening Juniper network infrastructure.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
