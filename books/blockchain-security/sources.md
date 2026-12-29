# Cybersecurity Book Sources — blockchain-security

Domain description: Blockchain Security — smart contracts, DeFi, wallet security, consensus attacks
Gathered at: 2026-12-29T04:19:19Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

Here are 10 publicly available cybersecurity resources focusing on blockchain security, drawn from NIST, OWASP, CIS, MITRE, SANS, and official vendor documentation:

*   **Title:** NIST Post-Quantum Cryptography Standards  
    **Type:** Official Standard/Document  
    **Author/Org:** National Institute of Standards and Technology (NIST)  
    **URL:** https://csrc.nist.gov/projects/post-quantum-cryptography  
    **Description:** A definitive resource outlining NIST's selected algorithms for post-quantum cryptography, which is critical for blockchain systems transitioning to quantum-resistant security measures to protect private keys and signatures.

*   **Title:** OWASP Smart Contract Top 10  
    **Type:** Security Framework/Checklist  
    **Author/Org:** Open Web Application Security Project (OWASP)  
    **URL:** https://owasp.org/www-project-smart-contracts-top-10/  
    **Description:** A concise guide highlighting the most critical security risks and vulnerabilities specific to smart contract development, including issues like reentrancy, access control, and economic assumptions.

*   **Title:** CIS Benchmarks for Docker (Applicable to Node Management)  
    **Type:** Security Benchmark  
    **Author/Org:** Center for Internet Security (CIS)  
    **URL:** https://www.cisecurity.org/cis-benchmarks/  
    **Description:** While not blockchain-specific, these benchmarks are vital for securing the containerized environments (e.g., Docker/Podman) in which blockchain nodes and validators are commonly hosted, ensuring host-level security.

*   **Title:** MITRE ATT&CK Framework for Crypto-Assets  
    **Type:** Adversary Tactic/Tech Database  
    **Author/Org:** MITRE  
    **URL:** https://attack.mitre.org/ (Search "Crypto-asset" in tactics)  
    **Description:** Although MITRE ATT&CK primarily targets IT/OT environments, it includes relevant techniques for credential access and lateral movement that attackers use against blockchain infrastructure. For specific crypto-focused threats, MITRE also collaborates on frameworks to map threats against decentralized finance (DeFi) protocols.

*   **Title:** SANS ICS/OT Security Resources (Applied to Blockchain Infrastructure)  
    **Type:** Educational/Training Resources  
    **Author/Org:** SANS Institute  
    **URL:** https://www.sans.edu/cyber-security-trainings/  
    **Description:** SANS offers courses and whitepapers on securing industrial control systems and distributed architectures. These resources provide advanced operational security principles applicable to securing the physical and network infrastructure underlying blockchain nodes.

*   **Title:** Ethereum Foundation Security Documents  
    **Type:** Vendor/Ecosystem Documentation  
    **Author/Org:** Ethereum Foundation  
    **URL:** https://ethereum.org/en/developers/docs/security/  
    **Description:** Official documentation from one of the largest blockchain platforms, detailing common security pitfalls in Solidity, best practices for auditing smart contracts, and guidelines for securing wallet and key management.

*   **Title:** Solana Foundation Security Best Practices  
    **Type:** Vendor Documentation  
    **Author/Org:** Solana Foundation  
    **URL:** https://docs.solana.com/  
    **Description:** Official developer documentation that includes sections on runtime security, handling of transaction processing, and specific guidelines for writing secure programs (Smart Contracts) on the Solana runtime.

*   **Title:** NIST Special Publication 800-204 (Quantum Key Distribution)  
    **Type:** Technical Standard  
    **Author/Org:** National Institute of Standards and Technology (NIST)  
    **URL:** https://nvlpubs.nist.gov/nistpubs/Series/NIST.S.800-204/nist.s.800-204.pdf  
    **Description:** Provides guidelines for the design and deployment of Quantum Key Distribution (QKD) systems, which are increasingly being integrated with blockchain architectures to enhance secure communication between nodes.

*   **Title:** Hyperledger Fabric Security Architecture  
    **Type:** Vendor Documentation  
    **Author/Org:** Hyperledger Foundation (Linux Foundation)  
    **URL:** https://hyperledger.github.io/fabric-docs/  
    **Description:** Detailed technical documentation covering the security model of Hyperledger Fabric, including identity management (MSP), access control policies, and secure communication between peer-to-peer networks in private blockchain deployments.

*   **Title:** OWASP Blockchain Cheat Sheet  
    **Type:** Security Cheat Sheet  
    **Author/Org:** Open Web Application Security Project (OWASP)  
    **URL:** https://cheatsheetseries.owasp.org/cheatsheets/Blockchain_Security_Cheat_Sheet.html  
    **Description:** A concise, actionable reference for developers and architects, covering key security considerations for blockchain applications, including data integrity, privacy (ZK-proofs), and integration with traditional web systems.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
