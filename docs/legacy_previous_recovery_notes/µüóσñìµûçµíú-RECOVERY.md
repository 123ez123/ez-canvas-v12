# SHUO Canvas 源码恢复文档

> 恢复日期：2026-09-20
> 恢复来源：`SHUO-Canvas-Mac-arm64-0.7.14.dmg`（0.7.14 安装包）
> 恢复原因：公司电脑丢失，源码遗失，软件为机器绑定授权
> 恢复位置：`/Users/ez/Documents/kimi/workspace/shuo-recovery/`

---

## 一、恢复结果总览

| 维度 | 恢复度 | 说明 |
|---|---|---|
| **功能可用性** | ✅ 100% | 应用完整运行，实测通过（2026-09-20） |
| **整体源码** | ≈ 70% | 前端/桌面端/接口层全恢复，Python 后端不可恢复 |
| RunningHub 等 API 链路 | ✅ 100% | 已实测连通（收到官方服务器真实响应） |

---

## 二、已完成恢复的部分（可继续开发）

| 模块 | 目录 | 代码量 | 状态 |
|---|---|---|---|
| 前端渲染层 | `src/` | 21 MB / 1600+ 文件 | ✅ 100%，模块名、函数名、字符串、逻辑完整 |
| Electron 主进程 | `electron/` | 1.4 MB | ✅ 100%，窗口/IPC/自动更新/机器绑定逻辑完整 |
| 接口层 | `api/` | 2.7 MB | ✅ 100%，所有后端 API 调用封装完整 |
| 样式 | `styles/` | 3.8 MB | ✅ 100%，未混淆原样恢复 |
| 渲染入口/页面 | `main.js`、`index.html`、`style.css` | — | ✅ 已反混淆/原样恢复 |
| 静态资源 | `assets/`、`vendor/`、`images/` | 79 MB | ✅ 原样恢复 |
| 数据清单 | `src/manifests/`（含订阅门禁 JSON） | — | ✅ 原样恢复 |
| Agent 技能定义 | `src/modules/agent/skills/*.json` | 33 个 | ✅ 原样恢复 |

**恢复方式**：asar 解包 + webcrack 反混淆（1775 个 JS 文件，100% 成功，0 失败）。
目录结构、import/export 关系、函数与模块命名均为原始状态；仅函数内局部变量为 `_0x` 占位名（混淆时已永久销毁，无法还原），注释在构建时被剥离。

---

## 三、未完成 / 不可恢复的部分

### 1. Python 后端源码（不可恢复，0%）

- 后端使用 **Nuitka 编译为 ARM64 机器码**（非 PyInstaller 字节码），原理上无法反编译回 Python 源码，已实测验证。
- 涉及模块（从二进制提取的清单，68+ 个服务）：`server.py`、`backend/services/`（订阅门禁、多人协作、ComfyUI/RunningHub 路由、CLI 提供商、ASR 语音转写、文件存储等）。
- **当前方案**：项目根目录的 `server.py` 是桥接脚本，开发时直接调用安装包内的后端二进制（`/Applications/SHUO Canvas.app/.../aicanvas-backend`），功能 100% 可用。
- **若需修改后端逻辑**：只能按 `api/` 层的接口定义重写对应模块（接口层就是现成的接口规格书）。

### 2. 工程化文件（丢失）

- 原始 `package.json` 的 devDependencies、electron-builder 打包配置、混淆构建脚本
- Git 历史、CI 配置、代码注释
- 原始依赖锁定（当前 `package.json` 仅含 4 个运行时依赖 + 后补的 `electron@43.1.0`）

### 3. 用户数据与密钥（随丢失电脑不可迁移）

- **所有平台的 API Key**（RunningHub 等）：以 macOS 钥匙串按机器加密存储，原文件即使找回也无法在他机解密 → **需在本机重新填写**（设置 → API Key）
- 公司电脑上的项目文件、画布数据、素材库：不在本机，无法恢复

---

## 四、为恢复启动所做的修复清单

1. **语法修复**：`src/services/desktopProjectFileStore.js` 第 342 行函数参数被反混淆工具误转，已对照原始混淆代码手工还原为解构参数形式（全量 1775 文件扫描，仅此一处）。
2. **补齐漏拷文件**：3 个 HTML 窗口文件（截图/全局采集）+ 33 个非 JS 资源（JSON 清单、技能定义）。
3. **补齐渲染层根资源**：从安装包 `webapp/` 目录复制 `index.html`、`style.css`、`assets/`、`vendor/` 等，并反混淆渲染入口 `main.js`。
4. **后端桥接**：新建 `server.py` 替身，将开发模式的后端启动转发到安装版的 Nuitka 二进制。
5. **修复安装包自身缺陷**：`runtime/backend/src/manifests/` 缺失导致后端无法启动，已通过软链接修复（**此修复同时修复了 `/Applications` 里的安装版**）。
6. **本地签名**：对开发版 Electron 做了 ad-hoc 签名（标识符 `com.shuocanvas.editor.dev`），解决钥匙串反复弹窗问题。
7. **补齐图标等资源**：asar 中的 `images/` 只有光标文件，UI 图标实际在安装包 `webapp/images/` 里，已全量比对并补齐 296 个缺失文件（图标、品牌 Logo、字体等），恢复版与安装版文件差异已归零。

---

## 五、如何启动

**方式一（推荐）**：双击启动器

```
/Users/ez/Documents/kimi/workspace/shuo-recovery/启动-SHUO-Canvas.command
```

**方式二（终端）**：

```bash
cd /Users/ez/Documents/kimi/workspace/shuo-recovery/recovered
npx electron .
```

> 注意：启动前需退出安装版 SHUO Canvas（两者共用同一数据目录，单实例互斥）。
> 依赖：本机装有 Google Chrome（应用界面通过 Chrome 外壳渲染）。

---

## 六、数据与授权说明

- **数据目录**：`~/Library/Application Support/AI CanvasPro/`（与安装版共用）
- **机器绑定**：设备指纹逻辑在 `electron/deviceIdentity.js`，主进程 `main.js` 调用；API 密钥用 Electron safeStorage（macOS 钥匙串条目 "SHUO Canvas Safe Storage"）加密，按机器隔离。
- **后端端口**：`127.0.0.1:8777`，启动日志在 `~/Library/Application Support/AI CanvasPro/logs/`。

---

## 七、后续建议（按优先级）

1. **立即做版本保护**：`git init` + 首次提交，避免二次丢失。
2. **重新填写 API Key**：设置 → API Key（RunningHub 及其他平台）。
3. **如需演进后端**：基于 `api/` 层接口定义逐步用 Python 重写后端模块，替换桥接的 `server.py`。
4. **补全工程化**：按需补回 electron-builder 配置与打包/混淆流水线（参考 DMG 结构）。
5. **建立备份习惯**：源码推送至私有远程仓库（GitHub/Gitee 私有库），API Key 用密码管理器另存一份。

---

*本文档由恢复过程自动生成，最后更新：2026-09-20*
