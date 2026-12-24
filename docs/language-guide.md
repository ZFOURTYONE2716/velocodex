# Velocodex Language Guide

Velocodex is a statically typed native systems language with readable, script-like syntax.

## Types
- `Int` — 64-bit signed integer
- `Float` — 64-bit IEEE-754 floating point
- `Bool` — `true` or `false`
- `Str` — immutable UTF-8 string
- `Unit` — empty value `()`
- `Ptr` — raw pointer for manual or foreign code
- `[T]` — array of `T`
- `(A, B)` — tuple
- `dfn(Int) -> Str` — function value type
- `struct` and `enum` declarations

Use `int()`, `float()`, and `str()` for explicit conversions.

## Declarations
```velo
let answer = 42
var counter = 0
const LIMIT = 100
let name: Str = "Ada"

struct Point:
    x: Int
    y: Int

enum Shape:
    Circle(Int)
    Square(Int)
    Empty
```

## Functions and closures
```velo
dfn add(a: Int, b: Int) -> Int:
    return a + b

dfn double(x: Int) -> Int = x * 2

dfn apply(f: dfn(Int) -> Int, value: Int) -> Int:
    return f(value)

let timesTen = dfn(x: Int) -> Int = x * 10
println(str(apply(timesTen, 4)))
```

Functions are first-class values. Top-level function names can be passed directly as callbacks. Lambdas capture values by value from their surrounding scope.

## Control flow
```velo
if ready:
    start()
elif waiting:
    wait()
else:
    reset()

while running:
    step()

for item in items:
    println(item)

for i in 0..<10:
    println(str(i))

match shape:
    case Shape.Circle(r):
        println(str(r))
    case Shape.Square(w):
        println(str(w))
    case _:
        println("other")
```

Patterns support literals, integer ranges (`1..9`, `1..<9`), strings, enum variants with payload bindings, and `_`.

## Strings
```velo
let a = "plain"
let who = "world"
println(f"hello {who}, {1 + 1}")
println(len(a))
println(a[0])
println(slice(a, 1, 3))
println(a + "!")
```

`std:str` provides split, join, trim, case, replace, find, padding, and `StrBuilder`. `std:utf8` provides UTF-8 helpers.

## Modules and packages
```velo
import "util.velo"
import "std:json" as json
import "pkg:http" as h
```

Every `.velo` file is a module. Imports come first. Use aliases for readable qualified names. Declarations are public by default; a leading underscore marks a private helper.

## Memory
Ordinary code is managed automatically. Values are reclaimed safely with predictable performance. Low-level control is explicit and scoped with `[unlock-memory-partial]:`.

## Concurrency
- `std:task` — cooperative tasks: `task.spawn(fn, arg)`, `task_join`, `task_yield`, `task_cancel`
- `std:chan` — blocking `Int` channels and select
- `std:thread` and `std:sync` — threads, atomics, mutexes, wait groups, once, read-write locks

## Standard library
`std:str`, `std:json`, `std:fs`, `std:io`, `std:map`, `std:set`, `std:sort`, `std:math`, `std:regex`, `std:encoding`, `std:utf8`, `std:hash`, `std:net`, `std:time`, `std:task`, `std:chan`, `std:thread`, `std:sync`, `std:process`, `std:rand`, `std:path`, `std:os`, `std:sys`, `std:heap`, `std:deque`, `std:binary`, `std:test`.