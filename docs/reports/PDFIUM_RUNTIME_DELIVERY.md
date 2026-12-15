# PDFium Runtime 交付报告

> 交付日期：2026-12-15
> 交付仓库：fluixa/fluixa-runtimes
> 交付范围：仅 PDFium 五平台 Runtime，不含其他 Runtime 变更

---

## 1. 交付概况

| 项目 | 内容 |
|---|---|
| 库 | PDFium |
| 版本 | 161.0.8206.0 |
| Chromium Revision | 8206 |
| 上游仓库 | https://pdfium.googlesource.com/pdfium/ (branch: chromium/8206) |
| 工件来源 | bblanchon/pdfium-binaries (GitHub Release chromium/8206, 2026-12-09) |
| 工件来源地址 | https://github.com/bblanchon/pdfium-binaries/releases/tag/chromium%2F8206 |
| 构建参数 | pdf_enable_v8=false, pdf_enable_xfa=false, pdf_is_standalone=true |
| 许可证 | BSD-3-Clause + Apache-2.0 (PDFium); MIT (bblanchon) |
| 五平台完成情况 | ✅ 全部准备完成 |

### 平台完成情况

| 平台 | Runtime Target | 工件文件名 | 状态 |
|---|---|---|---|
| macOS ARM64 | darwin-aarch64 | pdfium-chromium-8206-aarch64-darwin.tar.gz | ✅ 已完成 |
| macOS Intel | darwin-x86_64 | pdfium-chromium-8206-x86_64-darwin.tar.gz | ✅ 已完成 |
| Windows x86_64 | windows-x86_64 | pdfium-chromium-8206-x86_64-windows.tar.gz | ✅ 已完成 |
| Linux x86_64 | linux-x86_64 | pdfium-chromium-8206-x86_64-linux.tar.gz | ✅ 已完成 |
| Linux ARM64 | linux-aarch64 | pdfium-chromium-8206-aarch64-linux.tar.gz | ✅ 已完成 |

所有五个平台使用同一 PDFium Revision (chromium/8206)，无版本混用。

---

## 2. 工件清单

| 平台 | 工件文件名 | 架构 | 文件大小 | SHA-256 | 来源 |
|---|---|---|---|---|---|
| macOS ARM64 | pdfium-chromium-8206-aarch64-darwin.tar.gz | arm64 | 3687844 | `8d74c104dca4cbdac94a1d8ee3cc90411bc36890abbe7df0a28daf5f71a8025a` | bblanchon/pdfium-binaries |
| macOS Intel | pdfium-chromium-8206-x86_64-darwin.tar.gz | x86_64 | 3928279 | `0960656d0315d601fb971fe79d351fb28f936d0bb195e38e832b587b28ea180c` | bblanchon/pdfium-binaries |
| Windows x86_64 | pdfium-chromium-8206-x86_64-windows.tar.gz | x86-64 | 4017630 | `41cd3ea26b13cbaaed9ba3b6e95a5265bf39bd77ad7026195a4b15bec1fb7dd0` | bblanchon/pdfium-binaries |
| Linux x86_64 | pdfium-chromium-8206-x86_64-linux.tar.gz | x86-64 | 3938192 | `8feb4a12515e57fe6f5502d2f31fa96bbd9f5c80bd99fff61e867fbd7bc9a674` | bblanchon/pdfium-binaries |
| Linux ARM64 | pdfium-chromium-8206-aarch64-linux.tar.gz | aarch64 | 3793551 | `639047dcca34d86780bacb476d3e8f2163c3bed01a89b63671f994df69e296fd` | bblanchon/pdfium-binaries |

SHA-256 均为本地最终工件实测值，两次独立计算结果一致。

### 工件包内结构

**macOS / Linux 平台：**
```
pdfium/
pdfium/LICENSE                         (bblanchon MIT)
pdfium/licenses/                       (PDFium + 第三方许可证)
pdfium/lib/libpdfium.dylib             (macOS)
pdfium/lib/libpdfium.so                (Linux)
```

**Windows 平台：**
```
pdfium/
pdfium/LICENSE
pdfium/licenses/
pdfium/bin/pdfium.dll
```

---

## 3. 许可证清单

### 3.1 PDFium 本体

| 组件 | 版本 | 来源 | License | 随包分发 | 需要附带的声明 |
|---|---|---|---|---|---|
| PDFium | chromium/8206 | https://pdfium.googlesource.com/pdfium/ | BSD-3-Clause + Apache-2.0 | 是 | LICENSE 文件 + licenses/pdfium.txt |
| bblanchon/pdfium-binaries | chromium/8206 | https://github.com/bblanchon/pdfium-binaries | MIT | 是 | LICENSE 文件 |

### 3.2 PDFium 静态链接的第三方组件

| 组件 | License | 随包分发 | 许可证文件 |
|---|---|---|---|
| Abseil | Apache-2.0 | 是 (licenses/) | abseil.txt |
| AGG (Anti-Grain Geometry) 2.3 | BSD-3-Clause | 是 | agg23.txt |
| Dragonbox | Apache-2.0 (LLVM) + Boost 1.0 | 是 | dragonbox-Apache2-LLVM.txt, dragonbox-Boost.txt |
| fast_float | MIT | 是 | fast_float.txt |
| FreeType | FTL (BSD-like) | 是 | freetype.txt |
| HarfBuzz | Old MIT | 是 | harfbuzz.txt |
| Highway | Apache-2.0 | 是 | highway.txt |
| ICU | Unicode License v3 | 是 | icu.txt |
| Little CMS (lcms) | MIT | 是 | lcms.txt |
| libjpeg-turbo | IJG (Modified BSD) | 是 | libjpeg_turbo.ijg, libjpeg_turbo.md |
| libopenjpeg | BSD-2-Clause | 是 | libopenjpeg.txt |
| libpng | PNG Reference License | 是 | libpng.txt |
| LLVM-libc | Apache-2.0 with LLVM Exception | 是 | llvm-libc.txt |
| simdutf | MIT | 是 | simdutf.txt |
| zlib | zlib License | 是 | zlib.txt |

### 3.3 动态运行时依赖（非随包分发）

| 平台 | 依赖库 | 类型 | License |
|---|---|---|---|
| macOS | AppKit, CoreGraphics, CoreFoundation, Foundation, libSystem.B | 系统框架 | Apple |
| Linux | libpthread, libm, libgcc_s, libc, ld-linux | 系统库 | GPL/LGPL (glibc) |
| Windows | KERNEL32, ADVAPI32, GDI32, USER32 | 系统 DLL | Windows |

### 3.4 字体处理说明

PDFium 内置了 FreeType 字体渲染引擎（静态链接），不需要额外的字体 Runtime。
PDFium 默认使用系统字体目录进行字体匹配，不随包分发字体文件。

---

## 4. Catalog 变更

### 新增条目（5 个）

| kind | version | platform | arch | entrypoints | urls |
|---|---|---|---|---|---|
| pdfium | chromium-8206 | darwin | aarch64 | library: pdfium/lib/libpdfium.dylib | GitHub + Gitee |
| pdfium | chromium-8206 | darwin | x86_64 | library: pdfium/lib/libpdfium.dylib | GitHub + Gitee |
| pdfium | chromium-8206 | windows | x86_64 | library: pdfium/bin/pdfium.dll | GitHub + Gitee |
| pdfium | chromium-8206 | linux | x86_64 | library: pdfium/lib/libpdfium.so | GitHub + Gitee |
| pdfium | chromium-8206 | linux | aarch64 | library: pdfium/lib/libpdfium.so | GitHub + Gitee |

### 未修改条目

- `python@3.11.10:darwin-x86_64` — **未修改**
- `ffmpeg@20261107-g9f9b9548583-lgpl:darwin-x86_64` — **未修改**

### Schema 变更

无。完全使用现有 Catalog V1 Schema：
- `kind` = `"pdfium"` (新 kind 值，Schema 允许任意字符串)
- `entrypoints` 使用 `library` 键指向动态库路径（与 `interpreter`/`ffmpeg` 等键的性质相同——命名路径键）
- 无新增字段

### 下载地址格式

GitHub Release 地址（primary）：
```
https://github.com/fluixa/fluixa-runtimes/releases/download/pdfium-chromium-8206/<filename>
```

Gitee 镜像地址（mirror）：
```
https://gitee.com/fluixa/fluixa-runtimes/releases/download/pdfium-chromium-8206/<filename>
```

遵循现有 GitHub → Gitee 回退机制。无上游 PBS 地址（PDFium 非 PBS 来源）。

---

## 5. 验证报告

### 5.1 静态验证（全部五平台）

| 平台 | SHA 校验 | 解包 | 架构 | 依赖 | 动态库格式 |
|---|---|---|---|---|---|
| darwin-aarch64 | ✅ | ✅ | ✅ arm64 | ✅ 仅系统框架 | ✅ Mach-O dylib |
| darwin-x86_64 | ✅ | ✅ | ✅ x86_64 | ✅ 仅系统框架 | ✅ Mach-O dylib |
| windows-x86_64 | ✅ | ✅ | ✅ x86-64 | ✅ 仅系统 DLL | ✅ PE32+ DLL |
| linux-x86_64 | ✅ | ✅ | ✅ x86-64 | ✅ 仅 glibc 标准库 | ✅ ELF shared |
| linux-aarch64 | ✅ | ✅ | ✅ ARM aarch64 | ✅ 仅 glibc 标准库 | ✅ ELF shared |

### 5.2 动态库加载 + PDF 功能验证

| 平台 | 动态库加载 | PDF 打开测试 | 验证级别 |
|---|---|---|---|
| darwin-x86_64 | ✅ 加载成功 | ✅ FPDF_InitLibrary → LoadDocument → GetPageCount=1 → Close → Destroy | **已完成原生运行验证** |
| darwin-aarch64 | — | — | **已完成目标架构及依赖静态验证** |
| windows-x86_64 | — | — | **已完成目标架构及依赖静态验证** |
| linux-x86_64 | — | — | **已完成目标架构及依赖静态验证** |
| linux-aarch64 | — | — | **已完成目标架构及依赖静态验证** |

### 验证级别说明

- **darwin-x86_64**：当前验证主机为 macOS Intel (x86_64, macOS 15.6.1)，已完成原生运行验证：
  - `ctypes.CDLL` 加载 `libpdfium.dylib` 成功
  - `FPDF_InitLibrary()` 初始化成功
  - `FPDF_LoadDocument()` 打开最小 PDF 文件成功
  - `FPDF_GetPageCount()` 返回 1（正确）
  - `FPDF_CloseDocument()` 关闭成功
  - `FPDF_DestroyLibrary()` 清理成功

- **darwin-aarch64**：验证主机为 Intel Mac，无法原生加载 ARM64 dylib。已完成静态验证：
  - `file` 确认为 Mach-O arm64
  - `otool -L` 确认依赖仅为系统框架
  - `otool -l` 确认最低系统版本 macOS 13.0

- **windows-x86_64**：验证主机为 macOS，无法加载 Windows DLL。已完成静态验证：
  - `file` 确认为 PE32+ DLL x86-64
  - `objdump -p` 确认导入仅为系统 DLL (KERNEL32, ADVAPI32, GDI32, USER32)

- **linux-x86_64 / linux-aarch64**：验证主机为 macOS，无法加载 Linux ELF。已完成静态验证：
  - `file` 确认为 ELF 64-bit 对应架构
  - `objdump -p` 确认 NEEDED 仅为标准系统库 (libpthread, libm, libgcc_s, libc, ld-linux)

### macOS 最低系统版本

两个 macOS dylib 均要求 macOS 13.0 (Ventura) 及以上。

### Catalog 验证

```
python3 scripts/verify_catalog.py
→ PASS: 16 ok, 0 warn, 0 fail
```

### Release Dry-Run 验证

```
bash scripts/release.sh pdfium-chromium-8206 --dry-run
→ PASS: 17 ok, 0 warn, 0 fail
→ [DRY-RUN] 五个工件正确收集，Release 命令正确生成
```

---

## 6. 文件变更清单

### 新增文件

| 文件 | 说明 |
|---|---|
| `artifacts/pdfium/chromium-8206/pdfium-chromium-8206-aarch64-darwin.tar.gz` | macOS ARM64 工件（不入库，Release 资产） |
| `artifacts/pdfium/chromium-8206/pdfium-chromium-8206-x86_64-darwin.tar.gz` | macOS x86_64 工件（不入库，Release 资产） |
| `artifacts/pdfium/chromium-8206/pdfium-chromium-8206-x86_64-windows.tar.gz` | Windows x86_64 工件（不入库，Release 资产） |
| `artifacts/pdfium/chromium-8206/pdfium-chromium-8206-x86_64-linux.tar.gz` | Linux x86_64 工件（不入库，Release 资产） |
| `artifacts/pdfium/chromium-8206/pdfium-chromium-8206-aarch64-linux.tar.gz` | Linux ARM64 工件（不入库，Release 资产） |
| `licenses/pdfium/SOURCE.md` | PDFium 来源和构建信息 |
| `licenses/pdfium/THIRD_PARTY_LICENSES.md` | 第三方组件许可证清单 |
| `licenses/pdfium/LICENSE-pdfium-BSD3-Apache2.txt` | PDFium BSD-3-Clause + Apache-2.0 许可证 |
| `licenses/pdfium/LICENSE-bblanchon-MIT.txt` | bblanchon MIT 许可证 |
| `licenses/pdfium/BUILD_CONFIG.txt` | 构建参数 (args.gn) |
| `licenses/pdfium/VERSION` | PDFium 版本号 |
| `licenses/pdfium/third-party/` | 第三方许可证文件目录 (18 个文件) |
| `docs/reports/PDFIUM_RUNTIME_DELIVERY.md` | 本交付报告 |

### 修改文件

| 文件 | 变更 | 必要性 |
|---|---|---|
| `catalog.json` | 新增 5 个 PDFium 条目 | Catalog 必须包含 PDFium 条目才能被 Runtime Store 识别 |
| `checksums/SHA256SUMS` | 新增 5 个 PDFium 工件校验行 | `gen_catalog.py --update` 自动生成 |
| `licenses/manifest.json` | 新增 PDFium 资源条目；更新日期 | 许可证清单必须包含 PDFium |
| `scripts/lib/release_assets.sh` | `case` 语句新增 `pdfium` | release.sh 需要识别 pdfium kind 来收集工件 |
| `scripts/release.sh` | 注释新增 pdfium 说明 | 文档完整性 |

### 未修改确认

- ✅ Python 工件、Catalog 条目、许可证 — **未修改**
- ✅ FFmpeg 工件、Catalog 条目、许可证 — **未修改**
- ✅ yt-dlp 工件、Catalog 条目、许可证 — **未修改**
- ✅ cacert.pem 工件、Catalog 条目、许可证 — **未修改**
- ✅ Runtime Store / Preflight / Provision / Resolver / Installer — **未修改**
- ✅ Catalog Schema — **未修改**（spec_version 仍为 1，无新字段）
- ✅ `verify_catalog.py` — **未修改**
- ✅ `gen_catalog.py` — **未修改**
- ✅ `release_tag.sh` — **未修改**（自动从 catalog 读取 kind）
- ✅ GitHub → Gitee 下载回退机制 — **未修改**
- ✅ SHA-256 校验机制 — **未修改**

---

## 7. 手动发布操作说明

### 步骤 1：发布前验证

```bash
cd /Users/xuping/project/git/fluixa/fluixa-runtimes

# 确认工件完整性和 Catalog 一致性
python3 scripts/verify_catalog.py

# 确认 SHA-256 与 checksums 一致
python3 scripts/gen_catalog.py
```

预期输出：`PASS: ..., 0 warn, 0 fail`

### 步骤 2：创建 GitHub Release (Draft)

```bash
# Dry-run 预览
bash scripts/release.sh pdfium-chromium-8206 --dry-run

# 正式创建 Draft Release
bash scripts/release.sh pdfium-chromium-8206
```

**Release 信息：**
- Tag: `pdfium-chromium-8206`
- Title 建议: `Runtime pdfium-chromium-8206`
- 需要上传的五个工件：

| # | 工件文件 | 本地路径 |
|---|---|---|
| 1 | pdfium-chromium-8206-aarch64-darwin.tar.gz | artifacts/pdfium/chromium-8206/ |
| 2 | pdfium-chromium-8206-x86_64-darwin.tar.gz | artifacts/pdfium/chromium-8206/ |
| 3 | pdfium-chromium-8206-x86_64-windows.tar.gz | artifacts/pdfium/chromium-8206/ |
| 4 | pdfium-chromium-8206-x86_64-linux.tar.gz | artifacts/pdfium/chromium-8206/ |
| 5 | pdfium-chromium-8206-aarch64-linux.tar.gz | artifacts/pdfium/chromium-8206/ |

### 步骤 3：检查 Draft Release

在 https://github.com/fluixa/fluixa-runtimes/releases 检查：
- Tag 为 `pdfium-chromium-8206`
- 五个资产文件齐全
- 文件大小和 SHA-256 与本报告第 2 节一致
- Notes 中的指纹表正确

确认无误后点击 **Publish release**。

### 步骤 4：Gitee 镜像

在 Gitee 仓库 `fluixa/fluixa-runtimes` 创建发行版：
- Tag: `pdfium-chromium-8206`
- 上传与 GitHub 完全相同的五个本地文件（bytes 必须一致）

注意：PDFium 工件文件名不含 `+`，所以 Gitee 不会做 `+ → space` 转换，Catalog 中的 Gitee URL 可以直接使用原文件名。

### 步骤 5：发布后验证

```bash
# HTTP 探测 GitHub + Gitee 下载地址
python3 scripts/verify_catalog.py --check-urls

# 从 GitHub 下载验证
curl -fsSL -o /tmp/pdfium-check.tar.gz \
  'https://github.com/fluixa/fluixa-runtimes/releases/download/pdfium-chromium-8206/pdfium-chromium-8206-x86_64-darwin.tar.gz'
shasum -a 256 /tmp/pdfium-check.tar.gz
# 应为: 0960656d0315d601fb971fe79d351fb28f936d0bb195e38e832b587b28ea180c

# 从 Gitee 下载验证
curl -fsSL -o /tmp/pdfium-check-gitee.tar.gz \
  'https://gitee.com/fluixa/fluixa-runtimes/releases/download/pdfium-chromium-8206/pdfium-chromium-8206-x86_64-darwin.tar.gz'
shasum -a 256 /tmp/pdfium-check-gitee.tar.gz
# 应为: 0960656d0315d601fb971fe79d351fb28f936d0bb195e38e832b587b28ea180c
```

成功目标：`PASS: ..., 0 warn, 0 fail`

---

## 8. 遗留事项

### 8.1 平台验证限制

| 平台 | 限制 | 原因 |
|---|---|---|
| darwin-aarch64 | 未完成原生运行验证 | 验证主机为 Intel Mac，无法原生加载 ARM64 dylib |
| windows-x86_64 | 未完成原生运行验证 | 验证主机为 macOS，无法加载 Windows DLL |
| linux-x86_64 | 未完成原生运行验证 | 验证主机为 macOS，无法加载 Linux ELF |
| linux-aarch64 | 未完成原生运行验证 | 验证主机为 macOS，无法加载 Linux ARM64 ELF |

建议：发布后在对应平台主机上使用 `test_pdfium_load.py`（见附录）进行原生验证。

### 8.2 bblanchon/pdfium-binaries 上游说明

- bblanchon/pdfium-binaries 是第三方维护的 PDFium 预编译分发项目，非 Google 官方。
- 该项目自 2017 年起每周自动构建，使用 PDFium 官方源码和 Chromium 构建系统。
- 项目声明：不隶属于 Google 或 Foxit。
- 工件附带 `pdfium-attestation.json`（可验证构建来源），本次未纳入许可证目录（非必需）。

### 8.3 PDFium 版本选择说明

选择 chromium/8206 (PDFium 161.0.8206.0) 的原因：
- 这是 bblanchon/pdfium-binaries 的最新稳定 Release（2026-12-09 发布）。
- 五个平台均有对应预编译工件，使用同一 Revision。
- 非最新 main 分支版本，是经过 bblanchon 项目定期构建验证的稳定版本。

### 8.4 未完成事项

- GitHub Release 未创建（按要求由用户手动执行）。
- Gitee 镜像未创建（按要求由用户手动执行）。
- `git commit` 未执行（按要求不自行发布）。

---

## 附录：PDFium 加载测试脚本

测试脚本保存在 `/tmp/pdfium-verify/test_pdfium_load.py`，用于验证 PDFium 动态库加载和 PDF 打开功能。

使用方法：
```bash
python3 test_pdfium_load.py <path-to-libpdfium>
```

darwin-x86_64 验证结果（2026-12-15）：
```
Testing PDFium: /tmp/pdfium-verify/x86_64-darwin/pdfium/lib/libpdfium.dylib
  File size: 8574768 bytes
  Loading: /tmp/pdfium-verify/x86_64-darwin/pdfium/lib/libpdfium.dylib
  OK: Library loaded
  OK: FPDF_InitLibrary() called
  OK: FPDF_LoadDocument() succeeded
  OK: FPDF_GetPageCount() = 1
  OK: FPDF_CloseDocument() called
  OK: FPDF_DestroyLibrary() called

PASS: PDFium load + PDF open test passed
```

---

## 完成标准核对

- [x] 固定 PDFium 上游版本及 Revision (chromium/8206, PDFium 161.0.8206.0)
- [x] 五个平台工件全部准备完成
- [x] 五个平台工件架构正确 (arm64/x86_64/x86-64/aarch64)
- [x] 五个平台真实 SHA-256 已生成（两次独立计算一致）
- [x] Catalog 新增 PDFium 条目（5 个平台）
- [x] 许可证审查完成（PDFium + 16 个第三方组件 + 3 个动态依赖）
- [x] 工件解包及依赖检查完成
- [x] 动态库加载验证完成（darwin-x86_64 原生验证；其他平台静态验证）
- [x] 最小 PDF 打开测试完成（darwin-x86_64 原生验证）
- [x] 现有 Runtime 体系未被重构
- [x] Python、FFmpeg 等已有资源未被修改
- [x] 发布材料准备完成（工件、Catalog、SHA-256、许可证、发布清单）
- [x] 未执行任何实际发布操作（无 git tag、无 GitHub Release、无 Gitee Release）
