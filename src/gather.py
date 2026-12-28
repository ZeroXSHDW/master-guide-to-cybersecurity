#!/usr/bin/env python3
"""gather.py — FreeLLMAPI-powered cybersecurity book source gatherer (Python)."""

import json
import os
import sys
import time
import urllib.request
import urllib.error

PROJECT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ENV_FILE = os.path.join(PROJECT_DIR, "loop", "freellmapi.env")

def load_env():
    """Load FreeLLMAPI credentials from env file."""
    env = {}
    if os.path.exists(ENV_FILE):
        with open(ENV_FILE) as f:
            for line in f:
                line = line.strip()
                if line and not line.startswith("#") and "=" in line:
                    key, val = line.split("=", 1)
                    env[key.strip()] = val.strip()
    # Also check environment variables
    for key in ["FREELLM_API_KEY", "FREELLM_API_BASE_URL", "FREELLM_TIMEOUT"]:
        if key in os.environ:
            env[key] = os.environ[key]
    return env

DOMAINS = [
    ("network-security", "Network Security — firewalls, IDS/IPS, VPN, network segmentation, protocol security"),
    ("application-security", "Application Security — OWASP Top 10, secure coding, SAST/DAST, web/app vulns"),
    ("cloud-security", "Cloud Security — AWS/Azure/GCP security, container security, Kubernetes, serverless"),
    ("cryptography", "Cryptography — encryption, hashing, PKI, TLS/SSL, digital signatures, key management"),
    ("incident-response", "Incident Response — IR playbooks, forensics, containment, eradication, recovery"),
    ("malware-analysis", "Malware Analysis — static/dynamic analysis, reverse engineering, sandboxing, YARA"),
    ("penetration-testing", "Penetration Testing — methodology, reconnaissance, exploitation, post-exploitation"),
    ("defensive-security", "Defensive Security (Blue Team) — SOC, SIEM, threat hunting, detection engineering"),
    ("identity-access-management", "Identity & Access Management — IAM, OAuth/OIDC, SAML, MFA, PAM, zero trust"),
    ("governance-risk-compliance", "Governance, Risk & Compliance — NIST, ISO 27001, SOC2, HIPAA, PCI-DSS, CIS"),
    ("iot-ot-security", "IoT / OT Security — embedded security, SCADA, ICS, industrial control systems"),
    ("blockchain-security", "Blockchain Security — smart contracts, DeFi, wallet security, consensus attacks"),
    ("mobile-security", "Mobile Security — iOS/Android app security, MDM, mobile threat defense"),
    ("social-engineering", "Social Engineering — phishing, vishing, awareness training, human-factor security"),
    ("digital-forensics", "Digital Forensics — disk/memory/network forensics, chain of custody, evidence analysis"),
    ("secure-software-development", "Secure Software Development — SDLC, DevSecOps, supply chain, SBOM"),
    ("zero-trust", "Zero Trust Architecture — identity-centric perimeter, microsegmentation, continuous verification"),
    ("threat-intelligence", "Threat Intelligence — IOCs, TTPs, threat feeds, STIX/TAXII, adversary tracking"),
]

def chat_completion(api_base, api_key, prompt, model="auto", timeout=60, max_retries=3):
    """Send a chat completion request to FreeLLMAPI with retries."""
    url = f"{api_base}/chat/completions"
    headers = {
        "Authorization": f"Bearer {api_key}",
        "Content-Type": "application/json",
    }
    body = json.dumps({
        "model": model,
        "messages": [{"role": "user", "content": prompt}],
    }).encode("utf-8")

    for attempt in range(1, max_retries + 1):
        try:
            req = urllib.request.Request(url, data=body, headers=headers, method="POST")
            with urllib.request.urlopen(req, timeout=timeout) as resp:
                data = json.loads(resp.read().decode("utf-8"))
                return data["choices"][0]["message"]["content"]
        except (urllib.error.URLError, urllib.error.HTTPError, json.JSONDecodeError, KeyError) as e:
            if attempt < max_retries:
                time.sleep(5 * attempt)
            else:
                return None
    return None

def gather_domain(api_base, api_key, domain, description, books_dir):
    """Gather book sources for a single domain."""
    prompt = f"""You are a cybersecurity research librarian. List publicly available, freely accessible cybersecurity book sources, reference guides, official documentation, and public learning resources for the domain: {domain} ({description}).

For each entry provide:
- Title / resource name
- Type (book, guide, official documentation, framework, standard, cheat sheet)
- Author / organization (if known)
- Public URL or source location (only publicly accessible URLs)
- Short description of what it covers
- License or access note

Focus on well-known public resources: NIST publications, OWASP guides, CIS benchmarks, SANS reading room, MITRE ATT&CK, official vendor docs, openly licensed security books.

Output as markdown list grouped by subcategory. Only include publicly and legally accessible resources."""

    content = chat_completion(api_base, api_key, prompt)
    out_path = os.path.join(books_dir, domain, "sources.md")

    if content:
        with open(out_path, "w") as f:
            f.write(f"# Cybersecurity Book Sources — {domain}\n\n")
            f.write(f"Domain description: {description}\n")
            f.write(f"Gathered at: {time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime())}\n")
            f.write(f"Source: FreeLLMAPI ({api_base})\n\n")
            f.write("## Sources\n\n")
            f.write(content + "\n\n")
            f.write("---\n")
            f.write("_Auto-generated by gather.py via FreeLLMAPI._\n")
        return True
    else:
        with open(out_path, "w") as f:
            f.write(f"# Cybersecurity Book Sources — {domain}\n\n")
            f.write(f"Domain description: {description}\n")
            f.write("_Gathering failed — FreeLLMAPI unavailable._\n")
        return False

def main():
    env = load_env()
    api_key = env.get("FREELLM_API_KEY", "")
    api_base = env.get("FREELLM_API_BASE_URL", "http://127.0.0.1:3001/v1")
    timeout = int(env.get("FREELLM_TIMEOUT", "60"))

    if not api_key:
        print("ERROR: FREELLM_API_KEY not set", file=sys.stderr)
        sys.exit(1)

    books_dir = os.path.join(PROJECT_DIR, "books")
    domain_filter = sys.argv[1] if len(sys.argv) > 1 else None

    succeeded = 0
    total = 0
    for domain, description in DOMAINS:
        if domain_filter and domain != domain_filter:
            continue
        total += 1
        os.makedirs(os.path.join(books_dir, domain), exist_ok=True)
        if gather_domain(api_base, api_key, domain, description, books_dir):
            succeeded += 1
            print(f"  ✅ {domain}")
        else:
            print(f"  ❌ {domain}")
        time.sleep(3)

    print(f"\nGather complete: {succeeded}/{total} domains succeeded.")

if __name__ == "__main__":
    main()
