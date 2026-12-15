#!/usr/bin/env bash
# Job Search Agent Skill - Native Setup Wizard for macOS
# 100% local and offline: no network calls, never asks for passwords, IDs, or bank details.
# Safe by design: never overwrites an existing tracker, resume, template, or installed skill.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"

is_yes() { [[ "${1:-y}" =~ ^[YySs]?$ ]]; }
is_yes_default_no() { [[ "${1:-n}" =~ ^[YySs]$ ]]; }

# Run AppleScript with values passed as arguments (never interpolated into the script).
pick_folder() {
  osascript - "$1" "$2" <<'APPLESCRIPT' 2>/dev/null || true
on run argv
  set thePrompt to item 1 of argv
  set theDefault to item 2 of argv
  try
    return POSIX path of (choose folder with prompt thePrompt default location (POSIX file theDefault))
  on error
    return ""
  end try
end run
APPLESCRIPT
}

pick_file() {
  osascript - "$1" <<'APPLESCRIPT' 2>/dev/null || true
on run argv
  set thePrompt to item 1 of argv
  try
    return POSIX path of (choose file with prompt thePrompt)
  on error
    return ""
  end try
end run
APPLESCRIPT
}

# Returns a destination path that does not exist yet (adds " (2)", " (3)"... before the extension).
unique_path() {
  local dir="$1" name="$2" base ext candidate n=2
  if [[ "$name" == *.* && "$name" != .* ]]; then base="${name%.*}"; ext=".${name##*.}"; else base="$name"; ext=""; fi
  candidate="${dir}/${name}"
  while [[ -e "$candidate" ]]; do candidate="${dir}/${base} (${n})${ext}"; n=$((n + 1)); done
  printf '%s' "$candidate"
}

# Copies the skill folder. Preserves an existing SKILL.md unless UPDATE_EXISTING_SKILL=1 (backs it up first).
install_skill() {
  local dest="$1" backup=""
  if [[ -f "${dest}/SKILL.md" ]]; then
    if [[ "${UPDATE_EXISTING_SKILL:-0}" -eq 1 ]]; then
      backup="$(unique_path "$dest" "SKILL.md.bak")"
      cp "${dest}/SKILL.md" "$backup"
      cp -R "${REPO_ROOT}/skills/${SKILL_NAME}/." "${dest}/"
      echo "  ✓ ${MSG_SKILL_UPDATED} ${dest} ($(basename "$backup"))"
    else
      echo "  • ${MSG_SKILL_KEPT} ${dest}"
    fi
  else
    mkdir -p "$dest"
    cp -R "${REPO_ROOT}/skills/${SKILL_NAME}/." "${dest}/"
    echo "  ✓ ${MSG_SKILL_OK} ${dest}"
  fi
}

echo "============================================================"
echo "  Job Search Agent Skill - macOS Setup Wizard"
echo "  100% local & offline | Zero credentials requested"
echo "============================================================"
echo ""
echo "Select language / Selecciona idioma:"
echo "  1) English"
echo "  2) Español"
read -r -p "Choice [1/2]: " LANG_CHOICE || LANG_CHOICE=""

if [[ "${LANG_CHOICE}" == "2" ]]; then
  LANG_CODE="es"
  SKILL_NAME="postular-empleos"
  DEFAULT_DIR="${HOME}/Documents/Busqueda-Empleo"
  TRACKER_SRC="${REPO_ROOT}/templates/es/tracker_postulaciones.template.md"
  TRACKER_NAME="tracker_postulaciones.md"
  LATEX_SRC="${REPO_ROOT}/templates/es/cv_base_ats.tex"
  MSG_FOLDER_GUI="¿Elegir carpeta privada con ventana de Finder? [S/n]: "
  MSG_FOLDER_TXT="Carpeta privada de trabajo [${DEFAULT_DIR}]: "
  MSG_CV_GUI="¿Elegir tu CV actual (PDF, Word .docx o .tex) con Finder? [S/n]: "
  MSG_CV_TXT="Ruta a tu CV actual (Enter para omitir): "
  MSG_AGY="¿Instalar también globalmente en Google Antigravity (~/.gemini/config/skills)? [S/n]: "
  MSG_CLAUDE="¿Instalar también globalmente en Claude Code (~/.claude/skills)? [S/n]: "
  MSG_UPDATE="Si ya existe un SKILL.md instalado, ¿actualizarlo a la última versión? (Guarda respaldo; nunca toca tu tracker ni CVs) [s/N]: "
  FINDER_FOLDER_PROMPT="Elige tu carpeta privada de búsqueda de empleo"
  FINDER_CV_PROMPT="Selecciona tu CV actual (PDF, .docx o .tex)"
  ERR_ABSOLUTE="La ruta debe ser completa (empezar con / o ~)."
  ERR_IS_FILE="Esa ruta es un archivo, no una carpeta."
  ERR_IN_REPO="No uses una carpeta dentro de este repositorio: tus datos privados podrían terminar en GitHub."
  ERR_CV="No se encontró el CV; se omite (puedes agregarlo luego)."
  MSG_TRACKER_OK="Tracker creado:"
  MSG_TRACKER_KEPT="Se conservó tu tracker existente (no se sobrescribió):"
  MSG_CV_OK="CV copiado (tu original no se modificó):"
  MSG_CV_SAME="Tu CV ya está en la carpeta:"
  MSG_SKILL_OK="Skill instalado en"
  MSG_SKILL_UPDATED="Skill actualizado (respaldo guardado) en"
  MSG_SKILL_KEPT="Ya existe un skill instalado; no se sobrescribió:"
else
  LANG_CODE="en"
  SKILL_NAME="job-search-assistant"
  DEFAULT_DIR="${HOME}/Documents/Job-Search"
  TRACKER_SRC="${REPO_ROOT}/templates/en/job_tracker.template.md"
  TRACKER_NAME="job_tracker.md"
  LATEX_SRC="${REPO_ROOT}/templates/en/cv_base_ats.tex"
  MSG_FOLDER_GUI="Choose your private folder using Finder? [Y/n]: "
  MSG_FOLDER_TXT="Private workspace folder [${DEFAULT_DIR}]: "
  MSG_CV_GUI="Select your current Resume/CV (PDF, Word .docx, or .tex) using Finder? [Y/n]: "
  MSG_CV_TXT="Path to your current Resume/CV (Enter to skip): "
  MSG_AGY="Also install globally for Google Antigravity (~/.gemini/config/skills)? [Y/n]: "
  MSG_CLAUDE="Also install globally for Claude Code (~/.claude/skills)? [Y/n]: "
  MSG_UPDATE="If a previous SKILL.md exists, update it to the latest version? (Backs up old copy; never touches tracker/CVs) [y/N]: "
  FINDER_FOLDER_PROMPT="Choose your private job-search workspace folder"
  FINDER_CV_PROMPT="Select your current Resume / CV (PDF, .docx, or .tex)"
  ERR_ABSOLUTE="The path must be a full path (starting with / or ~)."
  ERR_IS_FILE="That path is a file, not a folder."
  ERR_IN_REPO="Do not use a folder inside this repository: your private data could end up on GitHub."
  ERR_CV="Resume file not found; skipping it (you can add it later)."
  MSG_TRACKER_OK="Tracker created:"
  MSG_TRACKER_KEPT="Existing tracker preserved (not overwritten):"
  MSG_CV_OK="Resume copied (your original was not modified):"
  MSG_CV_SAME="Your resume is already in the folder:"
  MSG_SKILL_OK="Skill installed in"
  MSG_SKILL_UPDATED="Skill updated (backup saved) in"
  MSG_SKILL_KEPT="A skill is already installed there; not overwritten:"
fi

# Validates a folder path; prints the canonical path on success.
validate_dir() {
  local dir="$1"
  dir="${dir/#\~/$HOME}"
  dir="${dir%/}"
  if [[ "$dir" != /* ]]; then echo "  ✗ ${ERR_ABSOLUTE}" >&2; return 1; fi
  if [[ -e "$dir" && ! -d "$dir" ]]; then echo "  ✗ ${ERR_IS_FILE}" >&2; return 1; fi
  case "${dir}/" in "${REPO_ROOT}/"*) echo "  ✗ ${ERR_IN_REPO}" >&2; return 1 ;; esac
  mkdir -p "$dir"
  dir="$(cd "$dir" && pwd -P)"
  case "${dir}/" in "${REPO_ROOT}/"*) echo "  ✗ ${ERR_IN_REPO}" >&2; return 1 ;; esac
  printf '%s' "$dir"
}

# 1. Workspace folder
TARGET_DIR=""
if command -v osascript >/dev/null 2>&1; then
  read -r -p "${MSG_FOLDER_GUI}" USE_FINDER_DIR || USE_FINDER_DIR="n"
  if is_yes "${USE_FINDER_DIR}"; then
    mkdir -p "${DEFAULT_DIR}"
    PICKED="$(pick_folder "${FINDER_FOLDER_PROMPT}" "${DEFAULT_DIR}")"
    if [[ -n "${PICKED}" ]]; then TARGET_DIR="$(validate_dir "${PICKED}" || true)"; fi
  fi
fi
while [[ -z "${TARGET_DIR}" ]]; do
  read -r -p "${MSG_FOLDER_TXT}" INPUT_DIR || { echo ""; exit 1; }
  TARGET_DIR="$(validate_dir "${INPUT_DIR:-$DEFAULT_DIR}" || true)"
done

# 2. Optional resume
CV_PATH=""
if command -v osascript >/dev/null 2>&1; then
  read -r -p "${MSG_CV_GUI}" USE_FINDER_CV || USE_FINDER_CV="n"
  if is_yes "${USE_FINDER_CV}"; then CV_PATH="$(pick_file "${FINDER_CV_PROMPT}")"; fi
fi
if [[ -z "${CV_PATH}" ]]; then
  read -r -p "${MSG_CV_TXT}" CV_PATH || CV_PATH=""
  CV_PATH="${CV_PATH/#\~/$HOME}"
fi

# 3. Optional global installs & opt-in skill update
read -r -p "${MSG_AGY}" INSTALL_AGY || INSTALL_AGY="n"
read -r -p "${MSG_CLAUDE}" INSTALL_CLAUDE || INSTALL_CLAUDE="n"
read -r -p "${MSG_UPDATE}" DO_UPDATE || DO_UPDATE="n"
UPDATE_EXISTING_SKILL=0
if is_yes_default_no "${DO_UPDATE}"; then UPDATE_EXISTING_SKILL=1; fi

echo ""
echo "  ✓ ${TARGET_DIR}"
mkdir -p "${TARGET_DIR}/cvs"
install_skill "${TARGET_DIR}/${SKILL_NAME}"

if [[ ! -e "${TARGET_DIR}/${TRACKER_NAME}" ]]; then
  cp "${TRACKER_SRC}" "${TARGET_DIR}/${TRACKER_NAME}"
  echo "  ✓ ${MSG_TRACKER_OK} ${TRACKER_NAME}"
else
  echo "  • ${MSG_TRACKER_KEPT} ${TRACKER_NAME}"
fi

if [[ -f "${LATEX_SRC}" && ! -e "${TARGET_DIR}/templates/cv_base_ats.tex" ]]; then
  mkdir -p "${TARGET_DIR}/templates"
  cp "${LATEX_SRC}" "${TARGET_DIR}/templates/cv_base_ats.tex"
fi

CV_BASENAME=""
if [[ -n "${CV_PATH}" ]]; then
  if [[ -f "${CV_PATH}" ]]; then
    CV_SRC="$(cd "$(dirname "${CV_PATH}")" && pwd -P)/$(basename "${CV_PATH}")"
    if [[ "$(dirname "${CV_SRC}")" == "${TARGET_DIR}" ]]; then
      CV_BASENAME="$(basename "${CV_SRC}")"
      echo "  • ${MSG_CV_SAME} ${CV_BASENAME}"
    else
      CV_DST="$(unique_path "${TARGET_DIR}" "$(basename "${CV_SRC}")")"
      cp "${CV_SRC}" "${CV_DST}"
      CV_BASENAME="$(basename "${CV_DST}")"
      echo "  ✓ ${MSG_CV_OK} ${CV_BASENAME}"
    fi
  else
    echo "  • ${ERR_CV}"
  fi
fi

if is_yes "${INSTALL_AGY}"; then install_skill "${HOME}/.gemini/config/skills/${SKILL_NAME}"; fi
if is_yes "${INSTALL_CLAUDE}"; then install_skill "${HOME}/.claude/skills/${SKILL_NAME}"; fi

if [[ "${LANG_CODE}" == "es" ]]; then
  if [[ -n "${CV_BASENAME}" ]]; then
    STARTER_PROMPT="Usa el skill postular-empleos (si no lo encuentras, lee postular-empleos/SKILL.md en esta carpeta y síguelo) y guíame en la configuración inicial (sección 0A) para armar mi perfil, zonas de movilidad, reglas salariales y tracker. Mi CV es el archivo ${CV_BASENAME}."
  else
    STARTER_PROMPT="Usa el skill postular-empleos (si no lo encuentras, lee postular-empleos/SKILL.md en esta carpeta y síguelo) y guíame en la configuración inicial (sección 0A) para armar mi perfil, zonas de movilidad, reglas salariales y tracker."
  fi
else
  if [[ -n "${CV_BASENAME}" ]]; then
    STARTER_PROMPT="Use the job-search-assistant skill (if you cannot find it, read job-search-assistant/SKILL.md in this folder and follow it) and guide me through the initial onboarding (Section 0A) to set up my profile, commute zones, salary rules, and tracker. My resume file is ${CV_BASENAME}."
  else
    STARTER_PROMPT="Use the job-search-assistant skill (if you cannot find it, read job-search-assistant/SKILL.md in this folder and follow it) and guide me through the initial onboarding (Section 0A) to set up my profile, commute zones, salary rules, and tracker."
  fi
fi

COPIED=0
if command -v pbcopy >/dev/null 2>&1; then
  printf '%s' "${STARTER_PROMPT}" | pbcopy && COPIED=1 || true
fi

if command -v open >/dev/null 2>&1; then
  open "${TARGET_DIR}" >/dev/null 2>&1 || true
fi

echo ""
echo "============================================================"
if [[ "${LANG_CODE}" == "es" ]]; then
  echo "  ¡Instalación completada! Carpeta: ${TARGET_DIR}"
  if [[ "${COPIED}" -eq 1 ]]; then echo "  (El prompt inicial ya se copió al portapapeles)"; fi
  echo "  Abre esa carpeta en Antigravity o Claude Code y pega:"
else
  echo "  Setup complete! Workspace: ${TARGET_DIR}"
  if [[ "${COPIED}" -eq 1 ]]; then echo "  (Starter prompt copied to your clipboard)"; fi
  echo "  Open that folder in Antigravity or Claude Code and paste:"
fi
echo "============================================================"
printf '%s\n\n' "${STARTER_PROMPT}"
read -r -p "Press Enter to close / Pulsa Enter para cerrar..." _ || true
