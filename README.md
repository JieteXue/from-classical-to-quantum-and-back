# From Classical to Quantum and Back

**Lecture notes on the classical–quantum correspondence**

[![License: CC BY 4.0](https://img.shields.io/badge/License-CC%20BY%204.0-lightgrey.svg)](LICENSE)

> Linghan Huang · Jiete Xue · Enyu Cai · Yihang Mao
> Classical Mechanics Project · Group 3, 2026 (v1.0)

This repository contains the LaTeX source of a collaborative set of lecture
notes. They follow one thread of the classical–quantum correspondence: the
Feynman sum over paths. The aim is to keep the derivation close to the
classical objects it starts from—the propagator, the action, and the classical
trajectory—and to show where the quantum phase enters.

Compiled PDFs are published on the [Releases](../../releases) page; they are
not tracked in this repository.

## Contents

One chapter lives in one folder under `chapters/`:

- **Feynman Sum over Paths**
  1. Classical Waves
  2. Two-Slit Experiments and Quantum Mechanics
  3. Feynman's Three Rules
  4. Two Slits and Diffraction, Revisited
  5. The Emergence of the Classical Trajectory
  6. Why Hamilton's Principle?
  7. The Jacobi Action
  8. Summary
  9. Review Questions
  10. Glossary / 术语表

## Repository layout

```
main.tex                  entry point (XeLaTeX)
config/                   metadata, packages, shared notation
frontmatter/              preface
chapters/                 chapter sources (one folder per chapter)
figures/                  TikZ figures
references/               BibTeX bibliography
styles/                   document class (lecturenote.cls)
archive/                  earlier drafts, kept for reference
```

## Building

Requirements: XeLaTeX, `latexmk`, `biber`, and the macOS CJK fonts used by the
glossary (`Songti SC`, `PingFang SC`).

```bash
latexmk -xelatex -interaction=nonstopmode -outdir=build main.tex
```

The compiled PDF is written to `build/main.pdf`. Build artifacts (`build/` and
`main.pdf`) are ignored by Git.

## Contributing

- One chapter lives in one folder under `chapters/`; open its `chapter.tex`
  and add an `\input` line for every new section file.
- Keep notation in `config/notation.tex`. If a symbol is used in more than one
  chapter, define it there once.
- Use the environments `definition`, `theorem`, `example`, `keyidea` and
  `caution` rather than hand-formatted text, so that the visual language stays
  uniform.
- Compile with XeLaTeX; the magic comment in `main.tex` tells the editor which
  engine to use.

## License

The text and figures in this repository are licensed under the
[Creative Commons Attribution 4.0 International License (CC BY 4.0)](LICENSE).
