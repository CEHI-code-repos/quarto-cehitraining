# CEHI Training Format

## Installing

```bash
quarto use template cehi-code-repos/quarto-cehitraining
```

This will install the extension and create an example qmd file that you can use
as a starting place for your article.

## Using

This template is for CEHI training articles and helps facilitate uniformity
amongst training articles.

## Format Options

Set `format` to

- `cehitraining-docx` for word documents
- `cehitraining-typst` for pdf documents
- `cehitraining-pptx` for powerpoint presentations
- `cehitraining-revealjs` for revealjs presentations

```yaml
format:
  cehitraining-docx: default
  cehitraining-typst: default
```
