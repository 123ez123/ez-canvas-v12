# SHUO Canvas 0.7.14 Source Recovery V4

## V4 定位

V4 进入 **ARM64 / Nuitka 机器码级恢复**。V3 已恢复常量、模块、路由和部分变量元数据；V4 进一步利用正式 `aicanvas-backend` Mach-O 未完全剥离的本地符号表，建立真实函数入口、机器码边界、cold 分支、参数槽位和函数证据卡。

V4 没有把推断代码混入 `source/`。原始/恢复源码、正式 native backend、机器码证据和行为重建仍然分层保存。

---

## 1. 最大突破：Nuitka 函数符号仍在

正式后端保留 `_impl_backend$...` 等 Nuitka 本地符号，因此可以直接知道大量原 Python 函数对应的机器码入口，而不是靠字符串猜测。

### 统计

- backend implementation symbols：**2,132**
- 主实现函数：**1,453**
- cold / exception / slow-path blocks：**679**
- MAKE_FUNCTION symbols：**1,248**
- module code symbols：**432**
- module var accessors：**697**

每个函数目前至少可获得：native symbol、地址、相邻符号跨度、cold blocks、反汇编指令、Nuitka/Python C API 调用指纹；大量函数还可获得 qualname、变量元数据和参数槽位。

---

## 2. ARM64 参数槽位恢复

通过读取每个 Nuitka implementation prologue 对 `x2` Python 参数数组的 `ldr/ldp` 访问，在寄存器被重新用于运行时调用前确定参数槽位数。

- 已恢复参数槽位数：**1,392 / 1,453**

这使得 `self/cls/普通参数` 的数量可以由机器码直接约束，而不是仅根据名字推测。

---

## 3. 参数名与局部变量拆分

把 V4 的 native argument-slot count 与 V3 的唯一 `co_varnames` 候选进行交叉约束：

- 高置信度参数名恢复：**298** 个函数
- 仅恢复参数数量：**1,094** 个函数
- 当前仅 symbol 级：**61** 个函数

例如已经能够证据化恢复：

```python
def bailian_generation_headers(api_url): ...
def source_mime(path): ...
def validate_media(size, mime): ...
def file_hash(path): ...
def transfer_asset(db, directory, data): ...
def copy_request_body_to_file(handler, output_file, max_bytes, error_prefix, chunk_bytes): ...
```

注意：默认值、类型注解、`*` / `/` 参数标记和源代码格式并未从此证据中恢复。

---

## 4. 模块级 ARM64 反汇编

V4 已将 backend implementation machine code 按原模块拆成 **89 个 `.asm` 文件**，位于：

`forensics/backend/disassembly_by_module/`

这样可以直接定位诸如：

- `dreamina_cli_service`
- `custom_provider_discovery_route_service`
- `media_file_route_service`
- `remote_proxy_route_service`
- `person_replacement_model_pack_route_service`
- `local_media_processing_route_service`
- `canvas_collaboration/*`
- `storyboard3d_model_pack_route_service`

而不必在整个 39MB `__text` 中搜索。

---

## 5. 函数证据卡

`backend_function_evidence_v4.json` 为 **1,453 个实现函数**合并：

- native address / size span
- cold blocks
- argument-slot count
- qualname candidate
- V3 co_varnames candidate
- operation fingerprint
- Nuitka helper / Python C API 调用
- module routes / source path evidence

同时生成 `function_evidence_by_module/` 方便按模块查看。

---

## 6. 当前机器码体量最大的项目模块

- `backend.services.dreamina_cli_service` — 150 functions, ~696,996 bytes of mapped primary/cold spans
- `backend.services.custom_provider_discovery_route_service` — 93 functions, ~456,348 bytes of mapped primary/cold spans
- `backend.services.media_file_route_service` — 80 functions, ~419,360 bytes of mapped primary/cold spans
- `backend.services.remote_proxy_route_service` — 59 functions, ~312,888 bytes of mapped primary/cold spans
- `backend.services.custom_provider_openapi_profiles` — 44 functions, ~264,516 bytes of mapped primary/cold spans
- `backend.services.person_replacement_model_pack_route_service` — 47 functions, ~260,688 bytes of mapped primary/cold spans
- `backend.services.local_media_processing_route_service` — 38 functions, ~252,500 bytes of mapped primary/cold spans
- `backend.services.custom_provider_capability_compiler` — 21 functions, ~232,652 bytes of mapped primary/cold spans
- `backend.services.custom_provider_local_document_profiles` — 28 functions, ~229,524 bytes of mapped primary/cold spans
- `backend.services.canvas_collaboration.room_service` — 14 functions, ~199,672 bytes of mapped primary/cold spans
- `backend.services.json_file_route_service` — 52 functions, ~185,304 bytes of mapped primary/cold spans
- `backend.services.custom_provider_structured_document_profiles` — 19 functions, ~176,060 bytes of mapped primary/cold spans
- `backend.services.cli_provider_service` — 37 functions, ~171,924 bytes of mapped primary/cold spans
- `backend.services.file_save_path_service` — 48 functions, ~158,700 bytes of mapped primary/cold spans
- `backend.services.custom_provider_documentation_discovery` — 31 functions, ~157,808 bytes of mapped primary/cold spans

### 最大的单个实现函数（按至下一符号跨度）

- `backend.services.canvas_collaboration.room_service.rpc` — 124,872 bytes @ `0x00000001007285c0`
- `backend.services.custom_provider_capability_compiler._compile_profile` — 69,740 bytes @ `0x0000000100876900`
- `backend.services.smart_clip_route_service._run_job` — 57,236 bytes @ `0x0000000100de0e14`
- `backend.services.file_save_migration_runner.move_missing_tree_with_progress` — 37,516 bytes @ `0x0000000100b4b470`
- `backend.services.custom_provider_capability_compiler._compile_profiles` — 34,840 bytes @ `0x000000010088abe8`
- `backend.services.media_file_route_service._handle_save_output_from_url` — 31,944 bytes @ `0x0000000100c8ab58`
- `backend.services.media_file_route_service._handle_output_files_list` — 30,856 bytes @ `0x0000000100c9d5b0`
- `backend.services.custom_provider_discovery_route_service._validate_execution_extensions` — 30,548 bytes @ `0x00000001008eab88`
- `backend.services.custom_provider_agent_review._review_agent_analysis` — 28,408 bytes @ `0x000000010084973c`
- `backend.services.custom_provider_documentation_discovery._prepare_apifox_agent_document` — 27,980 bytes @ `0x00000001009477f8`
- `backend.services.custom_provider_documentation_service.analyze_bundle` — 27,808 bytes @ `0x0000000100956064`
- `backend.services.custom_provider_discovery_route_service._handle_discover` — 26,204 bytes @ `0x0000000100915f3c`
- `backend.services.person_replacement_model_pack_route_service._identify_people` — 25,932 bytes @ `0x0000000100d59e68`
- `backend.services.local_media_processing_route_service._handle_video_compose` — 25,108 bytes @ `0x0000000100c42740`
- `backend.services.canvas_collaboration.assets.transfer_asset` — 24,952 bytes @ `0x0000000100662a18`

---

## 7. 行为级重建样例

V4 已把若干证据特别充分的函数推进到行为等价伪源码层，见：

`docs/HIGH_CONFIDENCE_PSEUDOCODE_V4.md`

其中包括：
- 百炼/DashScope header 判定
- 本地敏感 API 路径判定
- resolved media 原子落盘逻辑
- HTTP request body chunked/content-length 流式写入算法结构

这些结果不会覆盖正式 backend；仍保留 evidence / reconstruction 边界。

---

## 8. 当前真实恢复上限

V4 已经跨过“只能恢复结构”的阶段。现在对大量后端函数已经同时掌握：

**函数名 + 类/qualname + 地址 + 参数数量 + 部分参数名/局部变量名 + 常量 + API 路由 + 机器码 + 异常 cold path + 运行时操作指纹**。

仍不能自动 100% 得回：

- 原始 Python 语句文本
- 注释和格式
- 所有变量与函数的一一绑定
- 类型注解/default 的完整原貌
- Git 历史

下一阶段可以继续针对高价值模块做函数级控制流图（CFG）和行为重建，而不建议对 1,453 个函数无差别“猜源码”。

---

## 9. V4 关键文件

```text
docs/NATIVE_SYMBOL_RECOVERY_V4.md
docs/HIGH_CONFIDENCE_PSEUDOCODE_V4.md
docs/RECOVERY_REPORT_V4.md
forensics/backend/native_symbols/backend_native_function_map_v4.json
forensics/backend/native_symbols/backend_signature_recovery_v4.json
forensics/backend/native_symbols/backend_function_evidence_v4.json
forensics/backend/native_symbols/native_arg_slots_v4.json
forensics/backend/recovered_signatures/
forensics/backend/function_evidence_by_module/
forensics/backend/disassembly_by_module/
forensics/tools/extract_native_function_map_v4.py
forensics/tools/infer_native_arg_slots_v4.py
forensics/tools/build_function_evidence_v4.py
forensics/tools/build_signatures_v4.py
```