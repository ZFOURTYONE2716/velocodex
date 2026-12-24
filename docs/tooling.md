# Velocodex Tooling Guide

`velocodex` is a single executable containing the compiler, formatter, documentation generator, language server, and package manager.

## Build and run
```sh
velocodex new app
velocodex run src/main.velo
velocodex build src/main.velo -o app
velocodex check src/main.velo
velocodex check src/main.velo --json
```

## Targets
```sh
velocodex build src/main.velo -t windows_x64 -o app.exe
velocodex build src/main.velo -t linux_x64 -o app
velocodex build src/main.velo -t linux_arm64 -o app-arm64
```

## Formatting and docs
```sh
velocodex fmt src/main.velo
velocodex fmt -w src/main.velo
velocodex fmt --check src/main.velo
velocodex doc src/main.velo -o API.md
```

## Editor support
```sh
velocodex lsp
```
The language server provides diagnostics, hover, definition, completion, formatting, document symbols, semantic tokens, references, and rename.

## Packages
```sh
velocodex add http
velocodex add github:owner/repo[@ref]
velocodex add local:../shared shared
velocodex install
velocodex lock
velocodex remove name
```

## AI documentation
Full language, syntax, format, tooling, and package API documentation is available through the native MCP server:

**https://github.com/ZFOURTYONE2716/velocodex-mcp**