#!/usr/bin/env bash
# Copies the shared head, header, and footer from partials/ into every page in site/.
# Netlify publishes site/ exactly as committed, so after editing a partial, run this and commit the pages.
# Needs hxincl from html-xml-utils: brew install html-xml-utils
set -euo pipefail
cd "$(dirname "$0")"

command -v hxincl >/dev/null || { echo "build.sh needs hxincl: brew install html-xml-utils" >&2; exit 1; }

for page in site/*.html site/*/index.html; do
	if ! hxincl -x -b partials/ "$page" >"$page.tmp"; then
		rm -f "$page.tmp"
		echo "build.sh: could not update $page" >&2
		exit 1
	fi
	mv "$page.tmp" "$page"
done
echo "Updated $(ls site/*.html site/*/index.html | wc -l | tr -d ' ') pages from partials/."
