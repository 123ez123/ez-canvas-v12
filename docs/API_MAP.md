# EZ Canvas V12 API 恢复映射

从恢复前端静态提取到 **207 个 API 路径**。这些路径可作为后端重建时的接口规格索引。

## /api/*

- `/api/*` — `electron/main.js`

## /api/collaboration

- `/api/collaboration/v1` — `api/canvasCollaborationApi.js`

## /api/config

- `/api/config` — `api/configApi.js`

## /api/projects

- `/api/projects` — `api/legacyProjectsApi.js`

## /api/upload

- `/api/upload` — `api/projectsV2Api.js`

## /api/v1

- `/api/v1/services/aigc/multimodal-generation/generation` — `src/manifests/image/modelApi/bailianImageModelApiManifests.js`
- `/api/v1/services/aigc/video-generation/video-synthesis` — `src/manifests/video/modelApi/bailianVideoModelApiManifests.js`
- `/api/v1/services/audio/asr/transcription` — `api/bailianAsrApi.js`
- `/api/v1/tasks/` — `api/bailianAsrApi.js`
- `/api/v1/uploads` — `api/bailianAsrApi.js`

## /api/v2/app-activity

- `/api/v2/app-activity/startup` — `api/appActivityApi.js`

## /api/v2/assets

- `/api/v2/assets` — `api/projectsV2Api.js`
- `/api/v2/assets/` — `api/projectsV2Api.js`
- `/api/v2/assets/resolve-files` — `api/deferredMediaApi.js`
- `/api/v2/assets/save` — `api/projectsV2Api.js`
- `/api/v2/assets/stage` — `api/projectsV2Api.js`
- `/api/v2/assets/stage/discard` — `api/projectsV2Api.js`
- `/api/v2/assets/thumb/save` — `api/projectsV2Api.js`

## /api/v2/audio

- `/api/v2/audio/compose` — `src/modules/VideoComposeController.js`
- `/api/v2/audio/cut` — `api/localMediaTaskApi.js, src/modules/AudioClipController.js`

## /api/v2/canvas-mcp

- `/api/v2/canvas-mcp/control` — `api/canvasMcpApi.js`

## /api/v2/canvas-shortcuts

- `/api/v2/canvas-shortcuts` — `api/canvasShortcutsApi.js`

## /api/v2/cli-providers

- `/api/v2/cli-providers/` — `api/cliProviderApi.js`
- `/api/v2/cli-providers/generate-image` — `api/cliProviderApi.js, api/openAiCliImageGenApi.js`
- `/api/v2/cli-providers/generate-text` — `api/cliProviderApi.js, api/cliTextStream.js`
- `/api/v2/cli-providers/status` — `api/cliProviderApi.js`

## /api/v2/collaboration

- `/api/v2/collaboration/config` — `api/canvasCollaborationApi.js`
- `/api/v2/collaboration/control` — `api/canvasCollaborationApi.js`

## /api/v2/comfyui

- `/api/v2/comfyui/history` — `api/aiAudioApi.js, api/aiImageApi.js, api/aiVideoApi.js`
- `/api/v2/comfyui/prompt` — `api/adapters/ComfyUiAdapter.js`
- `/api/v2/comfyui/system-stats` — `api/providerConnectionTestApi.js`
- `/api/v2/comfyui/upload` — `api/comfyUiUploadApi.js`
- `/api/v2/comfyui/view` — `api/adapters/ComfyUiAdapter.js`

## /api/v2/custom-providers

- `/api/v2/custom-providers` — `api/customProviderDiscoveryApi.js`

## /api/v2/desktop

- `/api/v2/desktop/agent-information/read-url` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/agent-skills/delete-installed` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/agent-skills/install-folder` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/agent-skills/list` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/agent-skills/open-root` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/agent-skills/save-managed` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/app/cancel-update-download` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/app/check-for-updates` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/app/download-update` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/app/get-device-id` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/app/get-version` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/app/install-downloaded-update` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/app/update-state` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/asset/consume-updates` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/asset/import` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/asset/import-remote` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/clipboard/read-file-references` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/clipboard/read-image` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/clipboard/read-text` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/clipboard/write-file-references` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/clipboard/write-text` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/custom-ai-apps/read` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/custom-ai-apps/write` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/diagnostics/create-package` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/diagnostics/log-event` — `api/rendererStartupApi.js, electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/diagnostics/open-logs-folder` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/dialog/select-directory` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/file/import-local` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/local-asset-cleanup/scan` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/local-asset-cleanup/trash` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/local-preview` — `src/services/desktopBridge.js`
- `/api/v2/desktop/media-task/cancel` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/media-task/enqueue` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/media-task/list` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/node-export/export-selected` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/node-export/open-jianying` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/node-export/save-media` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/node-export/save-media-files` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/node-export/save-text` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/node-export/save-timeline` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/notification-sound/list-mp3-files` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/notification-sound/list-system-sounds` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/notification-sound/open-system-sound-folder` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/notification-sound/play` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/notification/consume-generation-complete-clicks` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/notification/show-generation-complete` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/project/clear-recovery-snapshot` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/project/consume-external-open-requests` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/project/consume-package-progress-events` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/project/discard-staged-package` — `api/projectPackageApi.js`
- `/api/v2/desktop/project/export-package` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/project/get-recovery-snapshot-info` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/project/import-package` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/project/list-recent` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/project/open` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/project/read-recovery-snapshot` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/project/remove-recent` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/project/save` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/project/set-unsaved-state` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/project/stage-package` — `api/projectPackageApi.js`
- `/api/v2/desktop/project/write-recovery-snapshot` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/screenshot/capture-display` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/screenshot/consume-global-capture-events` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/screenshot/get-global-shortcut-status` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/screenshot/update-global-shortcut` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/secure-settings/delete` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/secure-settings/get` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/secure-settings/set` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/shell/open-external` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/shell/open-known-folder` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/shell/show-item-in-folder` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/storage-migration/complete` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/storage-migration/read` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/text-preset/acknowledge-event` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/text-preset/claim-event` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/text-preset/consume-events` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/text-preset/get-global-shortcut-status` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/text-preset/update-global-shortcut` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/web-preview/consume-events` — `electron/desktopHttpBridge.js`
- `/api/v2/desktop/web-preview/control-view` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/web-preview/dispose-views` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/web-preview/sync-views` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`
- `/api/v2/desktop/web-preview/wait-events` — `electron/desktopHttpBridge.js, src/services/desktopBridge.js`

## /api/v2/dreamina

- `/api/v2/dreamina/frames2video` — `api/dreaminaGenApi.js`
- `/api/v2/dreamina/image2image` — `api/aiImageApi.js, api/dreaminaGenApi.js`
- `/api/v2/dreamina/image2video` — `api/dreaminaGenApi.js`
- `/api/v2/dreamina/image_upscale` — `api/aiImageApi.js, api/dreaminaGenApi.js`
- `/api/v2/dreamina/login` — `api/dreaminaCliApi.js`
- `/api/v2/dreamina/login/import` — `api/dreaminaCliApi.js`
- `/api/v2/dreamina/login/qr` — `api/dreaminaCliApi.js`
- `/api/v2/dreamina/login/runtime` — `api/dreaminaCliApi.js`
- `/api/v2/dreamina/login/web` — `api/dreaminaCliApi.js`
- `/api/v2/dreamina/logout` — `api/dreaminaCliApi.js`
- `/api/v2/dreamina/multiframe2video` — `api/dreaminaGenApi.js`
- `/api/v2/dreamina/multimodal2video` — `api/dreaminaGenApi.js`
- `/api/v2/dreamina/query_result` — `api/dreaminaGenApi.js`
- `/api/v2/dreamina/relogin` — `api/dreaminaCliApi.js`
- `/api/v2/dreamina/status` — `api/dreaminaCliApi.js`
- `/api/v2/dreamina/text2image` — `api/aiImageApi.js, api/dreaminaGenApi.js`
- `/api/v2/dreamina/text2video` — `api/dreaminaGenApi.js`
- `/api/v2/dreamina/video_queue/cancel` — `api/dreaminaGenApi.js`

## /api/v2/grid_tiles

- `/api/v2/grid_tiles/crop` — `api/projectsV2Api.js`

## /api/v2/heartbeat_stream

- `/api/v2/heartbeat_stream` — `api/connectionMonitorApi.js`

## /api/v2/images

- `/api/v2/images` — `src/utils/constants.js`
- `/api/v2/images/derivatives/ensure` — `api/projectsV2Api.js`

## /api/v2/matting

- `/api/v2/matting/sam3/info` — `api/mattingApi.js`
- `/api/v2/matting/sam3/prepare` — `api/mattingApi.js`
- `/api/v2/matting/sam3/segment` — `api/mattingApi.js`
- `/api/v2/matting/sam3/segment_raw` — `api/mattingApi.js`

## /api/v2/model-catalog

- `/api/v2/model-catalog` — `api/modelCatalogApi.js`

## /api/v2/object-storage

- `/api/v2/object-storage/test` — `api/objectStorageApi.js`
- `/api/v2/object-storage/upload` — `api/objectStorageApi.js`

## /api/v2/output-files

- `/api/v2/output-files` — `api/projectsV2Api.js`
- `/api/v2/output-files/delete` — `api/projectsV2Api.js`
- `/api/v2/output-files/video-thumbnail` — `api/projectsV2Api.js`

## /api/v2/person-replacement

- `/api/v2/person-replacement/detect` — `api/personReplacementModelPackApi.js`
- `/api/v2/person-replacement/identify` — `api/personReplacementModelPackApi.js`
- `/api/v2/person-replacement/model-pack` — `api/personReplacementModelPackApi.js`

## /api/v2/projects

- `/api/v2/projects` — `api/projectsV2Api.js, src/utils/constants.js`
- `/api/v2/projects/` — `api/projectsV2Api.js`
- `/api/v2/projects/save` — `api/projectsV2Api.js`

## /api/v2/proxy

- `/api/v2/proxy/` — `src/utils/debugRequestPreview.js`
- `/api/v2/proxy/apimart-upload` — `api/apimartUploadApi.js, api/providerConnectionTestApi.js`
- `/api/v2/proxy/completions` — `api/adapters/ModelApiManifestNormalizer.js, api/aiTextApi.js, api/providerConnectionTestApi.js, api/textEventStream.js`
- `/api/v2/proxy/image` — `api/adapters/ApimartAdapter.js, api/adapters/ModelApiManifestNormalizer.js, api/adapters/PpioAdapter.js, api/adapters/RunningHubAdapter.js`
- `/api/v2/proxy/task` — `api/adapters/ModelApiManifestNormalizer.js, api/aiAudioApi.js, api/aiImageApi.js, api/aiVideoApi.js`
- `/api/v2/proxy/upload` — `api/adapters/ModelApiManifestNormalizer.js, api/audioUploadApi.js, api/customProviderAssetUploadApi.js, api/freeImageHostApi.js`
- `/api/v2/proxy/upload-local-media` — `api/videoUploadApi.js`

## /api/v2/runninghubwf

- `/api/v2/runninghubwf/cancel` — `api/runninghubTaskApi.js`
- `/api/v2/runninghubwf/definition` — `api/runningHubDefinitionApi.js`
- `/api/v2/runninghubwf/query` — `api/aiAudioApi.js, api/aiImageApi.js, api/aiVideoApi.js, api/runninghubWorkflowApi.js`
- `/api/v2/runninghubwf/run` — `api/adapters/RunningHubAdapter.js, api/runninghubWorkflowApi.js, src/utils/debugRequestPreview.js`
- `/api/v2/runninghubwf/scene-detection` — `api/sceneDetectionApi.js`

## /api/v2/runtime

- `/api/v2/runtime/info` — `api/runtimeApi.js, electron/localRuntimeKeepAlive.js, electron/main.js`

## /api/v2/save_output

- `/api/v2/save_output` — `api/aiAudioApi.js, api/aiVideoApi.js, api/projectsV2Api.js`

## /api/v2/save_output_from_url

- `/api/v2/save_output_from_url` — `api/aiVideoApi.js, api/projectsV2Api.js`

## /api/v2/story-workspace

- `/api/v2/story-workspace/assets/extract-local` — `api/storyAssetLocalExtractionApi.js`
- `/api/v2/story-workspace/document/extract` — `api/storyDocumentApi.js`

## /api/v2/storyboard3d

- `/api/v2/storyboard3d/director-camera` — `api/directorCameraApi.js`
- `/api/v2/storyboard3d/model-pack` — `api/storyboard3dModelPackApi.js`

## /api/v2/subscription

- `/api/v2/subscription/activate` — `api/subscriptionApi.js`
- `/api/v2/subscription/authorization/clear` — `api/subscriptionApi.js`
- `/api/v2/subscription/status` — `api/subscriptionApi.js`

## /api/v2/update

- `/api/v2/update/apply` — `api/updateApi.js`
- `/api/v2/update/check` — `api/updateApi.js`
- `/api/v2/update/local-preview` — `api/updateApi.js`

## /api/v2/user

- `/api/v2/user/` — `api/shortcutsApi.js, src/utils/constants.js`
- `/api/v2/user/asset-categories.json` — `api/projectsV2Api.js`
- `/api/v2/user/file-save-paths/migration/start` — `api/userSettingsApi.js`
- `/api/v2/user/file-save-paths/migration/status` — `api/userSettingsApi.js`
- `/api/v2/user/person-replacement-workspace.json` — `api/personReplacementWorkspaceApi.js`
- `/api/v2/user/presets` — `api/promptPresetsApi.js`
- `/api/v2/user/presets/delete` — `api/promptPresetsApi.js`
- `/api/v2/user/presets/save` — `api/promptPresetsApi.js`
- `/api/v2/user/presets/settings` — `api/promptPresetsApi.js`
- `/api/v2/user/settings.json` — `api/userSettingsApi.js, electron/localAssetCleanupRoots.js`
- `/api/v2/user/story-workspace.json` — `api/storyWorkspaceApi.js`
- `/api/v2/user/workflows.json` — `api/projectsV2Api.js`

## /api/v2/video

- `/api/v2/video/clip_export` — `api/localMediaTaskApi.js`
- `/api/v2/video/compose` — `src/modules/VideoComposeController.js`
- `/api/v2/video/cut` — `src/services/videoCutService.js`
- `/api/v2/video/first_frame` — `api/videoThumbApi.js`
- `/api/v2/video/matting/run` — `api/adapters/runninghubWorkflowResolvers/index.js`
- `/api/v2/video/meta` — `api/videoMetaApi.js`
- `/api/v2/video/reverse` — `api/videoReverseApi.js`
- `/api/v2/video/separate_audio_video` — `api/videoAudioSeparationApi.js`
- `/api/v2/video/smart_clip` — `src/services/smartClipJobService.js`
- `/api/v2/video/smart_clip/status` — `src/services/smartClipJobService.js`
- `/api/v2/video/storyboard_frames` — `api/storyboardVideoFrameApi.js`

## /api/v2/workflows

- `/api/v2/workflows` — `api/projectsV2Api.js`
- `/api/v2/workflows/` — `api/projectsV2Api.js`
- `/api/v2/workflows/save` — `api/projectsV2Api.js`
- `/api/v2/workflows/thumb/save` — `api/projectsV2Api.js`
