# Resume

The engineering and research resumes share a single LaTeX source and differ through small variant entry points.

```text
src/       Editable LaTeX sources
archive/   Legacy source kept for reference
build/     Ignored LaTeX intermediates
output/    Final resume PDFs
```

Build both final PDFs with:

```sh
make
```

Build one variant with `make engineering` or `make research`. See `AGENTS.md` for editing and output boundaries.

When this directory is opened as a VS Code workspace, the included LaTeX Workshop settings run the same build on save. Intermediate files remain under `build/`.
