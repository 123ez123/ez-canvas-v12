# SHUO Canvas Recovery V12 Report

## 结论

V12 重点不是继续提高逆向函数数量，而是把 V11 修成可以在 Windows 本地更直接启动的开发基线。

V12 已完成：
- 恢复后端直接托管原 `source/` 前端，修复访问 `/` 404；
- 增加 Electron 原启动逻辑要求的 `X-AICanvas-Server: AI CanvasPro`；
- Windows/Linux 的 `source/server.py` 默认启动恢复 FastAPI 后端，不再尝试运行 macOS ARM64 Nuitka binary；
- 增加稳定持久化数据目录；
- 增加 Windows 一键浏览器启动和 Electron 开发启动；
- 保留 V11 已恢复的工作流/API 兼容能力。

## 验证结果

### V12 完整回归

`python compat_server_v12/run_v12_validation.py`

结果：**7 / 7 PASS**

覆盖：
1. Frontend API inventory
2. Whole-app coverage
3. HTTP contracts
4. Original frontend integration
5. Workflow replay
6. Legacy unit tests
7. V11 inheritance/preservation

### V12 启动专项

`python compat_server_v12/validate_v12.py`

结果：**4 / 4 PASS**

验证：
- Python 语法；
- `launch_v12.py` 直接启动；
- Electron 实际会调用的 `source/server.py` 启动链；
- 原 index/CSS/startup JS/favicon 静态资源；
- `X-AICanvas-Server` 服务器身份；
- 项目存储 smoke test；
- Windows 启动器和 npm scripts。

### API 面

- Method-specific local calls：74
  - implemented：62（83.8%）
  - limited：12
  - missing：0
  - contract covered：100%
- 前端本地 API 路由字面量：198
  - contract covered：198 / 198（100%）

## 源码保护

V11 `source/` 文件数：2386
V12 `source/` 文件数：2386

V12 有意修改：
- `source/server.py`
- `source/package.json`

除以上两文件外，没有额外改变原恢复源码。

`runtime/` 与 V11 完全一致，原 native backend 未修改。

## Windows 使用

推荐：`START_SHUO_CANVAS_V12_WINDOWS.cmd`

它直接启动恢复后端并打开原 UI，适合作为最稳定的 Windows 本地开发入口。

Electron 开发入口：`START_SHUO_CANVAS_V12_ELECTRON_WINDOWS.cmd`

该模式首次需要 npm 下载 Electron，因此不是离线安装 EXE。V12 仍属于源码开发版，而不是最终 Windows 安装包。

## 已知边界

- 真实外部 Provider、RunningHub、SAM3/模型推理、部分 MCP/协作网络仍需要相应运行环境；
- 本轮未把受限接口伪装成线上成功；
- 自动化环境中的 Chromium 被平台本地策略阻止访问 localhost，因此未将 headless 浏览器截图作为验收条件。HTTP 静态页面、原前端集成及工作流回放已通过。

## 后续开发

见根目录：`CODEX_CONTINUE_DEVELOPMENT_PROMPT.md`。
