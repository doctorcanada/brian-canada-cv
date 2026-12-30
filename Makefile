.PHONY: pdf
pdf:
	mkdir -p build
	@set -e; \
	tmp=$$(mktemp -d build/.cv.XXXXXX); \
	trap 'rm -rf "$$tmp"' EXIT; \
	pandoc BrianCanada-LongFormCV.md \
	  --from=gfm --to=html5 --standalone \
	  --lua-filter=.github/workflows/cv-dates.lua \
	  --metadata pagetitle="Brian Canada — Curriculum Vitae" \
	  --css="file://$$PWD/.github/workflows/cv-print.css" \
	  --pdf-engine=weasyprint \
	  --output="$$tmp/cv.pdf"; \
	pdffonts "$$tmp/cv.pdf" > "$$tmp/fonts"; \
	awk 'NR > 2 { \
	  sub(/^[A-Z]+[+]/, "", $$1); \
	  if ($$1 !~ /^(Arial|Liberation-?Sans)(-(Regular|Bold|Italic|Bold-?Italic))?$$/ || $$(NF-4) != "yes") bad = 1; \
	} END { exit (NR <= 2 || bad) }' "$$tmp/fonts" || { \
	  echo "PDF requires embedded Arial or Liberation Sans. Check installed fonts:" >&2; \
	  cat "$$tmp/fonts" >&2; exit 1; \
	}; \
	mv "$$tmp/cv.pdf" build/BrianCanada-CV.pdf
