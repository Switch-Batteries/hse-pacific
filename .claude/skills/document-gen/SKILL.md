---
name: document-gen
description: "How Switch project repositories produce SOWs, reports and notes with switch-document-gen: use it as a git submodule at latest main, and add any missing feature to the generator as a general option instead of customising it locally. Use before rendering a document, adding a front-matter key, changing a template or CSS, writing a build script, or when the generator can't produce what a document needs."
---

This skill lives in the switch-document-gen submodule, so it stays current with the generator.
Read `switch-document-gen/skills/document-gen/SKILL.md` and follow it.

If that file is missing, the submodule isn't checked out: run
`git submodule update --init switch-document-gen`.
