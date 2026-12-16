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
5. **Human-Sounding Resume Tailoring (Word / PDF / Overleaf):** Works with Word (`.docx`), Google Docs, PDFs, or Overleaf/LaTeX; scales tailoring effort to the role's score (`5–6` full tailor, `3–4` headline + summary, `1–2` track PDF), strictly bans fabricated skills and AI clichés, runs a senior-recruiter review pass, and enforces clean 1–2 page ATS formatting. On request only, it also cross-checks your resume against your own LinkedIn profile and drafts ready-to-paste improvements for both.
6. **Funnel Tracker & Channel-Aware Follow-Ups:** Separates **Portal-only** applications (check portal status; don't try to send messages where portals don't support them) from **Email / Direct Contact** applications (draft concise follow-ups for user approval at +6 days; auto-close stale rows at +21 days).
7. **Built-In Token & AI Quota Efficiency (`Section 8`):** Scoped tracker reads, archiving of stale rows once the tracker passes ~40 applications, one-time resume extraction, early-exit browsing caps (top 8–10 roles per board), lighter models for routine browsing (when supported), single-pass resume edits, and concise outputs. Together with the 7-day LinkedIn sync limit (`Section 0B`) and score-based tailoring effort (`Section 5`), this gets users on limited AI quotas the most out of every session.
8. **Assisted Applications with Safe Handoffs (`Section 0B`, step 9):** Once you select which roles to apply to (or ask to update your portal resume), the agent uploads your approved CV and submits those selected roles smoothly without asking "yes" twice on every button — pausing only for sign-ins, account creation, missing sensitive fields, new/ambiguous questions, company-specific legal consents, or CAPTCHAs — and it shows you the form before submitting if the salary figure changes or an eligibility/legal declaration appears. No browser? You get the tailored PDF plus ready-to-send answers or email. New reusable, non-sensitive form answers are saved once to your tracker, only with your OK.
9. **Wider Search & Fast Path for Shared Openings (`Sections 0B` & `0C`):** Each round also runs 2–3 targeted web searches on companies' own career pages and ATS portals (Workday, SuccessFactors, Greenhouse, Lever…), opening only official domains. Share a link, LinkedIn post, flyer/screenshot, or friend referral and you get a quick, honest fit verdict (*Strong fit / Optional long-shot / Discard*) without a full round, with no fabricated skills and without storing other people's contact details.

---

## Repository Structure

```text
├── README.md                                  # English guide (this file)
├── README.es.md                               # Guía completa en español
├── LICENSE                                    # MIT License
├── .gitignore                                 # Blocks private trackers, PDFs, and backups
├── Install_Windows.bat                        # Windows one-click launcher (visual WPF wizard)
├── Install_macOS.command                      # macOS setup wizard (Finder pickers + clipboard)
├── install_linux.sh                           # Linux setup wizard (zenity GUI or terminal)
├── installer/
│   └── setup_windows.ps1                      # Native Windows WPF setup wizard (plain-text, offline)
├── skills/
│   ├── job-search-assistant/
│   │   ├── SKILL.md                           # English skill (full playbook)
│   │   └── references/onboarding.md           # First-time onboarding (loaded only when needed)
│   └── postular-empleos/
│       ├── SKILL.md                           # Spanish skill (reglas completas)
│       └── references/onboarding.md           # Onboarding inicial (se carga solo cuando hace falta)
└── templates/
    ├── en/
    │   ├── job_tracker.template.md            # Empty English tracker & verified profile template
    │   └── cv_base_ats.tex                    # ATS-friendly LaTeX resume template (no photo, EEO-safe)
    └── es/
        ├── tracker_postulaciones.template.md  # Plantilla vacía del tracker en español
        └── cv_base_ats.tex                    # Plantilla LaTeX ATS-friendly en español (foto opcional)
```

---

## Quick Installation (about 2 minutes, no Git or terminal needed)

### Fastest Option — OS-Specific Setup Wizard (Recommended)
1. Download the ZIP for your operating system from [**Releases**](https://github.com/ErickVelez08/job-search-agent-skill/releases/latest) (`windows.zip`, `macos.zip`, or `linux.zip` — or click **`Code` → `Download ZIP`**), then **unzip it first** (Windows: right-click → **Extract All**; Mac: double-click). The wizards do not work from inside the ZIP.
2. Run the wizard for your system:
   - **Windows:** Double-click **`Install_Windows.bat`**. A bilingual window opens: pick the language, your private folder, an optional PDF/Word/LaTeX resume, and your agents; then click **`Copy Prompt`** and **`Open Workspace Folder`**.
     *If Windows shows "Windows protected your PC", click **More info → Run anyway** (the script is plain text you can read first).*
   - **macOS:** Double-click **`Install_macOS.command`**. It uses Finder windows, copies your starter prompt to the clipboard, and opens your folder.
     *If macOS says it cannot be opened: right-click the file → **Open** → **Open**. On macOS 15 or later, go to **System Settings → Privacy & Security → Open Anyway**. Alternative: open **Terminal**, type `bash ` (with a space), drag the file into the window, and press Enter.*
   - **Linux:** Open a terminal in the unzipped folder and run `bash install_linux.sh` (graphical `zenity` dialogs if available, plain terminal otherwise).
3. Open the created folder in **Google Antigravity** or **Claude Code** and paste the starter prompt.

**What the wizards do (and never do):** they work 100% offline, never ask for passwords or personal IDs, and **never overwrite** an existing tracker, resume, template, or an already installed skill (your resume is copied as `name (2).pdf` if a file with that name exists). They refuse folders inside this downloaded repository so your private data cannot end up on GitHub.

*(Prefer doing it manually? Follow the 3 steps below.)*

### Step 1 — Download (Manual)
Click the green **`Code`** button at the top of this page → **`Download ZIP`**. Unzip it (Windows: right-click → **Extract All**; Mac: double-click). You get a folder called `job-search-agent-skill-main`.

*(Using Git instead? `git clone https://github.com/ErickVelez08/job-search-agent-skill.git`)*

### Step 2 — Create your private job-search folder
Create a normal folder in **Documents**, for example `Documents/job-search`. Put these inside it:
1. **The skill folder:** copy `skills/job-search-assistant` from the download (Spanish version: `skills/postular-empleos`).
2. **Your resume:** a **PDF or Word (`.docx`) file is enough**; no Overleaf or LaTeX needed.
   - **Google Docs:** *File → Download → Microsoft Word (.docx)* or *PDF*.
   - **Overleaf:** *Menu → Download → Source*, then unzip.
   - Never make your document public or give the agent your account.

It should look like this:
```text
Documents/job-search/
├── job-search-assistant/
│   └── SKILL.md
└── My_Resume.pdf
```
Your tracker (`job_tracker.md`) is created here during onboarding. This folder is private: never upload it to GitHub.

### Step 3 — Open that folder in your agent
- **Google Antigravity:** *File → Open Folder* → choose `job-search`.
- **Claude Code (desktop app):** start a new session and pick the `job-search` folder. **Claude Code (terminal):** run `claude` inside that folder.

That's all you need. The first message below tells the agent where the skill is.

### Optional — Install the skill for every project
Do this only if you want your agent to find the skill automatically in any folder. Agent folders start with a dot (`.gemini`, `.claude`), so they are often hidden. These shortcuts open them directly:

| Agent | Windows: press `Win + R`, paste, press Enter | Mac: Finder → *Go → Go to Folder* (`⇧⌘G`), paste |
| :--- | :--- | :--- |
| Google Antigravity | `%USERPROFILE%\.gemini\config\skills` | `~/.gemini/config/skills` |
| Claude Code | `%USERPROFILE%\.claude\skills` | `~/.claude/skills` |

Paste the whole `job-search-assistant` folder there so the result is `...\skills\job-search-assistant\SKILL.md`, then restart the agent.
- **"Folder not found":** it does not exist yet. Create it once by pasting one command:
  - Windows (PowerShell): `New-Item -ItemType Directory -Force "$HOME\.claude\skills"`
  - Mac (Terminal): `mkdir -p ~/.claude/skills`

  For Antigravity, replace `.claude\skills` with `.gemini\config\skills`.
- The Antigravity folder can vary between versions; check its Skills settings if the skill does not appear.
- Other `SKILL.md`-compatible agents usually read `.agents/skills/<skill-name>/SKILL.md`.

---

## Getting Started

Open a new chat in your `job-search` folder and paste the message below. Replace `My_Resume.pdf` with your file name.

```text
Use the job-search-assistant skill (if you can't find it, read job-search-assistant/SKILL.md in this folder and follow it). Run the first-time onboarding from Section 0A. My resume is the file My_Resume.pdf in this folder. Do not apply to roles I have not selected or send any message without my approval of the draft.
```

The agent reads your resume, asks short questions in 4 blocks, and creates your `job_tracker.md`. After that, start each new search round with:

```text
Use the job-search-assistant skill and run a complete round following Section 0B. Do not apply to roles I have not selected or send any message without my approval of the draft.
```

Optional — improve your resume and LinkedIn together (sign in to LinkedIn yourself in the browser first):

```text
Use the job-search-assistant skill to cross-check my resume against my LinkedIn profile and suggest ready-to-paste improvements for both. Do not edit my profile without my approval.
```

Evaluate one specific opening (link, post, screenshot, or referral):

```text
Use the job-search-assistant skill and evaluate this opening following Section 0C: <paste the link or attach the image>. Do not apply without my approval.
```

---

## Updating to a Newer Version

Because rules (`SKILL.md`) and personal data (`job_tracker.md` and your resumes) are kept separate, updating never loses your applications or profile:
- **With the setup wizard (1 click):** Download the newest OS ZIP from [**Releases**](https://github.com/ErickVelez08/job-search-agent-skill/releases/latest), unzip it, run the wizard pointing to your existing workspace folder, and enable **"Update SKILL.md if already installed"**. Your previous `SKILL.md` is backed up as `SKILL.md.bak`, and your tracker, resumes, and templates are never touched.
- **Manually (30 seconds):** Replace the skill folder contents (`SKILL.md` and its `references/` subfolder) inside your workspace folder (and inside `~/.gemini/config/skills/` or `~/.claude/skills/` if installed globally).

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
