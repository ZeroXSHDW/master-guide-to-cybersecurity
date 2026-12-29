# Cybersecurity Book Sources — digital-forensics

Domain description: Digital Forensics — disk/memory/network forensics, chain of custody, evidence analysis
Gathered at: 2026-12-29T00:15:21Z
Source: FreeLLMAPI (http://127.0.0.1:3002/v1)

## Sources

- **Title**: NIST Cybersecurity Framework (CSF) 2.0
  - **Type**: Standards & Frameworks
  - **Author/Org**: National Institute of Standards and Technology (NIST)
  - **URL**: https://www.nist.gov/programs-projects/cybersecurity-framework
  - **Description**: Provides a comprehensive policy-driven framework for improving the management of cybersecurity risk. While primarily for enterprise risk management, its categories for identifying and responding to incidents are foundational for organizing forensic workflows and evidence collection standards.

- **Title**: NIST SP 800-86 Guide to Forensic Tools for Network Analysis
  - **Type**: Special Publication (Guide)
  - **Author/Org**: National Institute of Standards and Technology (NIST)
  - **URL**: https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-86.pdf
  - **Description**: Details the characteristics of forensic data and how it differs from general network data. It provides guidelines for acquiring and preserving network data in a forensically sound manner, essential for digital forensics investigations involving network traffic.

- **Title**: MITRE ATT&CK Matrix
  - **Type**: Knowledge Base
  - **Author/Org**: MITRE
  - **URL**: https://attack.mitre.org/
  - **Description**: A globally accessible source of information on the tactics, techniques, and procedures observed in real-world attacks. Forensic analysts use this framework to categorize findings, understand attacker behavior, and map observed artifacts to known intrusion patterns.

- **Title**: OWASP Top 10
  - **Type**: Document / List
  - **Author/Org**: Open Web Application Security Project (OWASP)
  - **URL**: https://owasp.org/www-project-top-ten/
  - **Description**: A regularly updated list of the most critical web application security risks. While focused on web development, it is crucial for forensic examiners analyzing web-based breaches, identifying injection points, and understanding the context of web server logs and database exploits.

- **Title**: CIS Benchmarks
  - **Type**: Security Best Practices / Configuration Guidelines
  - **Author/Org**: Center for Internet Security (CIS)
  - **URL**: https://www.cisecurity.org/
  - **Description**: Provides detailed, actionable guidelines for the secure configuration of operating systems, cloud services, and applications. Forensic investigators use these benchmarks to establish a baseline of "normal" configuration, making it easier to identify anomalous changes or persistent backdoors in digital evidence.

- **Title**: SANS Institute Forensics Resources
  - **Type**: Educational Platform / Articles / Training
  - **Author/Org**: SANS Institute
  - **URL**: https://www.sans.org/forensics/
  - **Description**: Offers extensive technical articles, guides, and training curricula specifically dedicated to digital forensics and incident response. The site hosts detailed case studies and whitepapers on emerging forensic techniques, malware analysis, and memory forensics.

- **Title**: Microsoft Digital Forensic Reference
  - **Type**: Vendor Documentation / Technical Guide
  - **Author/Org**: Microsoft
  - **URL**: https://learn.microsoft.com/en-us/trusted-research/forensics/
  - **Description**: Official documentation detailing how to interpret Windows system logs, registry keys, and artifacts. It is a primary resource for Windows-based forensics, explaining internal data structures and event IDs that are critical for reconstructing user actions and system changes.

- **Title**: VMware Digital Forensics Best Practices
  - **Type**: Vendor Documentation / Whitepaper
  - **Author/Org**: VMware (Broadcom)
  - **URL**: https://docs.vmware.com/en/VMware-VSphere/index.html
  - **Description**: Provides guidance on performing forensically sound acquisition of virtual machine files (VMDK, VDI) and virtual memory dumps. It addresses specific challenges in virtualized environments, such as snapshot management and network isolation during evidence collection.

- **Title**: Apple Forensic Disk Images
  - **Type**: Vendor Documentation / Technical Note
  - **Author/Org**: Apple
  - **URL**: https://developer.apple.com/
  - **Description**: While Apple's public forensic docs are less extensive than Microsoft's, the developer documentation on file system structure (APFS) and security features (Secure Enclave) is essential for understanding how to parse Apple device data and the limitations of forensic analysis on modern macOS and iOS devices.

- **Title**: Linux Forensic Tools (The Foreman / SIFT)
  - **Type**: Open Source Tool / Documentation
  - **Author/Org**: SANS / The Foreman Project
  - **URL**: https://github.com/sans forensics or specific tool repos like The Sleuth Kit
  - **Description**: References key open-source tools like The Sleuth Kit (Tsk) and Autopsy, maintained by the forensics community. The documentation for these tools is publicly available and critical for file system analysis, metadata extraction, and log file reconstruction in Linux-based evidence.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
