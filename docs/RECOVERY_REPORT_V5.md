# SHUO Canvas 0.7.14 Source Recovery V5

## V5 定位

V5 是 **CFG + behavior reconstruction** 阶段。

此前：

- V2：前端/工程整理与初步语义恢复；
- V3：Nuitka constant_bin 结构化常量、变量、API 契约；
- V4：ARM64 native symbol、函数入口、参数槽位、模块反汇编；
- V5：从函数机器码建立控制流，并把高价值模块推进到可读 Python 行为层。

## 当前总体恢复度

- 发布包相关 payload 保全：**约 99–100%**；
- 可维护“源码等价恢复”：**约 72–76%，中位约 74%**。

详见 `RECOVERY_PROGRESS_V5.md`。

## V5 核心成果

### CFG

- 主 backend functions：**1,453**
- basic blocks：**358,206**
- control-flow edges：**574,599**
- call instructions：**152,804**
- module coverage：**89**
- selected DOT：**111**

### Behavior Python

- 文件：**6**
- 函数/方法：**57**
- 类：**4**
- compile failures：**0**
- smoke test：**10/10 pass**

覆盖 Story 文档、Dreamina route、RunningHub definition、Canvas collaboration asset helper、ComfyUI helper、Person Replacement identity。

## 仍然没有伪造的内容

V5 仍严格区分：

1. `source/`：恢复出的 shipped JS/Electron/资源；
2. `runtime/backend/aicanvas-backend`：原始正式 native backend；
3. `forensics/backend/disassembly_by_module/`：机器码证据；
4. `forensics/backend/cfg_v5/`：机器码控制流证据；
5. `forensics/backend/reconstructed_behavior_v5/`：证据驱动的行为等价 Python；
6. 不把第 5 层冒充“原始 Python 源码”。

## 后续最值得继续恢复的函数体

按业务价值和证据充分度，下一批建议顺序：

1. `dreamina_cli_service` — 150 functions；
2. `person_replacement_model_pack_route_service` — 47 functions；
3. `local_media_processing_route_service` — 38 functions；
4. `comfyui_route_service` 完整 route + SSRF policy；
5. `canvas_collaboration.assets.transfer_asset` 和 room RPC；
6. `media_file_route_service`；
7. `storyboard3d_model_pack_route_service`。

## 关键入口

```text
docs/RECOVERY_PROGRESS_V5.md
docs/CFG_RECOVERY_V5.md
docs/BEHAVIOR_RECONSTRUCTION_V5.md
docs/BEHAVIOR_SMOKE_TEST_V5.json
forensics/backend/cfg_v5/
forensics/backend/reconstructed_behavior_v5/
forensics/tools/build_cfg_v5.py
forensics/tools/smoke_test_behavior_v5.py
```
