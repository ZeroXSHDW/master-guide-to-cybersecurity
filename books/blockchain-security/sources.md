# Cybersecurity Book Sources — blockchain-security

Domain description: Blockchain Security — smart contracts, DeFi, wallet security, consensus attacks
Gathered at: 2026-12-29T03:11:23Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

*   **NIST Special Publication 800-207: Zero Trust Architecture**
    *   **Type:** Standard/Guide
    *   **Author/Org:** National Institute of Standards and Technology (NIST)
    *   **URL:** https://csrc.nist.gov/publications/detail/sp/800-207/final
    *   **Description:** While not blockchain-specific, this is a foundational resource for securing decentralized and permissionless networks by adopting zero-trust principles, which are increasingly relevant to securing nodes and access control in distributed ledger environments.

*   **OWASP Smart Card Hacking - Blockchain Security Considerations**
    *   **Type:** Project/Documentation
    *   **Author/Org:** Open Web Application Security Project (OWASP)
    *   **URL:** https://owasp.org/www-project-smart-card-hacking/
    *   **Description:** Though historically focused on physical smart cards, this project has evolved to include guidance on securing cryptographic key storage for blockchain wallets and hardware security modules (HSMs), which are critical for private key management.

*   **CIS Controls: Protect and Detect Objectives (v8)**
    *   **Type:** Framework
    *   **Author/Org:** Center for Internet Security (CIS)
    *   **URL:** https://www.cisecurity.org/controls
    *   **Description:** CIS Controls provide a baseline of security actions for organizations. For blockchain, controls related to network security, data recovery, and incident response are directly applicable to securing nodes, validating transaction integrity, and managing disaster recovery for critical ledger data.

*   **MITRE ATT&CK: Enterprise Technique - T1565.001 (Data from Local System: Archive from Local System)**
    *   **Type:** Knowledge Base
    *   **Author/Org:** MITRE Corporation
    *   **URL:** https://attack.mitre.org/techniques/T1565/001/
    *   **Description:** MITRE ATT&CK provides a matrix of adversary tactics and techniques. Blockchain teams use this to map potential threats against node operators or wallet providers, such as data exfiltration or tampering with local system archives that might contain key material or configuration files.

*   **SANS DCE650: Advanced Cryptographic Protocol Engineering & Analysis**
    *   **Type:** Training/Course
    *   **Author/Org:** SANS Institute
    *   **URL:** https://www.sans.org/cyber-security-courses/advanced-cryptographic-protocol-engineering-and-analysis/
    *   **Description:** This course covers the cryptographic protocols underlying blockchain technology, including digital signatures, hash functions, and elliptic curve cryptography. It is essential for understanding the mathematical security guarantees and potential vulnerabilities in consensus mechanisms.

*   **Ethereum Foundation - Official Security Advisories**
    *   **Type:** Official Documentation/Advisory
    *   **Author/Org:** Ethereum Foundation
    *   **URL:** https://blog.ethereum.org/ (specifically the "Security" tag or relevant posts on contract exploits)
    *   **Description:** The Ethereum Foundation regularly publishes post-mortems and security advisories regarding smart contract vulnerabilities, consensus bugs, and network-level threats. These are primary sources for understanding real-world attacks and mitigations in one of the largest blockchain ecosystems.

*   **Bitcoin Core - Security and Cryptography Documentation**
    *   **Type:** Official Vendor Documentation
    *   **Author/Org:** Bitcoin Core Development Team
    *   **URL:** https://github.com/bitcoin/bitcoin/blob/master/doc/cryptonote.md (Note: Bitcoin uses SHA256d, but the doc explains the hash functions and security implications; also see https://bitcoin.org/en/full-node-security)
    *   **Description:** The Bitcoin Core documentation includes sections on full-node security, how to verify transaction authenticity, and the cryptographic properties that ensure the ledger's integrity. This is a critical resource for understanding the foundational security model of public blockchains.

*   **Hyperledger Indico - Security Best Practices Guide**
    *   **Type:** Official Vendor Documentation
    *   **Author/Org:** Hyperledger (Linux Foundation)
    *   **URL:** https://hyperledger.github.io/besu/ (or specific security guides within Hyperledger Fabric documentation)
    *   **Description:** For permissioned blockchain, Hyperledger provides detailed security guides covering node-to-node communication, mutual TLS (mTLS), chaincode security, and member services. This is crucial for enterprise-grade blockchain deployment.

*   **Web3 Security - EIP-155: Replay Attack Protection**
    *   **Type:** Standard/EIP
    *   **Author/Org:** Ethereum Improvement Proposal (EIP) / Ethereum Core Developers
    *   **URL:** https://eips.ethereum.org/EIPS/eip-155
    *   **Description:** EIP-155 is a specific standard that prevents cross-chain replay attacks by incorporating the chain ID into the transaction signature. Understanding such specific standards is vital for developers and auditors ensuring cross-domain security.

*   **Coinbase Developer - Wallet Security and API Security**
    *   **Type:** Official Vendor Documentation
    *   **Author/Org:** Coinbase, Inc.
    *   **URL:** https://docs.cdp.coinbase.com/docs/wallets/security/
    *   **Description:** Coinbase's documentation provides practical guidance on securing wallets, managing API keys, using hardware security modules, and following secure coding practices for applications that interact with their blockchain services. It reflects industry-standard operational security for custodial and non-custodial solutions.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
