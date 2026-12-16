#!/usr/bin/env bash
# Compiles every resume template and checks that the PDF is ATS-friendly:
# no LaTeX warnings, text extractable, no ligature glyphs and no hyphen-split words.
# Needs pdflatex (with carlito, hyphenat, microtype) and pdftotext.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
status=0
for tex in "${REPO_ROOT}"/templates/*/cv_base_ats.tex; do
  lang="$(basename "$(dirname "$tex")")"
  out="$(mktemp -d)"
  cp "$tex" "$out/"
  (cd "$out" && pdflatex -interaction=nonstopmode -halt-on-error cv_base_ats.tex > build.txt && pdflatex -interaction=nonstopmode -halt-on-error cv_base_ats.tex > build.txt) \
    || { echo "FAIL [$lang]: compilation error"; tail -20 "$out/build.txt"; status=1; continue; }
  text="$(pdftotext "$out/cv_base_ats.pdf" -)"
  if grep -q "Warning" "$out/cv_base_ats.log"; then echo "FAIL [$lang]: LaTeX warnings"; grep "Warning" "$out/cv_base_ats.log"; status=1; fi
  if printf '%s' "$text" | grep -qF -e 'ﬀ' -e 'ﬁ' -e 'ﬂ' -e 'ﬃ' -e 'ﬄ'; then echo "FAIL [$lang]: ligature glyphs in extracted text"; status=1; fi
  if printf '%s' "$text" | grep -qE '[[:alpha:]]-$'; then echo "FAIL [$lang]: hyphen-split word at a line end"; status=1; fi
  [[ "$(printf '%s' "$text" | wc -w)" -gt 50 ]] || { echo "FAIL [$lang]: too little extractable text"; status=1; }
  [[ $status -eq 0 ]] && echo "ok: templates/${lang}/cv_base_ats.tex"
  rm -rf "$out"
done
exit $status
