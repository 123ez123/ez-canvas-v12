# Behavior Reconstruction V5

V5 开始把 native evidence 转成可读 Python 行为，目录：

`forensics/backend/reconstructed_behavior_v5/`

**这些文件不是逐字节原始源码，也没有替换正式 runtime。** 原 native backend 仍是权威行为来源。

## 1. Story Document

文件：`backend/services/story_document_route_service.py`

已经恢复：

- 20 MB 上传限制；
- 100,000 字正文限制；
- 300 页 PDF 限制；
- DOCX 2,048 entries / 32 MB 解压总量 / 200 压缩比限制；
- multipart `file` 字段解析；
- 文件名清洗；
- CR/LF/NUL 文本规范化；
- TXT 二进制检测和 UTF-8/GB18030 解码；
- DOCX ZIP 防护、`word/document.xml` XML 文本提取；
- PDF 签名/加密/页数/文本提取；
- `/api/v2/story-workspace/document/extract` 路由行为；
- release 中的中文错误文本。

这是 V5 当前置信度最高、最接近可替换源码的一组后端逻辑。

## 2. Dreamina Route

文件：`backend/services/dreamina_route_service.py`

恢复：

- status / login runtime / QR / query_result GET 分发；
- login / relogin / OAuth web login / login import / logout；
- video queue cancel；
- 8 个 submit route 到 `cli_service` 方法的映射；
- 图像与视频 submit 的 subscription gate 区分；
- `true` query/payload 值解析；
- PNG QR binary response 和 no-cache header。

`dreamina_cli_service` 自身仍是后续深度恢复重点。

## 3. RunningHub definition service

文件：`backend/services/runninghub_definition_service.py`

恢复：

- 5 参数 public function 结构；
- 数字资源 ID 校验；
- AI App / Workflow 两条 endpoint；
- Bearer auth；
- 30 秒请求；
- HTTP / JSON / RunningHub code 错误处理；
- API key 脱敏；
- frontend 所需定义字段。

请求参数的极小细节仍应以 native runtime 对拍确认后才可替换生产实现。

## 4. Canvas collaboration assets

文件：`backend/services/canvas_collaboration/assets.py`

高置信度恢复：

- `source_mime(path)`；
- `validate_media(size, mime)`；
- `file_hash(path)`；
- `describe_source(path)`；
- 256 KiB chunk；
- 2 GiB 单素材上限；
- 5 GiB room 上限；
- shipped MIME/extension map。

完整 resumable `transfer_asset` 仍保留 CFG/常量证据，后续继续恢复。

## 5. ComfyUI helper layer

文件：`backend/services/comfyui_route_service_helpers.py`

恢复：

- host normalization；
- IP parsing；
- numeric IPv4 variant detection；
- truthy parser；
- JSON object parser；
- query parser；
- DNS resolve helper；
- URL join。

安全敏感的 `_normalize_base_url` / public-cloud SSRF policy 暂不使用猜测源码替换，完整 native CFG 已保存。

## 6. Person Replacement identity

文件：`backend/services/person_replacement_identity_service.py`

高置信度：

- `_clamp`；
- embedding unit-vector normalization；
- cosine similarity；
- centroid；
- 输入字段、输出字段和默认阈值：`0.78 / 0.68 / 0.06 / 2`；
- embedding 不返回/不持久化的设计。

中等置信度行为重建：

- 按 source / shot 建 tracklets；
- temporal gap + cosine greedy association；
- disjoint-set tracklet clustering；
- identity / assignment 输出；
- review-required 与 ambiguity 逻辑。

这部分明确标注为行为重建，不声称置信度公式与原源码逐行相同。

## Validation

- forensic behavior Python files：**6**
- functions/methods：**57**
- classes：**4**
- Python compile：**全部通过**
- smoke tests：**10 / 10 通过**

测试结果：`docs/BEHAVIOR_SMOKE_TEST_V5.json`
