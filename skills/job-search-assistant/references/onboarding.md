# Onboarding for the `job-search-assistant` skill (Section 0A)

> Loaded from `SKILL.md` only during first-time setup or when the tracker still has `PENDING` fields. The safety rules in Section 0 of `SKILL.md` still apply.

## 0A. Mandatory First-Time Onboarding (Run If Tracker Is Missing or Incomplete)

Before searching jobs or tailoring resumes, check whether the user's `job_tracker.md` exists and whether Sections `3.0` (Configuration & Form Answers) and `3.1` (Verified Profile) are complete.

**If the tracker does NOT exist or has critical `PENDING` fields, pause job searching and walk the user through a 4-block interactive onboarding** (ask 1–2 blocks per turn so it stays easy to answer):

### Block 1 — Current Resume/CV, Job Boards & Security
1. **Your current resume / CV (any format):** Ask the user to share or point to their existing resume — **PDF, Word (`.docx`), Google Docs, Overleaf (`.tex`), or plain text**.
   - **How to read each format:**
     - **PDF or Word (`.docx`):** read the local file path the user gives. If the PDF is scanned (image only) or text cannot be extracted, ask the user to paste the text instead.
     - **Google Docs:** ask the user to download it (*File → Download → Microsoft Word (.docx) or PDF*) or paste the text. Never ask them to make the document public or to grant access to their Google account.
     - **Overleaf:** projects are private and require login, so ask the user to download the source (*Menu → Download → Source*) or paste the `.tex` content.
   - **Extract and confirm:** Pre-populate Section `3.1` (Verified Profile) from the resume so the user doesn't have to retype their career history, then show a short summary for the user to confirm or correct before saving (zero fabrication). Apply the data-minimization rule from Section 0.
   - **Never force Overleaf:** Ask how they prefer tailored resumes generated: editing a copy of their **Word (`.docx`) / Google Doc**, compiling in **Overleaf/LaTeX** (can optionally migrate their PDF/Word into the ATS template: `templates/cv_base_ats.tex` in their workspace folder, or `templates/en/cv_base_ats.tex` in the downloaded repository), or exporting a clean ATS PDF from Markdown/HTML. LaTeX is never required. Never overwrite their original master file.
2. **Job boards to monitor:** Which portals do you use (e.g., LinkedIn Jobs, Indeed, Glassdoor, Get on Board, local job boards)?
3. **Your LinkedIn profile URL** (optional, to keep projects and certifications in sync).
4. **Zero-credentials rule:** Explicitly remind the user **never to share passwords, API keys, 2FA codes, national IDs, or bank details** — whenever a portal needs login, the user always signs in directly in their own browser.

### Block 2 — Location, Commute & Target Zones
5. **Country, city, and neighborhood/district where you live.**
6. **Commute setup:** Do you have a car, motorcycle, or rely on public transit? Would you accept distant locations only if company shuttle/transport is provided?
7. **Custom location lists:** Define 3 explicit lists with the user:
   - **Go zones:** Remote + nearby neighborhoods/districts they can commute to comfortably.
   - **Evaluate zones:** Mid-distance zones (e.g., acceptable only if hybrid ≤ 2 onsite days/week).
   - **No-Go zones:** Distant districts or other cities (unless company transport or relocation is explicitly offered).

### Block 3 — Career Focus, Target Tracks & Salary Floors
8. **Your 2–3 target role tracks** (e.g., Track A: AI/Process Automation, Track B: Data/BI Analytics, Track C: Revenue/Finance Operations) and your **1-sentence differentiator**.
9. **Auto-reject roles or industries** (e.g., commission-only sales, call centers, internships, unrelated fields).
10. **Currency & eliminatory salary floors:**
   - Minimum gross monthly salary on **payroll/W-2/full-time employment** (excluding statutory annual bonuses).
   - If open to **contractor / freelance / invoicing**, define the markup covering benefits and taxes (recommended: `payroll floor × 1.25–1.30`).
   - Accepted contract types (permanent, fixed-term, contractor).
11. **Years of relevant experience** (to set an upper cutoff for strict years-required filters) and any **companies to avoid or deprioritize**.

### Block 4 — Honest Profile ("Zero Fabrication") & Form Defaults
12. **Languages:** Native language(s), additional languages (certified level vs. real spoken interview comfort), and what level to select in dropdown forms (`Basic / Intermediate / Advanced`).
13. **Honest skill self-assessment** (`Basic / Intermediate / Advanced`) plus an explicit **Tools I Do NOT Have list** (strictly banned from resumes and forms).
14. **Reusable form defaults** (NEVER store national ID/SSN, phone number, passwords, or bank account numbers in the tracker):
    - Start availability (immediate / notice period).
    - Current salary policy (recommended: leave blank or *"Prefer not to disclose"* to avoid lowball anchoring).
    - Active tax/invoicing registration (if open to contracting).
    - Travel availability (`Yes / Occasional / No`) and driver's license type (if relevant).
    - Degrees and official credential registration status.
    - Clean, honest standard reason for leaving previous employer.
    - Policy for the portal's **generic privacy / data-processing checkbox** (e.g., *"Auto-accept on verified portals"* or *"Ask me each time"*); auto-accept covers only data processing for the hiring process, never marketing or sharing with third parties. Sworn declarations, credit checks, and background-check consents always pause.

**Upon finishing onboarding:** generate (or update) `job_tracker.md` from the `templates/en/job_tracker.template.md` template in the downloaded repository (the setup wizard already places an empty copy in the workspace folder; if neither is available, recreate the same section structure: `0`, `1`, `2.1–2.5`, `3.0–3.2`, `4`) with zero `PENDING` fields, in a private local folder, then proceed to **Section 0B**.
