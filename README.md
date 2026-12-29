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

The project runs an **OpenWork + OpenCode coding loop** powered by **FreeLLMAPI** (`127.0.0.1:3003`):

| Component | Role |
|-----------|------|
| **OpenWork** | Orchestrates workspaces and engine roles (planner, architect, coder, reviewer, builder) |
| **OpenCode** | AI coding agent interface bound to FreeLLMAPI models |
| **FreeLLMAPI** | Free LLM provider router (auto, gemini-flash, glm-5.3-flash, qwen3.8-flash, ...) |
| **GitHub** | Source of truth — compiled master guide is pushed here every loop |

The loop runs continuously: gather → compile → review → commit → push → repeat.
Gather requests retry up to 5 times, validate that the response contains a real
source list, and never overwrite good content with a failure placeholder. The
review pass uses `auto` model routing with a bounded excerpt (full-guide rewrites
are rejected if they do not preserve content), and writes findings to
`compiled/review-log.md`. Commits are created without GPG signing so the loop
works in headless environments.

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

FreeLLMAPI must be running at `http://127.0.0.1:3003/v1`. Credentials live in `loop/freellmapi.env`:

```
FREELLM_API_KEY=<your-key>
FREELLM_API_BASE_URL=http://127.0.0.1:3003/v1
```

Verify the API is reachable:

```bash
curl -s -H "Authorization: Bearer $FREELLM_API_KEY" \
  http://127.0.0.1:3003/v1/models | python3 -m json.tool | head -20
```

## License

MIT License. See [LICENSE](LICENSE).

## Disclaimer

This repository compiles **publicly available** cybersecurity information only. It does not host copyrighted books, proprietary tools, or non-public vulnerability details. All content is attributed to its original public source where known. This guide is for educational and defensive security purposes.

## Cybersecurity Domains Covered (18)

| # | Domain | Description |
|---|--------|-------------|
| 1 | Network Security | Firewalls, IDS/IPS, VPN, network segmentation, protocol security |
| 2 | Application Security | OWASP Top 10, secure coding, SAST/DAST, web/app vulnerabilities |
| 3 | Cloud Security | AWS/Azure/GCP security, container security, Kubernetes, serverless |
| 4 | Cryptography | Encryption, hashing, PKI, TLS/SSL, digital signatures, key management |
| 5 | Incident Response | IR playbooks, forensics, containment, eradication, recovery |
| 6 | Malware Analysis | Static/dynamic analysis, reverse engineering, sandboxing, YARA |
| 7 | Penetration Testing | Methodology, reconnaissance, exploitation, post-exploitation |
| 8 | Defensive Security | SOC, SIEM, threat hunting, detection engineering (Blue Team) |
| 9 | Identity & Access Management | IAM, OAuth/OIDC, SAML, MFA, PAM, zero trust |
| 10 | Governance, Risk & Compliance | NIST, ISO 27001, SOC2, HIPAA, PCI-DSS, CIS |
| 11 | IoT / OT Security | Embedded security, SCADA, ICS, industrial control systems |
| 12 | Blockchain Security | Smart contracts, DeFi, wallet security, consensus attacks |
| 13 | Mobile Security | iOS/Android app security, MDM, mobile threat defense |
| 14 | Social Engineering | Phishing, vishing, awareness training, human-factor security |
| 15 | Digital Forensics | Disk/memory/network forensics, chain of custody, evidence analysis |
| 16 | Secure Software Development | SDLC, DevSecOps, supply chain, SBOM |
| 17 | Zero Trust Architecture | Identity-centric perimeter, microsegmentation, continuous verification |
| 18 | Threat Intelligence | IOCs, TTPs, threat feeds, STIX/TAXII, adversary tracking |

## Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    OpenWork Orchestrator                      │
│  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐       │
│  │ Planner  │ │ Architect│ │  Coder   │ │ Reviewer │ ...   │
│  │ (gemini) │ │(gpt-luna)│ │ (gemini) │ │(gpt-luna)│       │
│  └────┬─────┘ └────┬─────┘ └────┬─────┘ └────┬─────┘       │
│       │            │            │            │               │
│       └────────────┴────────────┴────────────┘               │
│                          │                                  │
│                   FreeLLMAPI Gateway                         │
│                   127.0.0.1:3003/v1                          │
│                          │                                  │
│              ┌───────────┼───────────┐                       │
│              ▼           ▼           ▼                       │
│         Gemini Flash  Qwen 3.8   GLM 5.3 Flash              │
│         (google)     (ovh)      (unorouter)                  │
└─────────────────────────────────────────────────────────────┘
                          │
                          ▼
                   GitHub Repository
                   ZeroXSHDW/master-guide-to-cybersecurity
```

## Testing and CI

- `make check` runs smoke tests, Python syntax/logic tests, bash logic tests, ShellCheck, and coverage assertions.
- `make coverage-check` recompiles the master guide and fails if any domain has fewer than 5 validated entries.
- `bash tests/test_coverage.sh` validates source content, absence of failure placeholders, compiled sections, coverage reports, and review windows.
- GitHub Actions runs ShellCheck, Python syntax/logic tests (plus Ruff E9/F), bash/Python logic tests, a recompile, coverage assertions, and artifact checks on every push/PR.

### FreeLLMAPI availability

`loop/ensure-api.sh` checks the gateway and, when it is down, restarts the
FreeLLMAPI desktop app under Xvfb (`xvfb-run -a ... --disable-gpu --no-sandbox`)
and waits for it to respond. Use `make api-check` for a read-only check, or let
`loop/loop-runner.sh` call it automatically at the start of each iteration.
Flags: `--check`, `--timeout SEC`, `--base URL`, `--app PATH`, `--log PATH`.
