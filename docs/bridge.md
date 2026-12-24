# Native Libraries and Bridge

Velocodex can call existing native libraries directly through the C ABI. You do not need to rewrite a library in Velocodex, and you do not have to manage raw pointers or loader calls yourself: describe the exported functions in a small `.veloi` manifest, generate a typed Velocodex wrapper, and import it like ordinary code.

The same workflow works for:

- **Rust crates** (`cdylib`) — the primary bridge path
- **Go libraries** built as C shared libraries
- **C and C++ libraries** with a C ABI
- **Your own custom native libraries** that expose `extern "C"` symbols

The generated wrapper uses the native calling convention of the target platform. There is no interpreter, runtime, or copying framework on the native side.

## Supported targets

| Target | Native library calls |
|---|---|
| Windows x64 | Yes (`dll`) |
| Linux x64 | Yes (`so`) |
| Linux ARM64 | Scaffold and manifest checks are available; runtime native-library calls are not yet supported |

Native libraries are loaded by the compiled executable at runtime, so ship the `.dll` next to your executable on Windows or the `.so` next to it on Linux x64.

## std:bridge helpers

For hand-written or generated FFI wrappers, import the standard bridge helpers:

```velo
import "std:bridge" as b
```

| Helper | Purpose |
|---|---|
| `b.str_from_bytes(ptr, len)` | Copy `len` native bytes into an owned Velocodex `Str` |
| `b.take_str(ptr, len)` | Take ownership of a native byte view by copying it into a `Str` |
| `b.str_borrow(s)` | Borrow a `Str` as `(Ptr, Int)` for one call (no copy) |
| `b.cstr_borrow(s)` | Allocate a temporary NUL-terminated copy of a `Str` |
| `b.free_cstr(ptr)` | Free a buffer returned by `cstr_borrow` |
| `b.with_str(s, callback)` | Run `callback(ptr, len)` with a borrowed view for one call |
| `b.with_cstr(s, callback)` | Run `callback(ptr)` with a temporary NUL-terminated copy, then free it |

Example:

```velo
import "std:bridge" as b

let name = "Ada"
let p = b.cstr_borrow(name)
let len = 3
let copy = b.str_from_bytes(p, len)
b.free_cstr(p)
println(copy)          // Ada
```

The borrowed pointer from `str_borrow`/`with_str` is valid only for the call. `str_from_bytes`, `take_str`, and the `with_*` callbacks copy at the boundary; native code must never retain a Velocodex `Str` pointer after the call returns.
## Quick start

Create a bridge project for a Rust, Go, or C library:

```sh
velocodex bridge init mathx
```

Edit the generated library and `mathx/mathx.veloi` manifest, then build the bridge:

```sh
velocodex bridge build mathx/mathx.veloi
```

This builds the native library, checks its exports, generates `mathx/mathx.velo`, and writes `mathx/mathx.lock`. Import the generated wrapper in your Velocodex program:

```velo
import "mathx/mathx.velo"

let n = add(2, 3)
println("2 + 3 = " + str(n))
println(greet())
```

Run the program normally:

```sh
velocodex run main.velo
```

## Bridge commands

| Command | Purpose |
|---|---|
| `velocodex bridge init <name> [rust\|go\|c]` | Create a starter library and `.veloi` manifest |
| `velocodex bridge build <manifest.veloi>` | Build the library, generate the wrapper, verify exports, write lock |
| `velocodex bridge check <manifest.veloi> [--no-probe]` | Verify exports and lockfile; optionally run a safe probe |
| `velocodex bridge sync <manifest.veloi> [-o <out.velo>]` | Regenerate the Velocodex wrapper from the manifest |
| `velocodex bridge clean <manifest.veloi>` | Remove generated wrapper, copied library, and lockfile |

## Manifest format

`mathx.veloi` is a versioned JSON file describing the library boundary:

```json
{
  "schema": 1,
  "abi": "velo-c-1",
  "crate": "mathx",
  "version": "0.1.0",
  "library": {
    "windows": "mathx.dll",
    "linux": "libmathx.so"
  },
  "functions": [
    {
      "name": "add",
      "symbol": "mathx_add",
      "params": [
        { "name": "a", "type": "Int" },
        { "name": "b", "type": "Int" }
      ],
      "ret": "Int"
    },
    {
      "name": "greet",
      "symbol": "mathx_greet",
      "params": [],
      "ret": "Str"
    }
  ]
}
```

Rules:

- Every exported symbol should use `#[no_mangle]` and `extern "C"` (Rust), `//export` (Go), or a normal C ABI export (C/C++).
- Symbol names in the manifest must match the native library exactly.
- Supported boundary types are scalar values (`Int`, `Float`, `Bool`, `Ptr`), strings, handles, and `Unit`.
- Structs, callbacks, and exceptions do not cross the C ABI by value. Pass a handle or use scalar fields.
- `schema` and `abi` are required. The current ABI tag is `velo-c-1`.
- Library paths are resolved relative to the manifest directory.

## Calling a native function

For example, a Rust library exports:

```rust
#[no_mangle]
pub extern "C" fn mathx_add(a: i64, b: i64) -> i64 {
    a + b
}
```

The manifest maps that symbol to the Velocodex name `add`, so generated code calls it cleanly:

```velo
import "mathx/mathx.velo"

let total = add(20, 22)
println(total)
```

## Strings

Strings cross the boundary safely using a two-call buffer contract:

1. Call the native function with a null output pointer to get the required byte length.
2. Allocate a Velocodex buffer of that length and call again to fill it.
3. The generated wrapper converts the bytes into a normal Velocodex `Str`.

On the native side, the exported function writes into the caller's buffer and returns the number of bytes written:

```rust
#[no_mangle]
pub extern "C" fn mathx_greet(out: *mut u8, cap: usize) -> usize {
    let s = b"hello from rust";
    if !out.is_null() && cap >= s.len() {
        unsafe { std::ptr::copy_nonoverlapping(s.as_ptr(), out, s.len()); }
    }
    s.len()
}
```

Declare it in the manifest with `"params": []` and `"ret": "Str"`; the generated wrapper handles the buffer allocation.

## Handles

Native objects with internal state are passed as opaque handles (`Ptr`):

- The library provides `create` and `destroy` functions.
- The manifest lists each handle with its create and destroy symbol names.
- A handle must not be used after `destroy`; the native side owns the actual object.
- Keep one owner for each handle or synchronize access in the native library.

## Errors and panics

For fallible native functions, return an `Int` status code:

| Status | Meaning |
|---|---|
| `0` | Success |
| `1` | Domain error |
| `2` | Invalid argument |
| `3` | Recovered panic |
| `70` | Fatal error / uncaught panic |

Use `std::panic::catch_unwind` around Rust exports if a panic should become a status instead of terminating the process. Do not build bridge crates with `panic = "abort"` if you want recoverable panic statuses.

## Checking and lockfiles

`velocodex bridge build` writes `mathx.lock`, which records the manifest hash, library hash, ABI, and version. Running:

```sh
velocodex bridge check mathx/mathx.veloi
```

verifies that the native library still contains the declared symbols and that the manifest/library has not changed since the last build. Use `--no-probe` when a library function has side effects and should not be invoked during checking.

If a symbol is missing, the check fails before your program runs:

```text
error[VLE6002]: bridge symbol not found: mathx_greet
help: rebuild the crate with `velocodex bridge build` or fix the manifest
```

## Workflow tips

- Commit the `.veloi` manifest, the native source, and the lockfile; let each checkout build the library.
- Use `velocodex bridge sync` after editing the manifest to refresh the generated wrapper.
- Keep native symbols prefixed with the library name (`mathx_add`, `mathx_db_new`) to avoid collisions.
- Keep the C ABI narrow and stable; put all complex data behind handles or byte buffers.
- On Linux, the generated executable expects the `.so` in the same directory unless your loader path is configured.