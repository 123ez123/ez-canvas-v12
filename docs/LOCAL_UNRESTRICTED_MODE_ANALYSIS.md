# V12 本地权限模式分析

## 扫描范围与计数

检查 `source/`、`compat_server_v12/` 中 VIP、subscription、premium、pro、membership、entitlement、plan、quota、license、feature gate、paywall、trial、isVip、isPro、isPremium、canUse、hasAccess、requireSubscription、subscriptionStatus、upgrade、unlock。普通词 `plan`、`pro`、`quota` 也可能指生成参数、供应商额度或分页，不直接算作产品订阅门禁。扫描时，`source/src` 的精确调用表达式 `isModelAllowed(`、`isSubscriptionActive(`、`isModelAllowedBySubscription`、`openSubscriptionDialog`、`handleSubscriptionRequired`、`requestReplacementStudioAuthorization` 共命中 73 行；这是调用与声明的合计，不是 73 个独立功能。订阅清单有 15 项。后端直接订阅相关位置为三个兼容端点及即梦路由注入的 `AllowAllSubscriptionGate`。

## 原前端判定路径

| 位置 | 原作用 | 本地模式处理 |
| --- | --- | --- |
| `source/src/modules/subscriptionAccess.js` | 解析状态、授权等级、模型清单；`isModelAllowed` 是主要模型门禁 | 统一权限服务给本地功能授权，保留历史解析逻辑 |
| `source/src/manifests/subscription/subscriptionGateManifest.json` | 15 个受限模型或功能 ID 的清单 | 后端返回清单内全部 ID，不改清单 |
| `source/src/modules/app/appPanels.js` | 同步订阅状态、注册全局检查与 CDKEY 弹窗 | 本地模式不打开升级弹窗，状态显示本地权限 |
| `source/src/modules/personReplacement/replacementStudioAccess.js` | 人物替换工作室依赖全局授权回调；回调尚未注册时默认拒绝 | 本地权限直接允许入口 |
| `source/src/modules/audioVoicePanel.js`、`source/src/modules/runninghubAiApp/RunningHubAiAppManager.js` | 语音工作室及 RH 应用入口检查 | 经统一权限返回允许 |
| `source/src/components/aigenVideo/modelSelector.js`、`source/src/components/video-node/`、`source/src/components/AIGenAudioNode.js`、`source/src/components/aigenImage/` | VIP 模型选择、节点工具栏与生成按钮 | 经统一模型权限返回允许；模型和 Provider 校验仍执行 |
| `source/src/modules/app/appTopbarCustomProviderPolicy.js`、`source/src/modules/app/appTopbarCustomProviderOnboarding.js` | 自定义 Provider 入口 | 应用入口开放，API 配置仍必需 |
| `source/src/modules/app/appCanvasCollaboration.js` | 根据订阅状态决定协作按钮文案 | 本地模式显示可进入，协作传输服务可用性独立判断 |
| `source/src/modules/workspaceModeCoordinator.js`、`source/src/modules/storyWorkspace/storyWorkspace.js` | Story 菜单与故事模型的 VIP 标记；另有 3D/复刻开发模式门禁 | Story 入口开放；开发模式专用功能不冒充 VIP 权限 |

旧的升级提示集中在 `appPanels.js` 的 `subscriptionGateOverlay`、`openSubscriptionDialog`、`handleSubscriptionRequired`；人物替换另有 CDKEY 提示。模型选择器、音频节点和 RH 应用的锁态通常来自上述授权结果。仅标注 VIP 的徽章不代表真正的门禁。

## 后端现状、数据不匹配

`compat_server_v12/v12_extensions.py` 的 `GET /api/v2/subscription/status` 和 activate 原先只给 `active: true`、`authorized: true`、`plan: recovery`、`recoveryBypass: true`。`subscriptionAccess.js` 的 `normalizeSubscriptionPayload` 实际读取 `status`/`subscriptionStatus`/`state`，`resolveSubscriptionAuthorizationTier` 要求 `status === "active"`，且有产品代码时必须包含 `aicanvas`。模型权限还读取 `entitledModelIds` 或 `entitledModelKeys`。因此原格式在前端会被当作未订阅。后端 `app.py` 的 `AllowAllSubscriptionGate` 只允许即梦视频路由越过应用门禁；它不能证明即梦账号、CLI 或生成能力可用。

## 功能与真实前提

| 功能 | 应用自有门禁 | 入口开放后仍需 |
| --- | --- | --- |
| 项目、资产、画布、Story、本地导出及已实现的媒体处理 | 不应有订阅数量限制；分页 `limit` 为单次响应条数，不是总额度 | 磁盘、格式/输入、现有处理器 |
| 人物替换工作室 | 有 VIP 入口检查 | 本地模型包与推理运行时，外部模型则需合法配置 |
| AI Image / AI Video / 语音工作室 | 部分模型有 VIP 清单检查 | 所选 Provider 的配置、账号、额度、模型 |
| Dreamina / 即梦 | 视频 VIP 入口及后端应用门禁 | 真实登录/运行环境；V12 默认无真实 Dreamina runner |
| RunningHub AI App、自定义 Provider、冰火 | 应用入口 VIP 检查 | 有效 API Key/账户、网络及第三方配额 |
| 协作、3D 预演、复刻工作室 | 协作有订阅文案；3D/复刻另有开发模式限制 | 协作宿主/传输实现；开发模式功能本身的实现 |

`PROVIDER_NOT_CONFIGURED`、`MODEL_RUNTIME_UNAVAILABLE`、真实远端错误应原样失败；Local Unrestricted 只解除本应用的订阅判定。`runtime/`、`forensics/` 不修改。旧订阅代码保留以兼容存量数据和接口。
