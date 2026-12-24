#!/usr/bin/env bash
# Builds everything in site/ that is made from something else:
#   1. copies the shared head, header, and footer from partials/ into every page, and
#   2. remakes the headshot and résumé PDF from the Résumé page (scripts/resume-pdf.sh).
# Netlify publishes site/ exactly as committed, so after editing a partial or the résumé, run this and
# commit what it changed.
# Needs hxincl and WeasyPrint: brew install html-xml-utils weasyprint
set -euo pipefail
cd "$(dirname "$0")"

command -v hxincl >/dev/null || { echo "build.sh needs hxincl: brew install html-xml-utils" >&2; exit 1; }
command -v weasyprint >/dev/null || { echo "build.sh needs WeasyPrint: brew install weasyprint" >&2; exit 1; }

for page in site/*.html site/*/index.html; do
	if ! hxincl -x -b partials/ "$page" >"$page.tmp"; then
		rm -f "$page.tmp"
		echo "build.sh: could not update $page" >&2
		exit 1
	fi
	mv "$page.tmp" "$page"
done
echo "Updated $(ls site/*.html site/*/index.html | wc -l | tr -d ' ') pages from partials/."

# The PDF is made from the Résumé page, so it comes after the pages are up to date.
scripts/resume-pdf.sh
