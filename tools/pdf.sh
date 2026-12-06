#!/bin/sh
# Check citation settings, then render every published paper to .pdf/papers/<slug>/<slug>.pdf, unless its header sets `pdf: false`.
set -eu

# Hugo cannot pass options to Pandoc, so a paper missing these lines silently renders differently on the web.
for line in 'csl: tools/acm.csl' 'link-citations: true'; do
	missing=$(grep -rl --include='*.md' '^bibliography:' content/papers | while IFS= read -r src; do
		grep -qx "$line" "$src" || echo "$src"
	done)
	if [ -n "$missing" ]; then
		printf 'error: missing "%s" in the bibliography block of:\n%s\n' "$line" "$missing" >&2
		exit 1
	fi
done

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

	mkdir -p "$out/papers/$slug" "$out/pages"
	echo "pdf: $src"
	pandoc "$src" --defaults tools/pdf.yaml --resource-path ".:$(dirname "$src")" -o "$out/papers/$slug/$slug.pdf"
	# Page count for the listings, from the PDF's page tree; Typst writes the root uncompressed.
	grep -ao '/Type/Pages/Count [0-9]*' "$out/papers/$slug/$slug.pdf" | awk '$NF > max { max = $NF } END { print max }' > "$out/pages/$slug"
done
