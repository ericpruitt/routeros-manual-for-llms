.POSIX:

# Disallow redirects with wget for security.
WGET = wget --max-redirect=0

all: AGENTS.md download
	$(MAKE) trim
	$(MAKE) links

ALWAYS_RUN:  # Dummy target

clean:
	rm -f *.tmp

llms.txt: ALWAYS_RUN
	$(WGET) --timestamping https://manual.mikrotik.com/llms.txt

# Generate AGENTS.md from llms.txt.
AGENTS.md: llms.txt build-indexes
	rm -f AGENTS.md index-??-*.md
	./build-indexes llms.txt

# Downloaded the latest files from Mikrotik.
download: llms.txt
	@set -f -u; \
	urls="$$(grep -Eo ']\(https://[^)]+\.md' llms.txt | cut -b3-)"; \
	url_count="$$(printf '%s\n' $$urls | wc -l)"; \
	i=0; \
	for url in $$urls; do \
		i=$$((i + 1)); \
		printf '%d/%d: %s: ' "$$i" "$$url_count" "$$url"; \
		path="$${url#https://manual.mikrotik.com/}"; \
		pardir="$$(dirname "$$path")"; \
		case "$$pardir" in \
		  (/*|../*|*/..|*/../*|*"'"*|*'"'*) \
			echo "failed: unsafe directory name: $$pardir"; \
			trap "exit 1" EXIT; \
			continue; \
		  ;; \
		esac; \
		mkdir -p "$$pardir"; \
		rc=0; \
		$(WGET) -q --timestamping -P "$$pardir" "$$url" || rc="$$?"; \
		if [ "$$rc" -eq 0 ]; then \
			echo "OK"; \
		else \
			trap "exit 1" EXIT; \
			echo "failed: \$$?=$$rc"; \
		fi; \
	done

# Delete unreferenced Markdown files.
trim:
	grep -h -o -r -E ']\(https://manual.mikrotik.com/[^)]+\.md' * \
	| cut -d/ -f4- \
	| sort -u  > references.tmp
	find \
		\! -iname AGENTS.md \
		\! -name "index-??-*.md" \
		\! -name "README.md" \
		-iname "*.md" \
	| grep -F -v -f references.tmp \
	| grep -E -v '(/|^)\.\.(/|$$)|\s' \
	| xargs -t rm -f
	rm -f references.tmp

# Rewrite the links in the downloaded pages so that they resolve from the file
# that contains them. MikroTik authors its links relative to the directory that
# the page is served from, which is one level deeper than the mirrored tree, so
# the links as downloaded resolve in no Markdown tool. Run this after "trim" so
# that links are never made to files that are about to be deleted. The script
# restores the modification times of the files it changes, so "timestamps.sh"
# needs no adjustment for it.
links:
	./rewrite-links --write

# Fractional seconds get stripped because HTTP's Last-Modified header only has
# whole-second granularity.
timestamps.sh: ALWAYS_RUN
	printf '%s\n' > $@.tmp \
		"#!/bin/sh" \
		"set -e -u -f" \
	;
	TZ=UTC find \
		\! -iname AGENTS.md \
		\! -name "index-??-*.md" \
		\! -name "README.md" \
		-iname "*.md" \
		-printf "touch -d %TY-%Tm-%TdT%TH:%TM:%TSZ '%p'\\n" \
	| sed "s/[.][0-9]*Z '/Z '/" \
	| sort -k4 >> $@.tmp
	if cmp -s $@ $@.tmp; then \
		rm $@.tmp; \
	else \
		chmod +x $@.tmp; \
		mv $@.tmp $@; \
	fi

commit:
	$(MAKE) trim
	$(MAKE) links
	if git diff --quiet; then \
		echo "Nothing to commit."; \
	else \
		$(MAKE) timestamps.sh; \
		git add .; \
		git reset Makefile build-indexes rewrite-links; \
		git commit -m "Refresh documentation"; \
	fi
