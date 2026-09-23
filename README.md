# EZ Canvas V12 Source Recovery

V12 是基于 V11 的 **Windows 本地启动 / 原前端托管修复版**。

## V12 解决了什么

1. 修复 V11 后端启动后访问 `/` 返回 404：V12 后端会直接托管 `source/` 中的 EZ Canvas 前端。
2. 增加 Electron 启动探针需要的 `X-AICanvas-Server: AI CanvasPro` Header。
3. 修复 Windows 下 `source/server.py` 仍尝试执行 macOS ARM64 Nuitka 后端的问题：默认改为启动 V12 恢复 Python 后端。
4. 增加持久化状态目录，不再默认写临时目录。
5. 增加 Windows 一键浏览器启动、Electron 启动、验证脚本。
6. `source/package.json` 增加 `npm run start:recovery`。

## Windows 推荐启动方式

### 方式 A：最推荐，不需要 Node.js

双击：

`START_EZ_CANVAS_V12_WINDOWS.cmd`

它会：
- 自动检查 Python 依赖；
- 第一次缺依赖时自动 `pip install`；
- 启动 V12 后端在 `127.0.0.1:8777`；
- 自动打开恢复出的 EZ Canvas UI；
- 数据保存到 `%LOCALAPPDATA%\SHUO Canvas Recovery\data-v12`。

使用期间不要关闭启动窗口。

### 方式 B：Electron 桌面模式

双击：

`START_EZ_CANVAS_V12_ELECTRON_WINDOWS.cmd`

要求安装 Node.js/npm。第一次会执行 `npm install` 下载 Electron，然后：
- 强制使用 Electron BrowserWindow；
- Electron 自动调用 `source/server.py`；
- `server.py` 自动启动 V12 Python 后端；
- 不再调用 macOS ARM64 `aicanvas-backend`。

这是源码开发模式，不是重新签名/封装后的 Windows 安装 EXE。

## 验证

双击：

`VERIFY_V12_WINDOWS.cmd`

或运行：

```bash
python compat_server_v12/run_v12_validation.py
python compat_server_v12/validate_v12.py
```

V12 构建时验证结果：
- 完整回归流水线：7/7 PASS
- V12 启动专项：4/4 PASS
- Method-specific 本地 API：62/74 implemented，12/74 limited，0 missing
- 前端 API 字面量：198/198 contract-covered

## 与 V11 的关系

`source/` 共 2386 个文件。与 V11 对比，仅有以下两个文件属于 V12 有意修改：
- `source/server.py`
- `source/package.json`

其余恢复源码保持一致；`runtime/` 原 native backend 完全未修改。

## 重要目录

- `source/`：恢复出的原前端/Electron 源码
- `compat_server_v12/`：V12 可运行恢复后端
- `runtime/`：原发布版 native runtime，保留作证据/对照，不要覆盖
- `forensics/`：Nuitka/ARM64 恢复证据和行为重建
- `docs/`：历代恢复/验证报告
- `CODEX_CONTINUE_DEVELOPMENT_PROMPT.md`：继续交给 Codex 开发的推荐指令

## 当前边界

V12 已能本地启动 UI 和核心后端，但以下能力仍依赖真实外部环境：
- 部分 AI Provider 代理
- SAM3 / 人物模型运行时
- RunningHub 在线任务
- 某些 CLI Provider / MCP / 外部协作服务

这些接口已保留明确契约/错误，不应通过假数据伪装成线上成功。
