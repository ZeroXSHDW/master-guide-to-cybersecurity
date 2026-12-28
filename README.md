# Master Guide to Cybersecurity

[![CI](https://github.com/ZeroXSHDW/master-guide-to-cybersecurity/actions/workflows/ci.yml/badge.svg)](https://github.com/ZeroXSHDW/master-guide-to-cybersecurity/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![GitHub stars](https://img.shields.io/github/stars/ZeroXSHDW/master-guide-to-cybersecurity)](https://github.com/ZeroXSHDW/master-guide-to-cybersecurity/stargazers)


The Master Guide to Cybersecurity — a comprehensive, compiled master repository of **all publicly available cybersecurity knowledge**, books, references, and best practices, consolidated into one master repo.

## Purpose

This repository exists to aggregate, organize, and compile publicly available cybersecurity information into a single, continuously updated "book of the master guide to cybersecurity." It is built and maintained by an autonomous coding loop that:

1. **Gathers** cybersecurity book sources, references, and public documentation using the FreeLLMAPI.
2. **Compiles** all gathered material into one massive, domain-organized master guide.
3. **Commits and pushes** the compiled output to GitHub on every loop iteration.

## How It Works

The project runs an **OpenWork + OpenCode coding loop** powered by **FreeLLMAPI** (`127.0.0.1:3001`):

| Component | Role |
|-----------|------|
| **OpenWork** | Orchestrates workspaces and engine roles (planner, architect, coder, reviewer, builder) |
| **OpenCode** | AI coding agent interface bound to FreeLLMAPI models |
| **FreeLLMAPI** | Free LLM provider router (auto, gemini-flash, glm-5.3-flash, qwen3.8-flash, ...) |
| **GitHub** | Source of truth — compiled master guide is pushed here every loop |

The loop runs continuously: gather → compile → review → commit → push → repeat.

## Repository Structure

```
master-guide-to-cybersecurity/
├── README.md                      # This file
├── LICENSE                        # MIT License
├── CONTRIBUTING.md                # Contribution guidelines
├── SECURITY.md                    # Security policy
├── .gitignore                     # Git ignore rules
├── loop/                          # Autonomous coding loop scripts
│   ├── freellmapi.env             # FreeLLMAPI credentials
│   ├── gather-books.sh            # Gather book sources via FreeLLMAPI
│   ├── compile-master.sh          # Compile into master guide
│   └── loop-runner.sh             # Main loop (gather → compile → commit → push)
├── books/                         # Gathered book sources (raw, by domain)
│   ├── network-security/
│   ├── application-security/
│   ├── cloud-security/
│   ├── cryptography/
│   ├── incident-response/
│   ├── malware-analysis/
│   ├── penetration-testing/
│   ├── defensive-security/
│   ├── identity-access-management/
│   ├── governance-risk-compliance/
│   ├── iot-ot-security/
│   ├── blockchain-security/
│   ├── mobile-security/
│   ├── social-engineering/
│   ├── digital-forensics/
│   ├── secure-software-development/
│   ├── zero-trust/
│   ├── threat-intelligence/
│   └── sources.md                 # Catalog of gathered sources
├── compiled/                      # Compiled master guide output
│   ├── master-guide.md            # The massive compiled book
│   ├── index.md                   # Master index
│   └── build.log                  # Build log
├── categories/                    # Domain-organized compilations
├── src/                           # Aggregation and compilation source code
│   ├── gather.py
│   ├── compile.py
│   └── indexer.py
└── docs/                          # Project documentation
    ├── loop-architecture.md
    └── contributing-guide.md
```

## Cybersecurity Domains Covered

- Network Security
- Application Security
- Cloud Security
- Cryptography
- Incident Response
- Malware Analysis
- Penetration Testing
- Defensive Security (Blue Team)
- Identity & Access Management
- Governance, Risk & Compliance (GRC)
- IoT / OT Security
- Blockchain Security
- Mobile Security
- Social Engineering
- Digital Forensics
- Secure Software Development
- Zero Trust Architecture
- Threat Intelligence

## Running the Loop

```bash
cd /home/user/projects/master-guide-to-cybersecurity

# Source FreeLLMAPI credentials
source loop/freellmapi.env

# Run one iteration of the coding loop
./loop/loop-runner.sh

# Or run continuously (the loop re-runs on each iteration)
while true; do ./loop/loop-runner.sh; sleep 300; done
```

## FreeLLMAPI Setup

FreeLLMAPI must be running at `http://127.0.0.1:3001/v1`. Credentials live in `loop/freellmapi.env`:

```
FREELLM_API_KEY=<your-key>
FREELLM_API_BASE_URL=http://127.0.0.1:3001/v1
```

Verify the API is reachable:

```bash
curl -s -H "Authorization: Bearer $FREELLM_API_KEY" \
  http://127.0.0.1:3001/v1/models | python3 -m json.tool | head -20
```

## License

MIT License. See [LICENSE](LICENSE).

## Disclaimer

This repository compiles **publicly available** cybersecurity information only. It does not host copyrighted books, proprietary tools, or non-public vulnerability details. All content is attributed to its original public source where known. This guide is for educational and defensive security purposes.
