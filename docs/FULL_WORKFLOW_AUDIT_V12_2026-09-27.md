# V12 Windows 全流程审查（2026-09-27）

## 结论

**V12 尚未达到与当前安装版全部功能等价。** 基础画布、本地媒体处理、已支持 Provider 的传输链路已恢复；本次真实界面验收发现并修复了快捷模板、语音编辑/合成、替换镜头导出三处断点。不能把 HTTP 合约覆盖率 100% 或模拟 Provider 测试通过解释成所有模型均已真实生成成功。

当前安装版的 `resources/webapp/package.json`、更新说明及运行中原生后端 `/api/v2/runtime/info` 均确认版本为 **0.7.16**；V12 保持 **0.7.14** 前端开发基线。没有将新版安装文件整体覆盖进 V12。

## 环境与验收方法

- Windows 本机执行；原生后端运行于 8777，用户 V12 服务运行于 8779。
- 本次浏览器验收在 8780 使用独立临时状态目录，创建专项项目，不改动用户现有画布。
- 使用真实文件选择器导入本机中文、空格目录的 JPG、PNG、WAV、MP4。
- WAV 为 Windows 自带语音合成器生成的英文测试语音；MP4 为 FFmpeg 生成的测试图案。没有把用户作品发送给外部 Provider。
- 火山语音分析使用用户已有配置进行真实请求；配置仅在本机隔离状态中复用，未写入代码、报告或 Git。
- 结合浏览器渲染/Console、本地 API、请求状态、磁盘文件、FFprobe/Pillow 解码及完整 V12 回归判断结果。

## 已验证的流程

| 流程 | 本次证据与结果 | 验证边界 |
| --- | --- | --- |
| 画布新建、命名、重命名 | 真实界面创建 `EZ 全流程验收`，改名为 `EZ 验收已重命名`，保存成功 | 新画布需首次显式保存，不等同于临时标签页自动成为项目 |
| 节点、拖拽、连线、视图 | 新增文本、图片生成节点，拖动 JPG 节点，从文本端口拖出关联图像节点；缩放及 viewport 变化可保存 | 连线验收使用实际兼容的生成节点 |
| JPG/PNG 导入与预览 | 两张 960×640 图片在画布解码成功，刷新后仍显示 | 缩略图/display/derived 文件另外由 Windows 专项测试真实生成、打开、通过 HTTP 读取 |
| 关闭/重开持久化 | 浏览器刷新及隔离服务重启后恢复项目；保存快照对比确认 6 个节点、1 条连线、位置、viewport 保持 | 对比图结构与视图，不要求更新时间等元数据逐字相同 |
| 剧本文档 | 真实上传 TXT，界面返回“剧本文档解析完成”，显示“剧本已就绪” | 未提交本轮剧本生成、资产提取、分集完整云任务 |
| 火山语音分析 | 本机 9.46 秒测试 WAV → 真实 API → 1 句字幕及句子音频成功返回 | 本轮未逐个实测克隆/TTS/翻译模型 |
| 语音工作室合成回画布 | 真实点击时间码合成，生成音频节点；保存、刷新后字幕仍在，输出可播放，浏览器 readyState=4、无媒体错误、时长约 9.457 秒 | 界面编辑器的裁剪按钮要求中间播放头；本轮交互尝试得到此正常提示，裁剪/合并的成功证据来自真实 HTTP 队列及文件解码测试 |
| 句子裁剪、合并、时间轴换声 | 实际 FFmpeg 输出并解码；检查裁剪/合并时长、时间轴前后静音、片段延迟；视频输出含视频和音频流并有可打开海报 | 本轮测试为合成素材，不评价克隆模型的音色质量 |
| 替换模型 | 从本机已有模型迁移，状态 installed=true；V12 人物检测实际加载模型返回 200 | 测试图案无人，结果为 0 人；不据此宣称人物识别准确率与桌面版相同 |
| 替换工作室导入前处理 | 真实上传 MP4 → smart_clip → 2 个关键帧 → 2 次人物检测 → 2 个镜头导出成功；videoPreparation=succeeded，项目进入 character_mapping | 没有本轮完整提交人物/场景云端替换、声音克隆、最终成片 |
| 替换资产/镜头界面 | 上传场景 PNG，显示场景素材 1；可进入图像替换，显示首帧和 2 个片段预览 | 后续声音克隆/合成入口需先绑定素材，这是正常前置条件 |
| Provider / 原 VIP 模型节点 | RunningHub 图片、视频、音频、工作流提交/查询/结果回画布及高清节点测试通过；海外文本代理、上传、下载测试通过 | 这些主要为模拟响应/合约验证，本轮未把全部云模型逐一真实付费生成；不能承诺填任意 Key 即支持任意端点 |
| 本地其他媒体/资产/输出 | 工作流回放与 HTTP 集成覆盖项目、资产、输出、Smart Clip、倒放、音画分离、分镜帧等；媒体回放使用真实 FFmpeg 文件 | ComfyUI 连接与提交部分使用模拟服务；未本轮提交用户 ComfyUI GPU 工作流 |

## 本次修复

### 1. 首次启动快捷模板无法完成加载

- Console：`Canvas shortcuts: 不支持的快捷方式配置版本`。
- API：`GET /api/v2/canvas-shortcuts`。
- 根因：V12 默认 `catalog: {}`，前端要求 schemaVersion=1；桌面版无自定义模板时返回 `catalog: null`，前端据此加载内置模板。
- 修复：首次响应改为 null/空 revision，已保存的自定义模板保留原样。
- 回归：新增测试先失败（`{} is not None`），修复后通过；重载后未出现新的同类警告。

### 2. 语音分析之后的裁剪/合并/合成未迁移

- API：`POST /api/v2/desktop/media-task/enqueue`、`/list`。
- 根因：普通浏览器只放行 `audioVoiceAnalyze`，其余 enqueue 静默返回 null；后端也只接受分析任务。最终合成函数还用通用桌面能力检查提前退出。
- 修复：按任务类型放行 `audioCut`、`audioCompose`、`audioVoiceCompose`；裁剪和合并复用现有媒体服务；时间码合成遵循原桌面处理器的片段延迟、静音补齐、重叠混音和保留视频规则；完成结果返回真实本地路径及海报。取消后的结果不会发布。
- 不把通用 `canUseElectronMediaTask()` 改为全部可用，其他编辑器继续使用原来的后端回退。
- 回归：浏览器桥测试先复现 null；新增真实媒体测试验证输出，随后真实火山分析/合成界面验收通过。

### 3. 替换工作室镜头导出失败

- 前端：`personReplacementShotReverse.js` → `localMediaTaskApi.js`。
- 错误：`镜头片段导出失败`；项目 sourceAnalysis/videoPreparation 失败、镜头没有 videoRef。
- 根因：该流程直接使用 `mediaClipExport`，普通浏览器没有相应任务实现；镜头倒放也有同样入口缺口。
- 修复：将 `mediaClipExport` 和 `videoReverse` 桥接至已经工作的 `/api/v2/video/clip_export` 和 `/api/v2/video/reverse`，不重新实现这些算法。
- 回归：镜头导出/倒放生成真实可解码 MP4；修复后重新从界面导入同一测试视频，两个任务 complete、两个镜头有 videoRef、前处理成功。

## 与安装版仍不等价的能力

| 能力 | 当前 V12 状态 / 具体入口 |
| --- | --- |
| OpenAI CLI / Dreamina CLI 登录与生成 | CLI 生成返回 CLI_UNAVAILABLE；Dreamina runner 明确未配置。原生 `/cli-providers/status` 实际显示已安装、已登录 Codex，V12 显示不可用。这是确认的能力差异 |
| 本地 SAM3 分割 | `/matting/sam3/prepare`、`segment` 返回 MODEL_RUNTIME_UNAVAILABLE；原生 info 直接探测受到 origin 403 限制，未绕过保护或声称原生本次运行成功 |
| 人物模型元数据 | status 中朝向标签原生为 front/side/back，V12 为 front/back；根 `/person-replacement/model-pack` 仍有占位响应，主要界面使用已工作的 `/status`。本轮不把这些差异视为完全等价 |
| 剧本 PP-UIE 本地提取 | `/story-workspace/assets/extract-local` 返回 MODEL_RUNTIME_UNAVAILABLE；云端提取路径与本地模型路径应分别验收 |
| 3D 模型包安装 | `/storyboard3d/model-pack/install` 返回 EXTERNAL_NETWORK_DISABLED；不等于完整 3D 工作室可用 |
| 对象存储 | `/object-storage/test`、`upload` 明确不可用；依赖该存储的外部素材路径不能保证与原生一致 |
| 协作及多人独立账户 | collaboration host/identity 返回 HOST_UNAVAILABLE / AUTH_NOT_DEPLOYED；当前仍是本地共享状态，之前多人方案仍为评估，未实施 |
| 部分 Electron 媒体任务/桌面操作 | 当前 Web 队列支持上述 6 种任务；其他种类（例如本地 ASR 安装、videoPoster 队列）不能一概宣称支持。有些普通画布工具走已有 HTTP 回退，有些桌面入口会返回 null/501/400，需要逐项处理 |
| 任意自定义 Provider / 中转地址 | Web 代理仍有明确 HTTPS 主机允许列表。已支持域名有测试，列表之外会 INVALID_PROVIDER_URL；有效 Key 不会自动使未知域名受支持 |
| 0.7.15–0.7.16 新功能 | 例如协作聊天、新 Qwen 工作流、API 文档识别导入等，需另行迁移评估；本次没有升前端版本 |
| 后端重启时未完成任务 | Web 媒体队列保存在内存；完成结果/画布可持久化，但正在执行的本地任务不会跨进程续跑，不能与完整桌面任务中心等同 |

## 测试与文件

- 修复前完整回归：18/18。
- 最终完整回归：**21/21**，详见 `V12_VALIDATION_SUMMARY.json`。
- 补入此前遗漏的 Windows 图片路径专项组；在 Windows 实际运行，非仅跳过。
- 新增 `test_canvas_shortcuts_v12.py`（2 项）、`test_web_voice_edits_v12.py`（4 项真实媒体测试）；扩展 Web 任务桥测试验证提交与限定能力。
- 后端修改：`app.py`、`v12_extensions.py`、`web_media_tasks_v12.py`。
- 前端修改：`api/localMediaTaskApi.js`、`src/modules/VideoComposeController.js`。
- 验收入口修改：`run_v12_validation.py`；继承校验仅登记这次有意修改的单个前端合成控制器。
- `runtime/`、`forensics/` 无修改；没有写死本机工作区路径或 API Key。

## 下一阶段建议

优先完成“已支持云模型的真实生产验收矩阵”：RunningHub 国内/海外图片比例、视频输出、替换图→替换视频→克隆声音→最终合成→回画布→刷新重开。每项区分真实成功、配置错误、Provider 权限、Web 缺失。先以少量测试素材跑通主链，再处理确实会使用的本地原生能力（SAM3/本地提取/CLI），不把所有安装版新功能一次性搬入 V12。
