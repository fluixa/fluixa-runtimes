# PDFium Runtime — Third-Party Licenses

This document lists all third-party components bundled in the PDFium binary
distribution and their respective licenses. License text files are in the
`third-party/` directory and also distributed inside each platform artifact
under `pdfium/licenses/`.

## License Inventory

| Component | License | File | Notes |
|---|---|---|---|
| PDFium | BSD-3-Clause + Apache-2.0 | pdfium.txt | Google/PDFium Authors |
| Abseil | Apache-2.0 | abseil.txt | C++ utility library |
| AGG (Anti-Grain Geometry) 2.3 | BSD-3-Clause | agg23.txt | Vector graphics |
| Dragonbox | Apache-2.0 (LLVM) + Boost 1.0 | dragonbox-Apache2-LLVM.txt, dragonbox-Boost.txt | Fast float-to-decimal |
| fast_float | MIT | fast_float.txt | Fast float parsing |
| FreeType | FTL (BSD-like) | freetype.txt | Font rendering |
| HarfBuzz | Old MIT | harfbuzz.txt | Text shaping |
| Highway | Apache-2.0 | highway.txt | SIMD abstraction |
| ICU | Unicode License v3 | icu.txt | Internationalization |
| Little CMS (lcms) | MIT | lcms.txt | Color management |
| libjpeg-turbo | IJG (Modified BSD) | libjpeg_turbo.ijg, libjpeg_turbo.md | JPEG codec |
| libopenjpeg | BSD-2-Clause | libopenjpeg.txt | JPEG2000 codec |
| libpng | PNG Reference License (libpng-2.0) | libpng.txt | PNG codec |
| LLVM-libc | Apache-2.0 with LLVM Exception | llvm-libc.txt | C runtime support |
| simdutf | MIT | simdutf.txt | Unicode transcoding |
| zlib | zlib License | zlib.txt | Compression |

## Bundled vs System Dependencies

The PDFium binary is statically linked with most of its dependencies. The
runtime does NOT require any external shared libraries beyond the platform's
standard system libraries (libc, libpthread, etc. on Linux; libSystem on macOS;
system DLLs on Windows).

No additional runtime dependencies are introduced — all third-party components
are statically linked into the single PDFium shared library.
