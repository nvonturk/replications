# Research Project Template

A standardized directory structure for academic research projects.

## Directory Structure

```
├── Code/           # Analysis scripts and source code
├── Data/           # Input datasets (not committed to git)
├── Output/
│   ├── Figures/    # Generated visualizations
│   └── Tables/     # Generated tabular results
└── Writing/        # All manuscript and presentation files (flat structure)
    ├── paper.tex          # Main manuscript
    ├── appendix.tex       # Online appendix
    ├── presentation.tex   # Beamer slides
    ├── references.bib     # BibTeX bibliography
    ├── references.bst     # Bibliography style
    ├── paper.sty          # Paper formatting (loads math.sty, tables.sty)
    ├── appendix.sty       # Appendix formatting (loads paper.sty)
    ├── presentation.sty   # Beamer slides (loads math.sty, tables.sty)
    ├── math.sty           # Math commands and shortcuts
    └── tables.sty         # Table formatting (tinytable/tabularray)
```

## Usage

1. Clone or copy this template for a new research project
2. Add analysis code to `Code/`
3. Place raw data in `Data/` (ignored by git)
4. Generated outputs go in `Output/Figures/` and `Output/Tables/`
5. Write manuscripts and presentations in `Writing/`

## Supported Languages

The `.gitignore` is configured for:
- R
- Python
- Julia
- Matlab

## Notes

- Data files (`.csv`, `.parquet`, `.dta`, `.rds`) are ignored by default
- Output files can be regenerated and are not committed
- Add a `LICENSE` file appropriate for your project
