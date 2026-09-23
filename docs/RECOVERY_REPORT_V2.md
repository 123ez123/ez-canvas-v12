# SHUO Canvas 0.7.14 Source Recovery V2

## 本次恢复结论

- 发布包：`SHUO Canvas` / `ai-canvaspro` **0.7.14**。
- DMG 已从两个分卷完整重组并验证，SHA-256：`222f4c7dfc8a8f9ca2783e4bdcaf8ba005f4c3fd08c4ef6e78bf0cf43a5fabf9`。
- DMG 内 `app.asar` 与此前恢复包中的 `app.asar` SHA-256 完全一致：`c75b24acafd8ef788341aadc57f24645a0f5fcce3db1eea3bba0d2f7c571175f`。因此不存在另一份更原始的前端 `app.asar`。
- 正式后端 `aicanvas-backend` SHA-256：`a9613591ff345d486e2f33c6a6b5ee5a735317508a9d043dc8adf7ac7fb276e3`。它是 **Mach-O 64-bit arm64 + Nuitka + Python 3.11.8**。
- 发布包没有项目自身的 source map，因此原始局部变量名、原注释、Git 历史无法 1:1 找回。

## 前端二次恢复

V1（上一轮 webcrack）非 `node_modules` JS/CJS/MJS 文件数：**1789**。

V2 在 V1 基础上增加一轮保守语义恢复：

- import namespace/default alias：按真实模块文件名恢复；
- 局部变量：仅在初始化表达式能明确指向 `resolve/get/build/normalize/...` 返回语义或明确成员字段时改名；
- 函数参数：仅根据高置信度属性集合恢复为 `payload/config/request/response/options/event/...` 等；
- 不对无法可靠推断的 `_0x...` 强行猜名。

`_0x...` 出现次数从 **588,759** 降到 **467,136**，减少 **121,623（20.7%）**。仍有 **1695** 个 JS 文件保留部分混淆变量，这些是无法安全自动推断或尚未人工语义恢复的部分。

## 验证

- JS/ESM 语法重新解析：**1789/1789 通过**。
- Python 文件：**6/6 编译检查通过**。
- 完整验证记录：`docs/JS_VALIDATION.json`、`docs/PYTHON_VALIDATION.json`。

## Python 后端

发布包内直接保留下来的项目 Python 源文件：

- `backend/services/outbound_http_transport.py`
- `backend/services/funasr_transcription_service.py`
- `backend/services/sortformer_diarization_service.py`

其余核心后端逻辑已经被 Nuitka 编译成机器码，无法像 PyInstaller 一样直接解出 `.pyc`。不过本次从二进制中恢复了：

- **94 个明确 backend 模块名**；
- **1453 个函数/方法名**；
- 前端侧 **207 个 API 路径**及调用来源。

这些材料已经放在 `forensics/backend/` 和 `docs/BACKEND_RECONSTRUCTION_MAP.md`，后续若要把 native backend 改写成可部署的 Python/Web 后端，可以据此逐模块重建。

## 可运行桥接

为了最大限度保留原程序行为，本恢复包把原版 Nuitka 后端放在：

`runtime/backend/aicanvas-backend`

`source/server.py` 会优先调用这一份二进制。因此在 **Apple Silicon macOS** 上，恢复源码的前端开发模式仍有机会复用正式发布版后端，而不必先重写全部 Python 服务。

## 目录

- `source/`：V2 二次恢复后的前端/Electron/API/资源 + 3 个原始 Python service。
- `runtime/backend/`：从 DMG 原样恢复的 Nuitka native backend。
- `forensics/backend/`：后端模块、函数、API 静态恢复数据。
- `docs/`：本次验证、API 映射、后端重建图与历史恢复记录。

## 仍无法 1:1 恢复的内容

- 构建前原始局部变量名与注释；
- 原始 TypeScript 类型（如果构建前曾使用 TS 且产物已变成 JS）；
- Git 历史、分支、提交信息；
- 未打入发布包的开发脚本/测试/CI；
- Nuitka 已编译模块的原始 Python 源文本。

因此 V2 的定位是：**最大化恢复可读、可解析、可继续维护的发布版源码，同时保留原 native backend 以维持功能。**
