# Cybersecurity Book Sources — blockchain-security

Domain description: Blockchain Security — smart contracts, DeFi, wallet security, consensus attacks
Gathered at: 2026-12-29T04:29:45Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

*   **NIST Special Publication 800-207: Zero Trust Architecture (ZTA)**
    *   **Type:** Government Standard
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-207.pdf
    *   **Description:** While not exclusively for blockchain, this foundational document provides the framework for "never trust, always verify" security models. It is widely cited in academic and enterprise blockchain security architectures to define how to secure distributed systems by decoupling identity from network location.

*   **OWASP Smart Contract Threat and Mitigation List (SCC)**
    *   **Type:** Best Practices / Framework
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://genowap.github.io/owasp-scc/
    *   **Description:** A comprehensive list of common vulnerabilities, threats, and mitigations specific to smart contracts on platforms like Ethereum. It categorizes risks such as integer overflows, reentrancy attacks, and access control flaws, serving as a primary checklist for smart contract development.

*   **CIS Benchmarks for Ethereum Smart Contracts**
    *   **Type:** Configuration Benchmark
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** https://www.cisecurity.org/controls/
    *   **Description:** The CIS Controls framework provides a prioritized set of actions for addressing common risks. For blockchain, these are often adapted to secure the *nodes* and *wallets* associated with Ethereum networks. CIS also publishes specific secure configuration baselines for operating systems that host blockchain nodes, reducing the attack surface of the underlying infrastructure.

*   **MITRE ATT&CK™ for Crypto and Ransomware**
    *   **Type:** Threat Intelligence / Matrix
    *   **Author/Org:** MITRE Corporation
    *   **URL:** https://attack.mitre.org/
    *   **Description:** While primarily focused on traditional IT, MITRE has expanded its knowledge base to include tactics and techniques relevant to cryptocurrency and blockchain attacks (e.g., supply chain compromises, malicious DeFi exploits, and private key theft). It helps defenders map adversary behavior in crypto-centric environments.

*   **SANS Web Application Security Checklist**
    *   **Type:** Checklist / Guide
    *   **Author/Org:** SANS Institute
    *   **URL:** https://www.sans.org/white-papers/web-application-security-checklist/
    *   **Description:** Although generic to web apps, this checklist is essential for securing the *front-end* and *API interfaces* of blockchain applications (dApps). It covers critical areas like input validation and session management that bridge traditional web security with blockchain logic.

*   **Ethereum Smart Contract Security Checklist**
    *   **Type:** Vendor/Community Documentation
    *   **Author/Org:** Ethereum Foundation / community maintainers
    *   **URL:** https://github.com/ethereum/solidity/blob/develop/docs/security-checklist.md
    *   **Description:** A concise, code-focused checklist provided by the official Solidity documentation. It highlights common pitfalls in smart contract writing, such as unchecked return values and storage collisions, serving as a quick reference for developers during the coding phase.

*   **Chainalysis Crypto Security White Paper**
    *   **Type:** Vendor Report / White Paper
    *   **Author/Org:** Chainalysis
    *   **URL:** https://www.chainalysis.com/reports/
    *   **Description:** Chainalysis publishes frequent threat intelligence reports that analyze real-world blockchain attacks, including hacks, rug pulls, and phishing campaigns. These documents provide data-driven insights into how adversaries exploit vulnerabilities in decentralized finance (DeFi) and cryptocurrency exchanges.

*   **NIST SP 800-111: Security Technical Guide for Cryptographic Key Generation and Management**
    *   **Type:** Government Standard
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://csrc.nist.gov/pubs/sp/800/111/upd1/final
    *   **Description:** This publication is critical for blockchain security because it governs how cryptographic keys (private keys) should be generated, stored, and managed. Since blockchain security is fundamentally key-management security, NIST’s guidelines on key derivation functions and secure storage practices are directly applicable.

*   **OWASP Blockchain Security Cheat Sheet**
    *   **Type:** Best Practices / Guide
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://cheatsheetseries.owasp.org/cheatsheets/Blockchain_Security_Cheat_Sheet.html
    *   **Description:** A practical, step-by-step guide that summarizes key security considerations for blockchain projects. It covers topics from node configuration and wallet security to smart contract audit processes and API security, providing a high-level roadmap for security teams.

*   **CIS Benchmark for Bitcoin Core Nodes**
    *   **Type:** Configuration Benchmark
    *   **Author/Org:** Center for Internet Security (CIS) / Community contributors
    *   **URL:** https://github.com/cis-benchmark/
    *   **Description:** This benchmark provides recommended hardening configurations for Bitcoin Core nodes. It details how to secure the node’s networking parameters, disable unnecessary services, and manage file permissions to prevent unauthorized access to the node’s wallet or P2P network.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
