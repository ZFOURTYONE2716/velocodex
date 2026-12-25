# Velocodex 0.2.0 - Alpha Preview

> **Velocity Coding Experience**

**The goal is not just light syntax, but velocity across the whole write-compile-run-edit-compile-run loop — fast to write, fast to compile, fast to run.**

Velocodex is a modern native systems language with the feel of a script and the output of a compiled language. Write clean, readable code, build a tiny standalone executable, and keep moving without waiting on a heavy toolchain.

## Why Velocodex

- **Fast to write** — indentation-based syntax, no braces, no semicolons, and expressive modern language features.
- **Fast to compile** — edits turn into native executables in milliseconds.
- **Fast to run** — small native binaries with no runtime install and no framework overhead.
- **Memory handled for you** — automatic reclamation by default with predictable performance, plus explicit low-level control when you mean it.
- **Native everywhere** — build for Windows x64, Linux x64, and Linux ARM64.
- **Batteries included** — formatter, documentation generator, language server, package manager, and a complete standard library in one executable.

## Install with one command

Linux x64 / ARM64:

```sh
curl -fsSL https://raw.githubusercontent.com/ZFOURTYONE2716/velocodex/main/install.sh | sh
```

Windows x64 (PowerShell):

```powershell
irm https://raw.githubusercontent.com/ZFOURTYONE2716/velocodex/main/install.ps1 | iex
```

The installer detects the platform, downloads the correct standalone binary, places `velocodex` on your user PATH, and verifies `velocodex --version`.

## Download

Standalone compiler binaries:

| Platform | Asset |
|---|---|
| Windows x64 | [`velocodex-windows-x64.exe`](assets/velocodex-windows-x64.exe) |
| Linux x64 | [`velocodex-linux-x64`](assets/velocodex-linux-x64) |
| Linux ARM64 | [`velocodex-linux-arm64`](assets/velocodex-linux-arm64) |

No runtime, linker, or external package manager is required.

## Quick start

```sh
velocodex --version
velocodex run examples/hello.velo
velocodex build examples/hello.velo -o hello
./hello
```

A Velocodex program can be a single file:

```velo
struct User:
    name: Str
    age: Int

let users = [User("Ada", 36), User("Lin", 29)]
for user in users:
    println(f"{user.name} is {user.age}")
```

## Language highlights

- Clean indentation-based syntax with **Int**, **Float**, **Bool**, **Str**, **Unit**, **Ptr**, arrays, tuples, structs, enums, and function types.
- First-class functions and closures, including top-level function values.
- Pattern matching with payload bindings and ranges.
- Modules, package aliases, and clean `pkg:name` imports.
- Native libraries and bridge for Rust, Go, C, and custom C-ABI libraries.
- Automatic memory management with explicit, scoped opt-in manual control.
- Cooperative tasks, channels, OS threads, and synchronization tools.
- Cross-compilation to Windows x64, Linux x64, and Linux ARM64.

## VS Code extension

Install the bundled Velocodex extension for syntax highlighting, smart indentation, snippets, diagnostics, hover, completion, semantic tokens, references, rename, and formatting:

```sh
code --install-extension assets/velocodex-vscode-0.3.0.vsix
```

Or install from the Extensions panel using the downloaded `.vsix` file.
## Documentation

- [Language Guide](docs/language-guide.md)
- [Syntax Reference](docs/syntax-reference.md)
- [Format & Style](docs/format-style.md)
- [Native Libraries & Bridge](docs/bridge.md)
- [Packages & Standard Library](docs/packages.md)
- [Tooling Guide](docs/tooling.md)

## Packages and tooling

Add dependencies from the official registry, GitHub, or a local folder:

```sh
velocodex add http
velocodex add local:../shared shared
velocodex install
```

Every package is plain Velocodex. The standard library ships with the compiler.

Tooling includes:

- `velocodex check` — type checking and diagnostics
- `velocodex run` — build and run in one step
- `velocodex build` — standalone native executable
- `velocodex fmt` — deterministic formatter
- `velocodex doc` — documentation generator
- `velocodex lsp` — language server for editors
- `velocodex bridge` — native library manifests, generated wrappers, and export checks
- `velocodex lock` / `add` / `install` / `remove` — package management

## Documentation for AI

Use the native Velocodex MCP documentation server for full language, syntax, style, package API, and tooling docs:

**https://github.com/ZFOURTYONE2716/velocodex-mcp**

## Examples

- [Hello world](examples/hello.velo)
- [Closures and collections](examples/closures.velo)
- [Safe cooperative tasks](examples/tasks.velo)
- [Files and JSON](examples/files.velo)

## License

Velocodex compiler binaries are provided for use with the Velocodex language. See the release notes for details.
