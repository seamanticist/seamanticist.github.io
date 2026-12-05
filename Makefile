.PHONY: serve build pdf clean

serve: pdf
	hugo server --buildDrafts

build: pdf
	hugo --minify

pdf:
	sh tools/pdf.sh

clean:
	rm -rf public .pdf resources/_gen .hugo_build.lock
