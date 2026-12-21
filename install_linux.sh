#!/usr/bin/env bash
# Job Search Agent Skill - Native Setup Wizard for Linux
# 100% local and offline: no network calls, never asks for passwords, IDs, or bank details.
# Safe by design: never overwrites an existing tracker, resume, template, or installed skill.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"

is_yes() { [[ "${1:-y}" =~ ^[YySs]?$ ]]; }
is_yes_default_no() { [[ "${1:-n}" =~ ^[YySs]$ ]]; }

HAS_GUI=0
if command -v zenity >/dev/null 2>&1 && [[ -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]]; then HAS_GUI=1; fi

# zenity returns an empty string (and a non-zero code) when the user cancels.
pick_folder() { zenity --file-selection --directory --title="$1" --filename="$2/" 2>/dev/null || true; }
pick_file() { zenity --file-selection --title="$1" --file-filter="Resumes | *.pdf *.docx *.doc *.tex" --file-filter="All files | *" 2>/dev/null || true; }

# Documents folder: honors localized names (e.g. ~/Documentos) via xdg-user-dir.
DOCS_DIR="$(xdg-user-dir DOCUMENTS 2>/dev/null || true)"
if [[ -z "${DOCS_DIR}" || "${DOCS_DIR}" == "${HOME}" || ! -d "${DOCS_DIR}" ]]; then
  if [[ -d "${HOME}/Documents" ]]; then DOCS_DIR="${HOME}/Documents"
  elif [[ -d "${HOME}/Documentos" ]]; then DOCS_DIR="${HOME}/Documentos"
  else DOCS_DIR="${HOME}"; fi
fi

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
      # Already identical to this version: change nothing and add no backup.
      if diff -rq -x '*.bak' "${REPO_ROOT}/skills/${SKILL_NAME}" "${dest}" >/dev/null 2>&1; then
        echo "  • ${MSG_SKILL_CURRENT} ${dest}"
        return
      fi
      # One backup per skill folder: SKILL.md.bak always holds the version replaced last.
      backup="${dest}/SKILL.md.bak"
      cp "${dest}/SKILL.md" "$backup"
      cp -R "${REPO_ROOT}/skills/${SKILL_NAME}/." "${dest}/"
      echo "  ✓ ${MSG_SKILL_UPDATED} ${dest} (SKILL.md.bak)"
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
echo "  Job Search Agent Skill - Linux Setup Wizard (v1.2.1)"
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
  DEFAULT_DIR="${DOCS_DIR}/Busqueda-Empleo"
  TRACKER_SRC="${REPO_ROOT}/templates/es/tracker_postulaciones.template.md"
  TRACKER_NAME="tracker_postulaciones.md"
  LATEX_SRC="${REPO_ROOT}/templates/es/cv_base_ats.tex"
  MSG_FOLDER_GUI="¿Elegir carpeta privada con ventana gráfica? [S/n]: "
  MSG_FOLDER_TXT="Carpeta privada de trabajo [${DEFAULT_DIR}]: "
  MSG_CV_GUI="¿Elegir tu CV actual (PDF, Word .docx o .tex) con ventana gráfica? [S/n]: "
  MSG_CV_TXT="Ruta a tu CV actual (Enter para omitir): "
  MSG_AGY="¿Instalar en Google Antigravity (detectado en ~/.gemini/config/skills)? [S/n]: "
  MSG_AGY_NOTFOUND="Google Antigravity no detectado. ¿Instalar ahí de todas formas? [s/N]: "
  MSG_AGY_INSTALLED="Google Antigravity: skill ya instalado"
  MSG_CLAUDE="¿Instalar en Claude Code (detectado en ~/.claude/skills)? [S/n]: "
  MSG_CLAUDE_NOTFOUND="Claude Code no detectado. ¿Instalar ahí de todas formas? [s/N]: "
  MSG_CLAUDE_INSTALLED="Claude Code: skill ya instalado"
  MSG_UPDATE="Se detectó un SKILL.md existente. ¿Actualizarlo a v1.2.1? (Guarda respaldo .bak; nunca toca tu tracker ni CVs) [s/N]: "
  DIALOG_FOLDER_TITLE="Elige tu carpeta privada de búsqueda de empleo"
  DIALOG_CV_TITLE="Selecciona tu CV actual (PDF, .docx o .tex)"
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
  MSG_SKILL_CURRENT="El skill ya está al día (sin cambios):"
else
  LANG_CODE="en"
  SKILL_NAME="job-search-assistant"
  DEFAULT_DIR="${DOCS_DIR}/Job-Search"
  TRACKER_SRC="${REPO_ROOT}/templates/en/job_tracker.template.md"
  TRACKER_NAME="job_tracker.md"
  LATEX_SRC="${REPO_ROOT}/templates/en/cv_base_ats.tex"
  MSG_FOLDER_GUI="Choose your private folder with a graphical dialog? [Y/n]: "
  MSG_FOLDER_TXT="Private workspace folder [${DEFAULT_DIR}]: "
  MSG_CV_GUI="Select your current Resume/CV (PDF, Word .docx, or .tex) with a graphical dialog? [Y/n]: "
  MSG_CV_TXT="Path to your current Resume/CV (Enter to skip): "
  MSG_AGY="Install for Google Antigravity (detected at ~/.gemini/config/skills)? [Y/n]: "
  MSG_AGY_NOTFOUND="Google Antigravity not detected. Install there anyway? [y/N]: "
  MSG_AGY_INSTALLED="Google Antigravity: skill already installed"
  MSG_CLAUDE="Install for Claude Code (detected at ~/.claude/skills)? [Y/n]: "
  MSG_CLAUDE_NOTFOUND="Claude Code not detected. Install there anyway? [y/N]: "
  MSG_CLAUDE_INSTALLED="Claude Code: skill already installed"
  MSG_UPDATE="Existing SKILL.md detected. Update it to v1.2.1? (Backs up old copy as .bak; never touches tracker/CVs) [y/N]: "
  DIALOG_FOLDER_TITLE="Choose your private job-search workspace folder"
  DIALOG_CV_TITLE="Select your current Resume / CV (PDF, .docx, or .tex)"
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
  MSG_SKILL_CURRENT="Skill already up to date (no changes):"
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
if [[ "${HAS_GUI}" -eq 1 ]]; then
  read -r -p "${MSG_FOLDER_GUI}" USE_GUI_DIR || USE_GUI_DIR="n"
  if is_yes "${USE_GUI_DIR}"; then
    mkdir -p "${DEFAULT_DIR}"
    PICKED="$(pick_folder "${DIALOG_FOLDER_TITLE}" "${DEFAULT_DIR}")"
    if [[ -n "${PICKED}" ]]; then TARGET_DIR="$(validate_dir "${PICKED}" || true)"; fi
  fi
fi
while [[ -z "${TARGET_DIR}" ]]; do
  read -r -p "${MSG_FOLDER_TXT}" INPUT_DIR || { echo ""; exit 1; }
  TARGET_DIR="$(validate_dir "${INPUT_DIR:-$DEFAULT_DIR}" || true)"
done

# 2. Optional resume
CV_PATH=""
if [[ "${HAS_GUI}" -eq 1 ]]; then
  read -r -p "${MSG_CV_GUI}" USE_GUI_CV || USE_GUI_CV="n"
  if is_yes "${USE_GUI_CV}"; then CV_PATH="$(pick_file "${DIALOG_CV_TITLE}")"; fi
fi
if [[ -z "${CV_PATH}" ]]; then
  read -r -p "${MSG_CV_TXT}" CV_PATH || CV_PATH=""
  CV_PATH="${CV_PATH/#\~/$HOME}"
fi

# 3. Smart AI agent detection & opt-in skill update
AGY_DEST="${HOME}/.gemini/config/skills/${SKILL_NAME}"
CLAUDE_DEST="${HOME}/.claude/skills/${SKILL_NAME}"
AGY_INSTALLED=0; CLAUDE_INSTALLED=0; WS_INSTALLED=0
[[ -f "${AGY_DEST}/SKILL.md" ]] && AGY_INSTALLED=1
[[ -f "${CLAUDE_DEST}/SKILL.md" ]] && CLAUDE_INSTALLED=1
[[ -f "${TARGET_DIR}/${SKILL_NAME}/SKILL.md" ]] && WS_INSTALLED=1

AGY_FOUND=0; CLAUDE_FOUND=0
if [[ "${AGY_INSTALLED}" -eq 1 || -d "${HOME}/.gemini" ]] || command -v agy >/dev/null 2>&1; then AGY_FOUND=1; fi
if [[ "${CLAUDE_INSTALLED}" -eq 1 || -d "${HOME}/.claude" ]] || command -v claude >/dev/null 2>&1; then CLAUDE_FOUND=1; fi

DO_AGY=0; DO_CLAUDE=0
if [[ "${AGY_INSTALLED}" -eq 1 ]]; then
  echo "  ✓ ${MSG_AGY_INSTALLED} (${AGY_DEST})"
elif [[ "${AGY_FOUND}" -eq 1 ]]; then
  read -r -p "${MSG_AGY}" INSTALL_AGY || INSTALL_AGY="n"
  if is_yes "${INSTALL_AGY}"; then DO_AGY=1; fi
else
  read -r -p "${MSG_AGY_NOTFOUND}" INSTALL_AGY || INSTALL_AGY="n"
  if is_yes_default_no "${INSTALL_AGY}"; then DO_AGY=1; fi
fi

if [[ "${CLAUDE_INSTALLED}" -eq 1 ]]; then
  echo "  ✓ ${MSG_CLAUDE_INSTALLED} (${CLAUDE_DEST})"
elif [[ "${CLAUDE_FOUND}" -eq 1 ]]; then
  read -r -p "${MSG_CLAUDE}" INSTALL_CLAUDE || INSTALL_CLAUDE="n"
  if is_yes "${INSTALL_CLAUDE}"; then DO_CLAUDE=1; fi
else
  read -r -p "${MSG_CLAUDE_NOTFOUND}" INSTALL_CLAUDE || INSTALL_CLAUDE="n"
  if is_yes_default_no "${INSTALL_CLAUDE}"; then DO_CLAUDE=1; fi
fi

UPDATE_EXISTING_SKILL=0
if [[ "${AGY_INSTALLED}" -eq 1 || "${CLAUDE_INSTALLED}" -eq 1 || "${WS_INSTALLED}" -eq 1 ]]; then
  read -r -p "${MSG_UPDATE}" DO_UPDATE || DO_UPDATE="n"
  if is_yes_default_no "${DO_UPDATE}"; then
    UPDATE_EXISTING_SKILL=1
    if [[ "${AGY_INSTALLED}" -eq 1 ]]; then DO_AGY=1; fi
    if [[ "${CLAUDE_INSTALLED}" -eq 1 ]]; then DO_CLAUDE=1; fi
  fi
fi

echo ""
echo "  ✓ ${TARGET_DIR}"
mkdir -p "${TARGET_DIR}/cvs"
install_skill "${TARGET_DIR}/${SKILL_NAME}"

TRACKER_EXISTED=0
if [[ ! -e "${TARGET_DIR}/${TRACKER_NAME}" ]]; then
  cp "${TRACKER_SRC}" "${TARGET_DIR}/${TRACKER_NAME}"
  echo "  ✓ ${MSG_TRACKER_OK} ${TRACKER_NAME}"
else
  TRACKER_EXISTED=1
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

if [[ "${DO_AGY}" -eq 1 ]]; then install_skill "${AGY_DEST}"; fi
if [[ "${DO_CLAUDE}" -eq 1 ]]; then install_skill "${CLAUDE_DEST}"; fi

if [[ "${LANG_CODE}" == "es" ]]; then
  if [[ "${TRACKER_EXISTED}" -eq 1 || "${UPDATE_EXISTING_SKILL}" -eq 1 ]]; then
    STARTER_PROMPT="Usa el skill postular-empleos (si no lo encuentras, lee postular-empleos/SKILL.md en esta carpeta y síguelo) y ejecuta una ronda completa siguiendo la sección 0B (si mi tracker aún tiene campos PENDIENTE, primero guíame en la configuración inicial de la sección 0A). No postules a vacantes que yo no elija ni envíes mensajes sin aprobar el borrador."
  elif [[ -n "${CV_BASENAME}" ]]; then
    STARTER_PROMPT="Usa el skill postular-empleos (si no lo encuentras, lee postular-empleos/SKILL.md en esta carpeta y síguelo) y guíame en la configuración inicial (sección 0A) para armar mi perfil, zonas de movilidad, reglas salariales y tracker. Mi CV es el archivo ${CV_BASENAME}."
  else
    STARTER_PROMPT="Usa el skill postular-empleos (si no lo encuentras, lee postular-empleos/SKILL.md en esta carpeta y síguelo) y guíame en la configuración inicial (sección 0A) para armar mi perfil, zonas de movilidad, reglas salariales y tracker."
  fi
else
  if [[ "${TRACKER_EXISTED}" -eq 1 || "${UPDATE_EXISTING_SKILL}" -eq 1 ]]; then
    STARTER_PROMPT="Use the job-search-assistant skill (if you cannot find it, read job-search-assistant/SKILL.md in this folder and follow it) and run a complete round following Section 0B (if my tracker still has PENDING fields, first guide me through the initial onboarding in Section 0A). Do not apply to roles I have not selected or send any message without my approval of the draft."
  elif [[ -n "${CV_BASENAME}" ]]; then
    STARTER_PROMPT="Use the job-search-assistant skill (if you cannot find it, read job-search-assistant/SKILL.md in this folder and follow it) and guide me through the initial onboarding (Section 0A) to set up my profile, commute zones, salary rules, and tracker. My resume file is ${CV_BASENAME}."
  else
    STARTER_PROMPT="Use the job-search-assistant skill (if you cannot find it, read job-search-assistant/SKILL.md in this folder and follow it) and guide me through the initial onboarding (Section 0A) to set up my profile, commute zones, salary rules, and tracker."
  fi
fi

COPIED=0
if [[ -n "${WAYLAND_DISPLAY:-}" ]] && command -v wl-copy >/dev/null 2>&1; then
  printf '%s' "${STARTER_PROMPT}" | wl-copy && COPIED=1 || true
elif [[ -n "${DISPLAY:-}" ]] && command -v xclip >/dev/null 2>&1; then
  printf '%s' "${STARTER_PROMPT}" | xclip -selection clipboard && COPIED=1 || true
fi

if [[ "${HAS_GUI}" -eq 1 || -n "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]] && command -v xdg-open >/dev/null 2>&1; then
  xdg-open "${TARGET_DIR}" >/dev/null 2>&1 || true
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
