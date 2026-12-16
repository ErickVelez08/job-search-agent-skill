#!/usr/bin/env bash
# Builds the three release ZIPs (linux, macos, windows) for the version in VERSION.
# Each ZIP holds one top folder, job-search-agent-skill-<os>/, with the docs, both skills,
# the templates and only that OS's installer. Tests and CI files are left out.
# Usage: tools/build_release.sh [output-dir]   (default: dist/)
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
VERSION="$(tr -d '[:space:]' < "${REPO_ROOT}/VERSION")"
OUT="$(mkdir -p "${1:-${REPO_ROOT}/dist}" && cd "${1:-${REPO_ROOT}/dist}" && pwd -P)"
STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT

COMMON=(CHANGELOG.md LICENSE README.es.md README.md VERSION .gitignore skills templates)

for os in linux macos windows; do
  dir="${STAGE}/job-search-agent-skill-${os}"
  mkdir -p "$dir"
  for item in "${COMMON[@]}"; do cp -R "${REPO_ROOT}/${item}" "$dir/"; done
  case "$os" in
    linux)   cp "${REPO_ROOT}/install_linux.sh" "$dir/"; chmod 755 "$dir/install_linux.sh" ;;
    macos)   cp "${REPO_ROOT}/Install_macOS.command" "$dir/"; chmod 755 "$dir/Install_macOS.command" ;;
    windows) cp "${REPO_ROOT}/Install_Windows.bat" "$dir/"; mkdir -p "$dir/installer"; cp "${REPO_ROOT}/installer/setup_windows.ps1" "$dir/installer/" ;;
  esac
  zip_path="${OUT}/job-search-agent-skill-v${VERSION}-${os}.zip"
  rm -f "$zip_path"
  (cd "$STAGE" && zip -qrX "$zip_path" "job-search-agent-skill-${os}")
  echo "built ${zip_path}"
done
