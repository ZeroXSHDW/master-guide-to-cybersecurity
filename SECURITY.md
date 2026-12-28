# Security Policy

## Reporting Vulnerabilities

If you discover a security vulnerability in this project, please report it responsibly:

1. Do NOT open a public issue
2. Email: zeroxshdw@example.com
3. Include a detailed description of the vulnerability and steps to reproduce

## Scope

This repository compiles **publicly available** cybersecurity information only. It does not:
- Host copyrighted or proprietary content
- Contain exploit code or weaponized tools
- Store real credentials or API keys (all keys in `loop/freellmapi.env` are FreeLLMAPI gateway keys, not secrets for external services)

## Supported Versions

| Version | Supported |
|---------|-----------|
| main    | ✅        |

## Security Practices

- All content is attributed to public sources
- No real API keys or secrets are committed
- The FreeLLMAPI key is a gateway token, not a production secret
- GitHub Actions runs read-only validation only
