# PDFium Runtime — Source & Build Provenance

## Upstream

| Item | Value |
|---|---|
| Library | PDFium |
| Version | 161.0.8206.0 |
| Chromium Revision | 8206 |
| Upstream repo | https://pdfium.googlesource.com/pdfium/ |
| Branch | chromium/8206 |
| Release date | 2026-12-09 |

## Pre-built Artifact Source

| Item | Value |
|---|---|
| Provider | bblanchon/pdfium-binaries |
| Provider repo | https://github.com/bblanchon/pdfium-binaries |
| Release tag | chromium/8206 |
| Provider license | MIT (see LICENSE-bblanchon-MIT.txt) |
| Provider disclaimer | Not affiliated with Google or Foxit |

All five platform artifacts use the **same** PDFium Revision (chromium/8206).

## Build Configuration (args.gn)

```
clang_use_chrome_plugins = false
is_component_build = false
is_debug = false
pdf_enable_v8 = false
pdf_enable_xfa = false
pdf_is_standalone = true
pdf_use_partition_alloc = false
treat_warnings_as_errors = false
```

Key decisions:
- `pdf_enable_v8 = false` — No V8 JavaScript engine bundled
- `pdf_enable_xfa = false` — No XFA form support
- `pdf_is_standalone = true` — Standalone build (not Chromium-integrated)
- `pdf_use_partition_alloc = false` — No PartitionAlloc

## Platforms

| Platform | Target CPU | Target OS | Artifact |
|---|---|---|---|
| macOS ARM64 | arm64 | mac | pdfium-chromium-8206-aarch64-darwin.tar.gz |
| macOS Intel | x64 | mac | pdfium-chromium-8206-x86_64-darwin.tar.gz |
| Windows x86_64 | x64 | win | pdfium-chromium-8206-x86_64-windows.tar.gz |
| Linux x86_64 | x64 | linux | pdfium-chromium-8206-x86_64-linux.tar.gz |
| Linux ARM64 | arm64 | linux | pdfium-chromium-8206-aarch64-linux.tar.gz |

## Repack Notes

Original upstream tgz packages contain development files (include/, PDFiumConfig.cmake,
VERSION, args.gn) that are not needed at runtime. The Fluixa distribution packages
contain only:

- `pdfium/lib/libpdfium.dylib` (macOS) / `pdfium/lib/libpdfium.so` (Linux) / `pdfium/bin/pdfium.dll` (Windows)
- `pdfium/LICENSE` — bblanchon MIT license
- `pdfium/licenses/` — PDFium BSD-3-Clause + Apache-2.0 and all third-party component licenses

## License Summary

| Component | License | Distributed |
|---|---|---|
| PDFium (Google) | BSD-3-Clause + Apache-2.0 | Yes (in binary) |
| bblanchon/pdfium-binaries | MIT | Yes (LICENSE file) |
| Third-party deps | Various (see THIRD_PARTY_LICENSES.md) | Yes (licenses/ dir) |
