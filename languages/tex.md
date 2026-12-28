# LaTeX

## Project organization

- Keep one main file that loads packages, declares theorem environments,
  and inputs the content files.
- Split long content into one logical topic per file under a content
  directory, and keep figures and shared drawing styles in an assets
  directory.
- Write build output to one output directory configured in `.latexmkrc`,
  and do not commit generated PDFs or auxiliary files.
- Use UTF-8 source files with LF line endings.

## Build

Build with `latexmk` so the required passes run until references settle:

```bash
latexmk -pdf -interaction=nonstopmode <main>.tex
```

Use `-interaction=nonstopmode -file-line-error` so CI logs point at the
failing line. Treat undefined references and missing citations reported in
the log as failures.

## Source style

- Indent with 2 spaces, never tabs, and leave no trailing whitespace.
- Use at most one consecutive blank line.
- Put a blank line before and after theorem-like environments, floats, and
  lists, and before `\section` and `\subsection`.
- Write display math with `\[ ... \]`, not `$$ ... $$`.
- Use `\emph` and `\textbf` instead of the older `{\em ...}` and
  `{\bf ...}` declarations.
- Use `\text{...}` for words inside math.
- Place `\label` right after the environment opening or the `\caption`,
  and update every `\ref` and `\cite` when a label or bibliography key
  changes.
- Start a comment with `% ` followed by a space.

## Figures and floats

- Use one environment per float, put `\caption` after the body, and put
  `\label` after the caption.
- Prefer `[htbp]` placement and `\centering`.
