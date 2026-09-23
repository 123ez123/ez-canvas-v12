# SHUO Canvas 0.7.14 Source Recovery V3

## V3 的定位

V3 在 V2 的基础上继续做两类工作：

1. **前端/Electron 高置信度语义恢复**：只对能够从使用方式确定大类语义的混淆标识符进行重命名，不为了“看起来干净”而强猜原变量名。
2. **Nuitka native backend 结构化取证**：不再只扫可打印字符串，而是直接解析 Mach-O `constant_bin` 中的 Nuitka DataComposer 常量流，恢复模块级真实 Python 常量结构和变量元数据。

---

## 1. 前端第三轮语义恢复

V3 额外处理：

- 改动源码文件：**782**
- 高置信度重命名标识符：**4,523**
- 替换引用次数：**24,689**

类别：

- `element_*`：2,193
- `error_*`：990
- `event_*`：776
- `response_*`：553
- `canvas_*`：5
- `url_*`：5
- `set_*`：1

这些名字故意保留原十六进制尾缀，例如 `event_ab12cd`，目的是同时满足：

- 可读性显著高于 `_0xab12cd`；
- 在全项目中继续保持唯一；
- 不伪造无法证明的“原始变量名”。

应用核心目录（`src + api + electron`）中的 `_0x...` 出现次数：

- V2：**387,337**
- V3：**362,648**
- 本轮减少：**24,689**

整个源码树（含 vendor 等）的 `_0x...` 出现次数：**438,741**。

详细记录：`SEMANTIC_HINT_RENAMES_V3.json`。

---

## 2. JavaScript 完整语法复验

对恢复工程中的所有 `.js/.cjs/.mjs` 重新执行语法检查：

- 文件数：**1,789**
- 通过：**1,789**
- 失败：**0**

记录：`JS_VALIDATION_V3.json`。

这只证明语法结构未被 V3 重命名破坏，不等价于所有业务流程已经在当前环境端到端运行验证。

---

## 3. Native backend：从字符串扫描升级为结构化常量解码

正式后端：

`runtime/backend/aicanvas-backend`

已确认是：

- Mach-O 64-bit
- Apple Silicon / arm64
- Nuitka
- Python 3.11.8

V3 从 Mach-O 中定位并切出了：

- `constant_bin` 大小：**13,507,380 bytes**

保存为：

`forensics/backend/constant_bin.raw`

随后按 Nuitka DataComposer 常量编码解析正式后端的项目模块块。

### 解码结果

- backend 模块：**94**
- 完整解码成功：**94 / 94**
- 失败：**0**
- 声明常量数量：**18,413**
- 实际解码常量数量：**18,413**

恢复的对象不再局限于字符串，还包括：

- tuple
- list
- dict
- set / frozenset
- int / float / bytes
- 默认值类常量
- 路由字面量
- 类名/方法名
- 模块源路径
- 函数局部变量元组候选

每个模块的结构化结果位于：

`forensics/backend/decoded_constants/`

汇总：

`forensics/backend/decoded_constants_summary.json`

解析器：

`forensics/tools/decode_nuitka_constants.py`

---

## 4. 后端 API 证据增强

此前 V2 从前端调用侧整理出了 **207** 个 API 路径。

V3 从 native backend 的结构化常量中直接恢复出 **155** 个后端路由字面量。

前后端契约比对：

- 前端静态路由：**207**
- native 后端路由字面量：**155**
- exact match：**111**
- dynamic/prefix match：**91**
- frontend-only direct：**5**
- native-only direct：**13**

注意：`frontend-only direct` 并不自动代表后端缺失。部分后端路由通过 dispatcher、前缀、字符串拼接或动态参数生成，因此不会以完整字面量出现在常量区。

记录：

- `API_CONTRACT_MATRIX_V3.md`
- `API_CONTRACT_MATRIX_V3.json`
- `forensics/backend/backend_native_routes.txt`

---

## 5. 后端函数变量元数据

Nuitka 常量中保留了大量类似 CPython `co_varnames` 的字符串 tuple。它们通常同时包含：

- 函数参数名；
- 函数局部变量名。

因此不能直接把整个 tuple 当成函数签名。

为了避免错误恢复，V3 只在“模块基础函数数量”和“尾部变量 tuple 数量”严格一一对应时自动配对。

结果：

- 基础后端函数名：**1,355**
- 可保守一一配对模块：**41**
- 可一一配对函数：**317**

例如 `backend.services.bailian_proxy_headers.bailian_generation_headers` 的变量元数据为：

`api_url, parsed, host, official`

这说明原函数至少使用了这些名字，但 V3 不武断宣布其中哪些一定属于参数、哪些一定属于局部变量。

记录：

- `BACKEND_FUNCTION_VARIABLES_V3.md`
- `forensics/backend/backend_function_variables_v3.json`

这些信息也已经写回 `forensics/backend/reconstructed_structure/` 中相应函数的注释。

---

## 6. 后端 forensic Python 骨架

目录：

`forensics/backend/reconstructed_structure/`

包含按正式二进制证据重建出的 **94 个模块结构**，用于表示：

- 原模块路径
- 类名
- 方法/函数名
- 路由
- 部分错误/诊断字符串
- 部分 `co_varnames` 候选

这些 `.py` **不是原始源码，也不是替代正式后端的可运行实现**。函数体仍以 `NotImplementedError` 明确标记，防止把推断骨架误认为真实业务代码。

该骨架已通过 Python 编译语法检查。

---

## 7. 前端模块依赖图

从 `src/api/electron` 等应用代码建立静态相对 import/export 图：

- 应用模块：**1,776**
- 静态相对依赖边：**5,986**
- 无法解析的相对 import：**0**

高入度核心包括：

- `src/i18n/index.js`
- `src/utils/localMediaPath.js`
- `src/manifests/index.js`
- `src/core/stores/appStore.js`
- `src/core/math.js`
- `src/services/canvasMediaLocalService.js`
- `src/services/fileService.js`
- `src/services/desktopBridge.js`

高出度入口/复杂模块包括：

- `main.js`
- `src/modules/storyWorkspace/storyWorkspace.js`
- `src/modules/personReplacement/personReplacementWorkspace.js`
- `src/components/AIGenAudioNode.js`
- `src/components/AIGenVideoNode.js`
- `electron/main.js`

记录：

- `MODULE_DEPENDENCY_GRAPH_V3.md`
- `MODULE_DEPENDENCY_GRAPH_V3.json`

---

## 8. 当前恢复上限的真实情况

### 已经能够较高可信度恢复

- 前端/Electron/API 文件结构
- HTML/CSS/资源
- import/export 关系
- 大量业务字符串、配置、路由
- 节点/Canvas/Workspace/AI Provider 等业务逻辑
- native backend 模块名
- native backend 类/函数/方法名
- native backend 常量对象
- 后端真实路由字面量
- 相当一部分函数变量元数据
- 发布版原始 native backend 本体
- DMG 中直接残留的 3 个 Python service 源文件

### 无法仅靠 `constant_bin` 1:1 取回

Nuitka 把被编译的 Python 函数主体转换成 C/机器码，因此项目核心 backend 的原始 Python `co_code` 不会像 PyInstaller `.pyc` 那样完整留在常量块中。

这意味着下面内容仍不能直接 1:1 找回：

- 原 Python 源文本
- 原注释
- 原格式
- 完整精确函数签名（在缺少 argcount 证据时）
- 已编译函数的原始 Python bytecode
- Git 历史

进一步提高后端恢复度，需要进入 **ARM64 native function identification + disassembly/decompilation + 行为重建** 阶段；那属于从机器码重建逻辑，而不是“解包出 `.py`”。

---

## 9. V3 推荐用途

V3 已经适合作为：

1. SHUO Canvas 原项目功能考古/维护基础；
2. 挑选功能迁移到 React Web 的来源工程；
3. 重建 Web backend 时的 API/业务契约参考；
4. 对 Canvas、Story Workspace、AI Video/Image、Skill/Agent 等核心模块做人工语义恢复的基线；
5. 继续针对 native backend 做 ARM64 函数级逆向的输入材料。

如果目标是后续 Web 化，不建议先追求把 36 万处剩余 `_0x...` 全部强制改名；应该按准备保留的业务模块继续人工级恢复，收益更高、风险更低。
