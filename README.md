# `jot` Shortcode

This is a small Quarto extension for pulling values out of files created by the R package [`jot`](https://github.com/christopherkenny/jot).

## Installing

```bash
quarto add christopherkenny/quarto-jot
```

This will install the extension under the `_extensions` subdirectory.
If you're using version control, you will want to check in this directory.

## Using

Point Quarto to a jot file:

```yaml
---
title: "My report"
jot: results.yaml
---
```

Then insert a note's `content` value with:

```qmd
The estimated value was {{< jot estimate >}}.
```

Here, `estimate` is the note name. The shortcode reads the `content` field. The `jot` path is required and is resolved relative to the input document.

## Example

Here is the source code for a minimal example: [example.qmd](example.qmd).

## License

This is licensed under an [MIT License](LICENSE).
