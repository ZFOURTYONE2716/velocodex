# Velocodex Syntax Reference

## Source form
- UTF-8 files ending in `.velo`
- Spaces indent blocks; tabs in indentation are rejected
- Blocks start with `:` and indentation; no braces, no semicolons
- Newlines inside `()` and `[]` are continuations
- `//` line comments
- A shebang on the first line is allowed

```velo
dfn greet(name: Str) -> Unit:
    println("hello " + name)

greet("Ada")
```

## Literals
- Integer: `42`, `1_000`, `0xff`, `0b1010`, `0o77`
- Float: `3.14`, `1e9`, `2.5e-3`
- String: `"text"` or triple-quoted multi-line strings
- F-string: `f"hello {name}"` with `{{` and `}}` for literal braces
- Bool: `true`, `false`
- Unit: `()`
- Range: `0..9`, `0..<10`

## Types
`Int`, `Float`, `Bool`, `Str`, `Unit`, `Ptr`, `[T]`, `(A, B)`, `dfn(T1) -> R`, and struct/enum names.

## Top-level items
`import`, `let`, `var`, `const`, `dfn`, `struct`, `enum`, `pub`, `extern`.

## Statements
`let`/`var`, assignment, `if`/`elif`/`else`, `while`, `for ... in ...`, `match`, `case`, `return`, `break`, `continue`, `region`, `cleanup`, `discard`, expressions.

## Operators
From loosest to tightest:
1. `or`
2. `and`
3. `..` and `..<`
4. `== != < <= > >=`
5. `|`
6. `^`
7. `&`
8. `<< >>`
9. `+ -`
10. `* / %`
11. unary `- not ~`
12. call, index, field access

## Functions
```velo
dfn add(a: Int, b: Int) -> Int:
    return a + b

dfn double(x: Int) -> Int = x * 2

let f = dfn(x: Int) -> Int = x + 1
```

## Patterns
Literals, integer ranges, strings, enum variants with optional payload binding, bindings, and `_`.

## Directives
- `#!/usr/bin/env velocodex` — first-line script shebang
- `[GUI-APP]` — Windows GUI subsystem on first lines
- `[unlock-memory-partial]:` — scoped manual-memory block
- `[unlock-memory]` — module manual-memory opt-in