# Resume

The English engineering and research resumes and the Canadian French research CV share a single LaTeX source and use thin variant entry points.

```text
src/       Editable LaTeX sources
archive/   Legacy source kept for reference
build/     Ignored LaTeX intermediates
output/    Final resume PDFs
```

Build all three final PDFs with:

```sh
make
```

Build one variant with `make engineering`, `make research`, or `make research-fr`. See `AGENTS.md` for editing and output boundaries.

When this directory is opened as a VS Code workspace, the included LaTeX Workshop settings run the same build on save. Intermediate files remain under `build/`.
