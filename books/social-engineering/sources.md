# Cybersecurity Book Sources — social-engineering

Domain description: Social Engineering — phishing, vishing, awareness training, human-factor security
Gathered at: 2026-12-29T04:47:18Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

Here are 10 publicly available cybersecurity resources focused on social engineering from NIST, OWASP, CIS, MITRE, SANS, and official vendor documentation.

### 1. NIST SP 800-63B: Digital Identity Guidelines - Authentication
*   **Title:** NIST SP 800-63B: Digital Identity Guidelines - Authentication
*   **Type:** Official Standards/Guideline
*   **Author/Org:** National Institute of Standards and Technology (NIST)
*   **URL:** [https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-63B.pdf](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-63B.pdf)
*   **Description:** While primarily focused on authentication, this document provides the framework for understanding how identity proofing and credential issuance can be compromised by social engineering attacks during the initial registration process. It defines risk levels and requirements to mitigate such human-vector threats.

### 2. MITRE ATT&CK - Initial Access via Phishing
*   **Title:** MITRE ATT&CK Technique T1566: Phishing
*   **Type:** Knowledge Base/Technique Reference
*   **Author/Org:** MITRE Corporation
*   **URL:** [https://attack.mitre.org/techniques/T1566/](https://attack.mitre.org/techniques/T1566/)
*   **Description:** A comprehensive breakdown of the sub-techniques (Spearphishing Attachment, Link, etc.) used in social engineering campaigns. It includes specific indicators, mitigations, and real-world examples of how adversaries manipulate users to gain initial access.

### 3. CIS Controls 8: Protect Accounts and Keys
*   **Title:** CIS Controls v8 - Control 5: Account Management
*   **Type:** Best Practice Framework
*   **Author/Org:** Center for Internet Security (CIS)
*   **URL:** [https://www.cisecurity.org/controls/cis-controls-v8/](https://www.cisecurity.org/controls/cis-controls-v8/)
*   **Description:** This section details how to manage and protect user accounts, including the critical requirement to monitor for unauthorized access attempts. It addresses the administrative side of social engineering by enforcing strong identity verification and monitoring processes to detect when human manipulation leads to account takeover.

### 4. OWASP Top 10: Broken Authentication
*   **Title:** OWASP Top 10 - A01:2021 Broken Access Control (and A07:2021 Identification and Authentication Failures)
*   **Type:** Security Standard/Reference
*   **Author/Org:** Open Web Application Security Project (OWASP)
*   **URL:** [https://owasp.org/www-project-top-ten/](https://owasp.org/www-project-top-ten/)
*   **Description:** This resource outlines how social engineering can lead to authentication bypasses, such as through password guessing, credential stuffing, or MFA fatigue attacks. It provides guidance on implementing robust session management and multi-factor authentication to resist these human-centric attack vectors.

### 5. SANS Security Engineering: Social Engineering
*   **Title:** SANS SEC505: Security Engineering: Fundamentals
*   **Type:** Course Syllabus/Reference Material
*   **Author/Org:** SANS Technology Institute
*   **URL:** [https://www.sans.edu/info/course/seb-505/](https://www.sans.edu/info/course/seb-505/)
*   **Description:** Although the course is paid, the public syllabus and related whitepapers are available. It covers the psychological aspects of social engineering, including the preconditions for manipulation, the methods of attack, and the strategic defenses that organizations must implement beyond just technology.

### 6. CISA Known Exploited Vulnerabilities (KEV) Catalog
*   **Title:** CISA KEV Catalog - Filter by Social Engineering
*   **Type:** Data Catalog
*   **Author/Org:** Cybersecurity and Infrastructure Security Agency (CISA)
*   **URL:** [https://www.cisa.gov/known-exploited-vulnerabilities-catalog](https://www.cisa.gov/known-exploited-vulnerabilities-catalog)
*   **Description:** While not exclusively for social engineering, the KEV catalog identifies vulnerabilities actively exploited in the wild. Many of these require social engineering (e.g., luring a user into clicking a malicious link to exploit a zero-day) to reach the vulnerable system. It serves as a real-time indicator of where social engineering efforts are currently most dangerous.

### 7. NIST SP 800-63B: Registration
*   **Title:** NIST SP 800-63B: Digital Identity Guidelines - Registration
*   **Type:** Official Standards/Guideline
*   **Author/Org:** National Institute of Standards and Technology (NIST)
*   **URL:** [https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-63B.pdf](https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-63B.pdf)
*   **Description:** This section specifically addresses the initial enrollment process, where social engineering is most common. It details how to verify user identity, assess risk during registration, and implement continuous authentication to prevent impersonators from gaining legitimate credentials.

### 8. MITRE ATT&CK - Lateral Movement via Valid Accounts
*   **Title:** MITRE ATT&CK Technique T1021: Valid Accounts
*   **Type:** Knowledge Base/Technique Reference
*   **Author/Org:** MITRE Corporation
*   **URL:** [https://attack.mitre.org/techniques/T1021/](https://attack.mitre.org/techniques/T1021/)
*   **Description:** Describes how attackers use valid user accounts (often obtained through social engineering or credential theft) to move laterally across a network. It details the techniques used to leverage trusted user privileges to access sensitive data and systems without triggering standard security alerts.

### 9. CIS Controls 8: Protect Account Data
*   **Title:** CIS Controls v8 - Control 12: Audit, Alerting, and Response
*   **Type:** Best Practice Framework
*   **Author/Org:** Center for Internet Security (CIS)
*   **URL:** [https://www.cisecurity.org/controls/cis-controls-v8/](https://www.cisecurity.org/controls/cis-controls-v8/)
*   **Description:** This control emphasizes the need to monitor for social engineering-related activities, such as unusual login patterns, failed authentication attempts, and privileged account usage. It provides a structured approach to detecting the aftermath of a successful social engineering attack.

### 10. SANS Social Engineering Defense
*   **Title:** SANS Security Awareness Training: Social Engineering
*   **Type:** Training Module/Reference
*   **Author/Org:** SANS Technology Institute
*   **URL:** [https://www.sans.edu/info/course/seb-505/](https://www.sans.edu/info/course/seb-505/)
*   **Description:** Similar to the SANS SEC505 course, this module focuses on the practical aspects of defending against social engineering. It covers the common psychological tactics used by attackers (e.g., urgency, authority, curiosity) and provides frameworks for training employees to recognize and report these attempts.

### Key Takeaways
*   **NIST** provides the foundational standards for identity management, which is where social engineering often begins.
*   **MITRE ATT&CK** details the specific techniques and tactics used in social engineering campaigns, offering a clear picture of the adversary's playbook.
*   **CIS Controls** offer a practical, risk-based framework for implementing the necessary administrative and technical controls to mitigate social engineering risks.
*   **OWASP** focuses on the web application layer, highlighting how social engineering can lead to authentication and access control failures.
*   **SANS** provides educational resources that focus on the human element, training both security professionals and end-users to recognize and resist social engineering attempts.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
