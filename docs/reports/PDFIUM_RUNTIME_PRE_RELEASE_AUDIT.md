# PDFium Runtime — 发布前只读审查报告

> 审查编号：`PDFIUM_RUNTIME_PRE_RELEASE_AUDIT`
> 审查日期：2026-12-15
> 审查仓库：fluixa/fluixa-runtimes
> 审查类型：只读审查（未修改任何文件）

---

## 1. 审查结论

### **PASS WITH WARNINGS**

当前 PDFium 五平台 Runtime 交付满足正式发布要求，可以创建 GitHub Draft Release 并最终 Publish。

存在 2 个 P1 级非阻塞风险和 3 个 P2 级低风险，均不影响发布流程但需在后续版本中关注。

---

## 2. PDFium 版本与来源

### 审查方法

通过 GitHub API 独立验证上游仓库和 Release 真实性，不依赖交付方声明。

### 上游仓库验证

| 项目 | 值 | 证据来源 |
|---|---|---|
| 仓库 | bblanchon/pdfium-binaries | GitHub API: `full_name: bblanchon/pdfium-binaries` |
| 创建时间 | 2017-09-18 | GitHub API: `created_at` |
| 最近推送 | 2026-12-15 | GitHub API: `pushed_at` |
| Stars | 1542 | GitHub API: `stargazers_count` |
| 许可证 | MIT License | GitHub API: `license.name` |
| 是否归档 | 否 (active) | GitHub API: `archived: false` |
| 描述 | Binary distribution of PDFium | GitHub API: `description` |

**结论**：bblanchon/pdfium-binaries 是一个自 2017 年持续维护至今的可信第三方 PDFium 二进制分发项目，非 Google 官方，非 archived。

### Release 验证

| 项目 | 值 | 证据来源 |
|---|---|---|
| Tag | chromium/8206 | GitHub API: `tag_name` |
| Release Name | PDFium 161.0.8206.0 | GitHub API: `name` |
| 发布日期 | 2026-12-09 | GitHub API: `published_at` |
| Release ID | 475880294 | GitHub API: `id` |
| 资产数 | 47 | GitHub API: `assets.length` |

### 五平台版本一致性验证

从上游原始 tgz 包内 `VERSION` 文件独立验证（非文件名推断）：

| 平台 | 上游工件 | VERSION 文件内容 | target_cpu | target_os |
|---|---|---|---|---|
| macOS ARM64 | pdfium-mac-arm64.tgz | MAJOR=161 MINOR=0 BUILD=8206 PATCH=0 | arm64 | mac |
| macOS Intel | pdfium-mac-x64.tgz | MAJOR=161 MINOR=0 BUILD=8206 PATCH=0 | x64 | mac |
| Windows x86_64 | pdfium-win-x64.tgz | MAJOR=161 MINOR=0 BUILD=8206 PATCH=0 | x64 | win |
| Linux x86_64 | pdfium-linux-x64.tgz | MAJOR=161 MINOR=0 BUILD=8206 PATCH=0 | x64 | linux |
| Linux ARM64 | pdfium-linux-arm64.tgz | MAJOR=161 MINOR=0 BUILD=8206 PATCH=0 | arm64 | linux |

**结论**：五个平台使用同一 PDFium Revision (chromium/8206, 版本 161.0.8206.0)，无版本混用。

### 上游原始工件 vs 本地最终工件 SHA-256

| 平台 | 上游原始 SHA-256 | 本地最终 SHA-256 | 关系 |
|---|---|---|---|
| mac-arm64 | `ff8b91a67548f723170700a4b6ca68d4facf40c12996b503f33b7a8b440fbc45` | `8d74c104dca4cbdac94a1d8ee3cc90411bc36890abbe7df0a28daf5f71a8025a` | 不同（预期：重新打包） |
| mac-x64 | `db2e919b147fb3135ee7a8c4ee6266facf0639c29c15f4b057b13d57a0101122` | `0960656d0315d601fb971fe79d351fb28f936d0bb195e38e832b587b28ea180c` | 不同（预期：重新打包） |
| win-x64 | `6b24b1d1247e2471ef90042546ec8500bffc3d6948b03c367bc148e87dd45489` | `41cd3ea26b13cbaaed9ba3b6e95a5265bf39bd77ad7026195a4b15bec1fb7dd0` | 不同（预期：重新打包） |
| linux-x64 | `d9a0530e58ba813240eb699ad47c1c699e4dd6f967941b4a76ca1e9e61f38d89` | `8feb4a12515e57fe6f5502d2f31fa96bbd9f5c80bd99fff61e867fbd7bc9a674` | 不同（预期：重新打包） |
| linux-arm64 | `f45c3e58b3d1a478533ac19fd8a508e19c6bb847a98de6b320c0e51b14628971` | `639047dcca34d86780bacb476d3e8f2163c3bed01a89b63671f994df69e296fd` | 不同（预期：重新打包） |

**说明**：本地最终工件是重新打包后的产物（去除了 `include/`、`PDFiumConfig.cmake`、`VERSION`、`args.gn` 等开发文件，仅保留动态库 + LICENSE + licenses/），因此 SHA-256 与上游不同。这是预期行为，Catalog 中记录的是本地最终工件的 SHA-256。

---

## 3. 五平台工件完整性

### 文件存在性、大小和 gzip 完整性

| 平台 | 文件名 | 文件大小 | gzip 完整性 | tar 路径安全 | 结果 |
|---|---|---:|---|---|---|
| darwin-aarch64 | pdfium-chromium-8206-aarch64-darwin.tar.gz | 3687844 | OK | 无不安全路径 | PASS |
| darwin-x86_64 | pdfium-chromium-8206-x86_64-darwin.tar.gz | 3928279 | OK | 无不安全路径 | PASS |
| windows-x86_64 | pdfium-chromium-8206-x86_64-windows.tar.gz | 4017630 | OK | 无不安全路径 | PASS |
| linux-x86_64 | pdfium-chromium-8206-x86_64-linux.tar.gz | 3938192 | OK | 无不安全路径 | PASS |
| linux-aarch64 | pdfium-chromium-8206-aarch64-linux.tar.gz | 3793551 | OK | 无不安全路径 | PASS |

### 包内结构审查

每个包包含：
- 1 个动态库（`pdfium/lib/libpdfium.dylib` 或 `pdfium/lib/libpdfium.so` 或 `pdfium/bin/pdfium.dll`）
- 1 个 LICENSE 文件（bblanchon MIT）
- 1 个 `licenses/` 目录（18 个第三方许可证文件）

**不含**：源码缓存、构建临时文件、开发工具、include 头文件、CMake 配置文件、VERSION 文件、args.gn 文件。

### 许可证目录一致性

五个平台的 `licenses/` 目录内容完全一致（MD5 哈希 `52cd5cb9abb63393f4472b9cc2efa7ad`），每个包含相同的 18 个许可证文件。

---

## 4. SHA-256 完整性

### 三方比对结果

| 平台 | 文件名 | 文件大小 | 实际 SHA-256 | Catalog SHA-256 | 报告 SHA-256 | 结果 |
|---|---|---:|---|---|---|---|
| darwin-aarch64 | pdfium-chromium-8206-aarch64-darwin.tar.gz | 3687844 | `8d74c104dca4cbdac94a1d8ee3cc90411bc36890abbe7df0a28daf5f71a8025a` | `8d74c104dca4cbdac94a1d8ee3cc90411bc36890abbe7df0a28daf5f71a8025a` | `8d74c104dca4cbdac94a1d8ee3cc90411bc36890abbe7df0a28daf5f71a8025a` | **一致** |
| darwin-x86_64 | pdfium-chromium-8206-x86_64-darwin.tar.gz | 3928279 | `0960656d0315d601fb971fe79d351fb28f936d0bb195e38e832b587b28ea180c` | `0960656d0315d601fb971fe79d351fb28f936d0bb195e38e832b587b28ea180c` | `0960656d0315d601fb971fe79d351fb28f936d0bb195e38e832b587b28ea180c` | **一致** |
| windows-x86_64 | pdfium-chromium-8206-x86_64-windows.tar.gz | 4017630 | `41cd3ea26b13cbaaed9ba3b6e95a5265bf39bd77ad7026195a4b15bec1fb7dd0` | `41cd3ea26b13cbaaed9ba3b6e95a5265bf39bd77ad7026195a4b15bec1fb7dd0` | `41cd3ea26b13cbaaed9ba3b6e95a5265bf39bd77ad7026195a4b15bec1fb7dd0` | **一致** |
| linux-x86_64 | pdfium-chromium-8206-x86_64-linux.tar.gz | 3938192 | `8feb4a12515e57fe6f5502d2f31fa96bbd9f5c80bd99fff61e867fbd7bc9a674` | `8feb4a12515e57fe6f5502d2f31fa96bbd9f5c80bd99fff61e867fbd7bc9a674` | `8feb4a12515e57fe6f5502d2f31fa96bbd9f5c80bd99fff61e867fbd7bc9a674` | **一致** |
| linux-aarch64 | pdfium-chromium-8206-aarch64-linux.tar.gz | 3793551 | `639047dcca34d86780bacb476d3e8f2163c3bed01a89b63671f994df69e296fd` | `639047dcca34d86780bacb476d3e8f2163c3bed01a89b63671f994df69e296fd` | `639047dcca34d86780bacb476d3e8f2163c3bed01a89b63671f994df69e296fd` | **一致** |

**结论**：实际 SHA-256 == Catalog SHA-256 == 交付报告 SHA-256，三方完全一致。

---

## 5. 许可证审查

### PDFium 本体

| 组件 | 来源 | 版本 | License | 随包分发 | 声明齐全 | 结果 |
|---|---|---|---|---|---|---|
| PDFium | pdfium.googlesource.com | chromium/8206 | BSD-3-Clause + Apache-2.0 | 是 (licenses/pdfium.txt) | 是 | PASS |
| bblanchon/pdfium-binaries | github.com/bblanchon/pdfium-binaries | chromium/8206 | MIT | 是 (LICENSE) | 是 | PASS |

### 静态链接的第三方组件（18 个）

| 组件 | License | 随包分发 | 许可证文件 | 声明齐全 | 结果 |
|---|---|---|---|---|---|
| Abseil | Apache-2.0 | 是 | abseil.txt | 是 | PASS |
| AGG 2.3 | BSD-3-Clause | 是 | agg23.txt | 是 | PASS |
| Dragonbox | Apache-2.0 (LLVM) + Boost 1.0 | 是 | dragonbox-Apache2-LLVM.txt, dragonbox-Boost.txt | 是 | PASS |
| fast_float | MIT | 是 | fast_float.txt | 是 | PASS |
| FreeType | FTL (BSD-like) | 是 | freetype.txt | 是 | PASS |
| HarfBuzz | Old MIT | 是 | harfbuzz.txt | 是 | PASS |
| Highway | Apache-2.0 | 是 | highway.txt | 是 | PASS |
| ICU | Unicode License v3 | 是 | icu.txt | 是 | PASS |
| Little CMS (lcms) | MIT | 是 | lcms.txt | 是 | PASS |
| libjpeg-turbo | IJG (Modified BSD) | 是 | libjpeg_turbo.ijg, libjpeg_turbo.md | 是 | PASS |
| libopenjpeg | BSD-2-Clause | 是 | libopenjpeg.txt | 是 | PASS |
| libpng | PNG Reference License | 是 | libpng.txt | 是 | PASS |
| LLVM-libc | Apache-2.0 with LLVM Exception | 是 | llvm-libc.txt | 是 | PASS |
| simdutf | MIT | 是 | simdutf.txt | 是 | PASS |
| zlib | zlib License | 是 | zlib.txt | 是 | PASS |

### 动态运行时依赖（非随包分发）

| 平台 | 依赖 | 类型 | License | 需用户安装？ |
|---|---|---|---|---|
| macOS | AppKit, CoreGraphics, CoreFoundation, Foundation, libSystem.B | 系统框架 | Apple Proprietary | 否 |
| Linux | libpthread.so.0, libm.so.6, libgcc_s.so.1, libc.so.6, ld-linux | 系统库 | glibc (LGPL-2.1) | 否 |
| Windows | KERNEL32.dll, ADVAPI32.dll, GDI32.dll, USER32.dll | 系统 DLL | Windows | 否 |

### 风险标注

- **ICU License (Unicode License v3)**：这是一个较新的许可证，部分法律团队可能不熟悉。PDFium 静态链接了 ICU，许可证文件已随包分发。
- **bblanchon 非官方声明**：bblanchon/pdfium-binaries 明确声明不隶属于 Google 或 Foxit。工件来源为第三方构建，非 Google 官方分发。许可证合规基于上游 PDFium 源码 LICENSE + bblanchon MIT + 第三方组件许可证，均已随包提供。
- **技术审查不能替代正式法律意见**：本次许可证审查为技术层面的文件完整性和许可证类型核对。对于特定分发场景的法律合规，建议咨询专业法律意见。

---

## 6. 动态库依赖审查

| 平台 | 文件格式 | 架构 | 系统版本要求 | 动态依赖 | 需随 Runtime 分发？ | 结果 |
|---|---|---|---|---|---|---|
| darwin-aarch64 | Mach-O 64-bit dylib | arm64 | macOS 13.0 (Ventura) | AppKit, CoreGraphics, CoreFoundation, Foundation, libSystem.B | 否，全部系统框架 | PASS |
| darwin-x86_64 | Mach-O 64-bit dylib | x86_64 | macOS 13.0 (Ventura) | AppKit, CoreGraphics, CoreFoundation, Foundation, libSystem.B | 否，全部系统框架 | PASS |
| windows-x86_64 | PE32+ DLL | x86-64 | Windows | KERNEL32, ADVAPI32, GDI32, USER32 | 否，全部系统 DLL；无 MSVC Runtime 依赖 | PASS |
| linux-x86_64 | ELF 64-bit shared | x86-64 | glibc | libpthread.so.0, libm.so.6, libgcc_s.so.1, libc.so.6, ld-linux-x86-64.so.2 | 否，全部标准系统库 | PASS |
| linux-aarch64 | ELF 64-bit shared | ARM aarch64 | glibc | libpthread.so.0, libm.so.6, libgcc_s.so.1, libc.so.6, ld-linux-aarch64.so.1 | 否，全部标准系统库 | PASS |

### 关键发现

- **Windows 无 MSVC Runtime 依赖**：pdfium.dll 不导入 msvcr/vcruntime/ucrt，用户无需安装 VC++ Redistributable。
- **macOS 最低系统版本 13.0**：两个 macOS dylib 均要求 macOS 13.0 (Ventura)。这意味着不支持 macOS 12 (Monterey) 及更早版本。
- **Linux 依赖极简**：仅依赖 glibc 标准库，不依赖 libstdc++ 或其他 C++ 运行时（PDFium 使用 libc 而非 libstdc++）。
- **dylib 加载路径**：macOS dylib 使用 `@rpath/libpdfium.dylib` 作为 LC_ID_DYLIB，Runtime Store installer 需要设置正确的 rpath 或使用 `dlopen` 绝对路径加载。

---

## 7. Runtime 集成审查

### Catalog 条目

| 检查项 | 结果 |
|---|---|
| spec_version | 1（未改变） |
| PDFium 条目数 | 5（五个平台） |
| 版本统一性 | 全部为 chromium-8206 |
| 下载地址格式 | GitHub primary + Gitee mirror（遵循现有回退机制） |
| entrypoints 格式 | `library: pdfium/lib/libpdfium.dylib` (macOS) / `library: pdfium/bin/pdfium.dll` (Windows) / `library: pdfium/lib/libpdfium.so` (Linux) |
| SHA-256 完整 | 5 个条目全部与实际文件一致 |
| Schema 变更 | 无新字段，使用现有 entrypoints map 结构 |
| Python 条目 | 未修改 |
| FFmpeg 条目 | 未修改 |

### Resolver 兼容性

PDFium 使用 `entrypoints.library` 键指向动态库路径。Runtime Store 的 `verify_instance` 函数检查 entrypoints：
1. 路径存在性检查 — 兼容（动态库文件存在）
2. Unix 可执行位检查 — 兼容（动态库 .dylib/.so 需要 `x` 位才能 dlopen，installer 的 `ensure_entrypoints_executable` 会设置 `0o755`）
3. Windows 无可执行位检查 — 兼容

### 下载回退机制

GitHub → Gitee 回退机制未被修改。PDFium 工件文件名不含 `+`，因此 Gitee 不会做 `+ → space` 转换，Catalog 中 Gitee URL 可直接使用原文件名。

---

## 8. 旧 Runtime 回归

### Release Dry-Run 结果

| Runtime | Tag | 验证结果 | 资产收集 | 资产泄漏 | 结果 |
|---|---|---|---|---|---|
| PDFium | pdfium-chromium-8206 | PASS: 17 ok, 0 warn, 0 fail | 5 个 PDFium 工件 | 无 | PASS |
| Python | python-3.11.10 | PASS: 16 ok, 1 warn, 0 fail | 1 个 Python 工件 | 无（未混入 PDFium/FFmpeg） | PASS |
| FFmpeg | ffmpeg-20261107-g9f9b9548583-lgpl | PASS: 16 ok, 1 warn, 0 fail | 1 个 FFmpeg 工件 | 无（未混入 PDFium/Python） | PASS |

**Python/FFmpeg 的 1 warn 原因**：`--upstream` 参数对 PDFium 条目进行 PBS 交叉校验时，PDFium 条目没有 PBS 来源 URL，因此 `verify_catalog.py` 报告 1 个 WARN（`pdfium entry: no upstream PBS SHA256SUMS to cross-check`）。这是预期行为，非回归问题。

### 资产隔离验证

`release_assets.sh` 的 `case` 语句正确地将 PDFium 工件收集限制在 `artifacts/pdfium/` 目录下，不会泄漏到 Python 或 FFmpeg 的 Release 中，反之亦然。

---

## 9. 功能验证等级

| 平台 | 架构验证 | 依赖验证 | 动态库加载 | PDF 打开测试 | 验证级别 |
|---|---|---|---|---|---|
| darwin-x86_64 | L2 ✅ Mach-O x86_64 | L2 ✅ 仅系统框架 | L3 ✅ dlopen 成功 | L4 ✅ FPDF_LoadDocument + GetPageCount=1 | **L4** |
| darwin-aarch64 | L2 ✅ Mach-O arm64 | L2 ✅ 仅系统框架 | — | — | **L2** |
| windows-x86_64 | L2 ✅ PE32+ x86-64 | L2 ✅ 仅系统 DLL | — | — | **L2** |
| linux-x86_64 | L2 ✅ ELF x86-64 | L2 ✅ 仅 glibc 标准库 | — | — | **L2** |
| linux-aarch64 | L2 ✅ ELF aarch64 | L2 ✅ 仅 glibc 标准库 | — | — | **L2** |

### 验证等级定义

- **L1**：文件及 SHA-256 验证
- **L2**：目标架构、动态库格式及依赖静态验证（`file`、`otool`、`objdump`）
- **L3**：目标平台原生动态库加载验证（`dlopen`/`ctypes.CDLL`）
- **L4**：目标平台 PDFium 实际打开 PDF 并读取页面验证（`FPDF_InitLibrary` → `FPDF_LoadDocument` → `FPDF_GetPageCount` → `FPDF_CloseDocument` → `FPDF_DestroyLibrary`）

### darwin-x86_64 L4 验证证据

审查期间在当前主机（macOS Intel x86_64, macOS 15.6.1）重新执行了原生验证：

```
Testing PDFium: libpdfium.dylib
  File size: 8574768 bytes
  OK: Library loaded
  OK: FPDF_InitLibrary() called
  OK: FPDF_LoadDocument() succeeded
  OK: FPDF_GetPageCount() = 1
  OK: FPDF_CloseDocument() called
  OK: FPDF_DestroyLibrary() called
PASS: PDFium load + PDF open test passed
```

### 后续需补充验证的平台

| 平台 | 需要的验证环境 | 建议验证方式 |
|---|---|---|
| darwin-aarch64 | Apple Silicon Mac (M1/M2/M3) | 运行 `test_pdfium_load.py` |
| windows-x86_64 | Windows 10/11 x86_64 | 运行 `test_pdfium_load.py` |
| linux-x86_64 | Linux x86_64 (Ubuntu/Debian/CentOS) | 运行 `test_pdfium_load.py` |
| linux-aarch64 | Linux ARM64 (Raspberry Pi 4/Graviton) | 运行 `test_pdfium_load.py` |

---

## 10. Git Diff 审查

### 工作区状态

```
Branch: main
HEAD: ad79b7e4d948018f6bb0689d39c5c8e4ee532623
Status: 5 modified files + 2 untracked directories
```

### 修改文件审查

| 文件 | 删除行 | 新增行 | 变更性质 | 必要性 | 风险 |
|---|---|---|---|---|---|
| `catalog.json` | 0 | 75 | 新增 5 个 PDFium Catalog 条目 | 必须 | 无 |
| `checksums/SHA256SUMS` | 0 | 5 | 新增 5 个 PDFium 工件校验行 | 自动生成 | 无 |
| `licenses/manifest.json` | 1 | 36 | 日期更新 + 新增 PDFium 资源条目 | 必须 | 日期变更是预期行为 |
| `scripts/lib/release_assets.sh` | 1 | 2 | `python\|ffmpeg)` → `python\|ffmpeg\|pdfium)` + 注释 | 最小必要修改 | 无 |
| `scripts/release.sh` | 0 | 1 | 新增 pdfium 注释行 | 文档完整性 | 无 |

### 未修改文件确认

| 文件 | Git diff | 确认方式 |
|---|---|---|
| `scripts/verify_catalog.py` | 无 | `git diff --stat` 空 |
| `scripts/gen_catalog.py` | 无 | `git diff --stat` 空 |
| `scripts/lib/release_tag.sh` | 无 | `git diff --stat` 空 |
| `scripts/fetch-runtime.sh` | 无 | `git diff --stat` 空 |
| `scripts/check-license-compliance.sh` | 无 | `git diff --stat` 空 |
| `scripts/lib/archive.sh` | 无 | `git diff --stat` 空 |
| `scripts/lib/checksum.sh` | 无 | `git diff --stat` 空 |
| `scripts/lib/common.sh` | 无 | `git diff --stat` 空 |
| `scripts/lib/platform.sh` | 无 | `git diff --stat` 空 |
| Python 工件/Catalog/许可证 | 无 | `git diff catalog.json` 无删除行 |
| FFmpeg 工件/Catalog/许可证 | 无 | `git diff catalog.json` 无删除行 |
| Runtime Store 代码 | 无 | `git diff --stat` 空（fluixa 主仓库） |
| Catalog Schema | 无改变 | spec_version=1，无新字段 |

### `release_assets.sh` 变更最小性分析

变更内容：
```diff
-        python|ffmpeg)
+        python|ffmpeg|pdfium)
```

这是让 `release.sh pdfium-chromium-8206` 能够收集 PDFium 工件的最小必要修改。如果不做此修改，`collect_release_assets` 函数会因 `case` 未匹配 `pdfium` 而报错 `unknown release class 'pdfium'`。修改方式与现有 `python` 和 `ffmpeg` 使用完全相同的逻辑路径（从 catalog 读取 urls[0] → 推导 asset name → 查找 `artifacts/pdfium/chromium-8206/` 下的文件），无新逻辑。

---

## 11. 发布风险

### P0（阻塞发布）

无。

### P1（非阻塞，需关注）

| # | 风险 | 说明 | 建议 |
|---|---|---|---|
| P1-1 | 四平台未完成原生运行验证 | darwin-aarch64, windows-x86_64, linux-x86_64, linux-aarch64 仅达到 L2 静态验证，未达到 L3/L4 原生运行验证 | 发布后在对应平台主机上补充 L4 验证 |
| P1-2 | macOS 最低系统版本 13.0 | PDFium dylib 要求 macOS 13.0 (Ventura)，不支持 macOS 12 及更早 | 确认目标用户群体是否需要 macOS 12 支持；如需要，需寻找或构建兼容更低版本的 PDFium 工件 |

### P2（低风险）

| # | 风险 | 说明 | 建议 |
|---|---|---|---|
| P2-1 | bblanchon 非官方构建 | PDFium 工件来自第三方构建，非 Google 官方分发 | 已在 SOURCE.md 和 manifest.json 中记录来源；许可证文件齐全 |
| P2-2 | ICU Unicode License v3 | PDFium 静态链接 ICU，使用较新的 Unicode License v3 | 许可证文件已随包分发；如需正式法律意见，咨询律师 |
| P2-3 | dylib @rpath 加载路径 | macOS dylib 使用 `@rpath/libpdfium.dylib` 作为 LC_ID_DYLIB | Runtime Store installer 需确保使用绝对路径 dlopen 或设置正确的 rpath |

---

## 12. 最终发布建议

### 可以创建 GitHub Draft Release？

**是。** 当前交付满足发布要求：
- 五个平台工件完整，SHA-256 三方一致
- Catalog 验证通过（16 ok, 0 warn, 0 fail）
- Release dry-run 通过（17 ok, 0 warn, 0 fail）
- 许可证文件齐全（PDFium + 18 个第三方组件）
- 现有 Runtime 体系未被修改

### 可以最终 Publish？

**是，但建议在 Publish 前完成以下检查：**
1. 在 GitHub Draft Release 页面核对五个工件文件名、大小和 SHA-256
2. 确认 Release Notes 中的指纹表与本报告第 4 节一致
3. Publish 后立即从 GitHub 下载验证 SHA-256

### 是否必须先解决某些问题？

**无阻塞问题。** P1 和 P2 级风险均为非阻塞，可以在发布后跟进。

### 是否需要在其他平台补充原生验证？

**建议但非强制。** 四个平台（darwin-aarch64, windows-x86_64, linux-x86_64, linux-aarch64）仅完成 L2 静态验证。建议在发布后在对应平台主机上运行 `test_pdfium_load.py` 补充 L4 验证。

### Gitee 同步注意事项

PDFium 工件文件名不含 `+`，因此 **不会触发** Gitee 的 `+ → space` 文件名转换。Catalog 中的 Gitee URL 可以直接使用原文件名，无需 `%20` 编码。

---

## 13. 人工发布清单

发布时需要逐项检查：

### Git Tag

- [ ] Tag: `pdfium-chromium-8206`

### GitHub Release

- [ ] Title: `Runtime pdfium-chromium-8206`
- [ ] 五个平台工件全部上传：

| # | 文件名 | 预期大小 | 预期 SHA-256 |
|---|---|---:|---|
| 1 | pdfium-chromium-8206-aarch64-darwin.tar.gz | 3687844 | `8d74c104dca4cbdac94a1d8ee3cc90411bc36890abbe7df0a28daf5f71a8025a` |
| 2 | pdfium-chromium-8206-x86_64-darwin.tar.gz | 3928279 | `0960656d0315d601fb971fe79d351fb28f936d0bb195e38e832b587b28ea180c` |
| 3 | pdfium-chromium-8206-x86_64-windows.tar.gz | 4017630 | `41cd3ea26b13cbaaed9ba3b6e95a5265bf39bd77ad7026195a4b15bec1fb7dd0` |
| 4 | pdfium-chromium-8206-x86_64-linux.tar.gz | 3938192 | `8feb4a12515e57fe6f5502d2f31fa96bbd9f5c80bd99fff61e867fbd7bc9a674` |
| 5 | pdfium-chromium-8206-aarch64-linux.tar.gz | 3793551 | `639047dcca34d86780bacb476d3e8f2163c3bed01a89b63671f994df69e296fd` |

- [ ] Release Notes 中指纹表正确
- [ ] License/NOTICE：每个工件包内已包含 LICENSE + licenses/ 目录（无需单独上传）

### Gitee 镜像

- [ ] Tag: `pdfium-chromium-8206`（与 GitHub 相同）
- [ ] 上传完全相同的五个本地文件（bytes 必须一致）
- [ ] 文件名不含 `+`，无需特殊编码处理

### 发布后验证

- [ ] 执行 `python3 scripts/verify_catalog.py --check-urls`
- [ ] 从 GitHub 下载一个工件验证 SHA-256
- [ ] 从 Gitee 下载同一工件验证 SHA-256
- [ ] 确认两者 SHA-256 与 Catalog 一致

### 发布命令参考

```bash
# Dry-run 预览
bash scripts/release.sh pdfium-chromium-8206 --dry-run

# 创建 GitHub Draft Release
bash scripts/release.sh pdfium-chromium-8206

# 发布后验证
python3 scripts/verify_catalog.py --check-urls
```

---

## 审查证据索引

| 审查项 | 证据来源 | 状态 |
|---|---|---|
| 上游仓库真实性 | GitHub API (bblanchon/pdfium-binaries) | 已验证 |
| Release 真实性 | GitHub API (chromium/8206, ID=475880294) | 已验证 |
| 版本一致性 | 上游 tgz 内 VERSION 文件 (5 平台均为 161.0.8206.0) | 已验证 |
| 工件完整性 | gzip -t + tar tzf + 路径安全检查 | 已验证 |
| SHA-256 三方一致 | Python hashlib 独立计算 vs Catalog vs 交付报告 | 已验证 |
| 许可证完整性 | tar 包内 licenses/ 目录 + 五平台一致性 MD5 | 已验证 |
| 架构正确性 | file + otool + objdump | 已验证 |
| 依赖安全性 | otool -L (macOS) + objdump -p (Linux/Windows) | 已验证 |
| 无 MSVC Runtime 依赖 | objdump -x + strings grep | 已验证 |
| Git diff 范围 | git diff (0 删除行 for catalog/checksums/release.sh) | 已验证 |
| 旧 Runtime 回归 | Python/FFmpeg dry-run PASS | 已验证 |
| darwin-x86_64 L4 验证 | ctypes.CDLL + FPDF API 调用 | 已验证（审查期间重新执行） |
| Catalog 验证 | verify_catalog.py PASS (16 ok, 0 warn, 0 fail) | 已验证 |
| Release dry-run | release.sh --dry-run PASS (17 ok, 0 warn, 0 fail) | 已验证 |
