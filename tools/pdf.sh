#!/bin/sh
# Render every published paper to .pdf/papers/<slug>/<slug>.pdf, unless its header sets `pdf: false`.
set -eu

out=.pdf
rm -rf "$out"

# Hugo decides what is published (drafts, future dates, expiry), so ask it rather than re-implement that.
published=$(hugo list published)
printf '%s\n' "$published" | cut -d, -f1 | grep '^content/papers/' | grep -v '/_index\.md$' |
while IFS= read -r src; do
	if awk 'NR == 1 && /^---$/ { fm = 1; next } fm && /^---$/ { exit } fm && /^pdf:[[:space:]]*false[[:space:]]*$/ { off = 1 } END { exit !off }' "$src"; then
		continue
	fi

	case "$src" in
		*/index.md) slug=$(basename "$(dirname "$src")") ;;
		*) slug=$(basename "$src" .md) ;;
	esac

	mkdir -p "$out/papers/$slug"
	echo "pdf: $src"
	pandoc "$src" --defaults tools/pdf.yaml --resource-path ".:$(dirname "$src")" -o "$out/papers/$slug/$slug.pdf"
done
