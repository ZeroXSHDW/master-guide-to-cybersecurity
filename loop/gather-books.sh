#!/usr/bin/env bash
# shellcheck disable=SC1090
# gather-books.sh — FreeLLMAPI-powered cybersecurity book source gatherer.
#
# Queries FreeLLMAPI (127.0.0.1:3001/v1) for publicly available cybersecurity
# book sources, references, and documentation per domain category, and saves
# structured results into books/<category>/sources.md.
#
# Usage: ./loop/gather-books.sh [--domain <category>] [--once]
#
# Env (sourced from loop/freellmapi.env if present):
#   FREELLM_API_KEY       FreeLLMAPI API key
#   FREELLM_API_BASE_URL  FreeLLMAPI base URL (default http://127.0.0.1:3001/v1)
#   FREELLM_TIMEOUT       curl timeout seconds (default 60)
#   GATHER_DELAY          seconds between domain requests (default 3)
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
ENV_FILE="$PROJECT_DIR/loop/freellmapi.env"

if [ -f "$ENV_FILE" ]; then
  set -a
  source "$ENV_FILE"
  set +a
fi

API_BASE="${FREELLM_API_BASE_URL:-http://127.0.0.1:3001/v1}"
API_KEY="${FREELLM_API_KEY:-}"
TIMEOUT="${FREELLM_TIMEOUT:-60}"
DELAY="${GATHER_DELAY:-3}"
DOMAIN_FILTER="${1:-}"
MAX_RETRIES=3

ts() { date -u +"%Y-%m-%dT%H:%M:%SZ"; }
log() { echo "[$(ts)] $*"; }

# Domain categories matching the books/ directory structure
DOMAINS=(
  "network-security:Network Security — firewalls, IDS/IPS, VPN, network segmentation, protocol security"
  "application-security:Application Security — OWASP Top 10, secure coding, SAST/DAST, web/app vulns"
  "cloud-security:Cloud Security — AWS/Azure/GCP security, container security, Kubernetes, serverless"
  "cryptography:Cryptography — encryption, hashing, PKI, TLS/SSL, digital signatures, key management"
  "incident-response:Incident Response — IR playbooks, forensics, containment, eradication, recovery"
  "malware-analysis:Malware Analysis — static/dynamic analysis, reverse engineering, sandboxing, YARA"
  "penetration-testing:Penetration Testing — methodology, reconnaissance, exploitation, post-exploitation"
  "defensive-security:Defensive Security (Blue Team) — SOC, SIEM, threat hunting, detection engineering"
  "identity-access-management:Identity & Access Management — IAM, OAuth/OIDC, SAML, MFA, PAM, zero trust"
  "governance-risk-compliance:Governance, Risk & Compliance — NIST, ISO 27001, SOC2, HIPAA, PCI-DSS, CIS"
  "iot-ot-security:IoT / OT Security — embedded security, SCADA, ICS, industrial control systems"
  "blockchain-security:Blockchain Security — smart contracts, DeFi, wallet security, consensus attacks"
  "mobile-security:Mobile Security — iOS/Android app security, MDM, mobile threat defense"
  "social-engineering:Social Engineering — phishing, vishing, awareness training, human-factor security"
  "digital-forensics:Digital Forensics — disk/memory/network forensics, chain of custody, evidence analysis"
  "secure-software-development:Secure Software Development — SDLC, DevSecOps, supply chain, SBOM"
  "zero-trust:Zero Trust Architecture — identity-centric perimeter, microsegmentation, continuous verification"
  "threat-intelligence:Threat Intelligence — IOCs, TTPs, threat feeds, STIX/TAXII, adversary tracking"
)

# Ensure books directories exist
for entry in "${DOMAINS[@]}"; do
  domain="${entry%%:*}"
  mkdir -p "$PROJECT_DIR/books/$domain"
done

# Query FreeLLMAPI for book sources in a domain (with retries)
query_domain() {
  local domain="$1"
  local description="$2"
  local out_file="$PROJECT_DIR/books/$domain/sources.md"
  local attempt=1

  log "Gathering sources for domain: $domain (attempt $attempt)"

  local prompt
  prompt="You are a cybersecurity research librarian. List publicly available, freely accessible cybersecurity book sources, reference guides, official documentation, and public learning resources for the domain: $domain ($description).

For each entry provide:
- Title / resource name
- Type (book, guide, official documentation, framework, standard, cheat sheet)
- Author / organization (if known)
- Public URL or source location (only publicly accessible URLs)
- Short description of what it covers
- License or access note (e.g., public domain, freely available, open source)

Focus on well-known public resources such as NIST publications, OWASP guides, CIS benchmarks, SANS reading room, MITRE ATT&CK, official vendor docs, and openly licensed security books. Do NOT include copyrighted paywalled books, pirated material, or non-public vulnerability details.

Output as a markdown list grouped by subcategory. Be comprehensive but only include resources that are publicly and legally accessible."

  local body
  body="$(python3 -c '
import json, sys
print(json.dumps({"model": "auto", "messages": [{"role": "user", "content": sys.argv[1]}]}))
' "$prompt")"

  while [ $attempt -le $MAX_RETRIES ]; do
    local resp
    resp="$(curl -sS --max-time "$TIMEOUT" \
        -H "Authorization: Bearer $API_KEY" \
        -H "Content-Type: application/json" \
        -d "$body" \
        "$API_BASE/chat/completions" 2>/dev/null)" || true

    local content
    content="$(printf '%s' "$resp" | python3 -c '
import json, sys
try:
    d = json.load(sys.stdin)
    print(d["choices"][0]["message"]["content"])
except Exception:
    print("")
' 2>/dev/null || true)"

    if [ -n "$content" ]; then
      {
        echo "# Cybersecurity Book Sources — $domain"
        echo ""
        echo "Domain description: $description"
        echo "Gathered at: $(ts)"
        echo "Source: FreeLLMAPI ($API_BASE)"
        echo ""
        echo "## Sources"
        echo ""
        printf '%s\n' "$content"
        echo ""
        echo "---"
        echo "_Auto-generated by gather-books.sh via FreeLLMAPI. Only publicly accessible resources are listed._"
      } > "$out_file"
      log "  ✅ Saved $out_file"
      return 0
    fi

    log "  ⚠️  Attempt $attempt failed for $domain, retrying in 5s..."
    attempt=$((attempt + 1))
    sleep 5
  done

  log "  ❌ All $MAX_RETRIES attempts failed for domain $domain"
  # Write a placeholder so the domain is still tracked
  {
    echo "# Cybersecurity Book Sources — $domain"
    echo ""
    echo "Domain description: $description"
    echo "Gathered at: $(ts)"
    echo "Source: FreeLLMAPI ($API_BASE)"
    echo ""
    echo "## Sources"
    echo ""
    echo "_Gathering failed — FreeLLMAPI temporarily unavailable for this domain._"
    echo "_Re-run ./loop/gather-books.sh --domain $domain to retry._"
    echo ""
    echo "---"
  } > "$out_file"
  return 1
}

# Run gather for all domains or a filtered one
total=0
succeeded=0
for entry in "${DOMAINS[@]}"; do
  domain="${entry%%:*}"
  description="${entry#*:}"

  if [ -n "$DOMAIN_FILTER" ] && [ "$domain" != "$DOMAIN_FILTER" ]; then
    continue
  fi

  total=$((total + 1))
  if query_domain "$domain" "$description"; then
    succeeded=$((succeeded + 1))
  fi

  # Rate limit delay between domains (skip after the last one)
  if [ "$domain" != "threat-intelligence" ] && [ -z "$DOMAIN_FILTER" ]; then
    log "  Sleeping ${DELAY}s before next domain..."
    sleep "$DELAY"
  fi
done

log "Gather complete: $succeeded/$total domains succeeded."
