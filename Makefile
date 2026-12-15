.POSIX:

# Disallow redirects with wget for security.
WGET = wget --max-redirect=0

ROOT = manual.mikrotik.com

# Folder under the repository root that holds the HTML fetched for the pages
# whose card lists are extracted. It is ignored, so "git add" never takes it.
CARD_TMP = .cardlists

all: $(ROOT)/AGENTS.md download
	$(MAKE) trim
	$(MAKE) links
	$(MAKE) remove-sections-from-introduction

ALWAYS_RUN:  # Dummy target

clean:
	rm -f *.tmp
	rm -rf $(CARD_TMP)

llms.txt: ALWAYS_RUN
	$(WGET) --timestamping https://manual.mikrotik.com/llms.txt

# Generate AGENTS.md from llms.txt.
$(ROOT)/AGENTS.md: llms.txt build-indexes
	rm -f $@ $(ROOT)/index-??-*.md
	./build-indexes llms.txt $(ROOT)

# Downloaded the latest files from Mikrotik.
#
# Pages that hold a "<DocCardList />" or "<SectionCardList />" tag get their
# HTML fetched as well, because the titles and descriptions of those cards come
# from metadata that the Markdown does not carry; "insert-cardlists" turns them
# into a Markdown list. The URL of the page is the URL of the Markdown file
# without the extension, and it needs its trailing slash because wget is not
# allowed to follow the redirect that the extension-less URL answers with.
download: llms.txt
	@set -f -u; \
	mkdir -p $(CARD_TMP); \
	cd $(ROOT); \
	urls="$$( \
		grep -Eo ']\(https://[^)]+\.md' $(PWD)/llms.txt | cut -b3- \
	)"; \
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
			if grep -q -E '<(Doc|Section)CardList' "$$path"; then \
				html="$$(mktemp "$(PWD)/$(CARD_TMP)/cardlists.XXXXXX")"; \
				$(WGET) -q -O "$$html" "$${url%.md}/"; \
				"$(PWD)/insert-cardlists" "$$path" "$$html"; \
				rm -f "$$html"; \
			fi; \
		else \
			trap "exit 1" EXIT; \
			echo "failed: \$$?=$$rc"; \
		fi; \
	done

# Delete unreferenced Markdown files.
trim: llms.txt
	grep -h -o -r -E ']\(https://[^)]+\.md' llms.txt \
	| sed 's@^](https://manual.mikrotik.com/@$(ROOT)/@' \
	| sort -u  > references.tmp
	find $(ROOT) \
		\! -iname AGENTS.md \
		\! -name "index-??-*.md" \
		-iname "*.md" \
	| grep -F -v -f references.tmp \
	| grep -E -v '(/|^)\.\.(/|$$)|\s' \
	| xargs -t rm -f
	rm -f references.tmp

# These sections reference information that's not available in the repo and/or
# not relevant to an LLM.
remove-sections-from-introduction:
	./remove-sections $(ROOT)/docs/introduction.md \
		"Getting support" \
		"Machine-readable access for AI tools" \
		"Release notes and documentation updates" \
	;

# Rewrite the links in the downloaded pages so that they resolve from the file
# that contains them. MikroTik authors its links relative to the directory that
# the page is served from, which is one level deeper than the mirrored tree, so
# the links as downloaded resolve in no Markdown tool. Run this after "trim" so
# that links are never made to files that are about to be deleted. The script
# restores the modification times of the files it changes, so "timestamps.sh"
# needs no adjustment for it.
links:
	./rewrite-links --write $(ROOT)

# Fractional seconds get stripped because HTTP's Last-Modified header only has
# whole-second granularity.
timestamps.sh: ALWAYS_RUN
	printf '%s\n' > $@.tmp \
		"#!/bin/sh" \
		"set -e -u -f" \
	;
	TZ=UTC find $(ROOT) \
		\! -iname AGENTS.md \
		\! -name "index-??-*.md" \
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
	$(MAKE) remove-sections-from-introduction
	if git diff --quiet; then \
		echo "Nothing to commit."; \
	else \
		$(MAKE) timestamps.sh; \
		git add timestamps.sh $(ROOT); \
		git commit -m "Refresh documentation"; \
	fi
