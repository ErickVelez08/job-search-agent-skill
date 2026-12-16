#!/usr/bin/env bash
# Installs the skill with a Unix installer in a throwaway HOME, simulates an older installed
# version, then checks that updating (twice) never touches user data and stays clean.
# Usage: tests/test_installer_update.sh install_linux.sh|Install_macOS.command
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
INSTALLER="${REPO_ROOT}/${1:?installer name required}"
fail() { echo "FAIL: $*" >&2; exit 1; }

run_case() {
  local lang="$1" skill="$2" tracker="$3"
  local home; home="$(mktemp -d)"
  mkdir -p "${home}/.claude" "${home}/Documents"
  local ws="${home}/Documents/WS"
  # Answers: language, workspace, no CV, skip Antigravity (not found), install for Claude Code,
  # then (only asked on later runs) "update existing skill" = yes.
  # On macOS (osascript present) the installer first asks whether to use Finder dialogs: answer no.
  local answers
  if [[ "$(basename "$INSTALLER")" == "Install_macOS.command" ]] && command -v osascript >/dev/null 2>&1; then
    answers="$(printf '%s\nn\n%s\nn\n\nn\ns\ny\n' "$lang" "$ws")"
  else
    answers="$(printf '%s\n%s\n\nn\ns\ny\n' "$lang" "$ws")"
  fi
  run() { printf '%s\n' "$answers" | env -i HOME="$home" PATH="$PATH" bash "$INSTALLER" > "${home}/log_$1.txt" 2>&1 || { cat "${home}/log_$1.txt"; fail "$1 run exited non-zero"; }; }

  run install
  for d in "${ws}/${skill}" "${home}/.claude/skills/${skill}"; do
    diff -rq "${REPO_ROOT}/skills/${skill}" "$d" >/dev/null || fail "fresh install differs from repo in $d"
  done

  # User data that must survive every update, plus an older SKILL.md to update from.
  echo "user data" >> "${ws}/${tracker}"; echo "cv" > "${ws}/cvs/CV_test.pdf"
  local tracker_sum; tracker_sum="$(cksum < "${ws}/${tracker}")"
  for d in "${ws}/${skill}" "${home}/.claude/skills/${skill}"; do echo "old version" > "${d}/SKILL.md"; done

  run update1
  run update2
  for d in "${ws}/${skill}" "${home}/.claude/skills/${skill}"; do
    diff -rq -x '*.bak' "${REPO_ROOT}/skills/${skill}" "$d" >/dev/null || fail "updated skill differs from repo in $d"
    [[ "$(cat "${d}/SKILL.md.bak")" == "old version" ]] || fail "SKILL.md.bak does not hold the replaced version in $d"
    [[ "$(find "$d" -name '*.bak' | wc -l | tr -d ' ')" == "1" ]] || fail "more than one backup in $d"
  done
  grep -q "skill" "${home}/log_update2.txt" || fail "no skill status in second update log"
  [[ "$(cksum < "${ws}/${tracker}")" == "$tracker_sum" ]] || fail "tracker changed"
  [[ -f "${ws}/cvs/CV_test.pdf" ]] || fail "CV removed"
  rm -rf "$home"
  echo "ok: $(basename "$INSTALLER") lang=${lang}"
}

run_case 2 postular-empleos tracker_postulaciones.md
run_case 1 job-search-assistant job_tracker.md
