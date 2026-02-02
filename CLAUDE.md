# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a research project template with a standard academic workflow structure.

## Directory Structure

- **Code/**: Analysis scripts and source code
- **Data/**: Input datasets (not committed to git)
- **Output/**: Generated results
  - **Figures/**: Visualization outputs
  - **Tables/**: Tabular results
- **Writing/**: Manuscript and presentation materials (all files in root)
  - `paper.tex`: Main manuscript
  - `appendix.tex`: Online appendix
  - `presentation.tex`: Beamer slides
  - `references.bib`, `references.bst`: BibTeX files
  - `paper.sty`: Paper formatting (loads math.sty, tables.sty)
  - `appendix.sty`: Online appendix style (loads paper.sty)
  - `presentation.sty`: Beamer slides style (loads math.sty, tables.sty)
  - `math.sty`: Math commands and shortcuts
  - `tables.sty`: Table formatting for tinytable/tabularray output

## Conventions

- Data files (`.csv`, `.parquet`, `.dta`, `.rds`) are gitignored
- Output files are regenerable and not committed
- Supported languages: R, Python, Julia, Matlab

## Common Tasks

- Analysis code goes in `Code/`
- Place generated figures in `Output/Figures/`
- Place generated tables in `Output/Tables/`
- LaTeX documents go in `Writing/`
- Each .tex file only needs to load its single .sty file (e.g., `\usepackage{paper}`)
- Add bibliography entries to `Writing/references.bib`
