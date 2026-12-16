# Repository scope

This repository builds targeted resume variants from one shared LaTeX source.

## Files to edit

- `src/new_truth.tex` is the canonical resume content and formatting source.
- `src/engineering.tex`, `src/research.tex`, and `src/research-fr.tex` are thin entry points. Keep them limited to defining their variant and language flags as needed and loading `new_truth.tex`.
- Put future resume variants, including a scholarship version, in `src/` as thin entry points. Add variant-specific content to `new_truth.tex` behind a clearly named conditional such as `\ifdefined\cvScholarship`.
- `archive/truth.tex` is legacy reference material. Do not edit or build it unless a task explicitly concerns the archived version.
- `Makefile`, `.gitignore`, and this file define the repository workflow and may be edited when that workflow changes.

## Generated files

- Run `make` to build every supported resume variant.
- Run `make engineering`, `make research`, or `make research-fr` to build one variant.
- VS Code's LaTeX Workshop recipe runs `make` on save and builds all variants. Do not replace it with a recipe that compiles the active file directly.
- LaTeX intermediates and working PDFs belong in `build/`. The directory is ignored by Git and must not contain hand-edited files.
- Final deliverables belong in `output/`. The tracked PDFs are `output/engineering.pdf`, `output/research.pdf`, and `output/research-fr.pdf`.
- Do not compile `src/new_truth.tex` directly. Build a variant entry point so the appropriate conditional content is selected.
- After changing resume content, rebuild every affected variant and verify that the final PDF remains readable and correctly paginated before committing its output.

## Change boundaries

- Keep shared facts and formatting in `src/new_truth.tex`; avoid duplicating them in entry points.
- Do not change one variant while unintentionally changing another. Inspect all affected PDFs after edits to shared content.
- Do not place temporary notes, application research, or scholarship requirements in `src/`. Use a separate, task-specific documentation directory if those artifacts are added later.
