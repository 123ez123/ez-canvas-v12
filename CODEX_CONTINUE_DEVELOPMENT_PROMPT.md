# 给 Codex 的继续开发指令（SHUO Canvas Recovery V12）

你现在接手的是 **SHUO Canvas Source Recovery V12**。这是从最终发布安装包恢复出的工程，不是原始 Git 源码。请把 V12 当成新的可信开发基线，先验证，再开发；不要先大规模重写。

## 一、先做基线确认，暂时不要改业务代码

1. 阅读：
   - `README.md`
   - `docs/RECOVERY_REPORT_V11.md`
   - `docs/WORKFLOW_COMPATIBILITY_V11.md`
   - `docs/WHOLE_APP_COVERAGE_V12.json`
   - `docs/V12_VALIDATION_SUMMARY.json`
   - `docs/V12_LAUNCH_VALIDATION.json`
   - `docs/V12_INHERITANCE_VALIDATION.json`
2. 识别主要目录：
   - `source/`：原 SHUO Canvas 前端 + Electron 恢复源码
   - `compat_server_v12/`：当前真正可运行的 Python 恢复后端
   - `runtime/`：原发布版 native runtime，仅作对照/证据
   - `forensics/`：反编译、符号、CFG、常量和行为恢复证据
3. 在 Windows 上先运行：
   - `START_SHUO_CANVAS_V12_WINDOWS.cmd`
   - 然后运行 `VERIFY_V12_WINDOWS.cmd`
4. 再执行完整回归：
   ```bash
   python compat_server_v12/run_v12_validation.py
   python compat_server_v12/validate_v12.py
   ```
5. 在任何功能修改前记录基线结果。若当前目录还不是 Git 仓库，请 `git init`，将 V12 作为 baseline commit 提交。

## 二、不可破坏的规则

- **禁止删除或覆盖** `runtime/`、`forensics/`、`docs/` 中的恢复证据。
- 不要再把 Windows 版本指向原 `runtime/backend/aicanvas-backend`；它是 macOS ARM64 Nuitka 产物。
- 不要为了“代码看起来漂亮”批量重命名剩余 `_0x...` 变量。只有有充分上下文时才语义重命名，并保持行为一致。
- 不要一次性把整个 Canvas 改成 React，也不要一次性替换状态管理、DOM 生命周期、Node 系统。
- 不要用 fake success 掩盖未恢复能力。外部 Provider、模型或网络不可用时必须返回明确的 limited/unavailable 状态。
- 本地 API 主端口继续保持 `127.0.0.1:8777`，除非有明确迁移方案和兼容层。
- 每次修改后必须重新运行 V12 validation；出现回归先修回归再继续。

## 三、当前技术事实

- 原项目：Electron + 原生 ES Module JavaScript + 自研无限画布/节点系统 + Python 本地后端。
- V12 后端：FastAPI/uvicorn，位于 `compat_server_v12/`。
- V12 后端同时托管 `source/` 原前端，因此浏览器打开 `http://127.0.0.1:8777/` 能进入恢复 UI。
- Electron 开发模式通过 `source/server.py` 自动启动 V12 后端。
- `source/` 共 2386 个文件；相对 V11，V12 只主动修改 `source/server.py` 和 `source/package.json`。
- Method-specific 本地 API：74 个中 62 个已真实实现、12 个为外部环境受限、0 missing。
- 198 个前端本地 API 路由字面量均已有明确响应面。

## 四、继续开发的正确顺序

### 阶段 1：先稳定当前恢复版

优先：
1. 运行实际 UI，记录控制台错误、404、501、503 和字段不匹配。
2. 按真实使用频率修复，而不是按文件数量修复。
3. 优先保证：
   - 项目保存/读取
   - 无限画布节点与连线
   - 资产库
   - Story Workspace
   - AI 图片/视频任务编排
   - Smart Clip / FFmpeg 媒体链
   - 人物替换
   - ComfyUI
4. 新恢复出的后端逻辑写入 `compat_server_v12/` 或后续新版本目录；取证推导材料放 `forensics/`。

### 阶段 2：恢复外部 AI 能力

对当前 limited 接口逐项接真实 Provider：
- RunningHub
- ComfyUI（真实实例）
- AI 图片/视频 Provider
- SAM3 / 人物模型包
- CLI Provider / MCP

每个 Provider 必须：
- 独立 Adapter；
- API Key/URL 放设置层，不硬编码；
- 保留 timeout/retry/error normalization；
- 能在 Provider 不可用时不拖垮整个 Canvas。

### 阶段 3：如果要做 React Web，采用“渐进迁移”，禁止推倒重做

目标架构：

```text
React Web Shell
  ├─ Header / Sidebar / Settings / Asset / Story（逐步 React 化）
  └─ Legacy Canvas Engine（先原样保留）
              ↓
        V12+ HTTP API
              ↓
      Python Backend / Provider Adapters
```

具体原则：
- 新建独立 `web-react/`，不要直接覆盖 `source/`。
- 第一阶段 React 只做外壳和页面容器，把旧 Canvas Engine 作为嵌入模块运行。
- 保留原 CSS、布局尺寸、交互和视觉，不做无关 UI 改版。
- 不要把 `graphStore/uiStore/workspaceStore` 立刻改成 React state。
- Story、Settings、Assets、Project Manager 可以优先 React 化；Canvas Core 最后决定是否重写。
- Web 版继续复用 V12 API 契约，避免前后端同时重写。

## 五、每个开发任务的 Definition of Done

每次完成一个功能必须同时满足：
1. 原功能行为可用；
2. 没有破坏现有项目文件格式；
3. 没有新增裸 404；
4. limited 能力不伪装成成功；
5. `python compat_server_v12/run_v12_validation.py` 全 PASS；
6. `python compat_server_v12/validate_v12.py` 全 PASS；
7. 新功能至少增加一个契约/集成/工作流测试；
8. 更新 `docs/` 中对应开发记录。

## 六、你现在收到这条指令后的第一步

先不要重构。请：
1. 完成上述基线验证；
2. 启动 V12 UI；
3. 对当前页面做一次完整功能巡检；
4. 输出一份“可用 / 部分可用 / 不可用”的功能清单，并按真实阻塞程度排序；
5. 给出下一轮最小开发计划（最多 5 项）；
6. 等我确认后再开始大范围代码修改。

所有汇报、注释说明和与我的沟通默认使用中文。
