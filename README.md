RouterOS Manual For LLMs
========================

This repository contains the [documentation for MikroTik's RouterOS][manual]
structured for local AI use. Most of what is in this repository is taken from
MikroTik's documentation website verbatim which is already structured per the
[llms.txt convention][llms.txt]. This project adds automation around updating
the documentation, rewriting URLs to reference local files, and generating
AGENTS.md & indexes to reduce the amount of context required for models to get
their bearings in the documentation. [MikroTik's llms.txt][mikrotik-llms.txt]
consumes around 115k tokens on most models while this repository's AGENTS.md
uses about 20k. Point your AI to the "manual.mikrotik.com/" folder to get
started. The links in the documentation have been rewritten so, unlike with
llms.txt, the links are relative to the file that contains them.

The author has a scheduled, automatic job that will update this repository when
MikroTik's website is changed. If you wish to update your copy of this
repository yourself, you must first execute `./timestamps.sh`. Since Git does
not track file modification times, file timestamps are maintained in that
script. If you do not run `./timestamps.sh` first, then _wget(1)_ may not
update the local Markdown files because it will erroneously believe your files
are newer than what is on the server. After that, run `make` to refresh your
repository. Note that the Makefile shell scripts include commands that depend
on GNU extensions.

  [manual]: https://manual.mikrotik.com/
  [llms.txt]: https://llmstxt.org/
  [mikrotik-llms.txt]: https://manual.mikrotik.com/llms.txt
