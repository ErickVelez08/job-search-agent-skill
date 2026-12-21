# Changelog

All notable changes to this project are documented in this file.

## [1.2.1] - 2026-12-20

### Added
- **ATS form stability rules** (Section 0B step 9, both skills): choose manual entry over AI CV-parsers that trigger CAPTCHAs or misparse fields (e.g., HiringRoom Step 1) and upload the PDF in the resume field; never press `Enter` inside dropdowns, Select2 inputs, or comboboxes (click/select only to avoid GET reloads that wipe the form or trigger anti-bot checks); enter Education and Experience in strict reverse-chronological order matching the resume.
- **Rejection & cold-funnel learning loop** (Section 0B step 3 & Section 6, both skills): diagnose every new `Rejected` role —or any track/platform reaching ≥10 applications with 0 responses after 14 days— across 5 root-cause patterns (core-tool gap, seniority jump, saturated channel/late apply, generic resume or stale portal fields, off-track role) and propose 1 concrete adjustment before the next batch.
- **Core-tool proficiency gap warning** (Section 2, both skills): flag roles where the #1 daily mandatory tool is rated `Basic` in Section `3.0` as high fast-rejection risk before applying.
- **Channel saturation guidance** (Section 3, both skills): prioritize direct corporate ATS portals, <72 h postings, or contact/referral-backed applications over cold 1-click/Easy Apply roles with >100 applicants or >7 days live.

### Changed
- **Reusable form memory** (Section 5, both skills): added `nationality` / `nacionalidad` as a reusable non-sensitive form field example in Section `3.0` (IDs, date of birth, phone, address, and EEO values remain excluded).

## [1.2.0] - 2026-12-16

### Changed
- **Onboarding moved to `references/onboarding.md`** (both skills): Section 0A in `SKILL.md` is now a short trigger that loads the 4-block onboarding only when the tracker is missing or has `PENDING` fields, so regular search rounds load ~5 KB less per session. The installers already copy the whole skill folder; README manual-update steps now mention the `references/` subfolder.
- **Template paths fixed** (Sections 0A and 5, tracker templates): the skill now points to `templates/cv_base_ats.tex` in the workspace folder (where the installers place it) with `templates/<lang>/` in the repository as fallback, and the tracker header no longer cites the repository-only `skills/<name>/SKILL.md` path.
- **Low-fit score cap** (Section 3): a role with track fit `1` is capped at a total score of `3`, so a tangential role can no longer outrank a strong-fit one just for being recent.
- **Clearer hybrid and per-company rules** (Section 2): the hybrid rule now spells out when an `Evaluate` zone counts as Go, and the per-company cap is 2 active applications in total across tracks, with "active" defined by status.
- **Readable submission exceptions** (Section 0B step 9): the five mandatory pause cases (a–e) are now a list. Behaviour is unchanged.
- **Time-boxed company verification** (Section 1): about 2–3 minutes per company; unconfirmed companies are flagged `Verify` instead of being recommended silently.
- **Archive file wording** (Section 8): no longer assumes a Git setup.
- **Safer, cleaner skill updates (`Windows`, `macOS`, `Linux`):** updating a skill folder that already matches this version now changes nothing (`Already up to date`), and each update keeps a single `SKILL.md.bak` with the version it replaced instead of piling up `SKILL.md (2).bak`, `SKILL.md (3).bak`… The tracker, CVs and templates are still never touched.
- **Market conventions & pay period** (onboarding, Sections 2, 4, 5, tracker templates `3.0`): users choose monthly or annual gross pay and, per target market, page count, photo, references, and resume language; figures are converted to the configured unit (hourly × 160 / × 2,080).
- **Live salary verification** (Section 4): new benchmarks must be checked on the web at that moment, using sources from the last 12 months with link and date; without web search the figure is labeled low confidence.
- **Backward-compatible trackers** (Section 0A): trackers from older versions keep working; missing new rows are asked for and added without repeating onboarding or touching existing data.
- **Templates for any profile:** neutral skill groups and an optional *Projects* section for students, recent graduates, and career changers.
- **Automated tests & CI** (`tests/`, `.github/workflows/ci.yml`): templates must compile with 0 warnings and extract clean ATS text; Linux/macOS installers and the Windows skill-copy functions are tested for fresh install, update from an older version, and a no-op second update that never touches the tracker or CVs.
- **New "Modern Tech Teal" resume templates** (`templates/es` and `templates/en` `cv_base_ats.tex`): single column, `carlito` sans-serif, one `#0F5C6E` accent, `\pdfgentounicode=1` + `\pdfinterwordspaceon` + `hyphenat none` + disabled `fi`/`fl`/`ff` ligatures (ATS parsers read every word letter by letter, with no hyphen splits), one-paragraph summary and one-line stack. Spanish: optional framed photo and single-column references; English: no photo and "References available upon request".
- **Resume rules** (Section 5): base style, a visual check after compiling (orphans, split bullets, lost characters), references policy by language, and photo guidance.
- **Job-board updates** (Section 5): when updating a resume on a portal, also sync the portal's internal summary/experience fields, list and delete old resumes only after the user approves the list, and leave sign-in pages open for the user.
- **Secondary LinkedIn profile in another language** (Section 5): faithful translation of the primary profile with the real language level stated, created only after an explicit "yes".
- **Starter prompt after an update** (all installers): the Section 0B prompt now tells the agent to run the Section 0A onboarding first if the tracker still has `PENDING` fields.

## [1.1.1] - 2026-12-15

### Changed
- **Redesigned Windows Setup Wizard (`installer/setup_windows.ps1`):** modern native WPF UI with navy-indigo gradient header, vector shield mark, `v1.1.1` pill, segmented `EN | ES` toggle, rounded soft-shadow step cards, custom vector checkboxes, crisp primary/success buttons, and a dark terminal-style starter prompt box.
- **Smart AI agent auto-detection (`Windows`, `macOS`, `Linux`):** automatically detects whether Google Antigravity (`~/.gemini`) and Claude Code (`~/.claude`) exist and whether the skill is already installed — pre-selecting only newly detected agents, displaying status pills (`Installed` / `Detected` / `Not found`), and showing the opt-in `Update SKILL.md` toggle only when an existing installation is detected.
- **Dynamic action button & smart starter prompt (`0A` vs `0B`):** Windows primary button adapts automatically (`Create Workspace & Install` / `Install` / `Update Skill`), and all 3 OS installers now output the regular search-round prompt (`Section 0B`) instead of onboarding (`Section 0A`) whenever a tracker already exists or an existing skill is updated.

## [1.1.0] - 2026-12-14

### Added
- **Single source of version (`VERSION`) and `CHANGELOG.md`**, aligned with `installer/setup_windows.ps1` (`v1.1.0`).
- **Mandatory exceptions to direct batch submission** (`Section 0B step 9`): always pause and show before clicking Submit if (a) salary differs from the approved table figure (including slider adjustments), (b) eligibility/legal declarations appear (*work authorization, "I certify…", background/credit checks, relocation, mandatory licenses*), (c) an answer is not literally grounded in `3.0`/`3.1`, (d) the portal privacy checkbox policy is *"Ask me each time"*, or (e) unexpected disqualifying terms appear.
- **Cross-domain redirect check** (`Section 0B step 9`): auto-fill only on the job's verified domain or its recognized ATS; pause and re-run Section 1 channel verification if *Apply* redirects to another domain.
- **One-click portal guard** (`Section 0B step 9`): on profile-based 1-click boards (e.g., Trabajos Diarios, Multitrabajos without screening questions, Computrabajo), pause without clicking *Apply* if the stored profile CV is stale or its salary expectation is below the user's floor.
- **Fixed-increment slider & blocked upload handling** (`Section 0B step 9`): pick the nearest allowed slider step not below the approved expectation (pausing if it changes the approved figure), and hand off protected-page blocked uploads (e.g., SAP SuccessFactors) with the open file chooser and exact PDF path.
- **Post-submit email verification alert** (`Section 0B step 9`): alert the user immediately when an ATS lands on an email-confirmation screen (e.g., Teamtailor `email_verification_needed`).
- **30-day salary benchmark cache & real-level classification** (`Section 4` + tracker templates): classify seniority by actual duties and people management (not title alone) and reuse `(level, city/market, sector)` benchmarks for 30 days in tracker notes.
- **Configurable generic privacy-checkbox policy** (`Section 0A`, `Section 5`, and tracker templates `3.0`), separate from sworn/credit/background-check declarations that always pause.
- **ATS keyword mapping & senior-recruiter 6-second checklist** (`Section 5`): pre-write 6–10 keyword mapping (JD ↔ `3.0`/`3.1`, zero fabrication), Skills-block reordering for scores `3–4`, explicit 4-point senior-recruiter review before exporting, cover-note alignment, and ATS parseability rules (1-column selectable text, standard headings, consistent dates, no skill bars).
- **Installer polish (`Windows`, `macOS`, `Linux`):** auto-creates `cvs/` inside the private workspace for tailored PDFs, and blocks protected Windows system folders (`Windows`, `Program Files`) to prevent permission prompts.

### Changed
- **Single canonical sensitive-data list** (`Section 0`, now including union membership): consolidated sensitive PII/special-category definitions in Section 0 and referenced them from `0B` and `5` to eliminate drift and reduce token overhead.
- **Honest auto-fill boundaries** (`Section 0B`, `Section 5`): auto-fill public contact fields already on the approved resume (never inventing/guessing missing contact fields); answer experience/tool questions strictly from literal `3.1` facts and `3.0` skill levels (never rounding years upward or inferring; always `No` for *"Do NOT have"* tools); pause on unspecified work schedules/shifts.
- **README & template example prompts** aligned with the batch-selection approval flow (`README.md`, `README.es.md`, `templates/`).
- **Pause-exception precision** (`Section 0B step 9`): relocation pauses only when no answer is saved in `3.0`; contact fields from the approved resume no longer trigger exception (c); auto-accept privacy policy limited to hiring-process data processing (no marketing or third-party sharing). README feature 8 now mentions pre-submit pauses.

## [1.0.1] - 2026-12-14

### Added
- **Opt-in safe `SKILL.md` updater** across Windows, macOS, and Linux installers with automatic numbered `.bak` backups.
- Direct CV upload and submission flow after user batch selection (`e38beba`).

## [1.0.0] - 2026-12-14

### Added
- Initial public release with bilingual skills (`skills/postular-empleos/SKILL.md`, `skills/job-search-assistant/SKILL.md`), tracker templates, ATS LaTeX base CV, anti-scam shield, Go/No-Go filters, 0–6 scoring, salary research ladder, and token efficiency rules.
- OS-specific installers (`Install_Windows.bat`, `Install_macOS.command`, `install_linux.sh`) hardened against overwrites and path injection, plus OS-specific Release ZIP links in `README.md` / `README.es.md`.
