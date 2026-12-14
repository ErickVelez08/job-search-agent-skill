#!/usr/bin/env bash
# Job Search Agent Skill - Interactive Setup (macOS / Linux)
# 100% local, offline, plain-text auditable script. Never asks for passwords, IDs, or bank details.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "============================================================"
echo "  Job Search Agent Skill - Setup Wizard (v1.0.0)"
echo "  100% local & offline | Zero credentials requested"
echo "============================================================"
echo ""
echo "Select language / Selecciona idioma:"
echo "  1) English"
echo "  2) Español"
read -r -p "Choice [1/2]: " LANG_CHOICE

if [[ "${LANG_CHOICE}" == "2" ]]; then
  LANG_CODE="es"
  SKILL_NAME="postular-empleos"
  DEFAULT_DIR="${HOME}/Documents/Busqueda-Empleo"
  TRACKER_SRC="${REPO_ROOT}/templates/es/tracker_postulaciones.template.md"
  TRACKER_NAME="tracker_postulaciones.md"
  LATEX_SRC="${REPO_ROOT}/templates/es/cv_base_ats.tex"
  PROMPT_DIR="Carpeta privada de trabajo [${DEFAULT_DIR}]: "
  PROMPT_CV="Ruta a tu CV actual (PDF, .docx o .tex; Enter para omitir): "
  PROMPT_AGY="¿Instalar globalmente en Google Antigravity (~/.gemini/config/skills)? [S/n]: "
  PROMPT_CLAUDE="¿Instalar globalmente en Claude Code (~/.claude/skills)? [S/n]: "
else
  LANG_CODE="en"
  SKILL_NAME="job-search-assistant"
  DEFAULT_DIR="${HOME}/Documents/Job-Search"
  TRACKER_SRC="${REPO_ROOT}/templates/en/job_tracker.template.md"
  TRACKER_NAME="job_tracker.md"
  LATEX_SRC="${REPO_ROOT}/templates/en/cv_base_ats.tex"
  PROMPT_DIR="Private workspace folder [${DEFAULT_DIR}]: "
  PROMPT_CV="Path to your current Resume/CV (PDF, .docx, or .tex; Enter to skip): "
  PROMPT_AGY="Install globally for Google Antigravity (~/.gemini/config/skills)? [Y/n]: "
  PROMPT_CLAUDE="Install globally for Claude Code (~/.claude/skills)? [Y/n]: "
fi

echo ""
read -r -p "${PROMPT_DIR}" TARGET_DIR
TARGET_DIR="${TARGET_DIR:-$DEFAULT_DIR}"
TARGET_DIR="${TARGET_DIR/#\~/$HOME}"

read -r -p "${PROMPT_CV}" CV_PATH
CV_PATH="${CV_PATH/#\~/$HOME}"

read -r -p "${PROMPT_AGY}" INSTALL_AGY
read -r -p "${PROMPT_CLAUDE}" INSTALL_CLAUDE

mkdir -p "${TARGET_DIR}/${SKILL_NAME}" "${TARGET_DIR}/templates"
cp -R "${REPO_ROOT}/skills/${SKILL_NAME}/." "${TARGET_DIR}/${SKILL_NAME}/"

if [[ ! -f "${TARGET_DIR}/${TRACKER_NAME}" ]]; then
  cp "${TRACKER_SRC}" "${TARGET_DIR}/${TRACKER_NAME}"
fi

if [[ -f "${LATEX_SRC}" ]]; then
  cp "${LATEX_SRC}" "${TARGET_DIR}/templates/cv_base_ats.tex"
fi

CV_BASENAME=""
if [[ -n "${CV_PATH}" && -f "${CV_PATH}" ]]; then
  CV_BASENAME="$(basename "${CV_PATH}")"
  if [[ "$(cd "$(dirname "${CV_PATH}")" && pwd)/${CV_BASENAME}" != "${TARGET_DIR}/${CV_BASENAME}" ]]; then
    cp "${CV_PATH}" "${TARGET_DIR}/${CV_BASENAME}"
  fi
fi

if [[ "${INSTALL_AGY:-y}" =~ ^[YySs]?$ ]]; then
  mkdir -p "${HOME}/.gemini/config/skills/${SKILL_NAME}"
  cp -R "${REPO_ROOT}/skills/${SKILL_NAME}/." "${HOME}/.gemini/config/skills/${SKILL_NAME}/"
fi

if [[ "${INSTALL_CLAUDE:-y}" =~ ^[YySs]?$ ]]; then
  mkdir -p "${HOME}/.claude/skills/${SKILL_NAME}"
  cp -R "${REPO_ROOT}/skills/${SKILL_NAME}/." "${HOME}/.claude/skills/${SKILL_NAME}/"
fi

echo ""
echo "============================================================"
if [[ "${LANG_CODE}" == "es" ]]; then
  echo "  ¡Instalación completada! Carpeta: ${TARGET_DIR}"
  echo "  Abre esa carpeta en Antigravity o Claude Code y pega:"
  echo "============================================================"
  if [[ -n "${CV_BASENAME}" ]]; then
    echo "Usa el skill postular-empleos (si no lo encuentras, lee postular-empleos/SKILL.md en esta carpeta y síguelo) y guíame en la configuración inicial (sección 0A) para armar mi perfil, zonas de movilidad, reglas salariales y tracker. Mi CV es el archivo ${CV_BASENAME}."
  else
    echo "Usa el skill postular-empleos (si no lo encuentras, lee postular-empleos/SKILL.md en esta carpeta y síguelo) y guíame en la configuración inicial (sección 0A) para armar mi perfil, zonas de movilidad, reglas salariales y tracker."
  fi
else
  echo "  Setup complete! Workspace: ${TARGET_DIR}"
  echo "  Open that folder in Antigravity or Claude Code and paste:"
  echo "============================================================"
  if [[ -n "${CV_BASENAME}" ]]; then
    echo "Use the job-search-assistant skill (if you cannot find it, read job-search-assistant/SKILL.md in this folder and follow it) and guide me through the initial onboarding (Section 0A) to set up my profile, commute zones, salary rules, and tracker. My resume file is ${CV_BASENAME}."
  else
    echo "Use the job-search-assistant skill (if you cannot find it, read job-search-assistant/SKILL.md in this folder and follow it) and guide me through the initial onboarding (Section 0A) to set up my profile, commute zones, salary rules, and tracker."
  fi
fi
echo ""
