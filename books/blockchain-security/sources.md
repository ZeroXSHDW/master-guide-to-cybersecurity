# Cybersecurity Book Sources — blockchain-security

Domain description: Blockchain Security — smart contracts, DeFi, wallet security, consensus attacks
Gathered at: 2026-12-29T03:02:05Z
Source: FreeLLMAPI (http://127.0.0.1:3003/v1)

## Sources

- **Title:** NIST Special Publication 800-218: Zero Trust Architecture  
  - **Type:** Standard / White Paper  
  - **Author/Org:** National Institute of Standards and Technology (NIST)  
  - **URL:** https://nvlpubs.nist.gov/nistpubs/SpecialPublications/NIST.SP.800-218.pdf  
  - **Description:** While not blockchain-specific, this foundational framework is increasingly referenced in decentralized identity and access control contexts for Web3 applications, providing a zero-trust model applicable to smart contract access and node authentication.

- **Title:** OWASP Smart Contract Security & Development Top 10  
  - **Type:** Guideline / Checklist  
  - **Author/Org:** Open Web Application Security Project (OWASP)  
  - **URL:** https://genowasp.github.io/smart-contracts/docs/top-10/  
  - **Description:** A community-driven list of the most critical security vulnerabilities in smart contracts (e.g., reentrancy, integer overflow), developed by the GenOwAsp committee. It serves as a primary reference for auditing and developing secure blockchain applications.

- **Title:** CIS Controls for Blockchain and Web3  
  - **Type:** Control Set / Framework  
  - **Author/Org:** Center for Internet Security (CIS)  
  - **URL:** https://www.cisecurity.org/controls/  
  - **Description:** CIS Controls (v8) provide a prioritized set of minimum safeguards. The CIS Blockchain Working Group has published specific overlays and guidance mapping these controls to blockchain environments, such as securing key management and multi-sig operations.

- **Title:** MITRE ATT&CK for Cloud / Blockchain TTPs  
  - **Type:** Adversary Technique Framework  
  - **Author/Org:** MITRE  
  - **URL:** https://attack.mitre.org/  
  - **Description:** While primarily focused on cloud and enterprise IT, MITRE’s framework is being extended to map adversary tactics, techniques, and procedures (TTPs) relevant to cryptocurrency theft, node compromise, and smart contract exploitation. Look for community-mapped blockchain TTPs or specific "Crypto Ransomware" playbooks.

- **Title:** SANS Blockchain Security Series  
  - **Type:** Training / Course  
  - **Author/Org:** SANS Institute  
  - **URL:** https://www.sans.org/blockchain/  
  - **Description:** SANS offers specialized courses like "BlockChain Security Fundamentals" (BCSE) that cover consensus mechanisms, cryptography, and threat modeling for blockchain systems. These are paid professional courses but represent high-quality, expert-vetted educational resources.

- **Title:** EIP-1559: Improving EIP-1558  
  - **Type:** Improvement Proposal / Official Documentation  
  - **Author/Org:** Ethereum Improvement Proposals (EIP) / Ethereum Foundation  
  - **URL:** https://eips.ethereum.org/EIPS/eip-1559  
  - **Description:** Official documentation for critical Ethereum protocol changes. Understanding EIPs (and similar specs like BIPs for Bitcoin) is essential for assessing the security implications of network upgrades, fee mechanisms, and transaction verification logic.

- **Title:** Chainlink Security Documentation  
  - **Type:** Vendor Documentation  
  - **Author/Org:** Chainlink Labs  
  - **URL:** https://docs.chain.link/resources/security  
  - **Description:** Official security whitepapers and audit reports for the Chainlink oracle network. This includes details on data quality checks, reputation mechanisms, and cryptographic proofs, providing a case study in securing off-chain data integration.

- **Title:** OpenZeppelin Security Audits & Standards  
  - **Type:** Vendor Documentation / Library  
  - **Author/Org:** OpenZeppelin  
  - **URL:** https://openzeppelin.com/security/  
  - **Description:** OpenZeppelin provides open-source, audited smart contract standards and publishes audit reports for major protocols. Their "Security" section outlines best practices for using their libraries and offers insights into common vulnerabilities found during independent audits.

- **Title:** NIST Cybersecurity Framework (CSF) 2.0  
  - **Type:** Framework  
  - **Author/Org:** National Institute of Standards and Technology (NIST)  
  - **URL:** https://www.nist.gov/cyberframework  
  - **Description:** The updated CSF 2.0 includes profiles and considerations for supply chain security and data governance, which are highly relevant for blockchain interoperability and token custody. It provides a voluntary framework for understanding and improving risk management in digital environments, including emerging tech.

- **Title:** Elliptic Curve Cryptography (ECC) Security Considerations  
  - **Type:** Technical Note / White Paper  
  - **Author/Org:** NIST / Bouncy Castle / Crypto Experts  
  - **URL:** https://csrc.nist.gov/pubs/sp/800/186/d5/final.pdf  
  - **Description:** NIST SP 800-186 provides guidelines for generating and validating ECC public keys. Since blockchain systems (Bitcoin, Ethereum) rely heavily on ECC (secp256k1), understanding the cryptographic foundations and validation rules is critical for key security and avoiding implementation flaws.

---
_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._
