# Velocodex Format & Style

## Style
- Indent with four spaces; never tabs
- One statement per line; no semicolons
- Keep the colon on block headers
- End files with a newline
- Prefer `let`; use `var` only when the value changes
- Put imports first

## Naming
- Functions, variables, fields: `snake_case`
- Structs, enums, variants: `PascalCase`
- Constants: `UPPER_SNAKE`
- Module-private helpers: leading `_`

## Comments
Use `//`. A contiguous comment block directly above a declaration is documentation for `velocodex doc` and the language server.

## Formatter
```sh
velocodex fmt src/main.velo
velocodex fmt -w src/main.velo
velocodex fmt --check src/main.velo
```

The formatter normalizes indentation, operator spacing, comma spacing, and bracket alignment while preserving line breaks, blank lines, comments, and string contents.

## Project manifest
```toml
[package]
name = "app"
version = "0.1.0"
entry = "src/main.velo"

[dependencies]
http = "github:ZFOURTYONE2716/velo-http"
shared = "../shared"
```

`velo.toml` declares the package name, entry point, and dependencies. Commit `velo.toml` and `velo.lock`.

## Everyday commands
```sh
velocodex check src/main.velo
velocodex run src/main.velo
velocodex build src/main.velo -o app
velocodex add http
velocodex install
velocodex fmt -w src/main.velo
velocodex doc src/main.velo -o API.md
velocodex lsp
```