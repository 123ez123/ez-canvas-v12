# SHUO Canvas 0.7.14 源码恢复说明

## 这是什么

本目录（`recovered/`）是从 SHUO Canvas 0.7.14（Electron 应用，内部包名 `ai-canvaspro`）的发行包中**反混淆恢复**的代码。原 `app.asar` 内的 JavaScript 经过 javascript-obfuscator 混淆（`_0x` 十六进制变量名 + 字符串数组旋转），本次使用 [webcrack](https://github.com/j4k0xb/webcrack) 2.16 批量还原，共处理 **1775 个 JS/CJS 文件，全部成功，无失败回退**。

## 目录结构

| 路径 | 说明 |
| --- | --- |
| `src/` | 渲染进程代码（画布 UI、核心逻辑、各功能模块），约 21MB，是项目的主体 |
| `electron/` | 主进程代码（入口为 `electron/main.js`），窗口、更新、系统集成等 |
| `api/` | API 层（网络请求、后端交互） |
| `styles/` | CSS 样式（未被混淆，原样复制） |
| `images/` | 图片资源（原样复制） |
| `node_modules/` | 运行时依赖（从发行包中原样复制） |
| `package.json` | 项目清单（原样复制） |
| `failed-files.json` | 反混淆失败文件清单（本次为空数组，即全部成功） |

## 重要限制：变量名

混淆是不可逆过程。**字符串解码、布尔还原、控制流整理、死代码清除都已恢复**，代码可正常阅读和分析；但局部变量名无法恢复原始语义命名——原始源码中的变量名在混淆时已被永久丢弃。你会看到：

- 函数名、模块文件名、import/export 名：**保留了原始语义**（因为它们是模块边界，混淆器无法改动），所以项目结构非常清晰；
- 函数内部的局部变量：多为 `webcrack` 生成的占位名（如 `_jsxs`、`e`、`t`），需要结合上下文理解；
- 字符串常量、API 路径、提示文案：**已完整解码**，可读。

## 如何安装依赖

`package.json` 已包含运行时 dependencies（`electron-updater`、`extract-zip`、`selection-hook`、`yazl`），且 `node_modules/` 已从发行包原样复制，可直接使用。

如需重新安装或补全开发依赖：

```bash
cd recovered
npm install                 # 安装 dependencies
npm install --save-dev electron   # 补装 Electron（发行包中是预编译的，源码包里没有）
```

注意：`selection-hook` 是原生模块，若与本地 Electron 版本 ABI 不匹配，需要 `npx electron-rebuild` 重建。

## 如何尝试启动

```bash
cd recovered
npx electron .
```

入口为 `electron/main.js`（`package.json` 中 `"main": "electron/main.js"`，`"type": "module"`）。

可能遇到的问题：

1. **自动更新报错** —— `electron-updater` 在非打包环境下会报 `app-update.yml` 缺失，属正常现象，一般不影响主功能；
2. **原生模块 ABI 不匹配** —— 对 `selection-hook` 执行 `npx electron-rebuild`；
3. **后端 API 不可用** —— `api/` 指向的线上服务若已变更或需要登录态，相关功能会失败，但界面本身应能启动。

## 恢复工具链（可复跑）

工作目录 `../`（即 `shuo-recovery/`）下：

- `deobfuscate.mjs` —— 批量反混淆脚本（并发 8，幂等续跑，失败自动回退原样复制）
- `verify-sample.mjs` —— 抽样语法验证（babel 解析）

重新运行 `node ../deobfuscate.mjs` 不会重复处理已有输出；如需强制重跑某个文件，删除对应输出文件即可。

---

*恢复时间：2026-09-20 · 工具：webcrack 2.16.0 · 统计：1775 成功 / 0 失败*
