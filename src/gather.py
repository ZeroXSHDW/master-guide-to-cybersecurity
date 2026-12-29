#!/usr/bin/env python3
"""gather.py — FreeLLMAPI-powered cybersecurity book source gatherer (Python).

Behavior mirrors loop/gather-books.sh:
  - 5 attempts per domain with backoff
  - accepts only responses containing a real source list (>=5 "**Title:**" entries)
  - never overwrites previously valid sources with a failure placeholder
"""

import http.client
import json
import os
import sys
import time
import urllib.request
import urllib.error

PROJECT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ENV_FILE = os.path.join(PROJECT_DIR, "loop", "freellmapi.env")

MAX_RETRIES = 5
MIN_SOURCES = 5
DELAY = 3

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


def load_env():
    """Load FreeLLMAPI credentials from env file and environment."""
    env = {}
    if os.path.exists(ENV_FILE):
        with open(ENV_FILE) as f:
            for line in f:
                line = line.strip()
                if line and not line.startswith("#") and "=" in line:
                    key, val = line.split("=", 1)
                    env[key.strip()] = val.strip()
    for key in ["FREELLM_API_KEY", "FREELLM_API_BASE_URL", "FREELLM_TIMEOUT"]:
        if key in os.environ:
            env[key] = os.environ[key]
    return env


def chat_completion(api_base, api_key, prompt, timeout=60):
    """Send a single chat completion request; return content or None."""
    url = f"{api_base}/chat/completions"
    headers = {
        "Authorization": f"Bearer {api_key}",
        "Content-Type": "application/json",
    }
    body = json.dumps({
        "model": "auto",
        "messages": [{"role": "user", "content": prompt}],
    }).encode("utf-8")
    try:
        req = urllib.request.Request(url, data=body, headers=headers, method="POST")
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            data = json.loads(resp.read().decode("utf-8"))
            return data["choices"][0]["message"]["content"]
    except (urllib.error.URLError, urllib.error.HTTPError, http.client.HTTPException, ConnectionError, TimeoutError, json.JSONDecodeError, KeyError, IndexError):
        return None


def is_usable(content):
    """True when the response looks like a real source list."""
    if not content:
        return False
    return content.count("**Title:**") >= MIN_SOURCES


def write_placeholder(out_path, domain, description, api_base):
    with open(out_path, "w") as f:
        f.write(f"# Cybersecurity Book Sources — {domain}\n\n")
        f.write(f"Domain description: {description}\n")
        f.write(f"Gathered at: {time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime())}\n")
        f.write(f"Source: FreeLLMAPI ({api_base})\n\n")
        f.write("## Sources\n\n")
        f.write("_Gathering failed — FreeLLMAPI temporarily unavailable for this domain._\n")
        f.write(f"_Re-run ./loop/gather-books.sh --domain {domain} to retry._\n\n")
        f.write("---\n")


def existing_is_valid(out_path):
    """True when the file exists and does not contain a failure placeholder."""
    if not os.path.exists(out_path):
        return False
    try:
        with open(out_path) as f:
            return "Gathering failed" not in f.read()
    except OSError:
        return False


def gather_domain(api_base, api_key, domain, description, books_dir, timeout=60):
    """Gather book sources for a single domain. Returns True on success."""
    prompt = (
        f"List 10 publicly available cybersecurity resources for {domain}. "
        "Include: title, type, author/org, URL, and short description. "
        "Focus on NIST, OWASP, CIS, MITRE, SANS, and official vendor docs. "
        "Output as markdown bullet list with **Title:** entries."
    )
    out_path = os.path.join(books_dir, domain, "sources.md")

    for attempt in range(1, MAX_RETRIES + 1):
        print(f"Gathering sources for domain: {domain} (attempt {attempt})")
        content = chat_completion(api_base, api_key, prompt, timeout=timeout)
        if is_usable(content):
            with open(out_path, "w") as f:
                f.write(f"# Cybersecurity Book Sources — {domain}\n\n")
                f.write(f"Domain description: {description}\n")
                f.write(f"Gathered at: {time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime())}\n")
                f.write(f"Source: FreeLLMAPI ({api_base})\n\n")
                f.write("## Sources\n\n")
                f.write(content.strip() + "\n\n")
                f.write("---\n")
                f.write("_Auto-generated by gather.py via FreeLLMAPI. Only publicly accessible resources are listed._\n")
            print(f"  ✅ Saved {out_path} ({content.count('**Title:**')} sources)")
            return True
        print(f"  ⚠️  Attempt {attempt} produced no usable source list for {domain}, retrying in 5s...")
        if attempt < MAX_RETRIES:
            time.sleep(5)

    print(f"  ❌ All {MAX_RETRIES} attempts failed for domain {domain}")
    # Do not clobber a previously good source file with a failure placeholder.
    if existing_is_valid(out_path):
        print("  ℹ️  Keeping existing valid sources (not overwriting with failure placeholder).")
        return False
    write_placeholder(out_path, domain, description, api_base)
    return False


def main():
    env = load_env()
    api_key = env.get("FREELLM_API_KEY", "")
    api_base = env.get("FREELLM_API_BASE_URL", "http://127.0.0.1:3002/v1")
    timeout = int(env.get("FREELLM_TIMEOUT", "60"))

    if not api_key:
        print("ERROR: FREELLM_API_KEY not set", file=sys.stderr)
        sys.exit(1)

    books_dir = os.path.join(PROJECT_DIR, "books")
    domain_filter = None
    args = sys.argv[1:]
    if args and args[0] == "--domain":
        args = args[1:]
    if args:
        domain_filter = args[0]

    succeeded = 0
    total = 0
    for domain, description in DOMAINS:
        if domain_filter and domain != domain_filter:
            continue
        total += 1
        os.makedirs(os.path.join(books_dir, domain), exist_ok=True)
        if gather_domain(api_base, api_key, domain, description, books_dir, timeout):
            succeeded += 1
        else:
            print(f"  ❌ {domain}")
        if not domain_filter and domain != "threat-intelligence":
            time.sleep(DELAY)

    print(f"\nGather complete: {succeeded}/{total} domains succeeded.")


if __name__ == "__main__":
    main()