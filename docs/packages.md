# Velocodex Packages and Standard Library

## Official packages

### pkg:http
```sh
velocodex add http
```
```velo
import "pkg:http" as h
import "pkg:http/server" as srv
import "pkg:http/ws" as ws
```

HTTP/1.1 client and server, HTTPS, WebSocket server, DNS, gzip bodies, forms, cookies, and static files. Clean short API: `h.get`, `h.post`, `h.response`, `srv.new`, `srv.text`, `srv.json`, `srv.run`, `ws.accept`.

### pkg:web
```sh
velocodex add web
```
High-level web apps and JSON APIs with routing parameters, middleware, templates, forms, cookies, static files, and a concurrent server. Handlers receive `(ctx: Ptr, user: Ptr)`.

### pkg:crypto
```sh
velocodex add crypto
```
SHA-256, SHA-512, HMAC, HKDF, AES-128-GCM, ChaCha20-Poly1305, X25519, Ed25519, P-256, P-384, RSA, DER, X.509, PEM, CA store, and TLS 1.3.

### pkg:gui
```sh
velocodex add gui
```
```velo
import "pkg:gui" as gui
```
Native Windows desktop UI with short, readable APIs: windows, layout boxes, labels, buttons, inputs, textareas, checkboxes, radios, dropdowns, sliders, progress bars, spinners, lists, tabs, tables, color selectors, sidebar, top bar, bottom bar, dialogs, toasts, context menus, gradients, themes, density, and design tokens.

### pkg:compress
```sh
velocodex add compress
```
DEFLATE, gzip, and zlib in pure Velocodex: `gzip_encode`, `gzip_decode`, `gzip_decode_or_err`.

### pkg:archive
```sh
velocodex add archive
```
ZIP and TAR archives: `zip_*`, `tar_*`, `archive_format`, `tar_gz_bytes`, `tar_gz_read`.

### pkg:image
```sh
velocodex add image
```
PNG decoding and encoding: `png_decode`, `png_encode_rgba`.

### pkg:regex-adv
```sh
velocodex add regex-adv
```
Backtracking regular expressions with captures, lazy quantifiers, lookaround, named groups, and backreferences: `adv_match`, `adv_find_all`, `adv_replace`, `adv_compile`.

## Standard library
`std:str`, `std:json`, `std:fs`, `std:io`, `std:map`, `std:set`, `std:sort`, `std:math`, `std:regex`, `std:encoding`, `std:utf8`, `std:hash`, `std:net`, `std:time`, `std:task`, `std:chan`, `std:thread`, `std:sync`, `std:process`, `std:rand`, `std:path`, `std:os`, `std:sys`, `std:heap`, `std:deque`, `std:binary`, `std:test`.