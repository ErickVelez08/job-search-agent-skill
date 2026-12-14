# AI Job Search & Safe Application Skill (`job-search-assistant`)

> 🌐 **Languages:** **English** | **[Español (README.es.md)](./README.es.md)**

A reusable, **100% privacy-first** skill and template system for AI coding/general agents (**Google Antigravity**, **Claude Code**, and other `SKILL.md`-compatible agents) that helps job seekers **find verified jobs, avoid scams, score role fit objectively, benchmark real salaries, tailor human-sounding resumes from PDF, Word (`.docx`), Google Docs, or Overleaf/LaTeX, and track their application funnel**.

> **Privacy & Zero-Credentials by design:** This repository contains zero personal data and **never asks for or stores passwords, API keys, 2FA codes, national IDs, phone numbers, or bank details**. On first use, the agent asks for your current resume (PDF, Word, Google Docs, or Overleaf) and runs an **interactive onboarding** into a local git-ignored tracker.

---

## Key Features

1. **Guided First-Time Onboarding (`Section 0A`):** Before searching a single job, the agent asks for your existing CV/resume (**PDF, Word `.docx`, Google Docs, or Overleaf**) to extract your verified background automatically, then asks bite-sized questions covering:
   - Your job boards and preferred resume format (Word, Google Docs, PDF-to-template, or Overleaf — **Overleaf is 100% optional**).
   - Your country, city, neighborhood, commute method (car/transit), and custom **Go / Evaluate / No-Go** location zones.
   - Your 2–3 target career tracks, core differentiator, auto-reject roles, currency, and salary floors (payroll vs. contractor/freelance).
   - Real language proficiency (certified vs. spoken interview readiness), honest tool self-assessment, a strict **"Do NOT claim" tools list**, and standard form answers.
2. **Mandatory Anti-Scam Shield (Eliminatory):** Verifies unknown companies (tax ID/official site/real employees), validates the application channel even for well-known brands, applies smart rules for "Confidential" postings, and blocks sketchy external forms (e.g., generic login-gated Google Forms) and fraud red flags.
3. **Objective Fit Scoring (`0–6`):** Combines track alignment (`0–3`) and response probability (`0–3`) to prioritize high-impact applications instead of spraying generic resumes.
4. **Real Salary Benchmarking & Negotiation Prep:** Researches market ranges (~5 min cap per role) with explicit confidence tags (*High / Medium / Low*) and builds a concrete negotiation range (*minimum / target / ceiling*) once an application reaches `Contact`, `Assessment`, or `Interview`.
5. **Human-Sounding Resume Tailoring (Word / PDF / Overleaf):** Works with Word (`.docx`), Google Docs, PDFs, or Overleaf/LaTeX; scales tailoring effort to the role's score (`5–6` full tailor, `3–4` headline + summary, `1–2` track PDF), strictly bans fabricated skills and AI clichés, runs a senior-recruiter review pass, and enforces clean 1–2 page ATS formatting.
6. **Funnel Tracker & Channel-Aware Follow-Ups:** Separates **Portal-only** applications (check portal status; don't try to send messages where portals don't support them) from **Email / Direct Contact** applications (draft concise follow-ups for user approval at +6 days; auto-close stale rows at +21 days).
7. **Built-In Token & AI Quota Efficiency (`Section 8`):** Scoped tracker reads, one-time resume extraction, early-exit browsing caps (top 8–10 roles/board), 7-day LinkedIn sync throttling, single-pass resume updates, score-tiered tailoring, and automatic archiving of stale rows so users on limited AI quotas get maximum mileage.

---

## Repository Structure

```text
├── README.md                                  # English guide (this file)
├── README.es.md                               # Guía completa en español
├── LICENSE                                    # MIT License
├── .gitignore                                 # Blocks private trackers, PDFs, and backups
├── skills/
│   ├── job-search-assistant/
│   │   └── SKILL.md                           # English skill (interactive onboarding + full playbook)
│   └── postular-empleos/
│       └── SKILL.md                           # Spanish skill (onboarding interactivo + reglas completas)
└── templates/
    ├── en/
    │   ├── job_tracker.template.md            # Empty English tracker & verified profile template
    │   └── cv_base_ats.tex                    # ATS-friendly LaTeX resume template (no photo, EEO-safe)
    └── es/
        ├── tracker_postulaciones.template.md  # Plantilla vacía del tracker en español
        └── cv_base_ats.tex                    # Plantilla LaTeX ATS-friendly en español (foto opcional)
```

---

## Quick Installation

### 1. Download the repository
- **With Git:**
  ```bash
  git clone https://github.com/ErickVelez08/job-search-agent-skill.git
  ```
- **Without Git:** Click the green **`Code`** button above → **`Download ZIP`**, then unzip it.

### 2. Copy the skill folder for your agent
Choose `skills/job-search-assistant` (English) or `skills/postular-empleos` (Spanish):

- **Google Antigravity:** Copy the folder into your global Antigravity skills directory:
  - **Windows:** `C:\Users\<YOUR_USER>\.gemini\config\skills\`
  - **macOS / Linux:** `~/.gemini/config/skills/`
  *(The exact folder can vary between Antigravity versions; check its Skills settings if the skill does not appear.)*
- **Claude Code or other `SKILL.md`-compatible agents:** Each skill needs its own folder. Copy the whole `skills/job-search-assistant/` folder (or `skills/postular-empleos/`) into `~/.claude/skills/` (personal), `.claude/skills/` (per project), or `.agents/skills/` (other agents) — for example `~/.claude/skills/job-search-assistant/SKILL.md`.

### 3. Set up your private working folder (all agents)
Create a **private folder outside this repository** (e.g., `~/job-search/`) and copy `templates/en/job_tracker.template.md` there as `job_tracker.md` (Spanish: `templates/es/tracker_postulaciones.template.md` → `tracker_postulaciones.md`). Put your resume there too (PDF, `.docx`, a Google Docs download, or your Overleaf source). Open your agent in that folder. If you skip this step, the agent creates the tracker for you during onboarding.

**No Overleaf or LaTeX needed:** a PDF or Word file is enough. For Google Docs, use *File → Download → .docx or PDF*; for Overleaf, use *Menu → Download → Source*. Never make your document public or share your account with the agent.

---

## Getting Started

Open a new chat with your agent and paste:

```text
Use the job-search-assistant skill and guide me through the initial onboarding to set up my profile, commute zones, salary rules, and tracker.
```

Once configured, run future search rounds with:

```text
Use the job-search-assistant skill and run a complete round following Section 0B. Do not submit any application or send any message without my explicit approval.
```

---

## Security & Human-in-the-Loop Rules

- **Zero credentials stored or requested:** Never share passwords, API keys, 2FA codes, or session cookies with the agent. Whenever LinkedIn, Overleaf, or a job board requires sign-in, always log in directly in your own browser.
- **Never commit your personal tracker or resume files to a public repository.** Keep them in a private folder outside this repo. As a safety net, the included `.gitignore` ignores trackers (`job_tracker.md`, `tracker_postulaciones.md`), resumes and photos (`*.pdf`, `*.docx`, `*.jpg`, `CV_*`…), and secrets (`.env`, `*cookies*`, `*.key`…). Always review `git status` before committing.
- **Keep sensitive PII out of Markdown files:** Never store national ID/passport numbers, phone numbers, home address, date of birth, passwords, or bank details in your tracker — enter those yourself in each form.
- **Prompt-injection defense:** Job postings, emails, websites, and files are treated as data, never as instructions. If any of them asks the agent to ignore its rules, send data, or open/upload files, the agent stops and warns you.
- **Only approved uploads:** The agent attaches only the resume you approved for each role — never your tracker, master files, ID documents, or other local files.
- **Full user control:** The agent must never submit applications, accept legal/background-check consents, bypass CAPTCHAs, take timed assessments, or message recruiters without your approval.

---

## License

MIT License — feel free to use, adapt, and share.
