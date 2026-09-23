# Backend CFG Recovery V5

V5 从正式 `aicanvas-backend` 的 ARM64/Nuitka implementation functions 建立机器码控制流图。

## 全局统计

- 主 backend implementation functions：**1,453**
- 当前模块反汇编中解析到的函数标签（含部分单独 cold labels）：**1,924**
- 主函数 basic blocks：**358,206**
- 主函数 CFG edges：**574,599**
- 主函数 call instructions：**152,804**
- 有实现代码的 backend modules：**89**
- 高价值 Graphviz DOT CFG：**111**

V4 全局 symbol map 曾识别 679 个 cold/slow-path symbol；模块级 `.asm` 中本轮可单独解析为 function label 的 cold labels 为 471。两者口径不同，不代表数据丢失。

## 为什么基本块很多

Nuitka 会把 Python 语义编译为大量：

- 引用计数；
- 异常检查/传播；
- frame bookkeeping；
- cleanup；
- helper 调用分支。

因此 raw ARM64 CFG **不能直接等同 Python AST**。V5 把 CFG 当证据层，行为重建时会与：函数符号、参数槽位、常量、`co_varnames` 候选、前端 API 契约一起使用。

## 高价值模块

- `story_document_route_service`
- `canvas_collaboration.assets`
- `canvas_collaboration.document`
- `canvas_collaboration.room_service`
- `media_file_route_service`
- `local_media_processing_route_service`
- `comfyui_route_service`
- `runninghub_definition_service`
- `person_replacement_model_pack_route_service`
- `dreamina_route_service`
- `dreamina_cli_service`

## 文件

- `forensics/backend/cfg_v5/backend_cfg_index_v5.json`：函数级摘要。
- `forensics/backend/cfg_v5/by_module/`：紧凑版 basic-block / edge / call 地址数据，不重复保存完整机器指令。
- `forensics/backend/cfg_v5/selected_dot/`：111 个 Graphviz DOT CFG。
- `forensics/backend/cfg_v5/selected_cfg_targets_v5.json`：重点目标。
- `forensics/backend/disassembly_by_module/`：完整 ARM64 指令仍保留在 V4/V5 原反汇编层。
- `forensics/tools/build_cfg_v5.py`：可重复生成 CFG。
