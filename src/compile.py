#!/usr/bin/env python3
"""compile.py — FreeLLMAPI-powered master guide compiler (Python).

Behavior mirrors loop/compile-master.sh:
  - aggregates books/<domain>/sources.md into compiled/master-guide.md and index.md
  - writes compiled/coverage.md with per-domain entry counts and thin-domain flags
  - for guides >12,000 chars, writes a 3-window (2,500 chars each) plus
    per-domain review report to compiled/review-log.md instead of a rewrite
  - for small guides, attempts a full rewrite but only accepts it when it
    contains "## " sections and is at least half the original length
"""

import http.client
import json
import os
import re
import sys
import time
import urllib.request
import urllib.error

PROJECT_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ENV_FILE = os.path.join(PROJECT_DIR, "loop", "freellmapi.env")

DOMAIN_ORDER = [
    "network-security", "application-security", "cloud-security", "cryptography",
    "incident-response", "malware-analysis", "penetration-testing", "defensive-security",
    "identity-access-management", "governance-risk-compliance", "iot-ot-security",
    "blockchain-security", "mobile-security", "social-engineering", "digital-forensics",
    "secure-software-development", "zero-trust", "threat-intelligence",
]

REVIEW_THRESHOLD = 12000
WINDOW_CHARS = 2500
DOMAIN_EXCERPT_CHARS = 1200
DOMAIN_TIMEOUT = 25
DOMAIN_RETRY_DELAY = 3
MIN_SOURCES = 5
REVIEW_TIMEOUT = 180


def load_env():
    env = {}
    if os.path.exists(ENV_FILE):
        with open(ENV_FILE) as f:
            for line in f:
                line = line.strip()
                if line and not line.startswith("#") and "=" in line:
                    key, val = line.split("=", 1)
                    env[key.strip()] = val.strip()
    for key in ["FREELLM_API_KEY", "FREELLM_API_BASE_URL", "REVIEW_TIMEOUT"]:
        if key in os.environ:
            env[key] = os.environ[key]
    return env


def chat_completion(api_base, api_key, prompt, timeout=120):
    url = f"{api_base}/chat/completions"
    headers = {"Authorization": f"Bearer {api_key}", "Content-Type": "application/json"}
    body = json.dumps({"model": "auto", "messages": [{"role": "user", "content": prompt}]}).encode("utf-8")
    try:
        req = urllib.request.Request(url, data=body, headers=headers, method="POST")
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            data = json.loads(resp.read().decode("utf-8"))
            return data["choices"][0]["message"]["content"]
    except (urllib.error.URLError, urllib.error.HTTPError, http.client.HTTPException, ConnectionError, TimeoutError, json.JSONDecodeError, KeyError, IndexError):
        return None


def rewrite_accepted(review, original):
    """A full rewrite is accepted only if it looks like a complete guide."""
    return bool(review) and "## " in review and len(review) >= len(original) // 2


def file_title_count(path, min_sources=MIN_SOURCES):
    """Count entries in a sources file, with a bold-title fallback."""
    try:
        with open(path, encoding="utf-8") as f:
            lines = f.read().splitlines()
    except OSError:
        return 0
    count = sum(1 for line in lines if "**Title:**" in line)
    if count < min_sources:
        alt = sum(1 for line in lines if re.match(r"^\*+\s+\*\*", line))
        if alt > count:
            count = alt
    return count


def coverage_rows(project_dir, domain_order=DOMAIN_ORDER):
    """Return (total, weak_domains, rows) for the coverage report."""
    total = 0
    rows = []
    weak = []
    for domain in domain_order:
        src = os.path.join(project_dir, "books", domain, "sources.md")
        titles = file_title_count(src) if os.path.exists(src) else 0
        total += titles
        status = " ⚠️ thin" if titles < MIN_SOURCES else ""
        rows.append(f"| {domain} | {titles} |{status} |")
        if titles < MIN_SOURCES:
            weak.append(f"{domain} ({titles})")
    return total, weak, rows


def write_coverage(project_dir, ts, domain_order=DOMAIN_ORDER):
    """Write compiled/coverage.md and return (total, weak_domains)."""
    total, weak, rows = coverage_rows(project_dir, domain_order)
    path = os.path.join(project_dir, "compiled", "coverage.md")
    os.makedirs(os.path.dirname(path), exist_ok=True)
    lines = [
        "# Coverage Report",
        "",
        f"Generated at: {ts}",
        "",
        "| Domain | Sources | Status |",
        "|---|---|---|",
    ]
    lines.extend(rows)
    lines.extend(["", f"**Total validated entries:** {total}"])
    if weak:
        lines.extend(["", f"**⚠️ Thin/missing domains:** {' '.join(weak)}"])
    else:
        lines.extend(["", f"**All domains meet the minimum of {MIN_SOURCES} sources.**"])
    with open(path, "w") as f:
        f.write("\n".join(lines) + "\n")
    return total, weak


def build_coverage_note(project_dir, ts, domain_order=DOMAIN_ORDER):
    """Write coverage.md and return a one-line summary for logs."""
    total, weak = write_coverage(project_dir, ts, domain_order)
    if weak:
        return f"{total} entries; thin/missing domains: {' '.join(weak)}"
    return f"{total} entries; all domains meet the minimum of {MIN_SOURCES} sources"


def review_windows(text, window=WINDOW_CHARS):
    """Return (number, start, end) tuples for the three review windows."""
    length = len(text)
    if length <= REVIEW_THRESHOLD or window <= 0:
        return []
    starts = [0, (length - window) // 2, length - window]
    return [(n, start, start + window) for n, start in enumerate(starts, start=1)]


def domain_excerpt(src_path, limit=DOMAIN_EXCERPT_CHARS):
    """Return the body after '## Sources', capped at limit characters."""
    try:
        with open(src_path, encoding="utf-8") as f:
            text = f.read()
    except OSError:
        return ""
    marker = "## Sources"
    idx = text.find(marker)
    if idx != -1:
        rest = text[idx + len(marker):]
        body = rest.split("\n", 1)[1] if "\n" in rest else ""
        body = body.strip()
    else:
        body = text.strip()
    if not body:
        body = text.strip()
    return body[:limit]


def domain_excerpts(project_dir, domain_order=DOMAIN_ORDER):
    """Yield (domain, excerpt) for every domain with a sources file."""
    for domain in domain_order:
        src = os.path.join(project_dir, "books", domain, "sources.md")
        if not os.path.exists(src):
            continue
        yield domain, domain_excerpt(src)


def write_report_log(path, ts, chars, coverage_note, sections, domain_sections):
    """Write the multi-window + per-domain review report."""
    os.makedirs(os.path.dirname(path), exist_ok=True)
    text = (
        "# Master Guide Review Log\n\n"
        f"Generated at: {ts}\n"
        f"Guide size: {chars} characters (multi-window + per-domain report mode)\n"
        f"Windows: 3 x {WINDOW_CHARS} chars (beginning/middle/end)\n"
        f"Coverage: {coverage_note}\n\n"
    )
    if sections:
        text += "\n".join(sections) + "\n\n"
    text += "## Per-Domain Reviews\n"
    if domain_sections:
        text += "\n".join(domain_sections) + "\n"
    with open(path, "w") as f:
        f.write(text)


def run_review(api_base, api_key, master, project_dir, review_log, ts, review_timeout, coverage_note):
    """Run the FreeLLMAPI review pass; return (note, new_master_or_None)."""
    chars = len(master)
    if chars > REVIEW_THRESHOLD:
        sections = []
        for number, start, end in review_windows(master):
            prompt = (
                "You are a senior cybersecurity architect and technical editor. "
                f"Review excerpt {number}/3 (characters {start}-{end}) of a ~{chars}-character "
                "master guide to cybersecurity. Provide a concise report (max 400 words) for this "
                "section only: (1) thin or missing topics, (2) duplication or formatting "
                "inconsistencies, and (3) cross-reference opportunities with other sections. "
                "Do NOT rewrite the guide and do not assume content outside this excerpt. "
                "List specific findings with domain references.\n\n"
                f"EXCERPT:\n{master[start:end]}"
            )
            content = chat_completion(api_base, api_key, prompt, timeout=review_timeout)
            if content:
                sections.append(f"### Window {number}/3 (chars {start}-{end})\n{content}")
            else:
                sections.append(f"### Window {number}/3 (chars {start}-{end})\n_review unavailable for this window._")

        domain_sections = []
        for domain, excerpt in domain_excerpts(project_dir):
            prompt = (
                "You are editing a cybersecurity domain section. "
                f"Review this excerpt from the {domain} section of a master guide. "
                "Provide a concise list (max 120 words) of gaps, thin topics, or improvements. "
                "Do NOT rewrite. If the excerpt is insufficient, say so.\n\n"
                f"EXCERPT:\n{excerpt}"
            )
            content = chat_completion(api_base, api_key, prompt, timeout=DOMAIN_TIMEOUT)
            if not content:
                # One retry with a short backoff to absorb transient rate limits.
                time.sleep(DOMAIN_RETRY_DELAY)
                content = chat_completion(api_base, api_key, prompt, timeout=DOMAIN_TIMEOUT)
            if content:
                domain_sections.append(f"### Domain: {domain}\n{content}")
            else:
                domain_sections.append(f"### Domain: {domain}\n_review unavailable._")

        write_report_log(review_log, ts, chars, coverage_note, sections, domain_sections)
        return "report saved", None

    prompt = (
        "You are a senior cybersecurity architect and technical editor. Review the following "
        "compiled master guide to cybersecurity. Reorganize it for logical flow, add "
        "cross-references between related domains, ensure consistent formatting, fix any "
        "duplication, and produce a clean, well-structured final master guide. Keep all source "
        "attributions. Output the complete revised guide in markdown.\n\n"
        f"CONTENT:\n{master}"
    )
    review = chat_completion(api_base, api_key, prompt, timeout=review_timeout)
    if review and rewrite_accepted(review, master):
        return "guide reorganized", review + "\n"
    if review:
        write_review_log(review_log, ts, chars, "guide", review)
        return "rewrite rejected (kept compiled guide)", None
    write_review_log(review_log, ts, chars, "guide", "")
    return "skipped (no valid response)", None


def read_body(src_path):
    """Return the body of a sources file, starting at the '## Sources' heading."""
    with open(src_path) as f:
        lines = f.read().split("\n")
    for i, line in enumerate(lines):
        if line.startswith("## Sources"):
            return "\n".join(lines[i:]).strip()
    return "\n".join(lines).strip()


def build_master(ts, api_base):
    sections = [
        "# The Master Guide to Cybersecurity",
        "",
        "A comprehensive, compiled master repository of all publicly available",
        "cybersecurity knowledge, books, references, and best practices.",
        "",
        "## Generated",
        f"- **Generated at:** {ts}",
        "- **Generated by:** OpenWork + OpenCode coding loop powered by FreeLLMAPI",
        "- **Source repo:** https://github.com/ZeroXSHDW/master-guide-to-cybersecurity",
        "",
        "## Disclaimer",
        "",
        "This repository compiles **publicly available** cybersecurity information only.",
        "It does not host copyrighted books, proprietary tools, or non-public vulnerability details.",
        "All content is attributed to its original public source where known. This guide is for",
        "educational and defensive security purposes.",
        "",
        "## Table of Contents",
        "",
    ]
    for domain in DOMAIN_ORDER:
        src = os.path.join(PROJECT_DIR, "books", domain, "sources.md")
        title = domain
        if os.path.exists(src):
            with open(src) as f:
                first = f.readline().strip()
            if first.startswith("# Cybersecurity Book Sources — "):
                title = first[len("# Cybersecurity Book Sources — "):]
        sections.append(f"- [{title}](#{domain})")
    sections += ["", "---", ""]

    for domain in DOMAIN_ORDER:
        sections.append(f"## {domain}")
        sections.append("")
        src = os.path.join(PROJECT_DIR, "books", domain, "sources.md")
        if os.path.exists(src):
            sections.append(read_body(src))
        else:
            sections.append(f"_No sources gathered for this domain yet. Run `python3 src/gather.py {domain}` to populate._")
        sections += ["", "---", ""]

    sections += [
        "## Appendix: Source Attribution",
        "",
        f"All content in this master guide was gathered via FreeLLMAPI ({api_base})",
        "using the OpenWork + OpenCode autonomous coding loop. Public sources include",
        "NIST publications, OWASP guides, CIS benchmarks, MITRE ATT&CK, SANS reading",
        "room, and other openly accessible cybersecurity references.",
        "",
        "---",
        f"_End of Master Guide to Cybersecurity — compiled {ts}_",
    ]
    return "\n".join(sections) + "\n"


def write_review_log(path, ts, guide_chars, mode, content):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w") as f:
        f.write("# Master Guide Review Log\n\n")
        f.write(f"Generated at: {ts}\n")
        f.write(f"Guide size: {guide_chars} characters ({mode} mode)\n\n")
        f.write(content.strip() + "\n")


def main():
    env = load_env()
    api_key = env.get("FREELLM_API_KEY", "")
    api_base = env.get("FREELLM_API_BASE_URL", "http://127.0.0.1:3002/v1")
    review_timeout = int(env.get("REVIEW_TIMEOUT", str(REVIEW_TIMEOUT)))

    compiled_dir = os.path.join(PROJECT_DIR, "compiled")
    os.makedirs(compiled_dir, exist_ok=True)
    master_path = os.path.join(compiled_dir, "master-guide.md")
    index_path = os.path.join(compiled_dir, "index.md")
    review_log = os.path.join(compiled_dir, "review-log.md")
    build_log = os.path.join(compiled_dir, "build.log")

    ts = time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime())
    master = build_master(ts, api_base)
    with open(master_path, "w") as f:
        f.write(master)

    # Index
    index_lines = [
        "# Master Guide to Cybersecurity — Index",
        "",
        "Compiled master guide of publicly available cybersecurity knowledge.",
        "",
        f"Generated at: {ts}",
        "Source: FreeLLMAPI-powered coding loop",
        "",
        "## Table of Contents",
        "",
    ]
    for domain in DOMAIN_ORDER:
        src = os.path.join(PROJECT_DIR, "books", domain, "sources.md")
        index_lines.append(f"- [{domain}](#{domain})" if os.path.exists(src) else f"- [{domain}](#{domain}) _(no sources yet)_")
    index_lines.append("")
    with open(index_path, "w") as f:
        f.write("\n".join(index_lines) + "\n")

    coverage_note = build_coverage_note(PROJECT_DIR, ts)
    review_note = "not requested"
    new_master = None
    if "--review" in sys.argv and api_key:
        print("Running FreeLLMAPI review pass...")
        review_note, new_master = run_review(
            api_base, api_key, master, PROJECT_DIR, review_log, ts,
            review_timeout, coverage_note,
        )
        if new_master is not None:
            with open(master_path, "w") as f:
                f.write(new_master)
        if review_note == "report saved":
            print("  ✅ Review report saved to compiled/review-log.md")
        elif review_note == "guide reorganized":
            print("  ✅ Review pass complete — master guide reorganized.")
        elif review_note == "skipped (no valid response)":
            print("  ⚠️  Review pass skipped — no valid response from FreeLLMAPI.")
        else:
            print("  ⚠️  Review response rejected — keeping compiled guide.")

    with open(build_log, "w") as f:
        f.write(f"Compile started: {ts}\n")
        f.write(f"Domains processed: {len(DOMAIN_ORDER)}\n")
        f.write(f"Master guide: {master_path}\n")
        f.write(f"Index: {index_path}\n")
        f.write(f"Coverage: {coverage_note}\n")
        f.write(f"Review: {review_note}\n")

    print(f"Master guide: {master_path}")
    print(f"Index: {index_path}")


if __name__ == "__main__":
    main()