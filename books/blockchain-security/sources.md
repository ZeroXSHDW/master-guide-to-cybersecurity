# Cybersecurity Book Sources — blockchain-security

Domain description: Blockchain Security — smart contracts, DeFi, wallet security, consensus attacks
Gathered at: 2026-12-29T00:14:50Z
Source: FreeLLMAPI (http://127.0.0.1:3002/v1)

## Sources

*   **Title**: NIST SP 800-53 Security and Privacy Controls (Rev. 5)
    *   **Type**: Government Standard / Control Catalog
    *   **Author/Org**: National Institute of Standards and Technology (NIST)
    *   **URL**: https://csrc.nist.gov/pubs/sp/800/53/r5/upd1/final
    *   **Description**: While not exclusively for blockchain, this comprehensive catalog of security and privacy controls is widely used as a baseline for securing distributed ledger systems. It provides a structured framework for applying security requirements to any information system, including those utilizing cryptographic technologies.

*   **Title**: OWASP Smart Contract Top 10
    *   **Type**: Industry Best Practice / Threat List
    *   **Author/Org**: OWASP Foundation
    *   **URL**: https://owasp.org/www-project-smart-contracts/
    *   **Description**: A dedicated project within OWASP that identifies the ten most critical security risks and vulnerabilities in smart contract development. It provides mitigation strategies and links to relevant resources for securing EVM-compatible contracts and other on-chain logic.

*   **Title**: MITRE ATT&CK Framework (Enterprise & Crypto Assets)
    *   **Type**: Adversary Tactic & Technique Knowledge Base
    *   **Author/Org**: MITRE Corporation
    *   **URL**: https://attack.mitre.org/
    *   **Description**: Although primarily designed for enterprise IT, the MITRE ATT&CK framework is increasingly adapted for cryptocurrency and blockchain threat modeling. It catalogs known tactics and techniques used by adversaries, which security teams can leverage to detect and prevent attacks on DeFi protocols, exchanges, and wallet infrastructure.

*   **Title**: CIS Controls for Cybersecurity (v8)
    *   **Type**: Implementation Guide / Control Set
    *   **Author/Org**: Center for Internet Security (CIS)
    *   **URL**: https://cisecurity.org/cis-controls
    *   **Description**: The CIS Controls provide a prioritized set of actions to address the most critical cybersecurity challenges. For blockchain projects, these controls are essential for securing the off-chain infrastructure (databases, APIs, web3 node environments, and administrative interfaces) that interacts with the on-chain assets.

*   **Title**: SANS Research: Blockchain and Cryptocurrency Security
    *   **Type**: Research Papers / Training Modules
    *   **Author/Org**: SANS Institute
    *   **URL**: https://www.sans.org/information-security-policies/ (Search for "Blockchain")
    *   **Description**: SANS Institute offers various white papers, research briefs, and training courses that explore the intersection of traditional cybersecurity and blockchain. Their resources often focus on threat intelligence, ransomware payment dynamics, and the security implications of cryptocurrency usage in enterprise environments.

*   **Title**: Ethereum Foundation: Hardhat Security Documentation
    *   **Type**: Official Vendor Documentation / Dev Guide
    *   **Author/Org**: Hardhat (used primarily for Ethereum)
    *   **URL**: https://docs.hardhat.org/security/
    *   **Description**: Hardhat is the most popular Ethereum development environment. Its official documentation includes a dedicated section on security, covering best practices for managing private keys, secure testing environments, and protecting against common development-time vulnerabilities that could leak to production.

*   **Title**: EVM Security Checklist
    *   **Type**: Community/Maintained Security Guide
    *   **Author/Org**: Solidity (Official Compiler Project) / Community Maintained
    *   **URL**: https://docs.soliditylang.org/en/latest/security.html
    *   **Description**: The official Solidity documentation maintains a rigorous security checklist for contract developers. It addresses specific pitfalls in the EVM, such as integer overflow (pre-0.8.0), external call risks, and the importance of the Checks-Effects-Interactions pattern to prevent reentrancy attacks.

*   **Title**: Chainlink Node Operator Security Guidelines
    *   **Type**: Official Vendor Documentation
    *   **Author/Org**: Chainlink Labs
    *   **URL**: https://docs.chain.link/chainlink-node-operators-security-checklist
    *   **Description**: As a leading oracle protocol, Chainlink provides specific security guidance for node operators who bridge data to the blockchain. This resource details how to secure the host machine, manage keys, and prevent replay attacks or data poisoning in off-chain components.

*   **Title**: Tenderly Security & Best Practices
    *   **Type**: Vendor Documentation / DevTools Guide
    *   **Author/Org**: Tenderly
    *   **URL**: https://docs.tenderly.co/
    *   **Description**: Tenderly provides blockchain development and monitoring tools. Their documentation includes extensive security best practices for Ethereum and EVM chains, focusing on smart contract auditing techniques, simulation of transactions to prevent loss, and monitoring for anomalous on-chain behavior.

*   **Title**: NIST SP 800-187 (Cryptographic Key Generation Guidance)
    *   **Type**: Technical Recommendation / Standard
    *   **Author/Org**: National Institute of Standards and Technology (NIST)
    *   **URL**: https://csrc.nist.gov/pubs/sp/800/187/final
    *   **Description**: This document provides guidance on the secure generation of cryptographic keys, which is foundational to blockchain security (wallet creation, key management). It outlines requirements for randomness (RNGs) and key management practices that apply to any system involving asymmetric cryptography.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
