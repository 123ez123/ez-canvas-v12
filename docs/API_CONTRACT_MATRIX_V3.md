# 前端 ↔ Native Backend API 契约矩阵（V3）

- 前端静态发现路由：**207**
- Native `constant_bin` 直接恢复路由：**155**
- 精确匹配：**111**
- 前缀/动态路径匹配：**91**
- 仅前端静态发现、未在 native 常量中直接命中：**5**
- 仅 native 常量直接发现：**13**

说明：`frontend_only` 不代表后端不存在；很多路由由公共前缀、动态分派或常量拼接实现。

## 前端未直接命中 Native 常量的路由

- `/api/*` ← electron/main.js
- `/api/v1/services/aigc/multimodal-generation/generation` ← src/manifests/image/modelApi/bailianImageModelApiManifests.js
- `/api/v1/services/audio/asr/transcription` ← api/bailianAsrApi.js
- `/api/v1/tasks/` ← api/bailianAsrApi.js
- `/api/v1/uploads` ← api/bailianAsrApi.js

## Native 中额外出现的路由

- `/api/app-activity/startup`
- `/api/directorMobileClientApi.js`
- `/api/openapi/getJsonApiFormat`
- `/api/subscription/activate`
- `/api/subscription/model-catalog`
- `/api/subscription/status`
- `/api/v1/published-projects/`
- `/api/v1/published-projects/domains/`
- `/api/v2/chat`
- `/api/v2/comfyui/queue`
- `/api/v2/config`
- `/api/v2/config/custom-ai`
- `/api/webapp/apiCallDemo`