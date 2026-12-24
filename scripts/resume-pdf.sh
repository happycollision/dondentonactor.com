#!/usr/bin/env bash
# Makes site/documents/DonDenton_Headshot_Resume.pdf, the file every download button links to. It has two
# 8×10 in pages: the headshot (pdf/headshot.jpg), then the Résumé page (site/resume/index.html) in its print
# styles. Run this after changing the résumé, its print styles, or the headshot, then commit the PDF.
# Needs WeasyPrint: brew install weasyprint
#
#   scripts/resume-pdf.sh                      # replaces the PDF the site links to
#   scripts/resume-pdf.sh ~/Desktop/draft.pdf  # writes a draft somewhere else instead
set -euo pipefail

out="${1:-}"
case "$out" in
"") out="site/documents/DonDenton_Headshot_Resume.pdf" ;;
/*) ;;
*) out="$PWD/$out" ;;
esac
cd "$(dirname "$0")/.."

command -v weasyprint >/dev/null || { echo "resume-pdf.sh needs WeasyPrint: brew install weasyprint" >&2; exit 1; }
[ -f pdf/headshot.jpg ] || { echo "resume-pdf.sh: pdf/headshot.jpg is missing" >&2; exit 1; }

# The pages load /style.css and the fonts by root-relative URLs, so serve site/ on a free local port
# while WeasyPrint reads the page.
log="$(mktemp)"
python3 -u -m http.server 0 --bind 127.0.0.1 --directory site >"$log" 2>&1 &
server=$!
trap 'kill "$server" 2>/dev/null; rm -f "$log"' EXIT
port=""
for _ in $(seq 50); do
	port="$(sed -n 's/^Serving HTTP on .* port \([0-9]*\) .*/\1/p' "$log")"
	[ -n "$port" ] && break
	sleep 0.1
done
[ -n "$port" ] || { echo "resume-pdf.sh: could not start a local server:" >&2; cat "$log" >&2; exit 1; }

# SOURCE_DATE_EPOCH makes the same input give the same bytes, so git shows the PDF as changed only when it
# really changed. --dpi and --jpeg-quality keep the headshot sharp enough for print without a 4 MB file.
# PDF 1.4 stores the page list as plain text, which the page count below reads.
# WeasyPrint warns about every rule in site/style.css that it does not know. Those warnings are hidden, and
# anything else it says is shown, such as a font or image that failed to load.
noise='^WARNING: (Ignored|Invalid media type|Expected a media type)|^[[:space:]]'
SOURCE_DATE_EPOCH=0 weasyprint --stylesheet pdf/resume.css --dpi 300 --jpeg-quality 90 --pdf-version 1.4 \
	"http://127.0.0.1:$port/resume/" "$out" 2> >(grep -Ev "$noise" >&2 || true)

pages="$(LC_ALL=C grep -a -o '/Type /Page/' "$out" | wc -l | tr -d ' ')"
if [ "$pages" != 2 ]; then
	echo "resume-pdf.sh: $out has $pages pages instead of 2, so the résumé no longer fits on one page." >&2
	echo "Shorten it or tighten the print styles at the end of site/style.css, then run this again." >&2
	exit 1
fi
echo "Wrote $out (headshot and résumé, 2 pages)."
