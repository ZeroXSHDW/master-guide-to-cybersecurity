# Cybersecurity Book Sources — blockchain-security

Domain description: Blockchain Security — smart contracts, DeFi, wallet security, consensus attacks
Gathered at: 2026-12-29T00:31:41Z
Source: FreeLLMAPI (http://127.0.0.1:3002/v1)

## Sources

- **Title:** NIST SP 800-161 (Revision 1)  
  **Type:** Special Publication  
  **Author/Org:** National Institute of Standards and Technology (NIST)  
  **URL:** https://csrc.nist.gov/publications/detail/sp/800-161/rev-1  
  **Description:** A widely referenced framework for cybersecurity supply chain risk management. While not exclusive to blockchain, it provides critical guidelines for assessing the security of software development, including smart contract code and decentralized infrastructure components, within the broader supply chain context.

- **Title:** OWASP Smart Contract Security Checklist  
  **Type:** Security Checklist  
  **Author/Org:** Open Web Application Security Project (OWASP)  
  **URL:** https://github.com/OWASP/SmartContractChecklist  
  **Description:** A community-driven list of security checks and recommendations for developing, deploying, and maintaining blockchain-based smart contracts. It covers common vulnerabilities such as reentrancy, front-running, and access control issues in Solidity and other smart contract languages.

- **Title:** CIS Benchmarks for Blockchain Platforms  
  **Type:** Benchmark / Best Practice Guide  
  **Author/Org:** Center for Internet Security (CIS)  
  **URL:** https://www.cisecurity.org/benchmarks  
  **Description:** While CIS does not publish a single dedicated "Blockchain Benchmark" under one static URL, they provide hardening guides for infrastructure commonly used in blockchain operations (e.g., Kubernetes, Docker, and cloud providers like AWS/Azure/GCP). These are essential for securing the nodes, wallets, and backend services supporting blockchain applications. Users should search the CIS Benchmark library for relevant platform-specific guides.

- **Title:** MITRE ATT&CK® Crypto  
  **Type:** Adversarial Tactics, Techniques, and Mitigations (AT&Cs)  
  **Author/Org:** MITRE Corporation  
  **URL:** https://attack.mitre.org/cryptocurrency/  
  **Description:** A knowledge base of tactics and techniques observed in the wild, specifically adapted for cryptocurrency and blockchain ecosystems. It details how threat actors operate in the crypto space, including wallet draining, exchange manipulation, and private key theft, serving as a critical reference for detection and defense.

- **Title:** SANS Crypto & Blockchain Security Fundamentals Course Materials  
  **Type:** Educational Course / White Paper  
  **Author/Org:** SANS Institute  
  **URL:** https://www.sans.edu/cyber-security-courses/crypto-security-fundamentals/  
  **Description:** SANS offers specialized courses and associated white papers that cover the intersection of cryptography and blockchain. The materials provide in-depth analysis of how cryptographic primitives underpin blockchain security and common implementation flaws, often including case studies of past exploits.

- **Title:** Ethereum Yellow Paper  
  **Type:** Technical Specification / White Paper  
  **Author/Org:** Ethereum Foundation (Gavin Wood et al.)  
  **URL:** https://ethereum.org/en/white-papers/  
  **Description:** The formal specification for Ethereum, providing the foundational definitions for smart contracts, the Ethereum Virtual Machine (EVM), and consensus mechanisms. Understanding this document is crucial for analyzing the security properties and limitations of the most widely used smart contract platform.

- **Title:** Bitcoin White Paper  
  **Type:** Foundational White Paper  
  **Author/Org:** Satoshi Nakamoto  
  **URL:** https://bitcoin.org/bitcoin.pdf  
  **Description:** The original document outlining the concept of a peer-to-peer electronic cash system. It contains the fundamental cryptographic and consensus security arguments that underpin all subsequent blockchain technologies, making it a primary source for understanding basic security assumptions.

- **Title:** Hyperledger Fabric Security Guidance  
  **Type:** Official Vendor Documentation  
  **Author/Org:** Hyperledger Foundation (Linux Foundation)  
  **URL:** https://hyperledger.github.io/fabric-docs/release-2.5/  
  **Description:** Comprehensive documentation for one of the leading enterprise-grade blockchain platforms. It includes specific sections on member services, channel isolation, transaction signing, and network policies, detailing how to secure permissioned blockchain deployments.

- **Title:** Chainalysis Threat Intelligence Reports  
  **Type:** Industry Report / Threat Intel  
  **Author/Org:** Chainalysis  
  **URL:** https://www.chainalysis.com/reports/  
  **Description:** While a commercial vendor, Chainalysis publishes extensive open-source reports on blockchain security threats, illicit finance, and protocol vulnerabilities. These reports often dissect specific security incidents and provide data-driven insights into current attack vectors across major blockchain networks.

- **Title:** Solidity Best Practices  
  **Type:** Developer Guide  
  **Author/Org:** Ethereum Developers / Nomic Foundation  
  **URL:** https://docs.soliditylang.org/en/latest/best-practices/  
  **Description:** Official documentation from the Solidity team outlining recommended coding standards to prevent common security pitfalls in smart contract development, such as unchecked low-level calls, storage pointer overwrites, and arithmetic overflow/underflow (pre-EIP-2535).

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
