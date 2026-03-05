# Alchemy Lab: Autonomous AI Mission Control ⚡️

[![OpenClaw Engine](https://img.shields.io/badge/OpenClaw-2026.3.2-blue?style=flat-square)](https://github.com/openclaw)
[![Architecture](https://img.shields.io/badge/Architecture-Directory--Based-purple?style=flat-square)](#)
[![Protocol](https://img.shields.io/badge/Protocol-Handshake-green?style=flat-square)](#)
[![Economy](https://img.shields.io/badge/Economy-ClawWork-gold?style=flat-square)](https://github.com/HKUDS/ClawWork)

**Alchemy Lab** is a production-grade, directory-based operating system architecture built on top of [OpenClaw](https://github.com/openclaw). It completely replaces brittle agent org-charts with a hardcoded, filesystem-based "Directory Company." 

This repository provides the exact physical files, protocols, and task blueprints to deploy a team of hyper-specialized, profit-generating AI agents (based on the [ClawWork benchmark](https://github.com/HKUDS/ClawWork)). 

![Alchemy Lab Architecture](./docs/alchemy_lab_architecture.png)

---

## 🛑 The Problem We Solved: "Perfectionism Paralysis"
Traditional AI agent swarms suffer from visibility depth-limits. An AI CEO spins up a "dev agent" or a "research worker" in a sub-session, the worker does the job, but hits context limits and vanishes before reporting back, leaving the CEO in an infinite planning loop. 

## 🟢 The Solution: The Handshake Protocol
We killed the sub-session void. In Alchemy Lab, every specialized agent is isolated to its own physical folder (`/agents/[name]/`). 

The absolute core of this OS is the **Handshake Protocol**: Staff agents do not "communicate" via ephemeral chat contexts. They physically write their progress (`progress: %`, `current_step: text`) to a local `STATUS.md` file in their directory. The AI CEO simply polls these text files via a background cron job. Nothing gets lost. Nothing disappears.

---

## 🏢 The Directory-Based Company Structure

Your entire AI corp is structured as a physical file tree:

```text
~/.openclaw/workspace/alchemy-lab/
├── agents/             
│   ├── alchemist/       (CEO - Strategic oversight & crontab polling)
│   ├── bilal/           (Finance - Crypto Trading & Adaptive Sizing)
│   ├── sage/            (Research - Data parsing & API scraping)
│   ├── buzz/            (Marketing - X/Twitter Developer Engagement)
│   └── scholar/         (Education - PDF Parsing & APA/MLA Citations)
├── memory/              
│   ├── short_term_memory.json (Shared context)
│   └── learnings.md           (Permanent Knowledge Base)
├── tasks/               (Central repository for CEO_REPORT.md)
└── scripts/             (Cron shell scripts like poll_status.sh)
```

---

## ⚙️ Core Features & Specializations

Each agent comes pre-loaded with a `SOUL.md` (Identity/Constraints) and a `TASK.md` (Current Objective) utilizing OpenClaw skills:

**1. Bilal (Finance Sector)**
- Utilizes the `price-tracker` skill.
- Executes the "Adaptive Sizing" mental model: Scores market regimes (RSI, ATR) using `edge inspect` tools and dynamically allocates capital (10%, 20%, 30%) instead of binary trading.

**2. Sage (Data/Integration Sector)**
- Utilizes the `browser-automation` skill.
- Autonomously scrapes and maps high-value repositories (e.g., `public-apis`) to find ungated webhooks and integration points.

**3. Buzz (Marketing Sector)**
- Generates high-impression engagement by scraping curated lists (e.g., `free-for-dev`) and formatting value-driven X (Twitter) threads to build developer communities.

**4. Scholar (Academic Sector)**
- Uses native OpenClaw PDF parsing to read lengthy research docs.
- Enforces strict APA/MLA anti-hallucination rules by querying real academic databases (JSTOR/PubMed) instead of guessing.

---

## 🚀 Quick Start Deployment

**1. Install Dependencies**
Ensure your local server or VPS has OpenClaw `2026.3.2` installed.
```bash
npm install -g openclaw@2026.3.2
```

**2. Secure the Infrastructure with Guardian**
We highly recommend running this alongside the [MyClaw Guardian Watchdog](https://github.com/LeoYeAI/openclaw-guardian) to guarantee 24/7 uptime if the gateway crashes.

**3. Clone & Deploy the Lab**
```bash
# Clone the company structure
git clone https://github.com/YOUR_USERNAME/alchemy-lab-public.git ~/.openclaw/workspace/alchemy-lab

# Install required automation skills via NVM/Clawhub
clawhub install price-tracker
clawhub install browser-automation

# Start the Handshake Polling Cron
chmod +x ~/.openclaw/workspace/alchemy-lab/scripts/poll_status.sh
(crontab -l 2>/dev/null; echo '*/5 * * * * ~/.openclaw/workspace/alchemy-lab/scripts/poll_status.sh') | crontab -
```

**4. Configure API Keys**
Edit `~/.openclaw/agents/main/agent/auth-profiles.json` and ensure you add multiple LLM keys (Google, OpenAI, Anthropic) to avoid strict rate-limiter crashes during intensive scraping runs.

---

## 🛡️ Security Recommendations Before Use

Before pushing YOUR modified version of Alchemy Lab, ensure:
1. **Never commit `.db`, `*.key`, or `auth-profiles.json`.** (This repo includes a strict `.gitignore`).
2. Do not leave Port `3000` (OpenClaw Core) or Port `3389` (XRDP) open to the physical web. Use Tailscale.
3. Replace the placeholder specific tasks in `TASK.md` with your own company's directives.

---
_Built for the OpenClaw Ecosystem._
