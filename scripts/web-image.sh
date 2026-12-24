#!/bin/sh
# Makes web copies of a photo for the hand-built site: NAME.jpg (1600px on the long edge) and NAME-sm.jpg
# (800px). Needs ImageMagick (`brew install imagemagick`).
#
#   scripts/web-image.sh ~/Downloads/original.jpg site/img/shows/ComeFromAway-08
set -e
[ $# -eq 2 ] || { echo "usage: $0 <original> <site/img/.../NAME>" >&2; exit 1; }
mkdir -p "$(dirname "$2")"
for spec in "1600:$2.jpg" "800:$2-sm.jpg"; do
	magick "$1" -auto-orient -colorspace sRGB -resize "${spec%%:*}x${spec%%:*}>" -strip -interlace Plane \
		-sampling-factor 4:2:0 -quality 80 "${spec#*:}"
done
