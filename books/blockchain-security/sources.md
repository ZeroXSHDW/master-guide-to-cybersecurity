# Cybersecurity Book Sources — blockchain-security

Domain description: Blockchain Security — smart contracts, DeFi, wallet security, consensus attacks
Gathered at: 2026-12-29T00:58:26Z
Source: FreeLLMAPI (http://127.0.0.1:3002/v1)

## Sources

- **Title:** Cryptographic Key Management for Blockchain Systems  
  **Type:** Standard / Framework  
  **Author/Org:** NIST  
  **URL:** [https://csrc.nist.gov/pubs/sp/800/57pt1r5/sp.pdf](https://csrc.nist.gov/pubs/sp/800/57pt1r5/sp.pdf)  
  **Description:** Although general-purpose, NIST SP 800-57 Part 1 is a critical reference for managing the cryptographic keys (signing, encryption, KDFs) underpinning blockchain node and smart-contract security. It provides guidance on key lengths, algorithms, and lifecycle management applicable to blockchain deployments.

- **Title:** OWASP Smart Contract Top 10  
  **Type:** Security Cheat Sheet / Top 10 List  
  **Author/Org:** OWASP (via Ethereum / Solidity community, maintained by OWASP Smart Contract Project)  
  **URL:** [https://github.com/OWASP/owasp-top-ten-smart-contracts](https://github.com/OWASP/owasp-top-ten-smant-contracts)  
  **Description:** A community-driven adaptation of the OWASP Top 10 specifically for Ethereum smart contracts. It highlights common vulnerabilities such as reentrancy, unchecked return values, and business logic flaws, serving as a quick reference for developers and auditors.

- **Title:** CIS Controls 8.0 (Specifically Controls related to Network Security and Identity Management)  
  **Type:** Security Control Framework  
  **Author/Org:** Center for Internet Security (CIS)  
  **URL:** [https://www.cisecurity.org/controls](https://www.cisecurity.org/controls)  
  **Description:** While not blockchain-specific, CIS Controls provide a baseline for securing the *infrastructure* that hosts blockchain nodes (servers, APIs, key management). Control families 8 (Network Security) and 5 (Identity & Access Management) are particularly relevant for securing RPC endpoints and operator access in enterprise blockchain deployments.

- **Title:** MITRE ATT&CK – Blockchain Threat Matrix (Community Contribution)  
  **Type:** Adversary Tactic/Technique Catalog  
  **Author/Org:** MITRE / Community (e.g., Chainalysis, Consensys contributions)  
  **URL:** [https://attack.mitre.org/](https://attack.mitre.org/)  
  **Description:** MITRE ATT&CK is primarily for IT/OT, but community-maintained mappings and vendor-integrated matrices now include blockchain-specific tactics (e.g., "51% Attack," "Front-Running," "Contract Exploitation"). Search for "Blockchain" in the ATT&CK matrix to find techniques attributed by threat intelligence firms.

- **Title:** Ethereum Security Best Practices / Solidity Gas & Security  
  **Type:** Official Developer Documentation  
  **Author/Org:** Ethereum Foundation / Consensys  
  **URL:** [https://docs.soliditylang.org/en/latest/security.html](https://docs.soliditylang.org/en/latest/security.html)  
  **Description:** The official Solidity documentation includes a dedicated "Security" chapter covering common pitfalls (overflow/underflow, delegatecall risks, unchecked low-level calls) and recommended mitigation strategies. Essential for smart contract developers.

- **Title:** Bitcoin Improvement Proposals (BIPs) on Security  
  **Type:** Specification / Standard  
  **Author/Org:** Bitcoin Core / BIP Authors  
  **URL:** [https://github.com/bitcoin/bips](https://github.com/bitcoin/bips)  
  **Description:** BIPs define protocol changes, many of which are security-driven (e.g., BIP 32 for hierarchical deterministic keys, BIP 39 for mnemonic standards, BIP 44 for account structure). Reviewing these ensures alignment with consensus-critical security standards.

- **Title:** HashiCorp Vault: Secrets Management for Blockchain Keys  
  **Type:** Vendor Documentation  
  **Author/Org:** HashiCorp  
  **URL:** [https://developer.hashicorp.com/vault/docs/secret/transform](https://developer.hashicorp.com/vault/docs/secret/transform)  
  **Description:** Enterprise blockchain operations require secure key management. HashiCorp Vault documentation outlines how to store, rotate, and access private keys or seed phrases without exposing them in plaintext, integrating blockchain key lifecycle with enterprise IAM and audit logging.

- **Title:** SANS Blockchain Security Whitepaper  
  **Type:** White Paper / Threat Report  
  **Author/Org:** SANS Institute  
  **URL:** [https://www.sans.org/white-papers/](https://www.sans.org/white-papers/)  
  **Description:** SANS periodically publishes whitepapers on cryptocurrency and blockchain threats, covering topics like exchange security, wallet vulnerabilities, and supply-chain risks. Search their site for "blockchain" to access current and historical threat analyses.

- **Title:** Cloudflare Blockchain Security Blog & Resources  
  **Type:** Vendor Blog / Security Guidance  
  **Author/Org:** Cloudflare  
  **URL:** [https://blog.cloudflare.com/tag/blockchain/](https://blog.cloudflare.com/tag/blockchain/)  
  **Description:** Cloudflare publishes case studies and technical guidance on securing blockchain RPC nodes, DApps, and frontends against DDoS, API abuse, and web vulnerabilities. Useful for operational security of decentralized applications.

- **Title:** NIST IR 8104: Blockchain Interoperability  
  **Type:** Special Publication / Technical Report  
  **Author/Org:** NIST  
  **URL:** [https://nvlpubs.nist.gov/nistpubs/ir/2020/NIST.IR.8104.pdf](https://nvlpubs.nist.gov/nistpubs/ir/2020/NIST.IR.8104.pdf)  
  **Description:** While focused on interoperability, this report discusses security considerations in cross-chain communication, including trust assumptions and potential attack vectors when bridging blockchains, making it relevant for multi-chain architectures.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
