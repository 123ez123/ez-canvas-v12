import { t } from "../../i18n/index.js";
import { bindAIGenTextModelSelector, renderAIGenTextModelSelectorMarkup } from "../../components/aigenText/modelSelector.js";
import { fetchStoryboard3DModelPackAssetFile, getStoryboard3DModelPackStatus } from "../../../api/storyboard3dModelPackApi.js";
import { applyOrbitDelta, applySceneFlyLookDelta, applySceneFlyMovement, applySceneDollyDelta, applyScenePanDelta, applySceneZoomDelta, normalizeWheelDelta, resolveSceneCameraPose } from "../../core/panoramaSceneMath.js";
import { createStoryboard3DEditorStore } from "./editorStore.js";
import { createDefaultStoryboard3DCameraState, createStoryboard3DScene, getActiveStoryboard3DScene, getActiveStoryboard3DShot, summarizeStoryboard3DProject, syncStoryboard3DCameraObjectFromShot, syncStoryboard3DShotFromCameraObject } from "./projectModel.js";
import { createStoryboard3DProjectStore } from "./projectStore.js";
import { createStoryboard3DSceneRuntime } from "./sceneRuntime.js";
import { createStoryboard3DShotTimelineController } from "./shotTimelineController.js";
import { renderStoryboard3DShotVideo } from "./shotVideoRecorder.js";
import { renderStoryboard3DShotFrame } from "./shotFrameCapture.js";
import { directorDeletionImpact } from "./directorRecovery.js";
import { captureTimelinePresentation, restoreTimelinePresentation } from "./timelinePresentation.js";
import { upsertStoryboard3DCameraKeyframe } from "./shotAnimation.js";
import { createCommandHistory, createStoryboard3DProjectMutationCommand, createStoryboard3DTransformCommand } from "./commandHistory.js";
import { appendShotFromCurrentView, appendStoryboard3DShotCandidate, duplicateStoryboard3DShot, deleteStoryboard3DShot, describeStoryboard3DShot, renameStoryboard3DShot, reorderStoryboard3DShot, replaceStoryboard3DShotCamera, replaceStoryboard3DShotWithCandidate, setStoryboard3DCameraFocalLength, STORYBOARD_3D_FOCAL_LENGTH_PRESETS } from "./cameraShotSystem.js";
import { generateStoryboard3DShotCandidates } from "./shotExploration.js";
import { createStoryboard3DExportController } from "./exportController.js";
import { createStoryboard3DAssetLibrary, getStoryboard3DAssetCategoryLabel, STORYBOARD_3D_ASSET_CATEGORIES } from "./assetLibrary.js";
import { getStoryboard3DAssetSpatialExtent } from "./spatialLayout.js";
import { createStoryboard3DBuiltinAssetThumbnailModel, createStoryboard3DAssetThumbnailRenderer, disposeStoryboard3DAssetThumbnailModel, storyboard3DAssetThumbnailCache } from "./assetThumbnailRenderer.js";
import { STORYBOARD_3D_MODEL_ACCEPT, importStoryboard3DModelFile, setStoryboard3DModelNormalization } from "./modelImport.js";
import { createThreeStoryboard3DModelParsers } from "./legacyModelImportAdapters.js";
import { createThreeWorkerBackedStoryboard3DModelParsers } from "./workerModelImportAdapters.js";
import { createStoryboard3DBoneOverridesSignature, createStoryboard3DCharacterImagePoseController } from "./characterImagePoseController.js";
import { applyStoryboard3DTexturePolicy, preflightStoryboard3DImageFile } from "./texturePolicy.js";
import { STORYBOARD_3D_ACTIONS, STORYBOARD_3D_BODY_PRESETS, STORYBOARD_3D_HAND_POSES, seekStoryboard3DCharacterAction, setStoryboard3DCharacterActionPlayback, quaternionToStoryboard3DEuler, setStoryboard3DBoneOverride } from "./characterRig.js";
import { computeStoryboard3DMiniMapObjectDrag, createStoryboard3DMiniMapCameraMarker, createStoryboard3DMiniMapProjection, projectStoryboard3DTopViewFootprint, projectStoryboard3DWorldToMiniMapRatio } from "./miniMapMath.js";
import { deriveStoryboard3DBackgroundCamera, guardStoryboard3DBackgroundCameraChange, normalizeStoryboard3DBackgroundCalibration, setStoryboard3DBackgroundCameraLock, updateStoryboard3DBackgroundCalibration } from "./backgroundCalibration.js";
import { computeStoryboard3DBackgroundGuideGeometry, createStoryboard3DBackgroundCalibrationInteraction } from "./backgroundCalibrationInteraction.js";
import { analyzeStoryboard3DBackgroundImage } from "./backgroundPerspectiveEstimator.js";
import { createStoryboard3DAIVoiceController, createStoryboard3DSafeToolExecutor } from "./aiVoiceController.js";
import { getStoryboard3DTextModelIds, resolveStoryboard3DTextModelSelection } from "./modelSelection.js";
import { getDisplayModelName } from "../providers.js";
import { createStoryboard3DViewportControlSystem, normalizeStoryboard3DViewportSettings } from "./viewportControlSystem.js";
import { createStoryboard3DTransformSession, updateStoryboard3DTransformSession } from "./transformSession.js";
import { canStoryboard3DObjectEditTransformField, canStoryboard3DObjectUseTransformTool, getStoryboard3DObjectTransformCapabilities } from "./objectTransformCapabilities.js";
import { getStoryboard3DNavigationHelpText, resolveStoryboard3DNavigationMode } from "./viewportNavigationProtocol.js";
import { STORYBOARD_3D_NAVIGATION_PRESETS, createStoryboard3DNavigationPresetSettings, getStoryboard3DToolShortcut, loadStoryboard3DNavigationSettings, resolveStoryboard3DToolFromShortcut, saveStoryboard3DNavigationSettings } from "./viewportNavigationSettings.js";
import { loadStoryboard3DTransformSettings, saveStoryboard3DTransformSettings } from "./viewportTransformSettings.js";
import { createStoryboard3DSelectionRect, hasStoryboard3DSelectionDragMoved, mergeStoryboard3DBoxSelection } from "./selectionBox.js";
import { trapTabKey } from "../../utils/focusTrap.js";
import { applyStoryboard3DEnvironmentPreset, deleteStoryboard3DScene, duplicateStoryboard3DScene, renameStoryboard3DScene, reorderStoryboard3DScene, replaceStoryboard3DShotFromCurrentView, createStoryboard3DShotThumbnailToken, applyStoryboard3DShotThumbnail } from "./sceneProjectOperations.js";
import { createStoryboard3DBackgroundImageController } from "./backgroundImageController.js";
import { STORYBOARD_3D_BINARY_ASSET_DB_NAME, STORYBOARD_3D_BINARY_ASSET_STORE_NAME, createStoryboard3DBinaryAssetRepository } from "./binaryAssetRepository.js";
import { createCanonicalStoryboard3DAssetId, createStoryboard3DAssetRecord } from "./assetRecord.js";
import { containWorkspaceContextMenu } from "../workspaceContextMenuGuard.js";
import { deleteStoryboard3DSceneGroup, groupStoryboard3DSceneObjects, setStoryboard3DObjectParent, ungroupStoryboard3DSceneGroup } from "./sceneHierarchy.js";
import { createStoryboard3DModelImportJob, disposeCancelledStoryboard3DModelImportResult } from "./modelImportJob.js";
function escapeHtml(_0xa0512f) {
  return String(_0xa0512f ?? "").replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;").replaceAll("\"", "&quot;").replaceAll("'", "&#39;");
}
function dispatchWorkspaceEvent(_0x409551, _0x30735a, _0x1760fc) {
  if (!_0x409551?.dispatchEvent || typeof _0x409551.CustomEvent !== "function") {
    return;
  }
  _0x409551.dispatchEvent(new _0x409551.CustomEvent(_0x30735a, {
    detail: _0x1760fc
  }));
}
function setStoryboard3DShotInitialCamera(_0xd8e78f, _0x50b4f8, _0x467533) {
  if (!_0xd8e78f || !_0x50b4f8 || !_0x467533) {
    return;
  }
  _0x50b4f8.camera = {
    ..._0x50b4f8.camera,
    ..._0x467533,
    position: [..._0x467533.position],
    target: [..._0x467533.target]
  };
  _0x50b4f8.animation = upsertStoryboard3DCameraKeyframe(_0x50b4f8.animation, {
    time: 0,
    camera: _0x50b4f8.camera
  });
  syncStoryboard3DCameraObjectFromShot(_0xd8e78f, _0x50b4f8);
}
function restoreStoryboard3DStoredFile(response_51b4e6, _0x2b3614 = globalThis.window) {
  if (!response_51b4e6?.blob) {
    return null;
  }
  const File = _0x2b3614?.File || globalThis.File;
  if (typeof File === "function") {
    const file = new File([response_51b4e6.blob], response_51b4e6.name, {
      type: response_51b4e6.type || response_51b4e6.blob.type,
      lastModified: response_51b4e6.lastModified || 0
    });
    if (response_51b4e6.relativePath && response_51b4e6.relativePath !== response_51b4e6.name) {
      Object.defineProperty(file, "webkitRelativePath", {
        configurable: true,
        value: response_51b4e6.relativePath
      });
    }
    return file;
  }
  const blob = response_51b4e6.blob;
  for (const [_0x2e2765, _0x35734b] of Object.entries({
    name: response_51b4e6.name,
    lastModified: response_51b4e6.lastModified || 0,
    webkitRelativePath: response_51b4e6.relativePath || response_51b4e6.name
  })) {
    try {
      Object.defineProperty(blob, _0x2e2765, {
        configurable: true,
        value: _0x35734b
      });
    } catch {}
  }
  return blob;
}
function getSaveStatusLabel(_0x422449) {
  if (_0x422449 === "saving") {
    return t("storyboard3d.saveStatus.saving");
  }
  if (_0x422449 === "error") {
    return t("storyboard3d.saveStatus.error");
  }
  return t("storyboard3d.saveStatus.saved");
}
function renderObjectOutline(_0x2279cf, _0x16b1e6 = [], {
  query = "",
  type = "all"
} = {}) {
  if (!_0x2279cf || _0x2279cf.objects.length === 0) {
    return "<div class=\"storyboard-3d-empty-state\">\n      <strong>" + escapeHtml(t("storyboard3d.editor.emptyOutlineTitle")) + "</strong>\n      <span>" + escapeHtml(t("storyboard3d.editor.emptyOutlineDescription")) + "</span>\n    </div>";
  }
  const _0x34f96f = String(query || "").trim().toLocaleLowerCase();
  const _0x33f288 = _0x2279cf.objects.filter(_0x4ec67c => {
    if (type !== "all" && _0x4ec67c.type !== type) {
      return false;
    }
    return !_0x34f96f || (_0x4ec67c.name + " " + _0x4ec67c.type).toLocaleLowerCase().includes(_0x34f96f);
  });
  if (_0x33f288.length === 0) {
    return "<div class=\"storyboard-3d-empty-state\"><strong>没有匹配对象</strong><span>调整名称或类型筛选。</span></div>";
  }
  const map = new Map(_0x2279cf.objects.map(_0x5ca81b => [_0x5ca81b.id, _0x5ca81b]));
  const _0x4307a1 = _0x2869ef => {
    let _0x32094c = 0;
    let parentId = _0x2869ef.parentId;
    const set = new Set([_0x2869ef.id]);
    while (parentId && map.has(parentId) && !set.has(parentId) && _0x32094c < 4) {
      set.add(parentId);
      _0x32094c += 1;
      parentId = map.get(parentId)?.parentId;
    }
    return _0x32094c;
  };
  return _0x33f288.map(_0x5db13c => {
    const _0x24a4ea = _0x5db13c.visible !== false;
    const _0x176b39 = _0x5db13c.locked === true;
    const _0x2aa416 = escapeHtml(_0x5db13c.name);
    return "<div draggable=\"true\" class=\"storyboard-3d-object-row is-depth-" + _0x4307a1(_0x5db13c) + " " + (_0x16b1e6.includes(_0x5db13c.id) ? "is-active" : "") + "\" data-object-type=\"" + escapeHtml(_0x5db13c.type) + "\" data-object-id=\"" + escapeHtml(_0x5db13c.id) + "\">\n          <button type=\"button\" class=\"storyboard-3d-object-row-select\" data-storyboard-3d-action=\"select-object\" data-object-id=\"" + escapeHtml(_0x5db13c.id) + "\" data-object-type=\"" + escapeHtml(_0x5db13c.type) + "\" aria-pressed=\"" + _0x16b1e6.includes(_0x5db13c.id) + "\" aria-label=\"选择 " + _0x2aa416 + "\">\n            <span class=\"storyboard-3d-object-type\">" + escapeHtml(_0x5db13c.type) + "</span>\n          </button>\n          <input type=\"text\" class=\"storyboard-3d-object-row-name-input\" value=\"" + _0x2aa416 + "\" maxlength=\"120\" draggable=\"false\" data-storyboard-3d-action=\"edit-object-name\" data-storyboard-3d-outline-name data-storyboard-3d-object-name data-object-id=\"" + escapeHtml(_0x5db13c.id) + "\" data-object-type=\"" + escapeHtml(_0x5db13c.type) + "\" aria-label=\"重命名 " + _0x2aa416 + "\" title=\"点击重命名\">\n          <span class=\"storyboard-3d-object-row-actions\" role=\"group\" aria-label=\"" + _0x2aa416 + " 对象状态\">\n            <button type=\"button\" class=\"storyboard-3d-object-state-button " + (_0x24a4ea ? "" : "is-off") + "\" data-storyboard-3d-action=\"toggle-object-visibility\" data-object-id=\"" + escapeHtml(_0x5db13c.id) + "\" aria-pressed=\"" + _0x24a4ea + "\" aria-label=\"" + (_0x24a4ea ? "隐藏" : "显示") + " " + _0x2aa416 + "\" title=\"" + (_0x24a4ea ? "隐藏对象" : "显示对象") + "\">" + renderStoryboard3DControlIcon(_0x24a4ea ? "eye" : "eyeOff") + "</button>\n            <button type=\"button\" class=\"storyboard-3d-object-state-button " + (_0x176b39 ? "is-locked" : "") + "\" data-storyboard-3d-action=\"toggle-object-lock\" data-object-id=\"" + escapeHtml(_0x5db13c.id) + "\" aria-pressed=\"" + _0x176b39 + "\" aria-label=\"" + (_0x176b39 ? "解锁" : "锁定") + " " + _0x2aa416 + "\" title=\"" + (_0x176b39 ? "解锁对象" : "锁定对象") + "\">" + renderStoryboard3DControlIcon(_0x176b39 ? "lock" : "unlock") + "</button>\n            <button type=\"button\" class=\"storyboard-3d-object-state-button is-delete\" data-storyboard-3d-action=\"delete-object\" data-object-id=\"" + escapeHtml(_0x5db13c.id) + "\" aria-label=\"删除 " + _0x2aa416 + "\" title=\"删除对象\">×</button>\n          </span>\n        </div>";
  }).join("");
}
function renderShotStrip(_0xf51cc0, {
  timelineOpen = false
} = {}) {
  if (!_0xf51cc0) {
    return "";
  }
  const _0x2b253b = "<div class=\"storyboard-3d-shot-strip-heading\">\n    <strong>" + escapeHtml(t("storyboard3d.editor.shots")) + "</strong>\n    <button type=\"button\" class=\"storyboard-3d-shot-keyframe-trigger " + (timelineOpen ? "is-active" : "") + "\" data-storyboard-3d-action=\"timeline-toggle-drawer\" aria-expanded=\"" + timelineOpen + "\">关键帧</button>\n  </div>";
  const _0x5bb7d7 = _0xf51cc0.shots.map((_0x11d4dc, _0x3b4f0c) => "<button type=\"button\" draggable=\"true\" class=\"storyboard-3d-shot-card " + (_0x11d4dc.id === _0xf51cc0.activeShotId ? "is-active" : "") + "\" data-storyboard-3d-action=\"select-shot\" data-shot-id=\"" + escapeHtml(_0x11d4dc.id) + "\" aria-pressed=\"" + (_0x11d4dc.id === _0xf51cc0.activeShotId) + "\">\n        <span class=\"storyboard-3d-shot-thumb\">\n          " + (_0x11d4dc.thumbnailUrl ? "<img src=\"" + escapeHtml(_0x11d4dc.thumbnailUrl) + "\" alt=\"" + escapeHtml(_0x11d4dc.name) + "\">" : "<span>" + escapeHtml(t("storyboard3d.editor.previewPending")) + "</span>") + "\n        </span>\n        <span class=\"storyboard-3d-shot-copy\">\n          <small>" + escapeHtml(t("storyboard3d.editor.shotNumber", {
    index: _0x3b4f0c + 1
  })) + "</small>\n          <strong>" + escapeHtml(_0x11d4dc.name) + "</strong>\n          <span>" + escapeHtml(formatFocalLength(_0x11d4dc.camera.focalLength) + "mm · " + _0x11d4dc.shotSize) + "</span>\n        </span>\n      </button>").join("");
  const _0x60dd63 = escapeHtml(t("storyboard3d.editor.addShot"));
  const _0x1fc8ea = escapeHtml(t("storyboard3d.editor.addShotDescription"));
  return "" + _0x2b253b + _0x5bb7d7 + "<button type=\"button\" class=\"storyboard-3d-shot-add-card\" data-storyboard-3d-action=\"add-shot\" aria-label=\"" + _0x60dd63 + "\" title=\"" + _0x1fc8ea + "\">" + renderStoryboard3DControlIcon("camera") + "<strong>" + _0x60dd63 + "</strong></button>";
}
function renderShotTimelineDrawerHandle(_0x505f01, _0x5d4584) {
  const _0x5ce1df = _0x505f01 ? "拖拽调整关键帧区域高度，点击收起" : "向上拖拽调整关键帧区域高度，点击展开";
  return "<button type=\"button\" class=\"storyboard-3d-timeline-drawer-handle " + (_0x505f01 ? "is-open" : "") + "\" data-storyboard-3d-action=\"timeline-toggle-drawer\" data-storyboard-3d-timeline-resize-handle role=\"separator\" aria-orientation=\"horizontal\" aria-valuemin=\"120\" aria-valuemax=\"720\" aria-valuenow=\"" + _0x5d4584 + "\" aria-expanded=\"" + _0x505f01 + "\" aria-label=\"" + _0x5ce1df + "\">\n    <span class=\"storyboard-3d-timeline-drawer-grip\" aria-hidden=\"true\"></span>\n  </button>";
}
function formatFocalLength(_0x42e6c) {
  const _0xce11b7 = Number(_0x42e6c);
  if (!Number.isFinite(_0xce11b7)) {
    return "35";
  }
  const _0x231896 = Math.round(_0xce11b7 * 10) / 10;
  if (Number.isInteger(_0x231896)) {
    return String(_0x231896);
  } else {
    return _0x231896.toFixed(1);
  }
}
function resolveStoryboard3DFocalPresetIndex(_0x1a3637) {
  const _0x540546 = Number(_0x1a3637);
  if (!Number.isFinite(_0x540546)) {
    return STORYBOARD_3D_FOCAL_LENGTH_PRESETS.indexOf(35);
  }
  return STORYBOARD_3D_FOCAL_LENGTH_PRESETS.reduce((_0x3a8bda, _0x26727c, _0x1766a8) => Math.abs(_0x26727c - _0x540546) < Math.abs(STORYBOARD_3D_FOCAL_LENGTH_PRESETS[_0x3a8bda] - _0x540546) ? _0x1766a8 : _0x3a8bda, 0);
}
function getStoryboard3DFocalPreset(_0x2571ef) {
  const _0x540d27 = Math.max(0, Math.min(STORYBOARD_3D_FOCAL_LENGTH_PRESETS.length - 1, Math.round(Number(_0x2571ef) || 0)));
  return STORYBOARD_3D_FOCAL_LENGTH_PRESETS[_0x540d27];
}
function renderStoryboard3DFocalControl(_0x55d006, _0x23830e) {
  if (!_0x55d006) {
    return "";
  }
  const storyboard3DFocalPresetIndex = resolveStoryboard3DFocalPresetIndex(_0x23830e);
  const _0x33be94 = STORYBOARD_3D_FOCAL_LENGTH_PRESETS[storyboard3DFocalPresetIndex];
  const _0x43a329 = _0x55d006?.background?.lockedCamera === true;
  const _0x333f17 = _0x43a329 ? "背景机位已锁定，请先解除锁定再调整视口焦距" : "拖动调整视口焦距；添加摄像机时才会保存";
  const _0x900d72 = [...STORYBOARD_3D_FOCAL_LENGTH_PRESETS].reverse().map(_0x5c2c70 => {
    const _0x3f1135 = _0x5c2c70 === _0x33be94 ? " is-active" : "";
    if (_0x5c2c70 === 35) {
      return "<button type=\"button\" class=\"storyboard-3d-focal-tick is-default" + _0x3f1135 + "\" data-storyboard-3d-action=\"reset-focal-length\" data-focal-length=\"35\" aria-label=\"恢复默认焦距 35mm\"><span aria-hidden=\"true\">35</span><small aria-hidden=\"true\">默认</small></button>";
    } else {
      return "<span class=\"storyboard-3d-focal-tick" + _0x3f1135 + "\" data-focal-length=\"" + _0x5c2c70 + "\" aria-hidden=\"true\">" + _0x5c2c70 + "</span>";
    }
  }).join("");
  return "<div class=\"storyboard-3d-focal-control\" title=\"" + _0x333f17 + "\">\n    <span class=\"storyboard-3d-focal-value\">焦距 <output data-storyboard-3d-focal-output>" + _0x33be94 + "mm</output></span>\n    <span class=\"storyboard-3d-focal-slider-wrap\">\n      <input type=\"range\" min=\"0\" max=\"" + (STORYBOARD_3D_FOCAL_LENGTH_PRESETS.length - 1) + "\" step=\"1\" value=\"" + storyboard3DFocalPresetIndex + "\" data-storyboard-3d-focal-slider aria-label=\"镜头焦距\" aria-valuetext=\"" + _0x33be94 + "mm\" " + (_0x43a329 ? "disabled" : "") + ">\n      <span class=\"storyboard-3d-focal-ticks\">" + _0x900d72 + "</span>\n    </span>\n  </div>";
}
function createLocalId(_0x575002) {
  const crypto = globalThis.crypto;
  if (typeof crypto?.randomUUID === "function") {
    return _0x575002 + "-" + crypto.randomUUID();
  }
  return _0x575002 + "-" + Date.now().toString(36) + "-" + Math.random().toString(36).slice(2, 9);
}
function renderVectorInputs(_0x297d2b, _0x1d8080, _0x172f96 = []) {
  const _0x327ba2 = _0x1d8080 === "rotation";
  return ["x", "y", "z"].map((_0x184df3, _0x5efd50) => "<label><span>" + _0x184df3.toUpperCase() + (_0x327ba2 ? "°" : "") + "</span><input type=\"number\" step=\"" + (_0x327ba2 ? "1" : "0.01") + "\" value=\"" + escapeHtml((_0x327ba2 ? Number(_0x172f96[_0x5efd50] || 0) * 180 / Math.PI : Number(_0x172f96[_0x5efd50] || 0)).toFixed(_0x327ba2 ? 1 : 2)) + "\" data-storyboard-3d-transform-input data-object-id=\"" + escapeHtml(_0x297d2b) + "\" data-transform-field=\"" + _0x1d8080 + "\" data-transform-axis=\"" + _0x5efd50 + "\"></label>").join("");
}
function renderSelectedObjectInspector(_0x46d1d9, _0xe8b3b2 = "Head", _0x1faea4 = null, _0xca506a = [], _0xb101a5 = null) {
  if (!_0x46d1d9) {
    return "<section class=\"storyboard-3d-inspector-card is-muted\">\n      <small>" + escapeHtml(t("storyboard3d.editor.selection")) + "</small>\n      <strong>" + escapeHtml(t("storyboard3d.editor.noSelection")) + "</strong>\n      <p>" + escapeHtml(t("storyboard3d.editor.noSelectionDescription")) + "</p>\n    </section>";
  }
  const storyboard3DObjectTransformCapabilities = getStoryboard3DObjectTransformCapabilities(_0x46d1d9);
  const _0x2152e6 = {
    position: "位置",
    rotation: "旋转",
    scale: "缩放"
  };
  const _0x22890e = storyboard3DObjectTransformCapabilities.fields.length > 0 ? storyboard3DObjectTransformCapabilities.fields.map(_0x2b49f6 => "<div class=\"storyboard-3d-transform-group\"><strong>" + _0x2152e6[_0x2b49f6] + "</strong><div>" + renderVectorInputs(_0x46d1d9.id, _0x2b49f6, _0x46d1d9.transform?.[_0x2b49f6]) + "</div></div>").join("") : "<p class=\"storyboard-3d-transform-unavailable\">该对象没有可生效的空间变换；请编辑下方对象参数。</p>";
  return "<section class=\"storyboard-3d-inspector-card storyboard-3d-object-inspector\">\n    <small>当前选择 · " + escapeHtml(_0x46d1d9.type) + "</small>\n    <input class=\"storyboard-3d-object-name-input\" value=\"" + escapeHtml(_0x46d1d9.name) + "\" maxlength=\"120\" data-storyboard-3d-object-name data-object-id=\"" + escapeHtml(_0x46d1d9.id) + "\" aria-label=\"对象名称\">\n    <label class=\"storyboard-3d-object-parent\"><span>所属分组</span><select data-storyboard-3d-object-parent data-object-id=\"" + escapeHtml(_0x46d1d9.id) + "\"><option value=\"\">无分组</option>" + _0xca506a.filter(_0x5e9c1e => _0x5e9c1e.id !== _0x46d1d9.id).map(_0x8d525f => "<option value=\"" + escapeHtml(_0x8d525f.id) + "\" " + (_0x46d1d9.parentId === _0x8d525f.id ? "selected" : "") + ">" + escapeHtml(_0x8d525f.name) + "</option>").join("") + "</select></label>\n    " + _0x22890e + "\n    " + (_0x46d1d9.type === "prop" ? renderPropControls(_0x46d1d9, _0x1faea4) : "") + "\n    " + (_0x46d1d9.type === "character" ? renderCharacterControls(_0x46d1d9, _0xe8b3b2, _0xb101a5) : "") + "\n    " + (_0x46d1d9.type === "light" ? renderLightControls(_0x46d1d9) : "") + "\n    " + (_0x46d1d9.type === "camera" ? renderCameraControls(_0x46d1d9) : "") + "\n    <div class=\"storyboard-3d-object-actions\">\n      " + (_0x46d1d9.type === "group" ? "<button type=\"button\" data-storyboard-3d-action=\"ungroup-object\" data-object-id=\"" + escapeHtml(_0x46d1d9.id) + "\">解除分组</button>" : "") + "\n      <button type=\"button\" data-storyboard-3d-action=\"duplicate-object\" data-object-id=\"" + escapeHtml(_0x46d1d9.id) + "\">复制</button>\n      <button type=\"button\" data-storyboard-3d-action=\"delete-object\" data-object-id=\"" + escapeHtml(_0x46d1d9.id) + "\">删除</button>\n    </div>\n  </section>";
}
function renderCameraControls(_0x43dcde) {
  return "<div class=\"storyboard-3d-character-controls storyboard-3d-camera-controls\">\n    <label><span>焦距 mm</span><input type=\"number\" min=\"1\" max=\"200\" step=\"1\" value=\"" + escapeHtml(_0x43dcde.focalLength ?? 35) + "\" data-storyboard-3d-camera-field=\"focalLength\" data-object-id=\"" + escapeHtml(_0x43dcde.id) + "\"></label>\n    <label><span>宽高比</span><input type=\"text\" value=\"" + escapeHtml(_0x43dcde.aspectRatio || "16:9") + "\" data-storyboard-3d-camera-field=\"aspectRatio\" data-object-id=\"" + escapeHtml(_0x43dcde.id) + "\"></label>\n    <label><span>近裁剪面</span><input type=\"number\" min=\"0.001\" step=\"0.01\" value=\"" + escapeHtml(_0x43dcde.near ?? 0.1) + "\" data-storyboard-3d-camera-field=\"near\" data-object-id=\"" + escapeHtml(_0x43dcde.id) + "\"></label>\n    <label><span>远裁剪面</span><input type=\"number\" min=\"1\" step=\"1\" value=\"" + escapeHtml(_0x43dcde.far ?? 1000) + "\" data-storyboard-3d-camera-field=\"far\" data-object-id=\"" + escapeHtml(_0x43dcde.id) + "\"></label>\n    <p>该摄像机与对应 Shot 一对一绑定；移动、旋转和焦距修改会同步到镜头与摄像机关键帧。</p>\n  </div>";
}
function renderPropControls(_0x3d12da, _0x403a22) {
  const assetRecord = _0x403a22?.assetRecord;
  return "<div class=\"storyboard-3d-character-controls storyboard-3d-prop-controls\">\n    <label><span>分类</span><input type=\"text\" value=\"" + escapeHtml(_0x403a22?.category || "道具") + "\" readonly></label>\n    " + (assetRecord ? "<label><span>格式 / 三角面</span><input type=\"text\" value=\"" + escapeHtml(assetRecord.sourceFormat.toUpperCase() + " · " + assetRecord.triangleCount) + "\" readonly></label>" : "") + "\n    <label><span>色调覆盖</span><input type=\"color\" value=\"" + escapeHtml(_0x3d12da.tint || "#ffffff") + "\" data-storyboard-3d-prop-field=\"tint\" data-object-id=\"" + escapeHtml(_0x3d12da.id) + "\"></label>\n    <label class=\"is-check\"><input type=\"checkbox\" data-storyboard-3d-prop-field=\"castShadow\" data-object-id=\"" + escapeHtml(_0x3d12da.id) + "\" " + (_0x3d12da.castShadow !== false ? "checked" : "") + ">投射阴影</label>\n    <label class=\"is-check\"><input type=\"checkbox\" data-storyboard-3d-prop-field=\"receiveShadow\" data-object-id=\"" + escapeHtml(_0x3d12da.id) + "\" " + (_0x3d12da.receiveShadow !== false ? "checked" : "") + ">接收阴影</label>\n  </div>";
}
function renderSelectOptions(_0x1f58e2, _0x102735) {
  return _0x1f58e2.map(_0x5cdb7a => "<option value=\"" + escapeHtml(_0x5cdb7a.id) + "\" " + (_0x5cdb7a.id === _0x102735 ? "selected" : "") + ">" + escapeHtml(_0x5cdb7a.name) + "</option>").join("");
}
const STORYBOARD_3D_EDITABLE_BONES = Object.freeze([["Head", "头部"], ["spine_02", "胸腔"], ["pelvis", "骨盆"], ["hand_l", "左手"], ["hand_r", "右手"], ["lowerarm_l", "左肘"], ["lowerarm_r", "右肘"], ["foot_l", "左脚"], ["foot_r", "右脚"], ["calf_l", "左膝"], ["calf_r", "右膝"]]);
const STORYBOARD_3D_INSPECTOR_MIN_WIDTH = 280;
const STORYBOARD_3D_INSPECTOR_MAX_WIDTH = 560;
const STORYBOARD_3D_VIEWPORT_MIN_WIDTH = 420;
const STORYBOARD_3D_INSPECTOR_SPLITTER_WIDTH = 14;
const STORYBOARD_3D_RIGHT_SIDEBAR_MIN_WIDTH = 360;
const STORYBOARD_3D_RIGHT_SIDEBAR_MAX_WIDTH = 1800;
const STORYBOARD_3D_RIGHT_SIDEBAR_VIEWPORT_MIN_WIDTH = 280;
const STORYBOARD_3D_TIMELINE_MIN_HEIGHT = 220;
const STORYBOARD_3D_TIMELINE_MAX_HEIGHT = 720;
const STORYBOARD_3D_TIMELINE_DEFAULT_HEIGHT = 340;
const STORYBOARD_3D_VIEWPORT_MIN_HEIGHT = 160;
export function normalizeStoryboard3DInspectorWidth(_0x1351a0, _0x3a432d = 1200) {
  const _0x3f9020 = Number(_0x3a432d);
  const _0x142e45 = Number.isFinite(_0x3f9020) ? _0x3f9020 - STORYBOARD_3D_VIEWPORT_MIN_WIDTH - STORYBOARD_3D_INSPECTOR_SPLITTER_WIDTH : STORYBOARD_3D_INSPECTOR_MAX_WIDTH;
  const _0x270fab = Math.max(STORYBOARD_3D_INSPECTOR_MIN_WIDTH, Math.min(STORYBOARD_3D_INSPECTOR_MAX_WIDTH, _0x142e45));
  const _0x5bacba = Number(_0x1351a0);
  const _0x149491 = Math.min(360, _0x270fab);
  return Math.round(Math.max(STORYBOARD_3D_INSPECTOR_MIN_WIDTH, Math.min(_0x270fab, Number.isFinite(_0x5bacba) ? _0x5bacba : _0x149491)));
}
export function resolveStoryboard3DViewportCenterPosition(_0x266c9b) {
  const target = _0x266c9b?.target;
  const _0x3f3dc8 = Array.isArray(target) ? Number(target[0]) : Number(target?.x);
  const _0x225af9 = Array.isArray(target) ? Number(target[2]) : Number(target?.z);
  return [Number.isFinite(_0x3f3dc8) ? _0x3f3dc8 : 0, 0, Number.isFinite(_0x225af9) ? _0x225af9 : 0];
}
export function normalizeStoryboard3DRightSidebarWidth(_0x4783c4, _0x47ceeb = 1440, _0x386054 = "assets") {
  const _0x434687 = Number(_0x47ceeb);
  const _0x16973a = Number.isFinite(_0x434687) ? _0x434687 - STORYBOARD_3D_RIGHT_SIDEBAR_VIEWPORT_MIN_WIDTH : STORYBOARD_3D_RIGHT_SIDEBAR_MAX_WIDTH;
  const _0x5a6066 = Math.max(STORYBOARD_3D_RIGHT_SIDEBAR_MIN_WIDTH, Math.min(STORYBOARD_3D_RIGHT_SIDEBAR_MAX_WIDTH, _0x16973a));
  const _0x594d11 = _0x4783c4 == null ? Number.NaN : Number(_0x4783c4);
  const _0x43c46f = _0x386054 !== "assets";
  const _0x5a519a = Math.min(_0x43c46f ? 480 : 960, Math.max(STORYBOARD_3D_RIGHT_SIDEBAR_MIN_WIDTH, Number.isFinite(_0x434687) ? _0x434687 * (_0x43c46f ? 0.21 : 0.42) : _0x43c46f ? 360 : 720));
  return Math.round(Math.max(STORYBOARD_3D_RIGHT_SIDEBAR_MIN_WIDTH, Math.min(_0x5a6066, Number.isFinite(_0x594d11) ? _0x594d11 : _0x5a519a)));
}
export function normalizeStoryboard3DTimelineHeight(_0x256bf1, _0x46cf0b = 900) {
  const _0x66376c = Number(_0x46cf0b);
  const _0x10b4e7 = Number.isFinite(_0x66376c) ? Math.min(STORYBOARD_3D_TIMELINE_MIN_HEIGHT, Math.max(120, _0x66376c - STORYBOARD_3D_VIEWPORT_MIN_HEIGHT)) : STORYBOARD_3D_TIMELINE_MIN_HEIGHT;
  const _0x393893 = Number.isFinite(_0x66376c) ? _0x66376c - STORYBOARD_3D_VIEWPORT_MIN_HEIGHT : STORYBOARD_3D_TIMELINE_MAX_HEIGHT;
  const _0x2eafe5 = Math.max(_0x10b4e7, Math.min(STORYBOARD_3D_TIMELINE_MAX_HEIGHT, _0x393893));
  const _0x777c51 = _0x256bf1 == null ? Number.NaN : Number(_0x256bf1);
  const _0x5af6dd = Math.min(STORYBOARD_3D_TIMELINE_DEFAULT_HEIGHT, _0x2eafe5);
  return Math.round(Math.max(_0x10b4e7, Math.min(_0x2eafe5, Number.isFinite(_0x777c51) ? _0x777c51 : _0x5af6dd)));
}
function getCharacterPoseStatusText(response_b0a470 = {}) {
  if (response_b0a470.status === "running") {
    return "正在本地识别“" + (response_b0a470.fileName || "参考图") + "”…";
  }
  if (response_b0a470.status === "error") {
    return response_b0a470.error || "姿势识别失败。";
  }
  if (response_b0a470.status === "success") {
    const _0x40cce1 = Math.round((Number(response_b0a470.confidence) || 0) * 100);
    const _0xce2a63 = response_b0a470.warningCount > 0 ? " · 部分遮挡关节已跳过" : "";
    return "已应用 " + (Number(response_b0a470.boneCount) || 0) + " 个骨骼 · 置信度 " + _0x40cce1 + "%" + _0xce2a63;
  }
  return "支持单人全身 JPG、PNG、WebP；图片仅在本机处理。";
}
function reconcileCharacterPoseState(_0x4ff658, _0x543b23) {
  if (_0x543b23?.status === "success" && _0x543b23.poseSignature !== createStoryboard3DBoneOverridesSignature(_0x4ff658?.boneOverrides)) {
    return {
      status: "idle",
      objectId: String(_0x4ff658?.id || "")
    };
  }
  return _0x543b23;
}
function renderCharacterControls(_0x49cec9, _0x363e43 = "Head", _0x282543 = null) {
  const _0x513459 = STORYBOARD_3D_ACTIONS.find(_0x22e521 => _0x22e521.id === _0x49cec9.actionId) || STORYBOARD_3D_ACTIONS[0];
  const _0x3d9fdd = quaternionToStoryboard3DEuler(_0x49cec9.boneOverrides?.[_0x363e43]);
  const response_2423c2 = _0x282543 || {
    status: "idle"
  };
  const _0x5b4d8d = response_2423c2.status === "running";
  const _0x2732e4 = Object.keys(_0x49cec9.boneOverrides || {}).length > 0;
  return "<div class=\"storyboard-3d-character-controls\">\n    <label><span>人偶外观</span><select data-storyboard-3d-character-field=\"characterStyle\" data-object-id=\"" + escapeHtml(_0x49cec9.id) + "\"><option value=\"articulated\" " + (_0x49cec9.characterStyle !== "anatomical" ? "selected" : "") + ">关节预演人偶</option><option value=\"anatomical\" " + (_0x49cec9.characterStyle === "anatomical" ? "selected" : "") + ">人体模型</option></select></label>\n    <label><span>体型</span><select data-storyboard-3d-character-field=\"bodyPresetId\" data-object-id=\"" + escapeHtml(_0x49cec9.id) + "\">" + renderSelectOptions(STORYBOARD_3D_BODY_PRESETS, _0x49cec9.bodyPresetId) + "</select></label>\n    <label><span>动作</span><select data-storyboard-3d-character-field=\"actionId\" data-object-id=\"" + escapeHtml(_0x49cec9.id) + "\">" + renderSelectOptions(STORYBOARD_3D_ACTIONS, _0x49cec9.actionId) + "</select></label>\n    <label><span>左手</span><select data-storyboard-3d-character-field=\"leftHandPoseId\" data-object-id=\"" + escapeHtml(_0x49cec9.id) + "\">" + renderSelectOptions(STORYBOARD_3D_HAND_POSES, _0x49cec9.leftHandPoseId) + "</select></label>\n    <label><span>右手</span><select data-storyboard-3d-character-field=\"rightHandPoseId\" data-object-id=\"" + escapeHtml(_0x49cec9.id) + "\">" + renderSelectOptions(STORYBOARD_3D_HAND_POSES, _0x49cec9.rightHandPoseId) + "</select></label>\n    <label><span>发型</span><input type=\"text\" maxlength=\"80\" value=\"" + escapeHtml(_0x49cec9.hairId || "") + "\" placeholder=\"默认\" data-storyboard-3d-character-field=\"hairId\" data-object-id=\"" + escapeHtml(_0x49cec9.id) + "\"></label>\n    <label class=\"is-wide\"><span>附件 ID（逗号分隔）</span><input type=\"text\" maxlength=\"500\" value=\"" + escapeHtml((_0x49cec9.attachmentIds || []).join(", ")) + "\" placeholder=\"hat-01, bag-02\" data-storyboard-3d-character-attachments data-object-id=\"" + escapeHtml(_0x49cec9.id) + "\"></label>\n    <label class=\"is-wide\"><span>动作时间 " + Number(_0x49cec9.actionTime || 0).toFixed(2) + "s</span><input type=\"range\" min=\"0\" max=\"" + escapeHtml(_0x513459.duration || 1) + "\" step=\"0.01\" value=\"" + escapeHtml(_0x49cec9.actionTime || 0) + "\" data-storyboard-3d-character-time data-object-id=\"" + escapeHtml(_0x49cec9.id) + "\"></label>\n    <button type=\"button\" data-storyboard-3d-action=\"toggle-character-play\" data-object-id=\"" + escapeHtml(_0x49cec9.id) + "\">" + (_0x49cec9.actionPlaying ? "暂停动作" : "播放动作") + "</button>\n    <section class=\"storyboard-3d-character-pose-from-image\" data-storyboard-3d-character-pose data-object-id=\"" + escapeHtml(_0x49cec9.id) + "\" data-pose-status=\"" + escapeHtml(response_2423c2.status || "idle") + "\" data-has-pose=\"" + _0x2732e4 + "\" aria-busy=\"" + _0x5b4d8d + "\">\n      <div>\n        <strong>参考图姿势</strong>\n        <small>MediaPipe Heavy · 本地单人识别</small>\n      </div>\n      <div class=\"storyboard-3d-character-pose-actions\">\n        <button type=\"button\" class=\"is-primary\" data-storyboard-3d-action=\"extract-character-pose\" data-object-id=\"" + escapeHtml(_0x49cec9.id) + "\" " + (_0x5b4d8d ? "disabled" : "") + ">" + (_0x5b4d8d ? "识别中…" : "从图片提取姿势") + "</button>\n        <button type=\"button\" data-storyboard-3d-action=\"" + (_0x5b4d8d ? "cancel-character-pose" : "reset-character-pose") + "\" data-object-id=\"" + escapeHtml(_0x49cec9.id) + "\" " + (!_0x5b4d8d && !_0x2732e4 ? "disabled" : "") + ">" + (_0x5b4d8d ? "取消识别" : "重置骨骼") + "</button>\n      </div>\n      <p data-storyboard-3d-character-pose-status role=\"status\" aria-live=\"polite\">" + escapeHtml(getCharacterPoseStatusText(response_2423c2)) + "</p>\n    </section>\n    <div class=\"storyboard-3d-bone-editor\">\n      <label><span>骨骼微调</span><select data-storyboard-3d-bone-select data-object-id=\"" + escapeHtml(_0x49cec9.id) + "\">" + STORYBOARD_3D_EDITABLE_BONES.map(([_0x5974c3, _0x2c5304]) => "<option value=\"" + _0x5974c3 + "\" " + (_0x5974c3 === _0x363e43 ? "selected" : "") + ">" + _0x2c5304 + "</option>").join("") + "</select></label>\n      <div>" + ["x", "y", "z"].map(_0x5a3d9d => "<label><span>" + _0x5a3d9d.toUpperCase() + "°</span><input type=\"number\" min=\"-180\" max=\"180\" step=\"1\" value=\"" + escapeHtml(Math.round((_0x3d9fdd[_0x5a3d9d] || 0) * 180 / Math.PI)) + "\" data-storyboard-3d-bone-axis=\"" + _0x5a3d9d + "\" data-bone-name=\"" + escapeHtml(_0x363e43) + "\" data-object-id=\"" + escapeHtml(_0x49cec9.id) + "\"></label>").join("") + "</div>\n    </div>\n  </div>";
}
function renderLightControls(_0x2ac24d) {
  return "<div class=\"storyboard-3d-character-controls storyboard-3d-light-controls\">\n    <label><span>类型</span><select data-storyboard-3d-light-field=\"lightType\" data-object-id=\"" + escapeHtml(_0x2ac24d.id) + "\">\n      " + ["ambient", "directional", "point", "spot"].map(_0x189183 => "<option value=\"" + _0x189183 + "\" " + (_0x2ac24d.lightType === _0x189183 ? "selected" : "") + ">" + _0x189183 + "</option>").join("") + "\n    </select></label>\n    <label><span>强度</span><input type=\"number\" min=\"0\" max=\"100\" step=\"0.1\" value=\"" + escapeHtml(_0x2ac24d.intensity ?? 1) + "\" data-storyboard-3d-light-field=\"intensity\" data-object-id=\"" + escapeHtml(_0x2ac24d.id) + "\"></label>\n    <label><span>颜色</span><input type=\"color\" value=\"" + escapeHtml(_0x2ac24d.color || "#ffffff") + "\" data-storyboard-3d-light-field=\"color\" data-object-id=\"" + escapeHtml(_0x2ac24d.id) + "\"></label>\n    <label><span>衰减距离</span><input type=\"number\" min=\"0\" max=\"10000\" step=\"0.1\" value=\"" + escapeHtml(_0x2ac24d.distance ?? 0) + "\" data-storyboard-3d-light-field=\"distance\" data-object-id=\"" + escapeHtml(_0x2ac24d.id) + "\"></label>\n    <label><span>衰减系数</span><input type=\"number\" min=\"0\" max=\"10\" step=\"0.1\" value=\"" + escapeHtml(_0x2ac24d.decay ?? 2) + "\" data-storyboard-3d-light-field=\"decay\" data-object-id=\"" + escapeHtml(_0x2ac24d.id) + "\"></label>\n    <label><span>聚光角度°</span><input type=\"number\" min=\"1\" max=\"179\" step=\"1\" value=\"" + escapeHtml(Math.round((_0x2ac24d.angle ?? Math.PI / 6) * 180 / Math.PI)) + "\" data-storyboard-3d-light-field=\"angleDegrees\" data-object-id=\"" + escapeHtml(_0x2ac24d.id) + "\"></label>\n    <label class=\"is-check\"><input type=\"checkbox\" data-storyboard-3d-light-field=\"castShadow\" data-object-id=\"" + escapeHtml(_0x2ac24d.id) + "\" " + (_0x2ac24d.castShadow === true ? "checked" : "") + ">投射阴影</label>\n  </div>";
}
function renderBackgroundCalibrationGuide(_0x276c23) {
  const storyboard3DBackgroundCalibration = normalizeStoryboard3DBackgroundCalibration(_0x276c23);
  if (!storyboard3DBackgroundCalibration.imageUrl) {
    return "";
  }
  const storyboard3DBackgroundGuideGeometry = computeStoryboard3DBackgroundGuideGeometry(storyboard3DBackgroundCalibration);
  const [_0x1f913a, _0x10aabe] = storyboard3DBackgroundGuideGeometry.vanishingPoint;
  const _0x42fb15 = Math.round(storyboard3DBackgroundCalibration.calibrationConfidence * 100);
  return "<div class=\"storyboard-3d-background-calibration-guide\" aria-hidden=\"true\">\n    <svg viewBox=\"0 0 1000 1000\" preserveAspectRatio=\"none\">\n      <polygon class=\"storyboard-3d-background-ground-region\" data-storyboard-3d-background-ground-region points=\"" + storyboard3DBackgroundGuideGeometry.groundPoints + "\"></polygon>\n      <line class=\"storyboard-3d-background-axis\" data-storyboard-3d-background-axis-left x1=\"" + _0x1f913a + "\" y1=\"" + _0x10aabe + "\" x2=\"0\" y2=\"1000\"></line>\n      <line class=\"storyboard-3d-background-axis\" data-storyboard-3d-background-axis-right x1=\"" + _0x1f913a + "\" y1=\"" + _0x10aabe + "\" x2=\"1000\" y2=\"1000\"></line>\n      <line class=\"storyboard-3d-background-horizon\" data-storyboard-3d-background-horizon-line x1=\"0\" y1=\"" + storyboard3DBackgroundGuideGeometry.leftY + "\" x2=\"1000\" y2=\"" + storyboard3DBackgroundGuideGeometry.rightY + "\"></line>\n      <line class=\"storyboard-3d-background-horizon-hit\" data-storyboard-3d-background-horizon-line data-storyboard-3d-background-drag=\"horizon\" x1=\"0\" y1=\"" + storyboard3DBackgroundGuideGeometry.leftY + "\" x2=\"1000\" y2=\"" + storyboard3DBackgroundGuideGeometry.rightY + "\"></line>\n      <circle class=\"storyboard-3d-background-vanishing-point\" data-storyboard-3d-background-vanishing-point cx=\"" + _0x1f913a + "\" cy=\"" + _0x10aabe + "\" r=\"9\"></circle>\n      <circle class=\"storyboard-3d-background-vanishing-point-hit\" data-storyboard-3d-background-vanishing-point data-storyboard-3d-background-drag=\"vanishing-point\" cx=\"" + _0x1f913a + "\" cy=\"" + _0x10aabe + "\" r=\"24\"></circle>\n    </svg>\n    <span data-storyboard-3d-background-guide-status>拖动青线或黄点调整 · " + _0x42fb15 + "%</span>\n  </div>";
}
function renderSceneControls(_0x326553, _0xd727ac, _0x511a73 = {}, _0xf72154 = false) {
  const storyboard3DBackgroundCalibration = normalizeStoryboard3DBackgroundCalibration(_0x326553?.background);
  const _0x4b497b = Math.max(0, Math.min(1, storyboard3DBackgroundCalibration.horizonY + storyboard3DBackgroundCalibration.horizonSlope * (storyboard3DBackgroundCalibration.vanishingPoint[0] - 0.5)));
  return "<section class=\"storyboard-3d-inspector-card storyboard-3d-scene-controls\">\n    <small>场景设置</small>\n    <input class=\"storyboard-3d-scene-name-input\" type=\"text\" maxlength=\"120\" value=\"" + escapeHtml(_0x326553?.name || "") + "\" data-storyboard-3d-scene-name data-scene-id=\"" + escapeHtml(_0x326553?.id || "") + "\" aria-label=\"场景名称\">\n    <details class=\"storyboard-3d-scene-environment\" data-storyboard-3d-scene-environment " + (_0xf72154 ? "open" : "") + ">\n      <summary data-storyboard-3d-action=\"toggle-scene-environment\"><span>环境与参考背景</span><small>展开设置</small></summary>\n      <div class=\"storyboard-3d-scene-control-grid\">\n      <label><span>环境</span><select data-storyboard-3d-scene-field=\"environmentType\">\n        " + ["empty", "outdoor", "indoor", "studio"].map(_0x15e5db => "<option value=\"" + _0x15e5db + "\" " + (_0x326553?.environment?.type === _0x15e5db ? "selected" : "") + ">" + _0x15e5db + "</option>").join("") + "\n      </select></label>\n      <label class=\"is-check\"><input type=\"checkbox\" data-storyboard-3d-scene-field=\"showGrid\" " + (_0x326553?.environment?.showGrid !== false ? "checked" : "") + ">显示网格</label>\n      <label class=\"is-check\"><input type=\"checkbox\" data-storyboard-3d-scene-field=\"showOutline\" " + (_0x326553?.environment?.showOutline !== false ? "checked" : "") + ">选择描边</label>\n      <label class=\"is-check\"><input type=\"checkbox\" data-storyboard-3d-scene-field=\"enableShadows\" " + (_0x326553?.environment?.enableShadows !== false ? "checked" : "") + ">启用阴影</label>\n      <label class=\"is-wide\"><span>参考背景 URL</span><input type=\"url\" value=\"" + escapeHtml(storyboard3DBackgroundCalibration.imageUrl) + "\" placeholder=\"https://…\" data-storyboard-3d-background-field=\"imageUrl\"></label>\n      <label><span>水平 FOV</span><input type=\"number\" min=\"10\" max=\"170\" step=\"1\" value=\"" + storyboard3DBackgroundCalibration.horizontalFov + "\" data-storyboard-3d-background-field=\"horizontalFov\"></label>\n      <label><span>垂直 FOV</span><input type=\"number\" min=\"10\" max=\"170\" step=\"1\" value=\"" + (storyboard3DBackgroundCalibration.verticalFov || 40) + "\" data-storyboard-3d-background-field=\"verticalFov\"></label>\n      <label><span>地平线</span><input type=\"number\" min=\"0\" max=\"1\" step=\"0.01\" value=\"" + storyboard3DBackgroundCalibration.horizonY + "\" data-storyboard-3d-background-field=\"horizonY\"></label>\n      <label><span>地平线倾斜</span><input type=\"number\" min=\"-1\" max=\"1\" step=\"0.01\" value=\"" + storyboard3DBackgroundCalibration.horizonSlope + "\" data-storyboard-3d-background-field=\"horizonSlope\"></label>\n      <label><span>相机高度 m</span><input type=\"number\" min=\"0.2\" max=\"20\" step=\"0.1\" value=\"" + storyboard3DBackgroundCalibration.cameraHeight + "\" data-storyboard-3d-background-field=\"cameraHeight\"></label>\n      <label><span>背景缩放</span><input type=\"number\" min=\"0.1\" max=\"10\" step=\"0.1\" value=\"" + storyboard3DBackgroundCalibration.imageScale + "\" data-storyboard-3d-background-field=\"imageScale\"></label>\n      <label><span>消失点 X</span><input type=\"number\" min=\"0\" max=\"1\" step=\"0.01\" value=\"" + storyboard3DBackgroundCalibration.vanishingPoint[0] + "\" data-storyboard-3d-background-field=\"vanishingPointX\"></label>\n      <label><span>消失点 Y（自动）</span><input type=\"number\" value=\"" + _0x4b497b.toFixed(3) + "\" disabled></label>\n      <label><span>背景偏移 X</span><input type=\"number\" min=\"-2\" max=\"2\" step=\"0.01\" value=\"" + storyboard3DBackgroundCalibration.imageOffset[0] + "\" data-storyboard-3d-background-field=\"imageOffsetX\"></label>\n      <label><span>背景偏移 Y</span><input type=\"number\" min=\"-2\" max=\"2\" step=\"0.01\" value=\"" + storyboard3DBackgroundCalibration.imageOffset[1] + "\" data-storyboard-3d-background-field=\"imageOffsetY\"></label>\n      <label class=\"is-check\"><input type=\"checkbox\" data-storyboard-3d-background-lock " + (storyboard3DBackgroundCalibration.lockedCamera ? "checked" : "") + " " + (!storyboard3DBackgroundCalibration.imageUrl ? "disabled" : "") + ">锁定背景机位</label>\n      </div>\n    </details>\n    <div class=\"storyboard-3d-viewport-settings\">\n      <label><span>变换空间</span><select data-storyboard-3d-viewport-setting=\"transformSpace\"><option value=\"world\" " + (_0x511a73.transformSpace !== "local" ? "selected" : "") + ">世界</option><option value=\"local\" " + (_0x511a73.transformSpace === "local" ? "selected" : "") + ">本地</option></select></label>\n      <label class=\"is-check\"><input type=\"checkbox\" data-storyboard-3d-viewport-setting=\"groundLock\" " + (_0x511a73.groundLock ? "checked" : "") + ">地面吸附</label>\n      <label class=\"is-check\"><input type=\"checkbox\" data-storyboard-3d-viewport-setting=\"uniformScale\" " + (_0x511a73.uniformScale ? "checked" : "") + ">均匀缩放</label>\n      <label class=\"is-check\"><input type=\"checkbox\" data-storyboard-3d-viewport-setting=\"snapEnabled\" " + (_0x511a73.snapEnabled ? "checked" : "") + ">启用吸附</label>\n      <label><span>移动步长</span><input type=\"number\" min=\"0.01\" max=\"10\" step=\"0.01\" value=\"" + escapeHtml(_0x511a73.translationSnap || 0.25) + "\" data-storyboard-3d-viewport-setting=\"translationSnap\"></label>\n      <label><span>旋转步长°</span><input type=\"number\" min=\"1\" max=\"180\" step=\"1\" value=\"" + escapeHtml(Math.round((_0x511a73.rotationSnap || Math.PI / 12) * 180 / Math.PI)) + "\" data-storyboard-3d-viewport-setting=\"rotationSnapDegrees\"></label>\n      <label><span>缩放步长</span><input type=\"number\" min=\"0.01\" max=\"10\" step=\"0.01\" value=\"" + escapeHtml(_0x511a73.scaleSnap || 0.1) + "\" data-storyboard-3d-viewport-setting=\"scaleSnap\"></label>\n    </div>\n    <div class=\"storyboard-3d-scene-control-actions\">\n      <button type=\"button\" data-storyboard-3d-action=\"add-light\">添加灯光</button>\n      <button type=\"button\" data-storyboard-3d-action=\"upload-background\">上传背景</button>\n      <button type=\"button\" data-storyboard-3d-action=\"analyze-background\" " + (storyboard3DBackgroundCalibration.binaryAssetId ? "" : "disabled") + ">重新自动匹配</button>\n      <button type=\"button\" data-storyboard-3d-action=\"clear-background\" " + (storyboard3DBackgroundCalibration.imageUrl ? "" : "disabled") + ">清除背景</button>\n      <small>" + (storyboard3DBackgroundCalibration.lockedCamera ? "已锁定 " + escapeHtml(formatFocalLength(_0xd727ac?.camera?.focalLength) + "mm") + " · 匹配度 " + Math.round(storyboard3DBackgroundCalibration.calibrationConfidence * 100) + "%" : "调整地平线、消失点和相机高度后再锁定") + "</small>\n    </div>\n  </section>";
}
function renderNavigationSettings(_0x2f3472, {
  open = false,
  viewportSettings = {}
} = {}) {
  const unity = STORYBOARD_3D_NAVIGATION_PRESETS[_0x2f3472.preset] || STORYBOARD_3D_NAVIGATION_PRESETS.unity;
  const _0x289d15 = Object.values(STORYBOARD_3D_NAVIGATION_PRESETS).map(_0x17ed54 => "<label class=\"storyboard-3d-navigation-preset " + (_0x17ed54.id === unity.id ? "is-active" : "") + "\">\n      <input type=\"radio\" name=\"storyboard-3d-navigation-preset\" value=\"" + escapeHtml(_0x17ed54.id) + "\" data-storyboard-3d-navigation-preset " + (_0x17ed54.id === unity.id ? "checked" : "") + ">\n      <strong>" + escapeHtml(_0x17ed54.label) + "</strong>\n      <span>" + escapeHtml(_0x17ed54.summary) + "</span>\n    </label>").join("");
  const _0x56eb1d = (_0x23d709, _0x1c6f4d) => "<label class=\"storyboard-3d-navigation-slider\">\n    <span>" + escapeHtml(_0x1c6f4d) + " <output data-storyboard-3d-navigation-output=\"" + _0x23d709 + "\">" + Number(_0x2f3472[_0x23d709]).toFixed(2) + "×</output></span>\n    <input type=\"range\" min=\"0.2\" max=\"3\" step=\"0.05\" value=\"" + escapeHtml(_0x2f3472[_0x23d709]) + "\" data-storyboard-3d-navigation-setting=\"" + _0x23d709 + "\">\n  </label>";
  return "<details class=\"storyboard-3d-global-settings\" " + (open ? "open" : "") + ">\n    <summary title=\"3D 操作习惯设置 (K)\" aria-keyshortcuts=\"K\"><span aria-hidden=\"true\">⚙</span>全局设置<small data-storyboard-3d-navigation-current>" + escapeHtml(unity.label) + "</small></summary>\n    <section class=\"storyboard-3d-global-settings-panel\" aria-label=\"3D 全局操作设置\">\n      <header><div><strong>视口操作习惯</strong><span>每次只启用一套映射，设置会保存到本机。</span></div></header>\n      <div class=\"storyboard-3d-navigation-presets\">" + _0x289d15 + "</div>\n      <div class=\"storyboard-3d-navigation-tuning\">\n        " + _0x56eb1d("orbitSensitivity", "环绕灵敏度") + "\n        " + _0x56eb1d("panSensitivity", "平移灵敏度") + "\n        " + _0x56eb1d("zoomSensitivity", "缩放灵敏度") + "\n        <label><input type=\"checkbox\" data-storyboard-3d-navigation-setting=\"invertOrbitX\" " + (_0x2f3472.invertOrbitX ? "checked" : "") + ">反向环绕 X</label>\n        <label><input type=\"checkbox\" data-storyboard-3d-navigation-setting=\"invertOrbitY\" " + (_0x2f3472.invertOrbitY ? "checked" : "") + ">反向环绕 Y</label>\n        <label><input type=\"checkbox\" data-storyboard-3d-navigation-setting=\"invertWheel\" " + (_0x2f3472.invertWheel ? "checked" : "") + ">反向滚轮缩放</label>\n      </div>\n      <header><div><strong>对象变换</strong><span>吸附与变换偏好会保存到本机；地面吸附按模型可见底部对齐。</span></div></header>\n      <div class=\"storyboard-3d-viewport-settings\">\n        <label><span>变换空间</span><select data-storyboard-3d-viewport-setting=\"transformSpace\"><option value=\"world\" " + (viewportSettings.transformSpace !== "local" ? "selected" : "") + ">世界</option><option value=\"local\" " + (viewportSettings.transformSpace === "local" ? "selected" : "") + ">本地</option></select></label>\n        <label class=\"is-check\"><input type=\"checkbox\" data-storyboard-3d-viewport-setting=\"groundLock\" " + (viewportSettings.groundLock ? "checked" : "") + ">地面吸附</label>\n        <label class=\"is-check\"><input type=\"checkbox\" data-storyboard-3d-viewport-setting=\"uniformScale\" " + (viewportSettings.uniformScale ? "checked" : "") + ">均匀缩放</label>\n        <label class=\"is-check\"><input type=\"checkbox\" data-storyboard-3d-viewport-setting=\"snapEnabled\" " + (viewportSettings.snapEnabled ? "checked" : "") + ">启用步进吸附</label>\n        <label><span>移动步长</span><input type=\"number\" min=\"0.01\" max=\"10\" step=\"0.01\" value=\"" + escapeHtml(viewportSettings.translationSnap || 0.25) + "\" data-storyboard-3d-viewport-setting=\"translationSnap\"></label>\n        <label><span>旋转步长°</span><input type=\"number\" min=\"1\" max=\"180\" step=\"1\" value=\"" + escapeHtml(Math.round((viewportSettings.rotationSnap || Math.PI / 12) * 180 / Math.PI)) + "\" data-storyboard-3d-viewport-setting=\"rotationSnapDegrees\"></label>\n        <label><span>缩放步长</span><input type=\"number\" min=\"0.01\" max=\"10\" step=\"0.01\" value=\"" + escapeHtml(viewportSettings.scaleSnap || 0.1) + "\" data-storyboard-3d-viewport-setting=\"scaleSnap\"></label>\n      </div>\n    </section>\n  </details>";
}
const STORYBOARD_3D_TOOL_LABELS = Object.freeze({
  select: "选择 / 框选",
  move: "移动",
  rotate: "旋转",
  scale: "缩放"
});
const STORYBOARD_3D_SELECT_MOVE_TOOLS = new Set(["select", "move"]);
function renderStoryboard3DControlIcon(_0x3b0e6d) {
  const _0x219e00 = {
    select: "<path d=\"M5 3.5 16.5 12l-5.1 1.2L9.2 19 5 3.5Z\"/><path d=\"M18 5h2v2M20 17v2h-2M6 19H4v-2\"/>",
    move: "<path d=\"M12 3v18M3 12h18\"/><path d=\"m12 3-2.5 2.5M12 3l2.5 2.5M21 12l-2.5-2.5M21 12l-2.5 2.5M12 21l-2.5-2.5M12 21l2.5-2.5M3 12l2.5-2.5M3 12l2.5 2.5\"/>",
    rotate: "<path d=\"M19 10a7.5 7.5 0 1 0 .2 4.7\"/><path d=\"m15 5 4.8.2L19.5 10\"/>",
    scale: "<path d=\"M5 9V5h4M15 5h4v4M19 15v4h-4M9 19H5v-4\"/><path d=\"m9 9-4-4m10 4 4-4m-4 10 4 4M9 15l-4 4\"/>",
    camera: "<rect x=\"3\" y=\"7\" width=\"14\" height=\"11\" rx=\"2\"/><path d=\"m17 10 4-2v9l-4-2\"/><circle cx=\"10\" cy=\"12.5\" r=\"2.5\"/>",
    eye: "<path d=\"M2.5 12s3.5-6 9.5-6 9.5 6 9.5 6-3.5 6-9.5 6-9.5-6-9.5-6Z\"/><circle cx=\"12\" cy=\"12\" r=\"2.7\"/>",
    eyeOff: "<path d=\"M3 3l18 18M10.6 6.1A10.7 10.7 0 0 1 12 6c6 0 9.5 6 9.5 6a15.7 15.7 0 0 1-2.7 3.3M6.2 6.3C3.8 8 2.5 12 2.5 12s3.5 6 9.5 6c1.1 0 2.1-.2 3-.5M9.9 9.8a3 3 0 0 0 4.2 4.2\"/>",
    lock: "<rect x=\"5\" y=\"10\" width=\"14\" height=\"10\" rx=\"2\"/><path d=\"M8 10V7a4 4 0 0 1 8 0v3M12 14v2\"/>",
    unlock: "<rect x=\"5\" y=\"10\" width=\"14\" height=\"10\" rx=\"2\"/><path d=\"M8 10V7a4 4 0 0 1 7.5-2M12 14v2\"/>",
    light: "<circle cx=\"12\" cy=\"12\" r=\"3.5\"/><path d=\"M12 3v2M12 19v2M3 12h2M19 12h2M5.6 5.6 7 7M17 17l1.4 1.4M18.4 5.6 17 7M7 17l-1.4 1.4\"/>",
    background: "<rect x=\"3\" y=\"4\" width=\"18\" height=\"16\" rx=\"2\"/><circle cx=\"8\" cy=\"9\" r=\"1.5\"/><path d=\"m4.5 18 5-5 3.5 3 2.5-2.5 4 4\"/>",
    fly: "<path d=\"m4 12 16-7-5.5 14-2.2-5.1L7 11.7 4 12Z\"/><path d=\"m12.3 13.9 2.2-8.9\"/>",
    perspective: "<path d=\"m5 7 7-4 7 4v10l-7 4-7-4V7Z\"/><path d=\"m5 7 7 4 7-4M12 11v10\"/>",
    top: "<rect x=\"4\" y=\"4\" width=\"16\" height=\"16\" rx=\"1.5\"/><path d=\"M8 8h8v8H8z\"/>",
    front: "<rect x=\"4\" y=\"4\" width=\"16\" height=\"16\" rx=\"1.5\"/><path d=\"M8 8h8v8H8zM8 12h8\"/>",
    right: "<rect x=\"4\" y=\"4\" width=\"16\" height=\"16\" rx=\"1.5\"/><path d=\"M12 8v8M8 8h8v8H8z\"/>",
    fit: "<path d=\"M8 4H4v4M16 4h4v4M20 16v4h-4M4 16v4h4\"/><path d=\"m4 8 5-5m7 0 5 5m0 8-5 5M9 21l-5-5\"/>",
    focus: "<path d=\"M8 3H5a2 2 0 0 0-2 2v3M16 3h3a2 2 0 0 1 2 2v3M21 16v3a2 2 0 0 1-2 2h-3M8 21H5a2 2 0 0 1-2-2v-3\"/><circle cx=\"12\" cy=\"12\" r=\"3\"/>",
    transformSpace: "<path d=\"M5 19V8m0 11h11\"/><path d=\"m5 8-2 3m2-3 2 3M16 19l-3-2m3 2-3 2\"/><circle cx=\"5\" cy=\"19\" r=\"1\"/>",
    snap: "<path d=\"M6 3v8a6 6 0 0 0 12 0V3\"/><path d=\"M6 7h4M14 7h4\"/>",
    ground: "<path d=\"M3 18h18M6 14h12\"/><path d=\"M12 3v11m-4-4 4 4 4-4\"/>",
    uniform: "<rect x=\"5\" y=\"5\" width=\"14\" height=\"14\"/><path d=\"M9 5V3m6 2V3M9 21v-2m6 2v-2M5 9H3m2 6H3m18-6h-2m2 6h-2\"/>"
  };
  return "<svg class=\"storyboard-3d-control-icon\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.7\" stroke-linecap=\"round\" stroke-linejoin=\"round\" aria-hidden=\"true\" focusable=\"false\">" + (_0x219e00[_0x3b0e6d] || "") + "</svg>";
}
function renderStoryboard3DIconButton({
  action: _0x28401d,
  icon: _0x4117b5,
  label: _0x5555f2,
  shortcut = "",
  active = null,
  dataTool = "",
  dataView = "",
  dataShortcutTool = "",
  dataSetting = "",
  className = "",
  disabled = false,
  hidden = false,
  title = ""
}) {
  const _0x54a240 = ["storyboard-3d-icon-button", className, active === true ? "is-active" : ""].filter(Boolean).join(" ");
  const _0xd973fc = dataTool ? " data-tool=\"" + escapeHtml(dataTool) + "\"" : "";
  const _0x43e8b1 = dataView ? " data-view=\"" + escapeHtml(dataView) + "\"" : "";
  const _0x25bfd0 = dataShortcutTool ? " data-storyboard-3d-tool-shortcut=\"" + escapeHtml(dataShortcutTool) + "\"" : "";
  const _0x18b114 = dataSetting ? " data-storyboard-3d-viewport-setting-toggle=\"" + escapeHtml(dataSetting) + "\"" : "";
  const _0x2f599b = active === null ? "" : " aria-pressed=\"" + active + "\"";
  const _0x3f131e = disabled ? " disabled" : "";
  const _0x54db7e = hidden ? " hidden" : "";
  const _0x2a63a9 = shortcut ? "<span class=\"storyboard-3d-control-shortcut\" aria-hidden=\"true\">" + escapeHtml(shortcut) + "</span>" : "";
  const _0x24c394 = shortcut ? " aria-keyshortcuts=\"" + escapeHtml(shortcut) + "\"" : "";
  const _0x582be8 = title || (shortcut ? _0x5555f2 + " (" + shortcut + ")" : _0x5555f2);
  return "<button type=\"button\" class=\"" + _0x54a240 + "\" data-storyboard-3d-action=\"" + escapeHtml(_0x28401d) + "\"" + _0xd973fc + _0x43e8b1 + _0x25bfd0 + _0x18b114 + _0x2f599b + _0x3f131e + _0x54db7e + _0x24c394 + " aria-label=\"" + escapeHtml(_0x5555f2) + "\" title=\"" + escapeHtml(_0x582be8) + "\">" + renderStoryboard3DControlIcon(_0x4117b5) + _0x2a63a9 + "</button>";
}
function renderStoryboard3DToolButton(_0x4d0e0c, _0x5b991c, _0x1c441a) {
  const _0x19e906 = _0x4d0e0c;
  return renderStoryboard3DIconButton({
    action: "set-tool",
    icon: _0x4d0e0c,
    label: STORYBOARD_3D_TOOL_LABELS[_0x4d0e0c] || _0x4d0e0c,
    shortcut: getStoryboard3DToolShortcut(_0x1c441a, _0x19e906),
    active: _0x5b991c,
    dataTool: _0x4d0e0c,
    dataShortcutTool: _0x19e906
  });
}
function renderStoryboard3DViewportSettingButton({
  field: _0x4b98d8,
  icon: _0x2eac09,
  label: _0x1044a9,
  active: _0x31758f,
  hidden = false
}) {
  return renderStoryboard3DIconButton({
    action: "toggle-viewport-setting",
    icon: _0x2eac09,
    label: _0x1044a9,
    active: _0x31758f,
    dataSetting: _0x4b98d8,
    hidden: hidden
  });
}
function renderShotInspector(_0x45b83b, _0x13f0fe) {
  if (!_0x45b83b || !_0x13f0fe) {
    return "";
  }
  const index = _0x45b83b.shots.findIndex(_0xce5929 => _0xce5929.id === _0x13f0fe.id);
  return "<section class=\"storyboard-3d-inspector-card storyboard-3d-shot-inspector\">\n    <small>当前镜头 · " + (index + 1) + "/" + _0x45b83b.shots.length + "</small>\n    <input type=\"text\" maxlength=\"120\" value=\"" + escapeHtml(_0x13f0fe.name) + "\" data-storyboard-3d-shot-field=\"name\" data-shot-id=\"" + escapeHtml(_0x13f0fe.id) + "\" aria-label=\"镜头名称\">\n    <textarea rows=\"2\" maxlength=\"1000\" placeholder=\"镜头说明\" data-storyboard-3d-shot-field=\"description\" data-shot-id=\"" + escapeHtml(_0x13f0fe.id) + "\">" + escapeHtml(_0x13f0fe.description || "") + "</textarea>\n    <div class=\"storyboard-3d-shot-inspector-meta\"><span>" + escapeHtml(_0x13f0fe.shotSize) + "</span><span>" + escapeHtml(_0x13f0fe.shotAngle) + "</span><strong>" + escapeHtml(formatFocalLength(_0x13f0fe.camera.focalLength) + "mm") + "</strong></div>\n    <div class=\"storyboard-3d-shot-inspector-actions\">\n      <button type=\"button\" data-storyboard-3d-action=\"replace-shot-camera\" data-shot-id=\"" + escapeHtml(_0x13f0fe.id) + "\">更新当前镜头</button>\n      <button type=\"button\" data-storyboard-3d-action=\"move-shot\" data-direction=\"-1\" data-shot-id=\"" + escapeHtml(_0x13f0fe.id) + "\" " + (index <= 0 ? "disabled" : "") + ">前移</button>\n      <button type=\"button\" data-storyboard-3d-action=\"move-shot\" data-direction=\"1\" data-shot-id=\"" + escapeHtml(_0x13f0fe.id) + "\" " + (index >= _0x45b83b.shots.length - 1 ? "disabled" : "") + ">后移</button>\n      <button type=\"button\" data-storyboard-3d-action=\"duplicate-shot\" data-shot-id=\"" + escapeHtml(_0x13f0fe.id) + "\">复制</button>\n      <button type=\"button\" data-storyboard-3d-action=\"delete-shot\" data-shot-id=\"" + escapeHtml(_0x13f0fe.id) + "\">删除</button>\n    </div>\n  </section>";
}
function renderAIAssistant(response_2e04ba = {}) {
  const {
    modelId: modelId,
    provider: provider
  } = resolveStoryboard3DTextModelSelection(response_2e04ba.modelId);
  const status = response_2e04ba.status || "idle";
  const _0x35085e = ["planning", "executing", "starting", "listening", "transcribing", "stopping"].includes(status);
  const _0x4c06cc = {
    idle: "等待指令",
    planning: "正在规划安全命令…",
    ready: "计划已就绪",
    executing: "正在执行事务…",
    completed: "执行完成",
    starting: "正在启动麦克风…",
    listening: "正在聆听…",
    transcribing: "正在转写…",
    stopping: "正在结束录音…",
    error: response_2e04ba.error?.message || "执行失败"
  };
  const commands = response_2e04ba.plan?.commands || [];
  return "<section class=\"storyboard-3d-inspector-card storyboard-3d-ai-assistant\" data-storyboard-3d-ai-panel data-status=\"" + escapeHtml(status) + "\">\n    <small>AI 场景助手</small>\n    <strong>用自然语言编辑当前场景</strong>\n    <div class=\"storyboard-3d-ai-feed\" aria-live=\"polite\">\n      <div class=\"storyboard-3d-ai-message\">\n        <span>场景助手</span>\n        <p data-storyboard-3d-ai-status>" + escapeHtml(_0x4c06cc[status] || status) + "</p>\n      </div>\n      " + (commands.length ? "<ol class=\"storyboard-3d-ai-plan\">" + commands.map(_0x43a0cb => "<li><strong>" + escapeHtml(_0x43a0cb.tool) + "</strong><span>" + escapeHtml(_0x43a0cb.commandId || "") + "</span></li>").join("") + "</ol>" : "<p class=\"storyboard-3d-ai-empty\">AI 返回的计划与执行信息会显示在这里。</p>") + "\n    </div>\n    <div class=\"storyboard-3d-ai-composer\">\n      <div class=\"storyboard-3d-ai-prompt-wrap\">\n        <textarea rows=\"4\" maxlength=\"5000\" aria-label=\"AI 场景指令\" placeholder=\"例如：在人物左侧放一张桌子，再增加一个 50mm 近景镜头\" data-storyboard-3d-ai-instruction>" + escapeHtml(response_2e04ba.instruction || "") + "</textarea>\n        " + (response_2e04ba.interimTranscript ? "<p class=\"storyboard-3d-ai-transcript\">正在转写：" + escapeHtml(response_2e04ba.interimTranscript) + "</p>" : "") + "\n      </div>\n      <div class=\"storyboard-3d-ai-model-bar\">\n        " + renderAIGenTextModelSelectorMarkup({
    modelId: modelId,
    provider: provider,
    getDisplayModelName: getDisplayModelName,
    className: "storyboard-3d-ai-text-model-selector",
    allowedModelIds: getStoryboard3DTextModelIds()
  }) + "\n        <div class=\"storyboard-3d-ai-actions\">\n          <button type=\"button\" data-storyboard-3d-action=\"toggle-ai-voice\" " + (response_2e04ba.voiceSupported === false ? "disabled" : "") + ">" + (["starting", "listening", "transcribing", "stopping"].includes(status) ? "停止语音" : "语音输入") + "</button>\n          <button type=\"button\" class=\"is-primary\" data-storyboard-3d-action=\"run-ai-command\" " + (_0x35085e || !provider ? "disabled" : "") + ">执行指令</button>\n          " + (response_2e04ba.canUndoAI ? "<button type=\"button\" data-storyboard-3d-action=\"undo-ai-command\">撤销本次 AI 修改</button>" : "") + "\n          " + (_0x35085e ? "<button type=\"button\" data-storyboard-3d-action=\"cancel-ai-command\">取消</button>" : "") + "\n        </div>\n      </div>\n    </div>\n  </section>";
}
function renderAIAssistantRightSidebar(_0x4d5dce = {}, _0x53c6a0 = {}) {
  return "<aside class=\"storyboard-3d-right-sidebar storyboard-3d-ai-sidebar\" id=\"storyboard3DRightSidebar\" aria-labelledby=\"storyboard3DAIAssistantTitle\">\n    <div class=\"storyboard-3d-right-sidebar-splitter panel-resize-handle\" data-storyboard-3d-right-sidebar-splitter role=\"separator\" aria-orientation=\"vertical\" aria-label=\"调整 AI 助手宽度\" aria-valuemin=\"" + STORYBOARD_3D_RIGHT_SIDEBAR_MIN_WIDTH + "\" aria-valuemax=\"" + STORYBOARD_3D_RIGHT_SIDEBAR_MAX_WIDTH + "\" aria-valuenow=\"" + normalizeStoryboard3DRightSidebarWidth(_0x53c6a0.sidebarWidth, _0x53c6a0.layoutWidth) + "\" tabindex=\"0\"></div>\n    <section class=\"storyboard-3d-ai-sidebar-layout\">\n      <header class=\"storyboard-3d-ai-sidebar-heading\">\n        <div><small>场景编辑</small><h2 id=\"storyboard3DAIAssistantTitle\">AI 助手</h2></div>\n      </header>\n      <div class=\"storyboard-3d-ai-sidebar-content\">" + renderAIAssistant(_0x4d5dce) + "</div>\n    </section>\n  </aside>";
}
function renderObjectPropertiesRightSidebar({
  object = null,
  selectedBoneName = "Head",
  assetDescriptor = null,
  sceneGroups = [],
  characterPoseState = null
} = {}, _0x44903a = {}) {
  if (!object) {
    return "";
  }
  return "<aside class=\"storyboard-3d-right-sidebar storyboard-3d-object-properties-sidebar\" id=\"storyboard3DRightSidebar\" data-object-id=\"" + escapeHtml(object.id) + "\" aria-labelledby=\"storyboard3DObjectPropertiesTitle\">\n    <div class=\"storyboard-3d-right-sidebar-splitter panel-resize-handle\" data-storyboard-3d-right-sidebar-splitter role=\"separator\" aria-orientation=\"vertical\" aria-label=\"调整对象属性宽度\" aria-valuemin=\"" + STORYBOARD_3D_RIGHT_SIDEBAR_MIN_WIDTH + "\" aria-valuemax=\"" + STORYBOARD_3D_RIGHT_SIDEBAR_MAX_WIDTH + "\" aria-valuenow=\"" + normalizeStoryboard3DRightSidebarWidth(_0x44903a.sidebarWidth, _0x44903a.layoutWidth) + "\" tabindex=\"0\"></div>\n    <section class=\"storyboard-3d-ai-sidebar-layout storyboard-3d-object-properties-layout\">\n      <header class=\"storyboard-3d-ai-sidebar-heading storyboard-3d-object-properties-heading\">\n        <div><small>" + escapeHtml(object.type) + " · 对象属性</small><h2 id=\"storyboard3DObjectPropertiesTitle\">" + escapeHtml(object.name) + "</h2></div>\n      </header>\n      <div class=\"storyboard-3d-ai-sidebar-content storyboard-3d-object-properties-content\">\n        " + renderSelectedObjectInspector(object, selectedBoneName, assetDescriptor, sceneGroups, characterPoseState) + "\n      </div>\n    </section>\n  </aside>";
}
function getBackgroundCalibrationMethodLabel(_0x4bc639) {
  if (_0x4bc639 === "exif-local-estimate") {
    return "EXIF + 图像分析";
  }
  if (_0x4bc639 === "local-image-estimate") {
    return "本地图像分析";
  }
  if (_0x4bc639 === "manual") {
    return "手动校准";
  }
  return "尚未匹配";
}
function renderBackgroundPerspectivePanel(_0x56bae9, _0x6c16c8) {
  const storyboard3DBackgroundCalibration = normalizeStoryboard3DBackgroundCalibration(_0x56bae9?.background);
  const _0x18ef6b = Boolean(storyboard3DBackgroundCalibration.imageUrl);
  const _0xea9aee = Math.round(storyboard3DBackgroundCalibration.calibrationConfidence * 100);
  const _0x38d3b9 = Math.max(0, Math.min(1, storyboard3DBackgroundCalibration.horizonY + storyboard3DBackgroundCalibration.horizonSlope * (storyboard3DBackgroundCalibration.vanishingPoint[0] - 0.5)));
  const _0x54cf06 = storyboard3DBackgroundCalibration.imageWidth > 1 && storyboard3DBackgroundCalibration.imageHeight > 1 ? storyboard3DBackgroundCalibration.imageWidth + " × " + storyboard3DBackgroundCalibration.imageHeight : "尺寸未知";
  if (!_0x18ef6b) {
    return "<section class=\"storyboard-3d-perspective-panel\" data-storyboard-3d-perspective-panel>\n      <div class=\"storyboard-3d-perspective-empty\">\n        <span aria-hidden=\"true\">⌗</span>\n        <strong>用参考图匹配 3D 透视</strong>\n        <p>上传图片后自动检测地平线、消失点和地面区域，并将当前摄像机匹配到图片视角。</p>\n        <button type=\"button\" class=\"is-primary\" data-storyboard-3d-action=\"upload-background\">选择图像并匹配</button>\n        <small>支持 PNG、JPG、WEBP；原图只保存在本地项目资源中。</small>\n      </div>\n    </section>";
  }
  return "<section class=\"storyboard-3d-perspective-panel\" data-storyboard-3d-perspective-panel>\n    <figure class=\"storyboard-3d-perspective-preview\">\n      <img src=\"" + escapeHtml(storyboard3DBackgroundCalibration.imageUrl) + "\" alt=\"当前透视匹配参考图\">\n      <figcaption>\n        <span>" + (storyboard3DBackgroundCalibration.lockedCamera ? "透视已锁定" : "透视未锁定") + "</span>\n        <strong>" + _0xea9aee + "%</strong>\n      </figcaption>\n    </figure>\n    <div class=\"storyboard-3d-perspective-summary\" data-state=\"" + (storyboard3DBackgroundCalibration.lockedCamera ? "locked" : "ready") + "\">\n      <div><small>匹配方式</small><strong>" + escapeHtml(getBackgroundCalibrationMethodLabel(storyboard3DBackgroundCalibration.calibrationMethod)) + "</strong></div>\n      <div><small>图像尺寸</small><strong>" + escapeHtml(_0x54cf06) + "</strong></div>\n      <div><small>当前镜头</small><strong>" + escapeHtml(_0x6c16c8 ? formatFocalLength(_0x6c16c8.camera?.focalLength) + "mm" : "未创建") + "</strong></div>\n    </div>\n    <div class=\"storyboard-3d-perspective-actions\">\n      <button type=\"button\" class=\"is-primary\" data-storyboard-3d-action=\"upload-background\">更换图像</button>\n      <button type=\"button\" data-storyboard-3d-action=\"analyze-background\" " + (storyboard3DBackgroundCalibration.binaryAssetId ? "" : "disabled") + ">重新匹配</button>\n      <button type=\"button\" data-storyboard-3d-action=\"clear-background\">清除</button>\n    </div>\n    <details class=\"storyboard-3d-perspective-settings\" open>\n      <summary>匹配参数 <small>修改后即时更新摄像机</small></summary>\n      <div class=\"storyboard-3d-scene-control-grid\">\n        <label><span>水平 FOV°</span><input type=\"number\" min=\"10\" max=\"170\" step=\"0.1\" value=\"" + storyboard3DBackgroundCalibration.horizontalFov + "\" data-storyboard-3d-background-field=\"horizontalFov\"></label>\n        <label><span>垂直 FOV°</span><input type=\"number\" min=\"10\" max=\"170\" step=\"0.1\" value=\"" + (storyboard3DBackgroundCalibration.verticalFov || 40) + "\" data-storyboard-3d-background-field=\"verticalFov\"></label>\n        <label><span>地平线 Y</span><input type=\"number\" min=\"0\" max=\"1\" step=\"0.01\" value=\"" + storyboard3DBackgroundCalibration.horizonY + "\" data-storyboard-3d-background-field=\"horizonY\"></label>\n        <label><span>地平线倾斜</span><input type=\"number\" min=\"-1\" max=\"1\" step=\"0.01\" value=\"" + storyboard3DBackgroundCalibration.horizonSlope + "\" data-storyboard-3d-background-field=\"horizonSlope\"></label>\n        <label><span>消失点 X</span><input type=\"number\" min=\"0\" max=\"1\" step=\"0.01\" value=\"" + storyboard3DBackgroundCalibration.vanishingPoint[0] + "\" data-storyboard-3d-background-field=\"vanishingPointX\"></label>\n        <label><span>消失点 Y</span><input type=\"number\" value=\"" + _0x38d3b9.toFixed(3) + "\" disabled></label>\n        <label><span>相机高度 m</span><input type=\"number\" min=\"0.2\" max=\"20\" step=\"0.1\" value=\"" + storyboard3DBackgroundCalibration.cameraHeight + "\" data-storyboard-3d-background-field=\"cameraHeight\"></label>\n        <label><span>背景缩放</span><input type=\"number\" min=\"0.1\" max=\"10\" step=\"0.1\" value=\"" + storyboard3DBackgroundCalibration.imageScale + "\" data-storyboard-3d-background-field=\"imageScale\"></label>\n        <label><span>背景偏移 X</span><input type=\"number\" min=\"-2\" max=\"2\" step=\"0.01\" value=\"" + storyboard3DBackgroundCalibration.imageOffset[0] + "\" data-storyboard-3d-background-field=\"imageOffsetX\"></label>\n        <label><span>背景偏移 Y</span><input type=\"number\" min=\"-2\" max=\"2\" step=\"0.01\" value=\"" + storyboard3DBackgroundCalibration.imageOffset[1] + "\" data-storyboard-3d-background-field=\"imageOffsetY\"></label>\n      </div>\n    </details>\n    <label class=\"storyboard-3d-perspective-lock\">\n      <input type=\"checkbox\" data-storyboard-3d-background-lock " + (storyboard3DBackgroundCalibration.lockedCamera ? "checked" : "") + ">\n      <span><strong>锁定匹配机位</strong><small>锁定后禁止意外改变与参考图对应的摄像机视角</small></span>\n    </label>\n  </section>";
}
function renderBackgroundPerspectiveRightSidebar({
  scene = null,
  activeShot = null
} = {}, _0x22278c = {}) {
  return "<aside class=\"storyboard-3d-right-sidebar storyboard-3d-perspective-sidebar\" id=\"storyboard3DRightSidebar\" aria-labelledby=\"storyboard3DPerspectiveTitle\">\n    <div class=\"storyboard-3d-right-sidebar-splitter panel-resize-handle\" data-storyboard-3d-right-sidebar-splitter role=\"separator\" aria-orientation=\"vertical\" aria-label=\"调整图像透视匹配宽度\" aria-valuemin=\"" + STORYBOARD_3D_RIGHT_SIDEBAR_MIN_WIDTH + "\" aria-valuemax=\"" + STORYBOARD_3D_RIGHT_SIDEBAR_MAX_WIDTH + "\" aria-valuenow=\"" + normalizeStoryboard3DRightSidebarWidth(_0x22278c.sidebarWidth, _0x22278c.layoutWidth, "perspective") + "\" tabindex=\"0\"></div>\n    <section class=\"storyboard-3d-ai-sidebar-layout storyboard-3d-perspective-layout\">\n      <header class=\"storyboard-3d-ai-sidebar-heading\">\n        <div><small>场景校准</small><h2 id=\"storyboard3DPerspectiveTitle\">图像透视匹配</h2></div>\n      </header>\n      <div class=\"storyboard-3d-ai-sidebar-content storyboard-3d-perspective-content\">\n        " + renderBackgroundPerspectivePanel(scene, activeShot) + "\n      </div>\n    </section>\n  </aside>";
}
function renderAssetLibrarySidebar({
  query = "",
  category = "all",
  importState = null
} = {}) {
  const _0x521220 = ["queued", "reading", "parsing"].includes(importState?.status);
  const _0x2e7933 = [...STORYBOARD_3D_ASSET_CATEGORIES, {
    id: "recent",
    label: getStoryboard3DAssetCategoryLabel("recent")
  }, {
    id: "favorite",
    label: getStoryboard3DAssetCategoryLabel("favorite")
  }];
  return "<aside class=\"storyboard-3d-asset-library-sidebar\" aria-label=\"模型库工具\">\n    <div class=\"storyboard-3d-asset-sidebar-heading\">\n      <small>模型工具</small>\n      <strong>查找与导入</strong>\n    </div>\n    <div class=\"storyboard-3d-asset-filters\">\n      <label>\n        <span>搜索模型</span>\n        <input type=\"search\" value=\"" + escapeHtml(query) + "\" placeholder=\"输入模型名称\" data-storyboard-3d-asset-query>\n      </label>\n      <nav class=\"storyboard-3d-asset-category-panel\" aria-label=\"模型分类\">\n        <span>模型分类</span>\n        <div class=\"storyboard-3d-asset-category-list\">\n          " + _0x2e7933.map(_0x512cb3 => "<button type=\"button\" class=\"" + (_0x512cb3.id === category ? "is-active" : "") + "\" data-storyboard-3d-action=\"select-asset-category\" data-storyboard-3d-asset-category=\"" + escapeHtml(_0x512cb3.id) + "\" aria-pressed=\"" + (_0x512cb3.id === category) + "\">" + escapeHtml(_0x512cb3.label) + "</button>").join("") + "\n        </div>\n      </nav>\n    </div>\n    <div class=\"storyboard-3d-asset-toolbar\">\n      <strong>导入本地模型</strong>\n      <button type=\"button\" data-storyboard-3d-action=\"import-model\" " + (_0x521220 ? "disabled" : "") + ">导入模型</button>\n      " + (_0x521220 ? "<button type=\"button\" data-storyboard-3d-action=\"cancel-model-import\">取消</button>" : "") + "\n      <small>支持 GLB / GLTF / FBX / OBJ / STL</small>\n      <span data-storyboard-3d-import-status>" + (_0x521220 ? escapeHtml(importState.fileName || "模型") + " · " + importState.status + " · " + Math.round((importState.progress || 0) * 100) + "%" : "") + "</span>\n    </div>\n  </aside>";
}
function renderAssetLibrary({
  assets = [],
  hasMore = false,
  favoriteIds = new Set()
} = {}) {
  return "<section class=\"storyboard-3d-asset-results\" aria-label=\"模型列表\">\n      <div class=\"storyboard-3d-asset-grid\">\n      " + (assets.length > 0 ? assets.map(_0x397dd3 => "<article><button type=\"button\" data-storyboard-3d-action=\"add-asset\" data-asset-id=\"" + escapeHtml(_0x397dd3.id) + "\"><span class=\"storyboard-3d-asset-thumb\" data-storyboard-3d-asset-thumbnail data-asset-id=\"" + escapeHtml(_0x397dd3.id) + "\" data-thumbnail-status=\"" + (_0x397dd3.thumbnailUrl ? "ready" : "pending") + "\">" + (_0x397dd3.thumbnailUrl ? "<img src=\"" + escapeHtml(_0x397dd3.thumbnailUrl) + "\" alt=\"" + escapeHtml(_0x397dd3.name + " 模型预览") + "\">" : "<span class=\"storyboard-3d-asset-thumb-loading\" aria-label=\"正在生成 " + escapeHtml(_0x397dd3.name) + " 的模型预览\"><i></i><small>生成预览</small></span>") + "</span><span>" + escapeHtml(getStoryboard3DAssetCategoryLabel(_0x397dd3.category)) + (_0x397dd3.assetRecord?.sourceFormat ? " · " + escapeHtml(_0x397dd3.assetRecord.sourceFormat.toUpperCase()) : "") + "</span><strong title=\"" + escapeHtml(_0x397dd3.name) + "\">" + escapeHtml(_0x397dd3.name) + "</strong></button><button type=\"button\" class=\"storyboard-3d-asset-favorite " + (favoriteIds.has(_0x397dd3.id) ? "is-active" : "") + "\" data-storyboard-3d-action=\"toggle-asset-favorite\" data-asset-id=\"" + escapeHtml(_0x397dd3.id) + "\" aria-label=\"" + (favoriteIds.has(_0x397dd3.id) ? "取消收藏" : "收藏") + "\">★</button></article>").join("") : "<div class=\"storyboard-3d-empty-state\"><strong>没有匹配的模型</strong><span>调整搜索词或分类后重试。</span></div>") + "\n      </div>\n      " + (hasMore ? "<button type=\"button\" class=\"storyboard-3d-assets-load-more\" data-storyboard-3d-action=\"load-more-assets\">加载更多模型</button>" : "") + "\n    </section>";
}
function renderAssetLibraryRightSidebar(_0xadeeb5 = {}) {
  const _0x387433 = Array.isArray(_0xadeeb5.assets) ? _0xadeeb5.assets.length : 0;
  const _0x24a18c = Math.max(_0x387433, Number(_0xadeeb5.totalCount) || 0);
  return "<aside class=\"storyboard-3d-right-sidebar storyboard-3d-asset-library-panel\" id=\"storyboard3DRightSidebar\" aria-labelledby=\"storyboard3DAssetLibraryTitle\">\n    <div class=\"storyboard-3d-right-sidebar-splitter panel-resize-handle\" data-storyboard-3d-right-sidebar-splitter role=\"separator\" aria-orientation=\"vertical\" aria-label=\"调整模型库宽度\" aria-valuemin=\"" + STORYBOARD_3D_RIGHT_SIDEBAR_MIN_WIDTH + "\" aria-valuemax=\"" + STORYBOARD_3D_RIGHT_SIDEBAR_MAX_WIDTH + "\" aria-valuenow=\"" + normalizeStoryboard3DRightSidebarWidth(_0xadeeb5.sidebarWidth, _0xadeeb5.layoutWidth) + "\" tabindex=\"0\"></div>\n    <section class=\"storyboard-3d-asset-library-layout\">\n      " + renderAssetLibrarySidebar(_0xadeeb5) + "\n      <div class=\"storyboard-3d-asset-library-main\">\n        <header class=\"storyboard-3d-asset-library-heading\">\n          <div>\n            <small>场景资源</small>\n            <h2 id=\"storyboard3DAssetLibraryTitle\">模型库</h2>\n            <p>查看模型外观后，点击卡片即可加入当前场景。</p>\n          </div>\n          <span>" + _0x24a18c + " 个模型</span>\n        </header>\n        <div class=\"storyboard-3d-asset-library-content\">" + renderAssetLibrary(_0xadeeb5) + "</div>\n      </div>\n    </section>\n  </aside>";
}
function finiteMiniMapValue(_0x2044bc, _0x1d4eb6 = 0) {
  const _0x1da292 = Number(_0x2044bc);
  if (Number.isFinite(_0x1da292)) {
    return _0x1da292;
  } else {
    return _0x1d4eb6;
  }
}
function createStoryboard3DMiniMapCameraPose(_0x86c82a, _0x4f3eff, _0x476cef) {
  const position = _0x86c82a?.camera?.position || [0, 0, 0];
  const target = _0x86c82a?.camera?.target || [0, 0, -1];
  const _0x46418c = _0x4f3eff ? resolveSceneCameraPose(_0x4f3eff) : null;
  const _0x3bfeec = {
    x: finiteMiniMapValue(_0x46418c?.position?.x, _0x476cef?.position?.x ?? position[0]),
    y: finiteMiniMapValue(_0x46418c?.position?.y, _0x476cef?.position?.y ?? position[1]),
    z: finiteMiniMapValue(_0x46418c?.position?.z, _0x476cef?.position?.z ?? position[2])
  };
  const target2 = _0x46418c?.target || _0x4f3eff?.target || {
    x: target[0],
    y: target[1],
    z: target[2]
  };
  return {
    position: _0x3bfeec,
    target: {
      x: finiteMiniMapValue(target2?.x, target[0]),
      y: finiteMiniMapValue(target2?.y, target[1]),
      z: finiteMiniMapValue(target2?.z, target[2])
    }
  };
}
function renderMiniMap(_0x262709, _0x28155f, {
  expanded = false,
  zoom = 1,
  footprints = [],
  worldBounds = null,
  camera = null
} = {}) {
  const storyboard3DMiniMapCameraPose = camera || createStoryboard3DMiniMapCameraPose(_0x28155f);
  const {
    objects: objects,
    projection: projection
  } = createMiniMapLayout(_0x262709, _0x28155f, undefined, zoom, footprints, worldBounds, storyboard3DMiniMapCameraPose);
  const map = new Map((Array.isArray(footprints) ? footprints : []).map(_0x29fcea => [_0x29fcea.objectId, _0x29fcea]));
  const _0x56f855 = objects.map(_0x3ff1e3 => {
    const _0x4bd09b = projectStoryboard3DWorldToMiniMapRatio({
      x: _0x3ff1e3.transform?.position?.[0],
      z: _0x3ff1e3.transform?.position?.[2]
    }, projection);
    const _0x44770c = projectStoryboard3DTopViewFootprint(map.get(_0x3ff1e3.id)?.points, projection);
    if (_0x44770c) {
      const _0x157881 = _0x44770c.polygon.map(_0x55f229 => _0x55f229.x * 100 + "% " + _0x55f229.y * 100 + "%").join(",");
      return "<button type=\"button\" class=\"storyboard-3d-mini-map-marker has-top-view-footprint is-" + escapeHtml(_0x3ff1e3.type) + "\" data-storyboard-3d-action=\"select-object\" data-object-id=\"" + escapeHtml(_0x3ff1e3.id) + "\" data-top-view-footprint=\"true\" title=\"" + escapeHtml(_0x3ff1e3.name) + "\" style=\"--mini-x:" + _0x44770c.centerX * 100 + "%;--mini-y:" + _0x44770c.centerY * 100 + "%;--mini-left:" + _0x44770c.left * 100 + "%;--mini-top:" + _0x44770c.top * 100 + "%;--mini-width:" + _0x44770c.width * 100 + "%;--mini-height:" + _0x44770c.height * 100 + "%;clip-path:polygon(" + _0x157881 + ")\"></button>";
    }
    return "<button type=\"button\" class=\"storyboard-3d-mini-map-marker\" data-storyboard-3d-action=\"select-object\" data-object-id=\"" + escapeHtml(_0x3ff1e3.id) + "\" title=\"" + escapeHtml(_0x3ff1e3.name) + "\" style=\"--mini-x:" + _0x4bd09b.x * 100 + "%;--mini-y:" + _0x4bd09b.y * 100 + "%\"></button>";
  }).join("");
  const storyboard3DMiniMapCameraMarker = createStoryboard3DMiniMapCameraMarker(storyboard3DMiniMapCameraPose, projection);
  const _0x43df22 = projectStoryboard3DWorldToMiniMapRatio(storyboard3DMiniMapCameraPose.position, projection);
  return "<div class=\"storyboard-3d-mini-map-title\"><span>Mini Map · 跟随视角</span><small>" + objects.length + " 个对象 · " + Math.round(zoom * 100) + "%</small><button type=\"button\" data-storyboard-3d-action=\"toggle-mini-map\" aria-label=\"" + (expanded ? "折叠 Mini Map" : "展开 Mini Map") + "\">" + (expanded ? "−" : "+") + "</button></div>\n    <div class=\"storyboard-3d-mini-map-canvas\">\n      <span class=\"storyboard-3d-mini-map-grid\" aria-hidden=\"true\" style=\"--mini-map-rotation:" + projection.rotation + "rad\"></span>\n      " + _0x56f855 + "\n      <span class=\"storyboard-3d-mini-map-camera\" data-storyboard-3d-mini-map-camera style=\"--mini-x:" + _0x43df22.x * 100 + "%;--mini-y:" + _0x43df22.y * 100 + "%;--mini-angle:" + storyboard3DMiniMapCameraMarker.angle + "rad\"></span>\n    </div>";
}
function createMiniMapWorldBounds(_0x125a04, _0x30541d, _0x23e0b5 = []) {
  const _0x160512 = Array.isArray(_0x125a04?.objects) ? _0x125a04.objects.filter(_0x1ccd04 => _0x1ccd04.visible !== false) : [];
  const _0x3f9caf = _0x160512.map(_0x5cb31d => _0x5cb31d.transform?.position || [0, 0, 0]);
  const set = new Set(_0x160512.map(_0x444531 => _0x444531.id));
  const _0x5f6563 = (Array.isArray(_0x23e0b5) ? _0x23e0b5 : []).filter(_0x87692a => set.has(_0x87692a?.objectId)).flatMap(_0x10e773 => Array.isArray(_0x10e773?.points) ? _0x10e773.points : []);
  const position = _0x30541d?.camera?.position || [0, 0, 0];
  const _0x4d8d0e = [..._0x3f9caf.map(_0x76929e => Number(_0x76929e[0]) || 0), ..._0x5f6563.map(_0x2716d2 => Number(_0x2716d2.x) || 0), Number(position[0]) || 0];
  const _0x1aecce = [..._0x3f9caf.map(_0x156d0a => Number(_0x156d0a[2]) || 0), ..._0x5f6563.map(_0x2fa361 => Number(_0x2fa361.z) || 0), Number(position[2]) || 0];
  const _0xebfe8c = Math.min(-5, ..._0x4d8d0e) - 2;
  const _0x5a76c0 = Math.max(5, ..._0x4d8d0e) + 2;
  const _0x2b2c65 = Math.min(-5, ..._0x1aecce) - 2;
  const _0x2d4482 = Math.max(5, ..._0x1aecce) + 2;
  return {
    minX: _0xebfe8c,
    maxX: _0x5a76c0,
    minZ: _0x2b2c65,
    maxZ: _0x2d4482
  };
}
function createMiniMapLayout(_0x4e4be9, _0x185816, node = {
  width: 140,
  height: 105
}, _0x1d3ccc = 1, _0x12e216 = [], _0x533ab2 = null, _0x3b3f06 = null) {
  const _0x6c6320 = Array.isArray(_0x4e4be9?.objects) ? _0x4e4be9.objects.filter(_0x1c60c2 => _0x1c60c2.visible !== false) : [];
  const miniMapWorldBounds = _0x533ab2 || createMiniMapWorldBounds(_0x4e4be9, _0x185816, _0x12e216);
  const _0x325f50 = Math.max(0.5, Math.min(3, Number(_0x1d3ccc) || 1));
  const storyboard3DMiniMapCameraPose = _0x3b3f06 || createStoryboard3DMiniMapCameraPose(_0x185816);
  const _0x3ea5c5 = finiteMiniMapValue(storyboard3DMiniMapCameraPose.position?.x, (miniMapWorldBounds.minX + miniMapWorldBounds.maxX) / 2);
  const _0x56b63a = finiteMiniMapValue(storyboard3DMiniMapCameraPose.position?.z, (miniMapWorldBounds.minZ + miniMapWorldBounds.maxZ) / 2);
  const _0x54fae6 = (miniMapWorldBounds.maxX - miniMapWorldBounds.minX) / 2 / _0x325f50;
  const _0x22c8c5 = (miniMapWorldBounds.maxZ - miniMapWorldBounds.minZ) / 2 / _0x325f50;
  const _0xd6d415 = _0x3ea5c5 - _0x54fae6;
  const _0x4b812d = _0x3ea5c5 + _0x54fae6;
  const _0x4dda85 = _0x56b63a - _0x22c8c5;
  const _0x211c8a = _0x56b63a + _0x22c8c5;
  const _0x57a6cc = finiteMiniMapValue(storyboard3DMiniMapCameraPose.target?.x) - _0x3ea5c5;
  const _0x5dee30 = finiteMiniMapValue(storyboard3DMiniMapCameraPose.target?.z) - _0x56b63a;
  const _0x49221d = Math.hypot(_0x57a6cc, _0x5dee30) > 0.000001;
  const _0x43a965 = _0x49221d ? Math.atan2(_0x5dee30, _0x57a6cc) : 0;
  const storyboard3DMiniMapProjection = createStoryboard3DMiniMapProjection({
    worldBounds: {
      minX: _0xd6d415,
      maxX: _0x4b812d,
      minZ: _0x4dda85,
      maxZ: _0x211c8a
    },
    viewport: {
      x: 0,
      y: 0,
      width: node.width || 140,
      height: node.height || 105
    },
    padding: 8,
    center: {
      x: _0x3ea5c5,
      z: _0x56b63a
    },
    rotation: _0x49221d ? -Math.PI / 2 - _0x43a965 : 0
  });
  return {
    objects: _0x6c6320,
    projection: storyboard3DMiniMapProjection
  };
}
function renderShotExplorePanel(_0xfe5bad = [], _0x50b462 = "all") {
  const _0x420248 = {
    close: new Set(["MCU", "CU", "ECU"]),
    medium: new Set(["MLS", "MED"]),
    wide: new Set(["EST", "ELS", "LS"])
  };
  const _0x32b267 = _0xfe5bad.map((_0x166dbb, _0x316da5) => ({
    candidate: _0x166dbb,
    index: _0x316da5
  })).filter(({
    candidate: _0x2b31c7
  }) => _0x50b462 === "all" || _0x420248[_0x50b462]?.has(_0x2b31c7.shotSize));
  return "<section class=\"storyboard-3d-explore-panel\" aria-label=\"镜头探索\">\n    <header><div><small>SHOT EXPLORER</small><strong>镜头探索</strong></div><div class=\"storyboard-3d-explore-toolbar\">" + [["all", "全部"], ["close", "特写"], ["medium", "中景"], ["wide", "远景"]].map(([_0x21006f, _0x4bed8b]) => "<button type=\"button\" data-storyboard-3d-action=\"filter-explore\" data-explore-filter=\"" + _0x21006f + "\" aria-pressed=\"" + (_0x50b462 === _0x21006f) + "\">" + _0x4bed8b + "</button>").join("") + "<button type=\"button\" data-storyboard-3d-action=\"regenerate-explore\">重新生成</button><button type=\"button\" data-storyboard-3d-action=\"close-explore\" aria-label=\"关闭\">×</button></div></header>\n    " + (_0x32b267.length > 0 ? "<div class=\"storyboard-3d-candidate-grid\">" + _0x32b267.map(({
    candidate: _0x31d36d,
    index: _0x4e9435
  }) => "<article>\n          <div class=\"storyboard-3d-candidate-preview\" data-candidate-preview=\"" + _0x4e9435 + "\">" + (_0x31d36d.thumbnailUrl ? "<img src=\"" + escapeHtml(_0x31d36d.thumbnailUrl) + "\" alt=\"候选镜头 " + (_0x4e9435 + 1) + "\">" : "<span>正在渲染候选 " + (_0x4e9435 + 1) + "</span>") + "</div>\n          <div><strong>" + escapeHtml(_0x31d36d.shotSize + " · " + _0x31d36d.shotAngle) + "</strong><small>" + Math.round(_0x31d36d.score * 100) + " 分 · " + formatFocalLength(_0x31d36d.camera.focalLength) + "mm</small></div>\n          <footer><button type=\"button\" data-storyboard-3d-action=\"preview-candidate\" data-candidate-index=\"" + _0x4e9435 + "\">主视口预览</button><button type=\"button\" data-storyboard-3d-action=\"replace-with-candidate\" data-candidate-index=\"" + _0x4e9435 + "\">替换当前</button><button type=\"button\" data-storyboard-3d-action=\"append-candidate\" data-candidate-index=\"" + _0x4e9435 + "\">添加镜头</button></footer>\n        </article>").join("") + "</div>" : "<div class=\"storyboard-3d-explore-empty\"><strong>" + (_0xfe5bad.length > 0 ? "当前景别没有候选" : "需要至少一个可见主体") + "</strong><span>" + (_0xfe5bad.length > 0 ? "切换筛选或重新生成一组机位。" : "从素材库添加人物或道具后，即可生成 9 个候选机位。") + "</span></div>") + "\n  </section>";
}
export class Storyboard3DEditorWorkspace {
  constructor({
    projectId: _0x436da8,
    project: _0x14a3e9,
    onProjectChange: _0x3cad46,
    onClose: _0x55f4f7,
    documentObject = globalThis.document,
    windowObject = globalThis.window,
    binaryAssetRepository = null,
    modelPackApi = null,
    assetThumbnailRenderer = null,
    imagePoseEstimator = null,
    imagePoseRetargeter = null
  } = {}) {
    this.projectId = String(_0x436da8 || _0x14a3e9?.id || "");
    this.document = documentObject;
    this.window = windowObject;
    this.onProjectChange = _0x3cad46;
    this.onClose = _0x55f4f7;
    this.root = null;
    this._message = "";
    this._closed = false;
    this._serverAlertMutationObserver = null;
    this._serverAlertResizeObserver = null;
    this.sceneRuntime = null;
    this.backgroundCalibrationInteraction = null;
    this._sceneRuntimeResizeObserver = null;
    this._gizmoDrag = null;
    this._selectionDrag = null;
    this._cameraDrag = null;
    this._flyKeys = new Set();
    this._flyBoost = false;
    this._flyFrame = null;
    this._flyLastTime = 0;
    this._flySceneView = null;
    this._miniMapDrag = null;
    this.miniMapExpanded = false;
    this.miniMapZoom = 1;
    this.miniMapWindowOffset = {
      x: 0,
      y: 0
    };
    this._miniMapFootprints = [];
    this._miniMapFrame = null;
    this._miniMapPreviewSceneView = null;
    this._miniMapRefreshFrame = null;
    this._miniMapWindowDrag = null;
    this.inspectorWidth = 360;
    this._inspectorResize = null;
    this.rightSidebarMode = Number(this.window?.innerWidth) <= 900 ? null : "ai";
    this.rightSidebarWidth = null;
    this._rightSidebarResize = null;
    this.timelineHeight = STORYBOARD_3D_TIMELINE_DEFAULT_HEIGHT;
    this._timelineResize = null;
    this._suppressTimelineToggleClick = false;
    this._runtimeError = "";
    this._runtimeFailureTitle = "";
    this.viewportControls = null;
    this.viewportSettings = loadStoryboard3DTransformSettings(this.window?.localStorage);
    this.navigationSettings = loadStoryboard3DNavigationSettings(this.window?.localStorage);
    this.assetLibrary = createStoryboard3DAssetLibrary();
    this.assetQuery = "";
    this.assetCategory = "all";
    this.assetVisibleLimit = 32;
    this.favoriteAssetIds = new Set();
    this.assetThumbnailRenderer = assetThumbnailRenderer;
    this._assetThumbnailObserver = null;
    this._assetThumbnailQueue = Promise.resolve();
    this._assetThumbnailLoads = new Map();
    this._assetThumbnailFailures = new Set();
    this.characterBoneSelection = new Map();
    this.outlineQuery = "";
    this.outlineType = "all";
    this.sceneEnvironmentOpen = false;
    this.importedModelScenes = new Map();
    this.modelPackApi = modelPackApi || {
      getStatus: getStoryboard3DModelPackStatus,
      fetchAssetFile: fetchStoryboard3DModelPackAssetFile
    };
    this.modelPackStatus = {
      loaded: false,
      installed: false,
      assets: [],
      error: ""
    };
    this._modelPackStatusPromise = null;
    this._packAssetLoads = new Map();
    this.binaryAssetRepository = binaryAssetRepository || createStoryboard3DBinaryAssetRepository();
    this._binaryAssetHydrationPromise = null;
    const threeStoryboard3DModelParsers = createThreeStoryboard3DModelParsers({
      gltf: {
        urlApi: this.window?.URL || globalThis.URL
      },
      fbx: {
        urlApi: this.window?.URL || globalThis.URL
      }
    });
    this.modelParsers = {
      ...threeStoryboard3DModelParsers,
      ...createThreeWorkerBackedStoryboard3DModelParsers({
        obj: {
          fallbackParser: threeStoryboard3DModelParsers.obj
        },
        stl: {
          fallbackParser: threeStoryboard3DModelParsers.stl
        }
      })
    };
    this.modelImportJob = null;
    this.modelImportState = null;
    this.backgroundImageControllers = new Map();
    this.exploreOpen = false;
    this.exploreFilter = "all";
    this.exploreVariation = 0;
    this.shotCandidates = [];
    this._candidateRenderToken = 0;
    this._shotThumbnailQueue = Promise.resolve();
    const storyboard3DTextModelSelection = resolveStoryboard3DTextModelSelection();
    this.aiModelId = storyboard3DTextModelSelection.modelId;
    this.aiProvider = storyboard3DTextModelSelection.provider;
    this._aiModelSelectorController = null;
    this.aiState = {
      status: "idle",
      instruction: "",
      voiceSupported: false
    };
    this.exportController = createStoryboard3DExportController({
      documentObject: this.document,
      windowObject: this.window,
      getProject: () => this.projectStore.getSnapshot(),
      renderFrame: (_0x31e46c, _0x4e077e) => this._renderShotFrame(_0x31e46c, _0x4e077e),
      renderVideo: (_0x4f3daf, _0x424aad) => renderStoryboard3DShotVideo({
        ..._0x424aad,
        shot: _0x4f3daf,
        project: this.projectStore.getSnapshot(),
        importedModelResolver: _0x5728a1 => this.importedModelScenes.get(_0x5728a1),
        windowObject: this.window
      }),
      onComplete: ({
        project: _0x23a6b5,
        options: _0x1c9fa1,
        results: _0x451167
      }) => {
        dispatchWorkspaceEvent(this.window, "storyboard-3d:export-complete", {
          projectId: _0x23a6b5.id,
          projectName: _0x23a6b5.name,
          options: _0x1c9fa1,
          results: _0x451167
        });
      }
    });
    this._handleClick = this._handleClick.bind(this);
    this._handleInput = this._handleInput.bind(this);
    this._handleChange = this._handleChange.bind(this);
    this._handleWindowKeyDown = this._handleWindowKeyDown.bind(this);
    this._handleWindowKeyUp = this._handleWindowKeyUp.bind(this);
    this._handleWindowBlur = this._handleWindowBlur.bind(this);
    this._handleRuntimePointerDown = this._handleRuntimePointerDown.bind(this);
    this._handleRuntimePointerMove = this._handleRuntimePointerMove.bind(this);
    this._handleRuntimePointerUp = this._handleRuntimePointerUp.bind(this);
    this._handleRuntimePointerCancel = this._handleRuntimePointerCancel.bind(this);
    this._handleRuntimePointerHover = this._handleRuntimePointerHover.bind(this);
    this._handleRuntimePointerLeave = this._handleRuntimePointerLeave.bind(this);
    this._handleRuntimeContextMenu = this._handleRuntimeContextMenu.bind(this);
    this._handleRuntimeWheel = this._handleRuntimeWheel.bind(this);
    this._handleMiniMapPointerDown = this._handleMiniMapPointerDown.bind(this);
    this._handleMiniMapPointerMove = this._handleMiniMapPointerMove.bind(this);
    this._handleMiniMapPointerUp = this._handleMiniMapPointerUp.bind(this);
    this._handleMiniMapWheel = this._handleMiniMapWheel.bind(this);
    this._handleMiniMapWindowMove = this._handleMiniMapWindowMove.bind(this);
    this._handleMiniMapWindowUp = this._handleMiniMapWindowUp.bind(this);
    this._handleInspectorResizePointerDown = this._handleInspectorResizePointerDown.bind(this);
    this._handleInspectorResizePointerMove = this._handleInspectorResizePointerMove.bind(this);
    this._handleInspectorResizePointerUp = this._handleInspectorResizePointerUp.bind(this);
    this._handleRightSidebarResizePointerDown = this._handleRightSidebarResizePointerDown.bind(this);
    this._handleRightSidebarResizePointerMove = this._handleRightSidebarResizePointerMove.bind(this);
    this._handleRightSidebarResizePointerUp = this._handleRightSidebarResizePointerUp.bind(this);
    this._handleTimelineResizePointerDown = this._handleTimelineResizePointerDown.bind(this);
    this._handleTimelineResizePointerMove = this._handleTimelineResizePointerMove.bind(this);
    this._handleTimelineResizePointerUp = this._handleTimelineResizePointerUp.bind(this);
    this._handleOutlineDragStart = this._handleOutlineDragStart.bind(this);
    this._handleOutlineDragOver = this._handleOutlineDragOver.bind(this);
    this._handleOutlineDrop = this._handleOutlineDrop.bind(this);
    this._syncServerAlertOffset = this._syncServerAlertOffset.bind(this);
    this.editorStore = createStoryboard3DEditorStore({
      inspectorOpen: false
    });
    this.projectStore = createStoryboard3DProjectStore(_0x14a3e9, {
      onPersist: (_0x42a6c7, _0x15fb7d) => this._persistProject(_0x42a6c7, _0x15fb7d)
    });
    this.viewportFocalLength = Number(getActiveStoryboard3DShot(this.projectStore.getSnapshot())?.camera?.focalLength) || 35;
    this.commandHistory = createCommandHistory({
      context: {
        getProject: () => this.projectStore.getSnapshot(),
        replaceProject: (_0x3d97e4, _0x1a8d64 = {}) => {
          const _0x2a7964 = this.projectStore.replaceProject(_0x3d97e4, _0x1a8d64.reason || "history-command");
          this._render(this._historyRenderOptions || undefined);
          return _0x2a7964;
        }
      },
      limit: 100,
      onChange: () => this._syncHistoryButtons()
    });
    this.characterImagePoseController = createStoryboard3DCharacterImagePoseController({
      ...(imagePoseEstimator ? {
        estimator: imagePoseEstimator
      } : {}),
      ...(imagePoseRetargeter ? {
        retarget: imagePoseRetargeter
      } : {}),
      getCharacter: _0x5e6af2 => {
        for (const _0x2f3dc1 of this.projectStore.getSnapshot().scenes || []) {
          const _0x3de966 = _0x2f3dc1.objects?.find(_0x7b76a7 => _0x7b76a7.id === _0x5e6af2);
          if (_0x3de966?.type === "character") {
            return _0x3de966;
          }
        }
        return null;
      },
      applyPose: ({
        objectId: _0x2394e1,
        boneOverrides: _0x37f522,
        confidence: _0x10d4e8
      }) => {
        this._executeMutation({
          type: "apply-character-pose-from-image",
          label: "Apply character pose from image",
          mutate: _0xd53812 => {
            for (const _0x4362d9 of _0xd53812.scenes || []) {
              const _0x347568 = _0x4362d9.objects?.find(_0x423586 => _0x423586.id === _0x2394e1);
              if (_0x347568?.type !== "character") {
                continue;
              }
              _0x347568.boneOverrides = Object.fromEntries(Object.entries(_0x37f522).map(([_0x45b348, _0xeb2491]) => [_0x45b348, [..._0xeb2491]]));
              _0x347568.actionId = "standing";
              _0x347568.actionTime = 0;
              _0x347568.actionPlaying = false;
              break;
            }
            return _0xd53812;
          }
        });
        this._setMessage("已从参考图应用人物姿势（置信度 " + Math.round(_0x10d4e8 * 100) + "%）。");
      },
      onStateChange: _0x3ce8ae => this._syncCharacterImagePoseUI(_0x3ce8ae)
    });
    this.shotTimelineController = createStoryboard3DShotTimelineController({
      windowObject: this.window,
      getProject: () => this.projectStore.getSnapshot(),
      getEditorState: () => this.editorStore.getSnapshot(),
      getRoot: () => this.root,
      readCurrentCamera: () => this._readCurrentCameraState(),
      getRuntime: () => this.sceneRuntime,
      getBinaryAssetRepository: () => this.binaryAssetRepository,
      getImportedModel: _0x2e2395 => this.importedModelScenes.get(_0x2e2395),
      getGenerationContext: () => ({
        model: this.aiModelId,
        provider: this.aiProvider,
        assets: this.modelPackStatus.assets
      }),
      requestGeneration: _0x1e0631 => dispatchWorkspaceEvent(this.window, "storyboard-3d:generate-layer", _0x1e0631),
      importProject: _0x5ccbb5 => dispatchWorkspaceEvent(this.window, "storyboard-3d:save-as-copy", {
        project: _0x5ccbb5
      }),
      sendResults: ({
        project: _0x199b15,
        options: _0x2aba0b,
        results: _0x4c6b26
      }) => dispatchWorkspaceEvent(this.window, "storyboard-3d:export-complete", {
        projectId: _0x199b15.id,
        projectName: _0x199b15.name,
        options: _0x2aba0b,
        results: _0x4c6b26
      }),
      previewSample: _0x5f4d87 => this._previewShotTimelineSample(_0x5f4d87),
      clearPreview: () => this._clearShotTimelinePreview(),
      expandDirectorPanel: () => this._applyTimelineHeight(Math.max(this.timelineHeight, 430)),
      commitMutation: _0x57fb43 => this._executeMutation(_0x57fb43),
      requestRender: () => this._render(),
      setMessage: _0x5df9b6 => this._setMessage(_0x5df9b6)
    });
    let _0x1c46b6 = null;
    const storyboard3DSafeToolExecutor = createStoryboard3DSafeToolExecutor({
      projectStore: {
        getSnapshot: () => this.projectStore.getSnapshot(),
        replaceProject: _0x519f80 => {
          _0x1c46b6 = _0x519f80;
          return _0x519f80;
        }
      },
      assetLibrary: this.assetLibrary,
      readCurrentCamera: () => this._readCurrentCameraState()
    });
    this.aiController = createStoryboard3DAIVoiceController({
      projectStore: this.projectStore,
      model: () => this.aiModelId,
      provider: () => this.aiProvider,
      executeTransaction: async (_0x241c65, _0x4df324) => {
        await this._ensurePackAssetsForCommands(_0x241c65);
        _0x1c46b6 = null;
        const _0x39faf5 = await storyboard3DSafeToolExecutor(_0x241c65, _0x4df324);
        if (_0x39faf5.changed && _0x1c46b6) {
          this.commandHistory.execute(createStoryboard3DProjectMutationCommand({
            type: "ai-scene-transaction",
            label: "AI scene transaction",
            mutate: () => _0x1c46b6
          }));
        }
        return {
          ..._0x39faf5,
          project: this.projectStore.getSnapshot()
        };
      },
      assetLibrary: this.assetLibrary,
      windowObject: this.window,
      onStateChange: (_0xeb34ac, _0x2f63ee = {}) => {
        this.aiState = _0xeb34ac;
        if (_0x2f63ee.reason !== "set-instruction") {
          this._syncAIAssistant();
        }
      },
      onError: _0xacb61b => this._setMessage(_0xacb61b?.message || String(_0xacb61b))
    });
    this.aiState = this.aiController.getSnapshot();
    this._unsubscribeProject = this.projectStore.subscribe((_0x3577ad, _0x226423) => {
      this._syncSaveStatus(_0x226423?.saveStatus);
    });
    this._unsubscribeEditor = this.editorStore.subscribe(() => {
      this._syncResponsiveState();
    });
  }
  mount() {
    if (this.root || !this.document?.body) {
      return this.root;
    }
    const element = this.document.createElement("section");
    element.className = "storyboard-3d-editor-overlay";
    element.dataset.uiStop = "1";
    element.setAttribute("role", "dialog");
    element.setAttribute("aria-modal", "true");
    element.tabIndex = -1;
    element.setAttribute("aria-label", t("storyboard3d.editor.ariaLabel"));
    this.backgroundCalibrationInteraction = createStoryboard3DBackgroundCalibrationInteraction({
      root: element,
      windowObject: this.window,
      getBackground: () => getActiveStoryboard3DScene(this.projectStore.getSnapshot())?.background,
      onPreview: _0x16735a => this._previewBackgroundCalibrationDrag(_0x16735a),
      onCommit: _0x562095 => this._commitBackgroundCalibrationDrag(_0x562095),
      onCancel: () => this._render()
    });
    element.addEventListener("contextmenu", containWorkspaceContextMenu);
    element.addEventListener("pointerdown", event_254dd3 => event_254dd3.stopPropagation());
    element.addEventListener("pointerdown", this._handleInspectorResizePointerDown);
    element.addEventListener("pointerdown", this._handleRightSidebarResizePointerDown);
    element.addEventListener("pointerdown", this._handleTimelineResizePointerDown);
    element.addEventListener("pointerdown", this._handleMiniMapPointerDown);
    element.addEventListener("wheel", event_5dae85 => event_5dae85.stopPropagation(), {
      passive: true
    });
    element.addEventListener("wheel", this._handleMiniMapWheel, {
      passive: false
    });
    element.addEventListener("click", this._handleClick);
    element.addEventListener("input", this._handleInput);
    element.addEventListener("change", this._handleChange);
    element.addEventListener("dragstart", this._handleOutlineDragStart);
    element.addEventListener("dragover", this._handleOutlineDragOver);
    element.addEventListener("drop", this._handleOutlineDrop);
    this.root = element;
    this.document.body.appendChild(element);
    this.document.body.classList.add("storyboard-3d-editor-open");
    this.window?.addEventListener?.("keydown", this._handleWindowKeyDown, true);
    this.window?.addEventListener?.("keyup", this._handleWindowKeyUp, true);
    this.window?.addEventListener?.("blur", this._handleWindowBlur);
    this.window?.addEventListener?.("resize", this._syncServerAlertOffset);
    this._observeServerAlert();
    this._render();
    this._modelPackStatusPromise = this._loadModelPackStatus();
    this._binaryAssetHydrationPromise = this._hydrateBinaryAssets();
    element.querySelector("[data-storyboard-3d-project-name]")?.focus?.();
    return element;
  }
  _observeServerAlert() {
    const _0x3c7a4f = this.document?.getElementById?.("v2-server-disconnect-alert");
    const _0x1c57d5 = this.document?.querySelector?.(".header");
    this._syncServerAlertOffset();
    const MutationObserver = this.window?.MutationObserver;
    if (_0x3c7a4f && typeof MutationObserver === "function") {
      this._serverAlertMutationObserver = new MutationObserver(this._syncServerAlertOffset);
      this._serverAlertMutationObserver.observe(_0x3c7a4f, {
        attributes: true,
        attributeFilter: ["style", "class"],
        childList: true,
        subtree: true
      });
    }
    const ResizeObserver = this.window?.ResizeObserver;
    if (typeof ResizeObserver === "function") {
      this._serverAlertResizeObserver = new ResizeObserver(this._syncServerAlertOffset);
      if (_0x3c7a4f) {
        this._serverAlertResizeObserver.observe(_0x3c7a4f);
      }
      if (_0x1c57d5) {
        this._serverAlertResizeObserver.observe(_0x1c57d5);
      }
    }
  }
  _syncServerAlertOffset() {
    if (!this.root) {
      return;
    }
    const element_2fe2ce = this.document?.getElementById?.("v2-server-disconnect-alert");
    const _0x5b220e = this.document?.querySelector?.(".header");
    let _0xa25640 = Math.max(0, Math.ceil(_0x5b220e?.getBoundingClientRect?.().bottom || 0));
    if (element_2fe2ce) {
      const _0x4a4779 = this.window?.getComputedStyle?.(element_2fe2ce);
      if (_0x4a4779?.display !== "none" && _0x4a4779?.visibility !== "hidden") {
        _0xa25640 = Math.max(_0xa25640, Math.max(0, Math.ceil(element_2fe2ce.getBoundingClientRect?.().bottom || 0)));
      }
    }
    this.root.style.setProperty("--storyboard-3d-editor-top-offset", _0xa25640 + "px");
  }
  _disposeSceneRuntime() {
    this._sceneRuntimeResizeObserver?.disconnect?.();
    this._sceneRuntimeResizeObserver = null;
    if (this._miniMapRefreshFrame !== null) {
      this.window?.cancelAnimationFrame?.(this._miniMapRefreshFrame);
      this._miniMapRefreshFrame = null;
    }
    const _0x34fbac = this.root?.querySelector?.("[data-storyboard-3d-runtime-host]");
    _0x34fbac?.removeEventListener?.("pointerdown", this._handleRuntimePointerDown);
    _0x34fbac?.removeEventListener?.("pointermove", this._handleRuntimePointerHover);
    _0x34fbac?.removeEventListener?.("pointerleave", this._handleRuntimePointerLeave);
    _0x34fbac?.removeEventListener?.("contextmenu", this._handleRuntimeContextMenu);
    _0x34fbac?.removeEventListener?.("wheel", this._handleRuntimeWheel);
    this._cancelRuntimeSelection();
    this._cancelRuntimeTransform();
    this.sceneRuntime?.dispose?.();
    this.sceneRuntime = null;
    this.viewportControls?.destroy?.();
    this.viewportControls = null;
    this._gizmoDrag = null;
    this._selectionDrag = null;
    this._cameraDrag = null;
    this.window?.removeEventListener?.("pointermove", this._handleRuntimePointerMove, true);
    this.window?.removeEventListener?.("pointerup", this._handleRuntimePointerUp, true);
    this.window?.removeEventListener?.("pointercancel", this._handleRuntimePointerCancel, true);
  }
  _showRuntimeFailure(_0x5d22be, _0x2553e5, {
    busy = false
  } = {}) {
    const element_374667 = this.root?.querySelector?.("[data-storyboard-3d-runtime-status]");
    if (!element_374667) {
      return;
    }
    const _0x1a897f = String(_0x2553e5?.message || _0x2553e5 || "").trim();
    if (!busy) {
      this._runtimeFailureTitle = String(_0x5d22be || "3D 视口不可用");
      this._runtimeError = _0x1a897f || this._runtimeError || this._runtimeFailureTitle;
    }
    element_374667.hidden = false;
    element_374667.dataset.state = busy ? "rebuilding" : "error";
    element_374667.replaceChildren?.();
    if (typeof this.document?.createElement !== "function") {
      element_374667.textContent = _0x1a897f ? _0x5d22be + "：" + _0x1a897f : _0x5d22be;
      return;
    }
    const element = this.document.createElement("strong");
    element.textContent = _0x5d22be;
    element_374667.appendChild(element);
    if (_0x1a897f) {
      const element2 = this.document.createElement("span");
      element2.textContent = _0x1a897f;
      element_374667.appendChild(element2);
    }
    if (!busy) {
      const element2 = this.document.createElement("button");
      element2.type = "button";
      element2.setAttribute("data-storyboard-3d-action", "rebuild-viewport");
      element2.textContent = "重建视口";
      element_374667.appendChild(element2);
    }
  }
  _hideRuntimeFailure() {
    const element_29b13a = this.root?.querySelector?.("[data-storyboard-3d-runtime-status]");
    if (!element_29b13a) {
      return;
    }
    element_29b13a.hidden = true;
    element_29b13a.removeAttribute?.("data-state");
    element_29b13a.replaceChildren?.();
    this._runtimeFailureTitle = "";
  }
  _rebuildSceneRuntime() {
    if (this._closed || !this.root) {
      return false;
    }
    const snapshot = this.projectStore.getSnapshot();
    const snapshot2 = this.editorStore.getSnapshot();
    this._disposeSceneRuntime();
    this._runtimeError = "";
    this._runtimeFailureTitle = "";
    this._showRuntimeFailure("正在重建 3D 视口…", "", {
      busy: true
    });
    const _0x2fd777 = this._mountSceneRuntime(snapshot, snapshot2);
    if (_0x2fd777) {
      this._setMessage("3D 视口已重建。");
    }
    return _0x2fd777;
  }
  _mountSceneRuntime(_0x20681b, _0x199f97) {
    const element_29e41f = this.root?.querySelector?.("[data-storyboard-3d-runtime-host]");
    if (!element_29e41f) {
      return false;
    }
    let _0x2b687b = null;
    try {
      _0x2b687b = createStoryboard3DSceneRuntime({
        container: element_29e41f,
        importedModelResolver: _0x187a47 => this.importedModelScenes.get(_0x187a47) || null,
        onVisualChange: () => this._scheduleMiniMapRefresh()
      });
      _0x2b687b.sync({
        project: _0x20681b,
        sceneId: _0x20681b.activeSceneId,
        selectedObjectIds: _0x199f97.selectedObjectIds,
        activeTool: _0x199f97.activeTool
      });
      element_29e41f.addEventListener("pointerdown", this._handleRuntimePointerDown);
      element_29e41f.addEventListener("pointermove", this._handleRuntimePointerHover);
      element_29e41f.addEventListener("pointerleave", this._handleRuntimePointerLeave);
      element_29e41f.addEventListener("contextmenu", this._handleRuntimeContextMenu);
      element_29e41f.addEventListener("wheel", this._handleRuntimeWheel, {
        passive: false
      });
      this.sceneRuntime = _0x2b687b;
      this._scheduleMiniMapRefresh();
      this.viewportControls = createStoryboard3DViewportControlSystem({
        sceneRuntime: _0x2b687b,
        initialSceneView: _0x2b687b.getSceneView(),
        initialSettings: this.viewportSettings,
        applyViewState: _0x9e5cf2 => _0x2b687b.commitSceneView(_0x9e5cf2.sceneView),
        onChange: (_0x5d337c, _0x4a4c62) => {
          this.viewportSettings = _0x5d337c.settings;
          _0x2b687b.setViewportUIPatch?.(this.viewportControls?.getDirectorUIPatch?.() || {});
          for (const element_3b7f16 of this.root?.querySelectorAll?.("[data-storyboard-3d-action=\"set-viewport-view\"]") || []) {
            const _0x2617e5 = element_3b7f16.dataset.view === _0x5d337c.viewMode;
            element_3b7f16.classList?.toggle?.("is-active", _0x2617e5);
            element_3b7f16.setAttribute?.("aria-pressed", String(_0x2617e5));
          }
          if (_0x4a4c62?.reason === "settings") {
            this._syncViewportSettingControls();
          }
        },
        onContextStateChange: (_0x26e466, _0x1dbe99) => {
          if (_0x26e466.state === "lost") {
            this._setMessage("WebGL 上下文已丢失，正在等待浏览器恢复。");
          }
          if (_0x26e466.state === "ready" && _0x26e466.lossCount > 0) {
            this._setMessage("WebGL 上下文已恢复。");
          }
          if (_0x26e466.state === "error") {
            this._runtimeError = _0x1dbe99?.error?.message || String(_0x1dbe99?.error || "WebGL 上下文恢复失败");
            this._showRuntimeFailure("WebGL 恢复失败", this._runtimeError);
          }
        }
      });
      _0x2b687b.setViewportUIPatch(this.viewportControls.getDirectorUIPatch());
      this._restoreViewportFocalLength();
      this._runtimeError = "";
      this._runtimeFailureTitle = "";
      this._hideRuntimeFailure();
      const _0x370c7f = () => {
        const _0x5f0530 = element_29e41f.getBoundingClientRect?.();
        _0x2b687b.resize(Math.max(1, Math.round(_0x5f0530?.width || element_29e41f.clientWidth || 1)), Math.max(1, Math.round(_0x5f0530?.height || element_29e41f.clientHeight || 1)));
        _0x2b687b.renderNow();
      };
      const ResizeObserver = this.window?.ResizeObserver;
      if (typeof ResizeObserver === "function") {
        this._sceneRuntimeResizeObserver = new ResizeObserver(_0x370c7f);
        this._sceneRuntimeResizeObserver.observe(element_29e41f);
      }
      _0x370c7f();
      const activeStoryboard3DScene = getActiveStoryboard3DScene(_0x20681b);
      if (activeStoryboard3DScene?.shots?.some(_0xbff91 => !_0xbff91.thumbnailUrl)) {
        this.window?.setTimeout?.(() => {
          if (!this._closed) {
            this._generateMissingShotThumbnails(activeStoryboard3DScene.id);
          }
        }, 0);
      }
      return true;
    } catch (error_54b680) {
      this._runtimeError = error_54b680?.message || String(error_54b680);
      this._runtimeFailureTitle = "3D 视口初始化失败";
      if (this.sceneRuntime === _0x2b687b) {
        this._disposeSceneRuntime();
      } else {
        _0x2b687b?.dispose?.();
      }
      this._showRuntimeFailure("3D 视口初始化失败", this._runtimeError);
      return false;
    }
  }
  async _renderShotCandidatePreviews(_0x19ab2a, _0x9b797b) {
    const sceneRuntime = this.sceneRuntime;
    if (!sceneRuntime) {
      return;
    }
    const _0x5f2d8f = ++this._candidateRenderToken;
    const URL = this.window?.URL || globalThis.URL;
    for (let _0x42da5d = 0; _0x42da5d < this.shotCandidates.length; _0x42da5d += 1) {
      const _0x43a06c = this.shotCandidates[_0x42da5d];
      if (_0x43a06c.thumbnailUrl || _0x5f2d8f !== this._candidateRenderToken) {
        continue;
      }
      const _0x81f8a8 = structuredClone(_0x19ab2a);
      const activeStoryboard3DScene = getActiveStoryboard3DScene(_0x81f8a8);
      const activeStoryboard3DShot = getActiveStoryboard3DShot(_0x81f8a8);
      if (!activeStoryboard3DScene || !activeStoryboard3DShot) {
        continue;
      }
      activeStoryboard3DShot.camera = structuredClone(_0x43a06c.camera);
      sceneRuntime.sync({
        project: _0x81f8a8,
        sceneId: activeStoryboard3DScene.id,
        selectedObjectIds: [],
        activeTool: "select"
      });
      sceneRuntime.renderNow();
      try {
        const _0x37a0b7 = await sceneRuntime.captureBlob({
          includeEditorOverlays: false
        });
        if (_0x5f2d8f !== this._candidateRenderToken) {
          return;
        }
        if (_0x37a0b7 && typeof URL?.createObjectURL === "function") {
          _0x43a06c.thumbnailUrl = URL.createObjectURL(_0x37a0b7);
          const _0x297a57 = this.root?.querySelector?.("[data-candidate-preview=\"" + _0x42da5d + "\"]");
          if (_0x297a57) {
            _0x297a57.innerHTML = "<img src=\"" + escapeHtml(_0x43a06c.thumbnailUrl) + "\" alt=\"候选镜头 " + (_0x42da5d + 1) + "\">";
          }
        }
      } catch (error_124550) {
        const _0x4eac36 = this.root?.querySelector?.("[data-candidate-preview=\"" + _0x42da5d + "\"]");
        if (_0x4eac36) {
          _0x4eac36.textContent = error_124550?.message || "候选预览失败";
        }
      }
    }
    if (_0x5f2d8f === this._candidateRenderToken && this.sceneRuntime === sceneRuntime) {
      sceneRuntime.sync({
        project: _0x19ab2a,
        sceneId: _0x19ab2a.activeSceneId,
        selectedObjectIds: _0x9b797b.selectedObjectIds,
        activeTool: _0x9b797b.activeTool
      });
      sceneRuntime.renderNow();
    }
  }
  _clearShotCandidates() {
    this._candidateRenderToken += 1;
    const URL = this.window?.URL || globalThis.URL;
    this.shotCandidates.forEach(_0x16339d => {
      if (_0x16339d.thumbnailUrl) {
        URL?.revokeObjectURL?.(_0x16339d.thumbnailUrl);
      }
    });
    this.shotCandidates = [];
  }
  async _renderShotFrame(_0x41302a, {
    width: _0x164dca,
    height: _0x47f18e
  } = {}) {
    return renderStoryboard3DShotFrame({
      shot: _0x41302a,
      width: _0x164dca,
      height: _0x47f18e,
      runtime: this.sceneRuntime,
      getProject: () => this.projectStore.getSnapshot(),
      getEditorState: () => this.editorStore.getSnapshot(),
      getHost: () => this.root?.querySelector?.("[data-storyboard-3d-runtime-host]"),
      windowObject: this.window
    });
  }
  _generateShotThumbnail(_0x3a092b, _0x344492) {
    this._shotThumbnailQueue = this._shotThumbnailQueue.catch(() => false).then(() => this._generateShotThumbnailNow(_0x3a092b, _0x344492));
    return this._shotThumbnailQueue;
  }
  async _generateShotThumbnailNow(_0x29d7dc, _0x34d84f) {
    if (this._closed || !this.sceneRuntime) {
      return false;
    }
    const snapshot = this.projectStore.getSnapshot();
    const _0xc63dd0 = snapshot.scenes.find(_0x588196 => _0x588196.id === _0x29d7dc);
    const _0x10500f = _0xc63dd0?.shots?.find(_0x4879cb => _0x4879cb.id === _0x34d84f);
    if (!_0x10500f) {
      return false;
    }
    const storyboard3DShotThumbnailToken = createStoryboard3DShotThumbnailToken(_0x29d7dc, _0x10500f);
    try {
      const _0x569200 = await this._renderShotFrame(_0x10500f, {
        width: 320,
        height: 180
      });
      const canvas_3eab22 = this.document?.createElement?.("canvas");
      if (!canvas_3eab22?.getContext) {
        return false;
      }
      canvas_3eab22.width = 320;
      canvas_3eab22.height = 180;
      canvas_3eab22.getContext("2d")?.drawImage?.(_0x569200?.image || _0x569200, 0, 0, 320, 180);
      const _0x23494a = canvas_3eab22.toDataURL?.("image/jpeg", 0.78) || "";
      _0x569200?.close?.();
      if (!_0x23494a) {
        return false;
      }
      const storyboard3DShotThumbnail = applyStoryboard3DShotThumbnail(this.projectStore.getSnapshot(), storyboard3DShotThumbnailToken, _0x23494a, {
        now: Date.now()
      });
      if (!storyboard3DShotThumbnail.applied) {
        return false;
      }
      this.projectStore.replaceProject(storyboard3DShotThumbnail.project, "shot-thumbnail");
      this._render();
      dispatchWorkspaceEvent(this.window, "storyboard-3d:preview-updated", {
        projectId: this.projectId,
        sceneId: _0x29d7dc,
        shotId: _0x34d84f,
        previewUrl: _0x23494a
      });
      return true;
    } catch (error_586bf2) {
      this._setMessage(error_586bf2?.message || String(error_586bf2));
      return false;
    }
  }
  async _generateMissingShotThumbnails(_0x3a214a) {
    const _0xd947df = this.projectStore.getSnapshot().scenes.find(_0x3a6941 => _0x3a6941.id === _0x3a214a);
    const _0xcf4753 = (_0xd947df?.shots || []).filter(_0x552734 => !_0x552734.thumbnailUrl).map(_0x5ace43 => _0x5ace43.id);
    for (const _0x377e3c of _0xcf4753) {
      if (this._closed || !this.sceneRuntime) {
        break;
      }
      await this._generateShotThumbnail(_0x3a214a, _0x377e3c);
    }
  }
  _syncHistoryButtons() {
    const _0xc04565 = this.commandHistory?.getSnapshot?.() || {};
    const _0x5f5454 = this.root?.querySelector?.("[data-storyboard-3d-action=\"undo\"]");
    const _0x227814 = this.root?.querySelector?.("[data-storyboard-3d-action=\"redo\"]");
    if (_0x5f5454) {
      _0x5f5454.disabled = !_0xc04565.canUndo;
    }
    if (_0x227814) {
      _0x227814.disabled = !_0xc04565.canRedo;
    }
  }
  _readCurrentCameraState() {
    const _0x1e0439 = this.sceneRuntime?.readCurrentCamera?.();
    if (_0x1e0439?.position && _0x1e0439?.forward) {
      const _0x46c946 = this.sceneRuntime?.getSceneView?.();
      const _0x110495 = Number(this.sceneRuntime?.getViewportFocalLength?.());
      return {
        position: [_0x1e0439.position.x, _0x1e0439.position.y, _0x1e0439.position.z],
        target: _0x46c946?.target ? [_0x46c946.target.x, _0x46c946.target.y, _0x46c946.target.z] : [_0x1e0439.position.x + _0x1e0439.forward.x * 10, _0x1e0439.position.y + _0x1e0439.forward.y * 10, _0x1e0439.position.z + _0x1e0439.forward.z * 10],
        focalLength: Number.isFinite(_0x110495) && _0x110495 > 0 ? _0x110495 : Number(_0x1e0439.focalLength) || 35,
        near: 0.1,
        far: 1000,
        aspectRatio: "16:9"
      };
    }
    return getActiveStoryboard3DShot(this.projectStore.getSnapshot())?.camera || null;
  }
  _previewFocalLength(_0x22394e) {
    const storyboard3DFocalPreset = getStoryboard3DFocalPreset(_0x22394e);
    const snapshot = this.projectStore.getSnapshot();
    const activeStoryboard3DScene = getActiveStoryboard3DScene(snapshot);
    const _0x44126d = this._readCurrentCameraState();
    if (!activeStoryboard3DScene || !_0x44126d) {
      return null;
    }
    const _0x10f21f = setStoryboard3DCameraFocalLength(_0x44126d, storyboard3DFocalPreset);
    const _0x2ece17 = guardStoryboard3DBackgroundCameraChange(activeStoryboard3DScene.background, _0x10f21f);
    if (!_0x2ece17.allowed) {
      this._setMessage(_0x2ece17.reason);
      return null;
    }
    this.viewportFocalLength = storyboard3DFocalPreset;
    this.sceneRuntime?.setViewportFocalLength?.(storyboard3DFocalPreset);
    const _0xea04b8 = this.root?.querySelector?.("[data-storyboard-3d-focal-slider]");
    if (_0xea04b8) {
      _0xea04b8.value = String(resolveStoryboard3DFocalPresetIndex(storyboard3DFocalPreset));
    }
    _0xea04b8?.setAttribute?.("aria-valuetext", storyboard3DFocalPreset + "mm");
    const _0x57cf50 = this.root?.querySelector?.("[data-storyboard-3d-focal-output]");
    if (_0x57cf50) {
      _0x57cf50.textContent = storyboard3DFocalPreset + "mm";
    }
    this.root?.querySelectorAll?.(".storyboard-3d-focal-ticks [data-focal-length]")?.forEach?.(element_3b29b3 => {
      element_3b29b3.classList.toggle("is-active", Number(element_3b29b3.dataset.focalLength) === storyboard3DFocalPreset);
    });
    const _0x78d3de = this.root?.querySelector?.(".storyboard-3d-viewport-hud > strong");
    if (_0x78d3de) {
      _0x78d3de.textContent = storyboard3DFocalPreset + "mm";
    }
    return {
      camera: _0x10f21f,
      focalLength: storyboard3DFocalPreset,
      scene: activeStoryboard3DScene
    };
  }
  _commitFocalLength(_0x52ffb2) {
    return Boolean(this._previewFocalLength(_0x52ffb2));
  }
  _restoreViewportFocalLength() {
    const _0x1c8349 = Number(this.viewportFocalLength);
    const _0x3ab55c = this._readCurrentCameraState();
    if (!Number.isFinite(_0x1c8349) || !_0x3ab55c) {
      return false;
    }
    return this.sceneRuntime?.setViewportFocalLength?.(_0x1c8349) === true;
  }
  _previewShotTimelineSample(_0x4cbaef) {
    if (!_0x4cbaef || !this.sceneRuntime) {
      return;
    }
    this.sceneRuntime.previewTimelineSample?.(_0x4cbaef);
    this._miniMapPreviewSceneView = null;
    this._scheduleMiniMapRefresh();
  }
  _clearShotTimelinePreview() {
    this.sceneRuntime?.clearPreviews?.();
    this._miniMapPreviewSceneView = null;
    this._scheduleMiniMapRefresh();
  }
  _syncAIAssistant() {
    const _0xfc8b26 = this.root?.querySelector?.("[data-storyboard-3d-ai-panel]");
    if (!_0xfc8b26) {
      return;
    }
    this._aiModelSelectorController?.destroy?.();
    this._aiModelSelectorController = null;
    _0xfc8b26.outerHTML = renderAIAssistant({
      ...this.aiState,
      modelId: this.aiModelId,
      provider: this.aiProvider,
      canUndoAI: this.commandHistory.getSnapshot().nextUndoLabel === "AI scene transaction"
    });
    this._bindAIAssistantModelSelector();
  }
  _bindAIAssistantModelSelector() {
    this._aiModelSelectorController?.destroy?.();
    this._aiModelSelectorController = null;
    const element_453486 = this.root?.querySelector?.(".storyboard-3d-ai-assistant [data-aigen-text-model-selector]");
    if (!element_453486) {
      return;
    }
    this._aiModelSelectorController = bindAIGenTextModelSelector(element_453486, {
      modelId: this.aiModelId,
      provider: this.aiProvider,
      getDisplayModelName: getDisplayModelName,
      documentObject: this.document,
      onChange: ({
        modelId: _0x430f14
      }) => {
        const storyboard3DTextModelSelection = resolveStoryboard3DTextModelSelection(_0x430f14);
        this.aiModelId = storyboard3DTextModelSelection.modelId;
        this.aiProvider = storyboard3DTextModelSelection.provider;
        const _0x4fd910 = this.root?.querySelector?.("[data-storyboard-3d-action=\"run-ai-command\"]");
        if (_0x4fd910) {
          const _0x5cf3ad = ["planning", "executing", "starting", "listening", "transcribing", "stopping"].includes(this.aiState.status);
          _0x4fd910.disabled = _0x5cf3ad || !this.aiProvider;
        }
      }
    });
    element_453486.querySelectorAll?.(".node-model-submenu")?.forEach(_0x21e289 => {
      _0x21e289.dataset.nodeSubmenuPlacement = "viewport-left";
    });
  }
  _syncViewportSettingControls() {
    for (const _0x50a0f8 of this.root?.querySelectorAll?.("[data-storyboard-3d-viewport-setting]") || []) {
      const attribute = _0x50a0f8.getAttribute("data-storyboard-3d-viewport-setting");
      if (_0x50a0f8.type === "checkbox") {
        _0x50a0f8.checked = this.viewportSettings[attribute] === true;
      } else if (attribute === "rotationSnapDegrees") {
        _0x50a0f8.value = String(Math.round(this.viewportSettings.rotationSnap * 180 / Math.PI));
      } else if (attribute in this.viewportSettings) {
        _0x50a0f8.value = String(this.viewportSettings[attribute]);
      }
    }
  }
  _syncNavigationSettingControls() {
    const unity = STORYBOARD_3D_NAVIGATION_PRESETS[this.navigationSettings.preset] || STORYBOARD_3D_NAVIGATION_PRESETS.unity;
    for (const element_e40a8d of this.root?.querySelectorAll?.("[data-storyboard-3d-navigation-preset]") || []) {
      const _0x3d6cb0 = element_e40a8d.value === unity.id;
      element_e40a8d.checked = _0x3d6cb0;
      element_e40a8d.closest(".storyboard-3d-navigation-preset")?.classList?.toggle?.("is-active", _0x3d6cb0);
    }
    for (const _0x5800b7 of this.root?.querySelectorAll?.("[data-storyboard-3d-navigation-setting]") || []) {
      const attribute = _0x5800b7.getAttribute("data-storyboard-3d-navigation-setting");
      if (_0x5800b7.type === "checkbox") {
        _0x5800b7.checked = this.navigationSettings[attribute] === true;
      } else {
        _0x5800b7.value = String(this.navigationSettings[attribute]);
      }
      const _0x4b3e8e = this.root?.querySelector?.("[data-storyboard-3d-navigation-output=\"" + attribute + "\"]");
      if (_0x4b3e8e) {
        _0x4b3e8e.textContent = Number(this.navigationSettings[attribute]).toFixed(2) + "×";
      }
    }
    const _0x35d137 = this.root?.querySelector?.("[data-storyboard-3d-navigation-current]");
    if (_0x35d137) {
      _0x35d137.textContent = unity.label;
    }
    for (const element_2c1478 of this.root?.querySelectorAll?.("[data-storyboard-3d-tool-shortcut]") || []) {
      const attribute = element_2c1478.getAttribute("data-storyboard-3d-tool-shortcut");
      const storyboard3DToolShortcut = getStoryboard3DToolShortcut(unity.id, attribute);
      const _0xd142d8 = element_2c1478.querySelector?.(".storyboard-3d-control-shortcut");
      if (_0xd142d8) {
        _0xd142d8.textContent = storyboard3DToolShortcut;
      }
      const attribute2 = element_2c1478.getAttribute("aria-label") || attribute;
      element_2c1478.setAttribute("title", storyboard3DToolShortcut ? attribute2 + " (" + storyboard3DToolShortcut + ")" : attribute2);
    }
    const _0x33f0e8 = this.root?.querySelector?.(".storyboard-3d-navigation-status:not(.is-fly-mode)");
    if (_0x33f0e8) {
      _0x33f0e8.textContent = getStoryboard3DNavigationHelpText({
        preset: unity.id
      });
    }
  }
  _saveNavigationSettings(_0x1821a4) {
    this.navigationSettings = saveStoryboard3DNavigationSettings(_0x1821a4, this.window?.localStorage);
    this._syncNavigationSettingControls();
  }
  _saveTransformSettings(_0x4d7c4b) {
    this.viewportSettings = saveStoryboard3DTransformSettings(_0x4d7c4b, this.window?.localStorage);
    this._syncViewportSettingControls();
    return this.viewportSettings;
  }
  _syncModelImportStatus() {
    const _0x5b54ba = this.root?.querySelector?.("[data-storyboard-3d-import-status]");
    if (_0x5b54ba && this.modelImportState) {
      _0x5b54ba.textContent = (this.modelImportState.fileName || "模型") + " · " + this.modelImportState.status + " · " + Math.round((this.modelImportState.progress || 0) * 100) + "%";
    }
  }
  _syncCharacterImagePoseUI(response_1aa0cb) {
    const _0x3ce1ed = String(response_1aa0cb?.objectId || "");
    const element_3ba5d4 = [...(this.root?.querySelectorAll?.("[data-storyboard-3d-character-pose]") || [])].find(_0xe9a851 => _0xe9a851.dataset.objectId === _0x3ce1ed);
    if (!element_3ba5d4) {
      return;
    }
    const _0x31d145 = response_1aa0cb.status === "running";
    const _0x7e3d68 = this.projectStore.getSnapshot().scenes?.flatMap(_0x57cb4 => _0x57cb4.objects || []).find(_0x5b1c09 => _0x5b1c09.id === _0x3ce1ed && _0x5b1c09.type === "character");
    const _0x59eafc = Object.keys(_0x7e3d68?.boneOverrides || {}).length > 0;
    element_3ba5d4.dataset.poseStatus = response_1aa0cb.status || "idle";
    element_3ba5d4.dataset.hasPose = String(_0x59eafc);
    element_3ba5d4.setAttribute("aria-busy", String(_0x31d145));
    const _0x43fbe0 = element_3ba5d4.querySelector("[data-storyboard-3d-action=\"extract-character-pose\"]");
    if (_0x43fbe0) {
      _0x43fbe0.disabled = _0x31d145;
      _0x43fbe0.textContent = _0x31d145 ? "识别中…" : "从图片提取姿势";
    }
    const element_541ba5 = element_3ba5d4.querySelector("[data-storyboard-3d-action=\"reset-character-pose\"], [data-storyboard-3d-action=\"cancel-character-pose\"]");
    if (element_541ba5) {
      element_541ba5.setAttribute("data-storyboard-3d-action", _0x31d145 ? "cancel-character-pose" : "reset-character-pose");
      element_541ba5.disabled = !_0x31d145 && !_0x59eafc;
      element_541ba5.textContent = _0x31d145 ? "取消识别" : "重置骨骼";
    }
    const _0x2bfac5 = element_3ba5d4.querySelector("[data-storyboard-3d-character-pose-status]");
    if (_0x2bfac5) {
      _0x2bfac5.textContent = getCharacterPoseStatusText(response_1aa0cb);
    }
  }
  _executeMutation({
    type: _0x3dfcd4,
    label: _0x51fc9f,
    mutate: _0x1dffbd,
    renderOptions = null
  }) {
    const _historyRenderOptions = this._historyRenderOptions;
    this._historyRenderOptions = renderOptions;
    try {
      return this.commandHistory.execute(createStoryboard3DProjectMutationCommand({
        type: _0x3dfcd4,
        label: _0x51fc9f,
        mutate: _0x1dffbd
      }));
    } finally {
      this._historyRenderOptions = _historyRenderOptions;
    }
  }
  _previewBackgroundCalibrationDrag(_0x34d729) {
    const snapshot = this.projectStore.getSnapshot();
    const activeStoryboard3DShot = getActiveStoryboard3DShot(snapshot);
    if (!_0x34d729?.imageUrl || !activeStoryboard3DShot?.camera) {
      return;
    }
    this.sceneRuntime?.previewCamera?.(deriveStoryboard3DBackgroundCamera(_0x34d729, activeStoryboard3DShot.camera));
  }
  _commitBackgroundCalibrationDrag(_0x17c726) {
    this._executeMutation({
      type: "adjust-background-perspective",
      label: "Adjust background perspective",
      mutate: _0x4567c3 => {
        const activeStoryboard3DScene = getActiveStoryboard3DScene(_0x4567c3);
        const activeStoryboard3DShot = getActiveStoryboard3DShot(_0x4567c3);
        if (!activeStoryboard3DScene?.background) {
          return _0x4567c3;
        }
        const _0x5c358e = updateStoryboard3DBackgroundCalibration(activeStoryboard3DScene.background, {
          horizonY: _0x17c726.horizonY,
          vanishingPoint: [..._0x17c726.vanishingPoint],
          calibrationMethod: "manual",
          calibrationConfidence: 1
        });
        if (activeStoryboard3DShot?.camera) {
          const storyboard3DBackgroundCamera = deriveStoryboard3DBackgroundCamera(_0x5c358e, activeStoryboard3DShot.camera);
          setStoryboard3DShotInitialCamera(activeStoryboard3DScene, activeStoryboard3DShot, storyboard3DBackgroundCamera);
          activeStoryboard3DScene.background = setStoryboard3DBackgroundCameraLock(_0x5c358e, _0x5c358e.lockedCamera, activeStoryboard3DShot.camera);
        } else {
          activeStoryboard3DScene.background = _0x5c358e;
        }
        return _0x4567c3;
      }
    });
  }
  _deleteObjects(_0x4c4b04) {
    const _0x4f554c = [...new Set((Array.isArray(_0x4c4b04) ? _0x4c4b04 : [_0x4c4b04]).map(_0xdb4564 => String(_0xdb4564 || "").trim()).filter(Boolean))];
    if (_0x4f554c.length === 0) {
      return false;
    }
    const _0x169328 = this.projectStore.getSnapshot().scenes.find(_0x3f855c => _0x3f855c.id === this.projectStore.getSnapshot().activeSceneId);
    const _0x19abd6 = _0x169328 ? directorDeletionImpact(_0x169328, _0x4f554c) : "";
    this._executeMutation({
      type: _0x4f554c.length === 1 ? "delete-object" : "delete-objects",
      label: _0x4f554c.length === 1 ? "Delete object" : "Delete objects",
      mutate: _0x386599 => {
        const index = _0x386599.scenes.findIndex(_0x15a437 => _0x15a437.id === _0x386599.activeSceneId);
        if (index < 0) {
          return _0x386599;
        }
        let _0x2a5b0f = _0x386599.scenes[index];
        _0x4f554c.forEach(_0x4b4388 => {
          const _0x2e5e59 = _0x2a5b0f.objects?.find(_0xd06ff8 => _0xd06ff8.id === _0x4b4388);
          if (!_0x2e5e59) {
            return;
          }
          if (_0x2e5e59.type === "camera") {
            const _0x41bee4 = _0x2a5b0f.shots?.find(_0x14f3a2 => _0x14f3a2.cameraId === _0x4b4388);
            _0x2a5b0f = _0x41bee4 ? deleteStoryboard3DShot(_0x2a5b0f, _0x41bee4.id) : {
              ..._0x2a5b0f,
              objects: _0x2a5b0f.objects.filter(_0x4d59eb => _0x4d59eb.id !== _0x4b4388)
            };
            return;
          }
          if (_0x2e5e59.type === "group") {
            _0x2a5b0f = deleteStoryboard3DSceneGroup(_0x2a5b0f, _0x4b4388, {
              deleteChildren: false
            });
            return;
          }
          _0x2a5b0f = {
            ..._0x2a5b0f,
            objects: _0x2a5b0f.objects.filter(_0xca2680 => _0xca2680.id !== _0x4b4388)
          };
        });
        _0x386599.scenes[index] = _0x2a5b0f;
        return _0x386599;
      }
    });
    this._setSelectedObjects([]);
    if (_0x19abd6) {
      this._setMessage(_0x19abd6);
    }
    this._render();
    return true;
  }
  _activateShotForCamera(_0x2a1fb1) {
    const snapshot = this.projectStore.getSnapshot();
    const activeStoryboard3DScene = getActiveStoryboard3DScene(snapshot);
    const _0x5d1823 = activeStoryboard3DScene?.shots?.find(_0x23e0a3 => _0x23e0a3.cameraId === _0x2a1fb1);
    if (!_0x5d1823) {
      return true;
    }
    const _0x128910 = guardStoryboard3DBackgroundCameraChange(activeStoryboard3DScene.background, _0x5d1823.camera);
    if (!_0x128910.allowed) {
      this._setMessage(_0x128910.reason);
      return false;
    }
    this.projectStore.selectShot(_0x5d1823.id);
    return true;
  }
  _focusCameraObject(_0x5ae977) {
    if (!_0x5ae977) {
      return;
    }
    const _0x374086 = () => this.viewportControls?.focusObject?.("camera", _0x5ae977);
    const _0x1d2691 = this.window?.requestAnimationFrame?.bind(this.window) || globalThis.requestAnimationFrame?.bind(globalThis);
    if (_0x1d2691) {
      _0x1d2691(_0x374086);
    } else {
      queueMicrotask(_0x374086);
    }
  }
  _recordTransformedKeyframes(_0x2c1f8c, _0x6221c4) {
    if (typeof this.projectStore?.getSnapshot !== "function") {
      this.shotTimelineController?.recordObjectTransforms?.(_0x2c1f8c, _0x6221c4);
      return;
    }
    const snapshot = this.projectStore.getSnapshot();
    const activeStoryboard3DScene = getActiveStoryboard3DScene(snapshot);
    const activeStoryboard3DShot = getActiveStoryboard3DShot(snapshot);
    const cameraId = activeStoryboard3DShot?.cameraId && _0x2c1f8c?.[activeStoryboard3DShot.cameraId];
    if (cameraId) {
      this.shotTimelineController?.recordCameraKeyframe?.(activeStoryboard3DShot.camera);
    }
    const _0x2266d4 = Object.fromEntries(Object.entries(_0x2c1f8c || {}).filter(([_0x176079]) => activeStoryboard3DScene?.objects?.find(_0x52701f => _0x52701f.id === _0x176079)?.type !== "camera"));
    if (Object.keys(_0x2266d4).length > 0) {
      this.shotTimelineController?.recordObjectTransforms?.(_0x2266d4, _0x6221c4);
    }
  }
  _commitObjectTransforms({
    sceneId: _0x5ed6a5,
    transforms: _0x352fd1,
    activeTool: _0x26ed7b,
    label: _0x8b64f1
  }) {
    const _0x56b278 = () => {
      const _0x5b4fc1 = this.commandHistory.execute(createStoryboard3DTransformCommand({
        sceneId: _0x5ed6a5,
        transforms: _0x352fd1,
        label: _0x8b64f1,
        mergeKey: false
      }));
      if (_0x5b4fc1 !== false) {
        this._recordTransformedKeyframes(_0x352fd1, _0x26ed7b);
      }
      return _0x5b4fc1;
    };
    if (this.shotTimelineController?.isAutoKeyEnabled?.() && typeof this.commandHistory.runTransaction === "function") {
      return this.commandHistory.runTransaction(_0x8b64f1 + " + Auto Key", _0x56b278);
    }
    return _0x56b278();
  }
  _applyDetectedBackgroundCalibration(_0x5a8594, {
    type = "calibrate-background",
    label = "Calibrate background"
  } = {}) {
    const defaultStoryboard3DCameraState = this._readCurrentCameraState?.() || createDefaultStoryboard3DCameraState();
    this._executeMutation({
      type: type,
      label: label,
      mutate: _0x40a021 => {
        const index = _0x40a021.scenes.findIndex(_0x2f860b => _0x2f860b.id === _0x40a021.activeSceneId);
        if (index < 0) {
          return _0x40a021;
        }
        let _0x549ad4 = _0x40a021.scenes[index];
        let _0x1c6e46 = _0x549ad4.shots?.find(_0x45dbfd => _0x45dbfd.id === _0x549ad4.activeShotId);
        if (!_0x1c6e46) {
          _0x549ad4 = appendShotFromCurrentView({
            scene: _0x549ad4,
            camera: defaultStoryboard3DCameraState
          });
          _0x40a021.scenes[index] = _0x549ad4;
          _0x1c6e46 = _0x549ad4.shots.find(_0xa38d29 => _0xa38d29.id === _0x549ad4.activeShotId);
        }
        if (!_0x1c6e46) {
          return _0x40a021;
        }
        const _0x4e441c = updateStoryboard3DBackgroundCalibration(_0x549ad4.background, _0x5a8594);
        const storyboard3DBackgroundCamera = deriveStoryboard3DBackgroundCamera(_0x4e441c, _0x1c6e46.camera);
        setStoryboard3DShotInitialCamera(_0x549ad4, _0x1c6e46, storyboard3DBackgroundCamera);
        _0x549ad4.background = setStoryboard3DBackgroundCameraLock(_0x4e441c, true, _0x1c6e46.camera);
        return _0x40a021;
      }
    });
    const storyboard3DViewportSettings = this.viewportControls?.updateSettings?.({
      groundLock: true
    }) || normalizeStoryboard3DViewportSettings({
      ...this.viewportSettings,
      groundLock: true
    });
    this._saveTransformSettings(storyboard3DViewportSettings);
    this.sceneRuntime?.setViewportUIPatch?.(this.viewportControls?.getDirectorUIPatch?.() || {});
    this.sceneEnvironmentOpen = true;
  }
  async _reanalyzeActiveBackground() {
    try {
      const activeStoryboard3DScene = getActiveStoryboard3DScene(this.projectStore.getSnapshot());
      const binaryAssetId = activeStoryboard3DScene?.background?.binaryAssetId;
      if (!activeStoryboard3DScene || !binaryAssetId) {
        throw new Error("当前背景缺少可重新分析的本地原图。");
      }
      this._setMessage("正在分析地面、地平线和消失点…");
      const _0x59cfdf = await this.binaryAssetRepository.get(binaryAssetId);
      const _0x1bb828 = restoreStoryboard3DStoredFile(_0x59cfdf?.primaryFile, this.window);
      if (!_0x1bb828) {
        throw new Error("无法读取当前背景原图。");
      }
      const _0x50f7f8 = await analyzeStoryboard3DBackgroundImage(_0x1bb828, {
        documentObject: this.document,
        imageBitmapFactory: typeof this.window?.createImageBitmap === "function" ? this.window.createImageBitmap.bind(this.window) : undefined
      });
      this._applyDetectedBackgroundCalibration(_0x50f7f8, {
        type: "reanalyze-background",
        label: "Reanalyze background"
      });
      this._setMessage("背景透视已重新匹配并锁定，当前匹配度 " + Math.round(_0x50f7f8.calibrationConfidence * 100) + "%。");
    } catch (error_5bffaa) {
      this._setMessage(error_5bffaa?.message || String(error_5bffaa));
    }
  }
  _getBackgroundImageController(_0x26733d) {
    const _0x2e25f0 = String(_0x26733d || "");
    if (!this.backgroundImageControllers.has(_0x2e25f0)) {
      this.backgroundImageControllers.set(_0x2e25f0, createStoryboard3DBackgroundImageController({
        urlApi: this.window?.URL || globalThis.URL
      }));
    }
    return this.backgroundImageControllers.get(_0x2e25f0);
  }
  _setImportedModelScene(_0x601bed, _0x85a944, _0x1b71c4 = null) {
    const _0x19967c = this.importedModelScenes.get(_0x601bed);
    if (_0x19967c && _0x19967c !== _0x85a944) {
      disposeCancelledStoryboard3DModelImportResult({
        parsed: {
          scene: _0x19967c
        }
      });
    }
    this.importedModelScenes.set(_0x601bed, setStoryboard3DModelNormalization(_0x85a944, _0x1b71c4));
  }
  _getAssetThumbnailRenderer() {
    if (!this.assetThumbnailRenderer) {
      this.assetThumbnailRenderer = createStoryboard3DAssetThumbnailRenderer({
        documentObject: this.document
      });
    }
    return this.assetThumbnailRenderer;
  }
  _syncAssetThumbnail(_0x2c4dd4, _0xc3b003, _0x564fde = "ready") {
    const _0x502c64 = "[data-storyboard-3d-asset-thumbnail][data-asset-id=\"" + (globalThis.CSS?.escape?.(_0x2c4dd4) || _0x2c4dd4) + "\"]";
    this.root?.querySelectorAll?.(_0x502c64)?.forEach(element_4fb4b4 => {
      element_4fb4b4.dataset.thumbnailStatus = _0x564fde;
      if (_0xc3b003) {
        const _0x11f8fa = this.assetLibrary.find(_0x2c4dd4);
        const element = this.document.createElement("img");
        element.src = _0xc3b003;
        element.alt = (_0x11f8fa?.name || "模型") + " 模型预览";
        element_4fb4b4.replaceChildren(element);
      } else if (_0x564fde === "unavailable") {
        const element = this.document.createElement("small");
        element.textContent = "暂无预览";
        element_4fb4b4.replaceChildren(element);
      }
    });
  }
  _ensureAssetThumbnail(_0x281f53) {
    const _0x372471 = this.assetLibrary.find(_0x281f53);
    if (!_0x372471 || this._assetThumbnailFailures.has(_0x372471.id)) {
      return Promise.resolve("");
    }
    const _0x5f63bf = storyboard3DAssetThumbnailCache.get(_0x372471);
    if (_0x5f63bf) {
      this._syncAssetThumbnail(_0x372471.id, _0x5f63bf);
      return Promise.resolve(_0x5f63bf);
    }
    if (this._assetThumbnailLoads.has(_0x372471.id)) {
      return this._assetThumbnailLoads.get(_0x372471.id);
    }
    const _0x3627ab = _0x372471.source?.kind === "builtin" ? createStoryboard3DBuiltinAssetThumbnailModel(_0x372471.source.assetId || _0x372471.id, {
      clayColor: _0x372471.tint
    }) : null;
    if (_0x372471.source?.kind !== "pack" && !this.importedModelScenes.has(_0x372471.id) && !_0x3627ab) {
      this._assetThumbnailFailures.add(_0x372471.id);
      this._syncAssetThumbnail(_0x372471.id, "", "unavailable");
      return Promise.resolve("");
    }
    this._syncAssetThumbnail(_0x372471.id, "", "loading");
    const _0x4b5bc8 = this._assetThumbnailQueue.catch(() => "").then(async () => {
      const _0x37a7d8 = _0x3627ab;
      try {
        if (this._closed) {
          return "";
        }
        const _0x1594ad = _0x37a7d8 || this.importedModelScenes.get(_0x372471.id) || (await this._loadPackAsset(_0x372471.id));
        if (!_0x1594ad || this._closed) {
          return "";
        }
        const _0xf63996 = this._getAssetThumbnailRenderer().render(_0x1594ad);
        storyboard3DAssetThumbnailCache.set(_0x372471, _0xf63996);
        this._syncAssetThumbnail(_0x372471.id, _0xf63996);
        return _0xf63996;
      } finally {
        if (_0x37a7d8) {
          disposeStoryboard3DAssetThumbnailModel(_0x37a7d8);
        }
      }
    }).catch(() => {
      this._assetThumbnailFailures.add(_0x372471.id);
      this._syncAssetThumbnail(_0x372471.id, "", "unavailable");
      return "";
    }).finally(() => this._assetThumbnailLoads.delete(_0x372471.id));
    this._assetThumbnailLoads.set(_0x372471.id, _0x4b5bc8);
    this._assetThumbnailQueue = _0x4b5bc8;
    return _0x4b5bc8;
  }
  _observeVisibleAssetThumbnails() {
    this._assetThumbnailObserver?.disconnect?.();
    this._assetThumbnailObserver = null;
    if (!this.editorStore.getSnapshot().assetLibraryOpen) {
      return;
    }
    const _0x57e5be = [...(this.root?.querySelectorAll?.("[data-storyboard-3d-asset-thumbnail][data-thumbnail-status=\"pending\"]") || [])];
    if (_0x57e5be.length === 0) {
      return;
    }
    const IntersectionObserver = this.window?.IntersectionObserver;
    if (typeof IntersectionObserver !== "function") {
      _0x57e5be.slice(0, 12).forEach(_0x11eec8 => {
        this._ensureAssetThumbnail(_0x11eec8.dataset.assetId);
      });
      return;
    }
    this._assetThumbnailObserver = new IntersectionObserver(_0x3d7fd5 => {
      _0x3d7fd5.forEach(_0x4bfe6e => {
        if (!_0x4bfe6e.isIntersecting) {
          return;
        }
        this._assetThumbnailObserver?.unobserve?.(_0x4bfe6e.target);
        this._ensureAssetThumbnail(_0x4bfe6e.target.dataset.assetId);
      });
    }, {
      root: this.root.querySelector(".storyboard-3d-asset-grid"),
      rootMargin: "120px"
    });
    _0x57e5be.forEach(_0x1de1b5 => this._assetThumbnailObserver.observe(_0x1de1b5));
  }
  async _loadModelPackStatus() {
    try {
      const status = await this.modelPackApi.getStatus();
      this.modelPackStatus = {
        ...status,
        loaded: true,
        error: ""
      };
      if (this._closed) {
        return this.modelPackStatus;
      }
      if (!status.installed) {
        this._setMessage("3D 模型包尚未安装，请返回 3D 场景预演首页完成下载后再使用 Agent。");
        return this.modelPackStatus;
      }
      this.assetLibrary.registerPackAssets(status.assets, {
        packId: status.packId
      });
      await this._hydratePackAssetsForProject();
      if (!this._closed && !this._runtimeError) {
        this._render();
      }
      return this.modelPackStatus;
    } catch (error_73facc) {
      const _0x22bc10 = "无法读取 3D 模型包：" + (error_73facc?.message || String(error_73facc));
      this.modelPackStatus = {
        loaded: true,
        installed: false,
        assets: [],
        error: _0x22bc10
      };
      this._setMessage(_0x22bc10);
      return this.modelPackStatus;
    }
  }
  async _requireInstalledModelPack() {
    const _0x4be108 = this._modelPackStatusPromise ? await this._modelPackStatusPromise : await this._loadModelPackStatus();
    if (!_0x4be108?.installed) {
      throw new Error(_0x4be108?.error || "3D 模型包尚未安装，无法生成场景。请先返回首页下载模型包。");
    }
    return _0x4be108;
  }
  async _loadPackAsset(_0xf199dd) {
    const _0x3c9124 = this.assetLibrary.find(_0xf199dd);
    if (_0x3c9124?.source?.kind !== "pack") {
      return null;
    }
    if (this.importedModelScenes.has(_0x3c9124.id)) {
      return this.importedModelScenes.get(_0x3c9124.id);
    }
    if (this._packAssetLoads.has(_0x3c9124.id)) {
      return this._packAssetLoads.get(_0x3c9124.id);
    }
    const _0x10c867 = (async () => {
      const assetFile = await this.modelPackApi.fetchAssetFile(_0x3c9124.source);
      const _0x379f31 = await importStoryboard3DModelFile(assetFile, {
        parsers: this.modelParsers,
        targetSize: getStoryboard3DAssetSpatialExtent(_0x3c9124)
      });
      await applyStoryboard3DTexturePolicy(_0x379f31.parsed.scene, {
        renderer: this.sceneRuntime?.bridge?.renderer
      });
      if (this._closed) {
        disposeCancelledStoryboard3DModelImportResult(_0x379f31);
        throw new Error("3D 编辑器已关闭。");
      }
      this._setImportedModelScene(_0x3c9124.id, _0x379f31.parsed.scene, _0x379f31.normalization);
      return _0x379f31.parsed.scene;
    })().catch(_0x41dfba => {
      this._packAssetLoads.delete(_0x3c9124.id);
      throw new Error("模型包素材“" + _0x3c9124.name + "”加载失败：" + (_0x41dfba?.message || String(_0x41dfba)));
    });
    this._packAssetLoads.set(_0x3c9124.id, _0x10c867);
    return _0x10c867;
  }
  async _hydratePackAssetsForProject() {
    const _0x11822e = [...new Set(this.projectStore.getSnapshot().scenes.flatMap(_0x1a5722 => _0x1a5722.objects.filter(_0x3b86ed => _0x3b86ed.type === "prop").map(_0x1191e5 => _0x1191e5.assetId)).filter(Boolean))];
    const _0x57f2ce = _0x11822e.filter(_0x130c04 => this.assetLibrary.find(_0x130c04)?.source?.kind === "pack");
    if (_0x57f2ce.length === 0) {
      return [];
    }
    const _0x5b4ef5 = await Promise.allSettled(_0x57f2ce.map(_0x2e2ac7 => this._loadPackAsset(_0x2e2ac7)));
    const _0x381386 = _0x5b4ef5.find(response_41b46e => response_41b46e.status === "rejected");
    if (_0x381386) {
      this._setMessage(_0x381386.reason?.message || String(_0x381386.reason));
    }
    return _0x5b4ef5;
  }
  async _ensurePackAssetsForCommands(_0x345172 = []) {
    await this._requireInstalledModelPack();
    const _0x144056 = [...new Set(_0x345172.filter(_0x8d8c89 => _0x8d8c89?.tool === "addProp").map(_0x247e42 => _0x247e42?.args?.assetId).filter(_0x21f7ed => this.assetLibrary.find(_0x21f7ed)?.source?.kind === "pack"))];
    await Promise.all(_0x144056.map(_0x19cefc => this._loadPackAsset(_0x19cefc)));
  }
  async _hydrateBinaryAssets() {
    const snapshot = this.projectStore.getSnapshot();
    const _0x47fbe9 = [...new Set(snapshot.scenes.flatMap(_0x44feac => _0x44feac.objects.filter(_0x1547c3 => _0x1547c3.type === "prop").map(_0x1c585a => _0x1c585a.assetId)).filter(Boolean))];
    const _0x554dd9 = [...new Set(snapshot.scenes.map(_0x93ed92 => _0x93ed92.background?.binaryAssetId).filter(Boolean))];
    const _0x4c421e = [...new Set([..._0x47fbe9, ..._0x554dd9])];
    if (_0x4c421e.length === 0) {
      return {
        restoredModels: 0,
        restoredBackgrounds: 0
      };
    }
    try {
      const many = await this.binaryAssetRepository.getMany(_0x4c421e);
      if (this._closed) {
        return {
          restoredModels: 0,
          restoredBackgrounds: 0
        };
      }
      let _0x3f75f5 = 0;
      const map = new Map();
      for (const _0x554e9e of many.filter(Boolean)) {
        const _0x30c65c = restoreStoryboard3DStoredFile(_0x554e9e.primaryFile, this.window);
        const _0x575fea = _0x554e9e.relatedFiles.map(_0x423ede => restoreStoryboard3DStoredFile(_0x423ede, this.window)).filter(Boolean);
        if (!_0x30c65c) {
          continue;
        }
        if (_0x554e9e.kind === "model") {
          const _0x4e17e7 = await importStoryboard3DModelFile(_0x30c65c, {
            parsers: this.modelParsers,
            relatedFiles: _0x575fea
          });
          if (this._closed) {
            disposeCancelledStoryboard3DModelImportResult(_0x4e17e7);
            break;
          }
          await applyStoryboard3DTexturePolicy(_0x4e17e7.parsed.scene, {
            renderer: this.sceneRuntime?.bridge?.renderer
          });
          if (this._closed) {
            disposeCancelledStoryboard3DModelImportResult(_0x4e17e7);
            break;
          }
          const assetDescriptor = _0x554e9e.descriptor?.assetDescriptor;
          if (assetDescriptor) {
            this.assetLibrary.registerImported(assetDescriptor);
          }
          this._setImportedModelScene(_0x554e9e.assetId, _0x4e17e7.parsed.scene, _0x4e17e7.normalization);
          _0x3f75f5 += 1;
        } else if (_0x554e9e.kind === "background") {
          snapshot.scenes.filter(_0x294c9c => _0x294c9c.background?.binaryAssetId === _0x554e9e.assetId).forEach(_0x32c517 => {
            const _0x3edd90 = this._getBackgroundImageController(_0x32c517.id).load(_0x30c65c);
            map.set(_0x32c517.id, _0x3edd90.imageUrl);
          });
        }
      }
      if (map.size > 0) {
        this.projectStore.updateProject("restore-background-assets", _0x59b71e => {
          _0x59b71e.scenes.forEach(_0x321368 => {
            if (_0x321368.background && map.has(_0x321368.id)) {
              _0x321368.background.imageUrl = map.get(_0x321368.id);
            }
          });
        });
      }
      if (_0x3f75f5 > 0 || map.size > 0) {
        this._render();
      }
      return {
        restoredModels: _0x3f75f5,
        restoredBackgrounds: map.size
      };
    } catch (error_2d8102) {
      if (!this._closed) {
        this._setMessage("本地 3D 资源恢复失败：" + (error_2d8102?.message || String(error_2d8102)));
      }
      return {
        restoredModels: 0,
        restoredBackgrounds: 0,
        error: error_2d8102
      };
    }
  }
  _getObject(_0x92fd32, _0x4dffa3) {
    const snapshot = this.projectStore.getSnapshot();
    const _0x417b3a = snapshot.scenes.find(_0xa98f1 => _0xa98f1.id === _0x92fd32);
    return _0x417b3a?.objects?.find(_0x833606 => _0x833606.id === _0x4dffa3) || null;
  }
  _handleRuntimePointerDown(event) {
    if (!this.sceneRuntime) {
      return;
    }
    const snapshot = this.editorStore.getSnapshot();
    const storyboard3DNavigationMode = resolveStoryboard3DNavigationMode(event, {
      flyMode: snapshot.flyMode,
      preset: this.navigationSettings.preset
    });
    if (storyboard3DNavigationMode) {
      const activeStoryboard3DScene = getActiveStoryboard3DScene(this.projectStore.getSnapshot());
      if (activeStoryboard3DScene?.background?.lockedCamera) {
        this._setMessage("背景机位已锁定；请先解除锁定再导航视口。");
        return;
      }
      const _0x305eea = this.sceneRuntime.getSceneView?.();
      const currentTarget = event.currentTarget;
      const _0x1293e7 = currentTarget?.getBoundingClientRect?.();
      if (!_0x305eea || !_0x1293e7?.width || !_0x1293e7?.height) {
        return;
      }
      event.preventDefault();
      event.stopPropagation();
      const _0x4c819d = structuredClone(storyboard3DNavigationMode === "fly-look" ? this._flySceneView || _0x305eea : _0x305eea);
      if (storyboard3DNavigationMode === "fly-look") {
        this._flySceneView = _0x4c819d;
      }
      const _0x50750a = this.sceneRuntime.readCurrentCamera?.();
      this._cameraDrag = {
        mode: storyboard3DNavigationMode,
        startX: event.clientX,
        startY: event.clientY,
        lastX: event.clientX,
        lastY: event.clientY,
        rect: _0x1293e7,
        sceneView: _0x4c819d,
        cameraPose: _0x50750a,
        fov: this.sceneRuntime.getViewportFov?.() ?? _0x50750a?.fov,
        latestSceneView: _0x4c819d,
        pointerId: event.pointerId,
        host: currentTarget
      };
      currentTarget?.classList?.add?.("is-camera-" + storyboard3DNavigationMode);
      try {
        currentTarget?.setPointerCapture?.(event.pointerId);
      } catch {}
      this.window?.addEventListener?.("pointermove", this._handleRuntimePointerMove, true);
      this.window?.addEventListener?.("pointerup", this._handleRuntimePointerUp, true);
      this.window?.addEventListener?.("pointercancel", this._handleRuntimePointerCancel, true);
      return;
    }
    if (event.button !== 0) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    const gizmoHandle = this.sceneRuntime.pickGizmoHandle(event.clientX, event.clientY);
    if (gizmoHandle && snapshot.selectedObjectIds.length > 0) {
      const _0xb2c912 = this.sceneRuntime.beginGizmoDrag({
        handleKey: gizmoHandle.handleKey,
        clientX: event.clientX,
        clientY: event.clientY
      });
      if (_0xb2c912) {
        const snapshot2 = this.projectStore.getSnapshot();
        const activeStoryboard3DScene = getActiveStoryboard3DScene(snapshot2);
        const _0x9ad0b1 = {};
        snapshot.selectedObjectIds.forEach(_0x13d73f => {
          const _0x154023 = activeStoryboard3DScene?.objects?.find(_0x27a741 => _0x27a741.id === _0x13d73f);
          if (_0x154023 && _0x154023.visible !== false && _0x154023.locked !== true && canStoryboard3DObjectUseTransformTool(_0x154023, snapshot.activeTool)) {
            _0x9ad0b1[_0x13d73f] = structuredClone(this.shotTimelineController?.getPreviewTransform?.(_0x13d73f) || _0x154023.transform);
          }
        });
        if (Object.keys(_0x9ad0b1).length > 0) {
          const storyboard3DTransformSession = createStoryboard3DTransformSession({
            sceneId: activeStoryboard3DScene.id,
            activeTool: snapshot.activeTool,
            initialTransforms: _0x9ad0b1,
            dragState: _0xb2c912,
            settings: {
              ...this.viewportSettings,
              groundPositions: this.sceneRuntime.resolveObjectGroundPositions?.(Object.keys(_0x9ad0b1))
            }
          });
          if (!storyboard3DTransformSession) {
            return;
          }
          if (storyboard3DTransformSession.forcedUniformScale) {
            this._setMessage("多选对象朝向不同，已使用均匀缩放以避免产生不可保存的剪切变形。");
          }
          storyboard3DTransformSession.pointerId = event.pointerId;
          storyboard3DTransformSession.host = event.currentTarget;
          this._gizmoDrag = storyboard3DTransformSession;
          this.sceneRuntime.setGizmoHoverHandle?.(null);
          this.sceneRuntime.setGizmoActiveHandle?.(gizmoHandle.handleKey);
          if (storyboard3DTransformSession.activeTool === "move") {
            const pivot = _0xb2c912.pivot || {
              x: 0,
              y: 0,
              z: 0
            };
            this.sceneRuntime.setGizmoMoveGuideLine?.({
              from: pivot,
              to: pivot
            });
          }
          event.currentTarget?.classList?.add?.("is-gizmo-dragging");
          try {
            event.currentTarget?.setPointerCapture?.(event.pointerId);
          } catch {}
          this.window?.addEventListener?.("pointermove", this._handleRuntimePointerMove, true);
          this.window?.addEventListener?.("pointerup", this._handleRuntimePointerUp, true);
          this.window?.addEventListener?.("pointercancel", this._handleRuntimePointerCancel, true);
          return;
        }
      }
    }
    const _0x51a696 = this.sceneRuntime.pick(event.clientX, event.clientY);
    const selectedObjectIds = snapshot.selectedObjectIds;
    if (STORYBOARD_3D_SELECT_MOVE_TOOLS.has(snapshot.activeTool) && !_0x51a696) {
      this._beginRuntimeSelectionBox(event, selectedObjectIds);
      return;
    }
    let _0x3e41e9 = _0x51a696 ? [_0x51a696.storyboardObjectId] : [];
    if (_0x51a696 && (event.shiftKey || event.ctrlKey || event.metaKey)) {
      _0x3e41e9 = selectedObjectIds.includes(_0x51a696.storyboardObjectId) ? selectedObjectIds.filter(_0x25656f => _0x25656f !== _0x51a696.storyboardObjectId) : [...selectedObjectIds, _0x51a696.storyboardObjectId];
    }
    if (_0x51a696?.storyboardObjectType === "camera" && _0x3e41e9.includes(_0x51a696.storyboardObjectId)) {
      if (!this._activateShotForCamera(_0x51a696.storyboardObjectId)) {
        return;
      }
    }
    this._setSelectedObjects(_0x3e41e9);
    this._render();
    if (_0x51a696?.storyboardObjectType === "camera" && _0x3e41e9.length === 1) {
      this._focusCameraObject(_0x51a696.storyboardObjectId);
    }
  }
  _beginRuntimeSelectionBox(event, _0x2d9c75 = []) {
    const currentTarget = event.currentTarget;
    if (!currentTarget) {
      return;
    }
    const _0x230b4f = this.document?.createElement?.("div") || null;
    if (_0x230b4f) {
      _0x230b4f.className = "storyboard-3d-selection-box";
      _0x230b4f.hidden = true;
      currentTarget.appendChild(_0x230b4f);
    }
    this._selectionDrag = {
      pointerId: event.pointerId,
      host: currentTarget,
      box: _0x230b4f,
      start: {
        clientX: event.clientX,
        clientY: event.clientY
      },
      initialObjectIds: [..._0x2d9c75],
      latestObjectIds: [..._0x2d9c75],
      additive: event.shiftKey === true,
      toggle: event.ctrlKey === true || event.metaKey === true,
      moved: false
    };
    currentTarget.classList?.add?.("is-box-selecting");
    this.sceneRuntime?.setGizmoHoverHandle?.(null);
    try {
      currentTarget.setPointerCapture?.(event.pointerId);
    } catch {}
    this.window?.addEventListener?.("pointermove", this._handleRuntimePointerMove, true);
    this.window?.addEventListener?.("pointerup", this._handleRuntimePointerUp, true);
    this.window?.addEventListener?.("pointercancel", this._handleRuntimePointerCancel, true);
  }
  _cleanupRuntimeSelectionBox(event_197f35) {
    this.window?.removeEventListener?.("pointermove", this._handleRuntimePointerMove, true);
    this.window?.removeEventListener?.("pointerup", this._handleRuntimePointerUp, true);
    this.window?.removeEventListener?.("pointercancel", this._handleRuntimePointerCancel, true);
    event_197f35?.box?.remove?.();
    event_197f35?.host?.classList?.remove?.("is-box-selecting");
    try {
      event_197f35?.host?.releasePointerCapture?.(event_197f35.pointerId);
    } catch {}
  }
  _finishRuntimeSelectionBox(_0x507834) {
    const _selectionDrag = this._selectionDrag;
    if (!_selectionDrag) {
      return false;
    }
    if (_selectionDrag.pointerId != null && _0x507834?.pointerId !== _selectionDrag.pointerId) {
      return false;
    }
    _0x507834?.preventDefault?.();
    _0x507834?.stopImmediatePropagation?.();
    this._cleanupRuntimeSelectionBox(_selectionDrag);
    this._selectionDrag = null;
    if (_selectionDrag.moved) {
      this._setSelectedObjects(_selectionDrag.latestObjectIds);
      this._render();
    } else if (!_selectionDrag.additive && !_selectionDrag.toggle) {
      this._setSelectedObjects([]);
      this._render();
    } else {
      this.sceneRuntime?.setSelection?.(_selectionDrag.initialObjectIds);
    }
    return true;
  }
  _cancelRuntimeSelection(event_55bcf3) {
    const _selectionDrag = this._selectionDrag;
    if (!_selectionDrag) {
      return false;
    }
    if (event_55bcf3 && _selectionDrag.pointerId != null && event_55bcf3.pointerId !== _selectionDrag.pointerId) {
      return false;
    }
    event_55bcf3?.preventDefault?.();
    event_55bcf3?.stopImmediatePropagation?.();
    this._cleanupRuntimeSelectionBox(_selectionDrag);
    this._selectionDrag = null;
    this.sceneRuntime?.setSelection?.(_selectionDrag.initialObjectIds);
    return true;
  }
  _handleRuntimePointerHover(event) {
    if (!this.sceneRuntime || this._gizmoDrag || this._selectionDrag || this._cameraDrag) {
      return;
    }
    const snapshot = this.editorStore.getSnapshot();
    const _0x14f640 = snapshot.selectedObjectIds.length === 0 ? null : this.sceneRuntime.pickGizmoHandle(event.clientX, event.clientY);
    this.sceneRuntime.setGizmoHoverHandle?.(_0x14f640?.handleKey || null);
    event.currentTarget?.classList?.toggle?.("is-gizmo-hovered", Boolean(_0x14f640));
  }
  _handleRuntimePointerLeave(event_55f797) {
    if (this._gizmoDrag || this._selectionDrag || this._cameraDrag) {
      return;
    }
    this.sceneRuntime?.setGizmoHoverHandle?.(null);
    event_55f797.currentTarget?.classList?.remove?.("is-gizmo-hovered");
  }
  _handleRuntimeContextMenu(event_f66558) {
    event_f66558.preventDefault();
  }
  _handleRuntimePointerMove(event) {
    const _cameraDrag = this._cameraDrag;
    if (_cameraDrag && this.sceneRuntime) {
      if (_cameraDrag.pointerId != null && event.pointerId !== _cameraDrag.pointerId) {
        return;
      }
      event.preventDefault();
      event.stopImmediatePropagation();
      const _0x571a83 = event.clientX - _cameraDrag.startX;
      const _0x316a90 = event.clientY - _cameraDrag.startY;
      const _0x5aab2b = _0x571a83 * this.navigationSettings.orbitSensitivity * (this.navigationSettings.invertOrbitX ? -1 : 1);
      const _0x4414d3 = _0x316a90 * this.navigationSettings.orbitSensitivity * (this.navigationSettings.invertOrbitY ? -1 : 1);
      const _0x3a0bdb = _0x571a83 * this.navigationSettings.panSensitivity;
      const _0x1601f1 = _0x316a90 * this.navigationSettings.panSensitivity;
      const _0x350c9e = _0x316a90 * this.navigationSettings.zoomSensitivity;
      if (_cameraDrag.mode === "fly-look") {
        const _flySceneView = this._flySceneView || _cameraDrag.latestSceneView;
        const _0x1d3f6c = event.clientX - _cameraDrag.lastX;
        const _0x126aa9 = event.clientY - _cameraDrag.lastY;
        _cameraDrag.lastX = event.clientX;
        _cameraDrag.lastY = event.clientY;
        _cameraDrag.latestSceneView = {
          ..._flySceneView,
          ...applySceneFlyLookDelta(_flySceneView, _0x1d3f6c, _0x126aa9, _cameraDrag.rect, {
            fov: _cameraDrag.fov
          })
        };
        this._flySceneView = _cameraDrag.latestSceneView;
      } else {
        const _0x51e91d = _cameraDrag.mode === "pan" ? applyScenePanDelta(_cameraDrag.sceneView, _cameraDrag.cameraPose, _0x3a0bdb, _0x1601f1, _cameraDrag.rect) : _cameraDrag.mode === "dolly" ? applySceneDollyDelta(_cameraDrag.sceneView, _0x350c9e) : applyOrbitDelta(_cameraDrag.sceneView, _0x5aab2b, _0x4414d3, _cameraDrag.rect, {
          fov: _cameraDrag.fov
        });
        _cameraDrag.latestSceneView = {
          ..._cameraDrag.sceneView,
          ..._0x51e91d
        };
      }
      this.sceneRuntime.previewSceneView(_cameraDrag.latestSceneView);
      this._miniMapPreviewSceneView = structuredClone(_cameraDrag.latestSceneView);
      this._scheduleMiniMapRefresh();
      return;
    }
    const _selectionDrag = this._selectionDrag;
    if (_selectionDrag && this.sceneRuntime) {
      if (_selectionDrag.pointerId != null && event.pointerId !== _selectionDrag.pointerId) {
        return;
      }
      event.preventDefault();
      event.stopImmediatePropagation();
      const storyboard3DSelectionRect = createStoryboard3DSelectionRect(_selectionDrag.start, event);
      _selectionDrag.moved = hasStoryboard3DSelectionDragMoved(storyboard3DSelectionRect);
      const _0x4a2ee5 = _selectionDrag.host?.getBoundingClientRect?.();
      if (_selectionDrag.box && _0x4a2ee5) {
        _selectionDrag.box.hidden = !_selectionDrag.moved;
        _selectionDrag.box.style.left = Math.max(0, storyboard3DSelectionRect.left - _0x4a2ee5.left) + "px";
        _selectionDrag.box.style.top = Math.max(0, storyboard3DSelectionRect.top - _0x4a2ee5.top) + "px";
        _selectionDrag.box.style.width = storyboard3DSelectionRect.width + "px";
        _selectionDrag.box.style.height = storyboard3DSelectionRect.height + "px";
      }
      if (_selectionDrag.moved) {
        const _0xd1afb = this.sceneRuntime.pickObjectsInRect(storyboard3DSelectionRect).map(_0x14ce75 => _0x14ce75.storyboardObjectId || _0x14ce75.objectId).filter(Boolean);
        _selectionDrag.latestObjectIds = mergeStoryboard3DBoxSelection({
          initialObjectIds: _selectionDrag.initialObjectIds,
          hitObjectIds: _0xd1afb,
          additive: _selectionDrag.additive,
          toggle: _selectionDrag.toggle
        });
        this.sceneRuntime.setSelection(_selectionDrag.latestObjectIds);
      }
      return;
    }
    const _gizmoDrag = this._gizmoDrag;
    if (!_gizmoDrag || !this.sceneRuntime) {
      return;
    }
    if (_gizmoDrag.pointerId != null && event.pointerId !== _gizmoDrag.pointerId) {
      return;
    }
    event.preventDefault();
    event.stopImmediatePropagation();
    const _0x56eed8 = this.sceneRuntime.sampleGizmoDragPoint(_gizmoDrag.dragState, event.clientX, event.clientY);
    if (!_0x56eed8) {
      return;
    }
    const gizmoDragValue = this.sceneRuntime.computeGizmoDragValue(_gizmoDrag.dragState, _0x56eed8);
    const _0x5bbd5f = updateStoryboard3DTransformSession(_gizmoDrag, gizmoDragValue, {
      precision: event.shiftKey === true,
      toggleSnap: event.ctrlKey === true || event.metaKey === true
    });
    this.sceneRuntime.previewObjectTransforms?.(_0x5bbd5f);
    if (_gizmoDrag.activeTool === "move") {
      const _0x11d630 = Object.keys(_0x5bbd5f)[0];
      const _0x5b7929 = _gizmoDrag.initialTransforms[_0x11d630];
      const _0x1ed941 = _0x5bbd5f[_0x11d630];
      const pivot = _gizmoDrag.dragState.pivot || {
        x: 0,
        y: 0,
        z: 0
      };
      this.sceneRuntime.setGizmoMoveGuideLine?.({
        from: pivot,
        to: {
          x: (pivot.x || 0) + (_0x1ed941?.position?.[0] || 0) - (_0x5b7929?.position?.[0] || 0),
          y: (pivot.y || 0) + (_0x1ed941?.position?.[1] || 0) - (_0x5b7929?.position?.[1] || 0),
          z: (pivot.z || 0) + (_0x1ed941?.position?.[2] || 0) - (_0x5b7929?.position?.[2] || 0)
        }
      });
    }
  }
  _handleRuntimePointerUp(_0x2b11d6) {
    if (this._finishRuntimeSelectionBox(_0x2b11d6)) {
      return;
    }
    const _cameraDrag = this._cameraDrag;
    if (_cameraDrag) {
      if (_cameraDrag.pointerId != null && _0x2b11d6?.pointerId !== _cameraDrag.pointerId) {
        return;
      }
      _0x2b11d6?.preventDefault?.();
      _0x2b11d6?.stopImmediatePropagation?.();
      this.window?.removeEventListener?.("pointermove", this._handleRuntimePointerMove, true);
      this.window?.removeEventListener?.("pointerup", this._handleRuntimePointerUp, true);
      this.window?.removeEventListener?.("pointercancel", this._handleRuntimePointerCancel, true);
      try {
        _cameraDrag.host?.releasePointerCapture?.(_cameraDrag.pointerId);
      } catch {}
      _cameraDrag.host?.classList?.remove?.("is-camera-orbit", "is-camera-pan", "is-camera-dolly", "is-camera-fly-look");
      this._cameraDrag = null;
      const _0x4c4e6f = _cameraDrag.mode === "fly-look";
      if (_0x4c4e6f) {
        this._flySceneView = structuredClone(_cameraDrag.latestSceneView);
        if (this._flyKeys.size > 0) {
          this.sceneRuntime?.previewSceneView?.(this._flySceneView);
        } else {
          this._finishFlyMovement();
        }
      } else {
        this.sceneRuntime?.commitSceneView?.(_cameraDrag.latestSceneView);
      }
      if (this.viewportControls) {
        this.viewportControls.sceneView = structuredClone(_cameraDrag.latestSceneView);
        const viewMode = this.viewportControls.getSnapshot?.().viewMode || this.viewportControls.viewMode;
        if (viewMode === "perspective") {
          this.viewportControls.perspectiveSceneView = structuredClone(_cameraDrag.latestSceneView);
        }
      }
      this._miniMapPreviewSceneView = null;
      this._scheduleMiniMapRefresh();
      if (!_0x4c4e6f && this.shotTimelineController?.isAutoKeyEnabled?.()) {
        this.shotTimelineController.recordCameraKeyframe(this._readCurrentCameraState());
      }
      return;
    }
    const _gizmoDrag = this._gizmoDrag;
    if (!_gizmoDrag) {
      return;
    }
    if (_gizmoDrag.pointerId != null && _0x2b11d6?.pointerId !== _gizmoDrag.pointerId) {
      return;
    }
    _0x2b11d6?.preventDefault?.();
    _0x2b11d6?.stopImmediatePropagation?.();
    this.window?.removeEventListener?.("pointermove", this._handleRuntimePointerMove, true);
    this.window?.removeEventListener?.("pointerup", this._handleRuntimePointerUp, true);
    this.window?.removeEventListener?.("pointercancel", this._handleRuntimePointerCancel, true);
    this.sceneRuntime?.clearPreviews?.();
    this.sceneRuntime?.clearGizmoState?.();
    _gizmoDrag.host?.classList?.remove?.("is-gizmo-dragging", "is-gizmo-hovered");
    try {
      _gizmoDrag.host?.releasePointerCapture?.(_gizmoDrag.pointerId);
    } catch {}
    this._gizmoDrag = null;
    this._commitObjectTransforms({
      sceneId: _gizmoDrag.sceneId,
      transforms: _gizmoDrag.latestTransforms,
      activeTool: _gizmoDrag.activeTool,
      label: _gizmoDrag.activeTool + " objects"
    });
  }
  _cancelRuntimeTransform(event_34a93e) {
    const _gizmoDrag = this._gizmoDrag;
    if (!_gizmoDrag) {
      return false;
    }
    if (event_34a93e && _gizmoDrag.pointerId != null && event_34a93e.pointerId !== _gizmoDrag.pointerId) {
      return false;
    }
    event_34a93e?.preventDefault?.();
    event_34a93e?.stopImmediatePropagation?.();
    this.window?.removeEventListener?.("pointermove", this._handleRuntimePointerMove, true);
    this.window?.removeEventListener?.("pointerup", this._handleRuntimePointerUp, true);
    this.window?.removeEventListener?.("pointercancel", this._handleRuntimePointerCancel, true);
    this.sceneRuntime?.clearPreviews?.();
    this.sceneRuntime?.clearGizmoState?.();
    _gizmoDrag.host?.classList?.remove?.("is-gizmo-dragging", "is-gizmo-hovered");
    try {
      _gizmoDrag.host?.releasePointerCapture?.(_gizmoDrag.pointerId);
    } catch {}
    this._gizmoDrag = null;
    return true;
  }
  _handleRuntimePointerCancel(_0x3e7623) {
    if (this._cancelRuntimeSelection(_0x3e7623)) {
      return;
    }
    if (this._cancelRuntimeTransform(_0x3e7623)) {
      return;
    }
    this._handleRuntimePointerUp(_0x3e7623);
  }
  _handleRuntimeWheel(event) {
    if (!this.sceneRuntime) {
      return;
    }
    const activeStoryboard3DScene = getActiveStoryboard3DScene(this.projectStore.getSnapshot());
    if (activeStoryboard3DScene?.background?.lockedCamera) {
      this._setMessage("背景机位已锁定；请先解除锁定再缩放视口。");
      return;
    }
    const _0x270e8d = this.sceneRuntime.getSceneView?.();
    if (!_0x270e8d) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    const _0x170e58 = event.currentTarget?.getBoundingClientRect?.();
    const _0x24b7d2 = this.navigationSettings.invertWheel ? -1 : 1;
    const _0x439502 = normalizeWheelDelta(event.deltaY, event.deltaMode, _0x170e58?.height || 800) * this.navigationSettings.zoomSensitivity * _0x24b7d2;
    const _0x3258fd = {
      ..._0x270e8d,
      ...applySceneZoomDelta(_0x270e8d, _0x439502)
    };
    this.sceneRuntime.previewSceneView(_0x3258fd);
    this.sceneRuntime.commitSceneView(_0x3258fd);
    this._scheduleMiniMapRefresh();
    if (this.viewportControls) {
      this.viewportControls.sceneView = structuredClone(_0x3258fd);
      if (this.viewportControls.getSnapshot?.().viewMode === "perspective") {
        this.viewportControls.perspectiveSceneView = structuredClone(_0x3258fd);
      }
    }
  }
  _handleMiniMapPointerDown(event) {
    const element_164ea3 = event.target?.closest?.(".storyboard-3d-mini-map-title");
    if (element_164ea3 && !event.target.closest("button") && event.button === 0) {
      const _0x1af466 = element_164ea3.closest(".storyboard-3d-mini-map-placeholder");
      const _0xc1f485 = _0x1af466?.closest?.(".storyboard-3d-viewport");
      const _0x2a8d9d = _0x1af466?.getBoundingClientRect?.();
      const _0x382b72 = _0xc1f485?.getBoundingClientRect?.();
      if (!_0x2a8d9d || !_0x382b72) {
        return;
      }
      event.preventDefault();
      event.stopImmediatePropagation();
      this._miniMapWindowDrag = {
        startX: event.clientX,
        startY: event.clientY,
        initial: {
          ...this.miniMapWindowOffset
        },
        maxLeft: Math.max(0, _0x382b72.width - _0x2a8d9d.width - 28),
        maxDown: Math.max(0, _0x382b72.height - _0x2a8d9d.height - 28)
      };
      this.window?.addEventListener?.("pointermove", this._handleMiniMapWindowMove, true);
      this.window?.addEventListener?.("pointerup", this._handleMiniMapWindowUp, true);
      this.window?.addEventListener?.("pointercancel", this._handleMiniMapWindowUp, true);
      return;
    }
    const element_5e60f5 = event.target?.closest?.(".storyboard-3d-mini-map-canvas [data-object-id]");
    if (!element_5e60f5 || event.button !== 0) {
      return;
    }
    const snapshot = this.projectStore.getSnapshot();
    const activeStoryboard3DScene = getActiveStoryboard3DScene(snapshot);
    const _0x2285a0 = activeStoryboard3DScene?.objects?.find(_0x3fcb08 => _0x3fcb08.id === element_5e60f5.dataset.objectId);
    const _0x18686c = element_5e60f5.closest(".storyboard-3d-mini-map-canvas");
    const _0x108b01 = _0x18686c?.getBoundingClientRect?.();
    if (!_0x2285a0 || _0x2285a0.locked || !_0x108b01?.width || !_0x108b01?.height) {
      return;
    }
    event.preventDefault();
    event.stopImmediatePropagation();
    this._setSelectedObjects([_0x2285a0.id]);
    const activeStoryboard3DShot = getActiveStoryboard3DShot(snapshot);
    this._miniMapDrag = {
      sceneId: activeStoryboard3DScene.id,
      objectId: _0x2285a0.id,
      object: _0x2285a0,
      rect: _0x108b01,
      projection: createMiniMapLayout(activeStoryboard3DScene, activeStoryboard3DShot, _0x108b01, this.miniMapZoom, this._miniMapFootprints, this._miniMapFrame?.worldBounds || null, this._getMiniMapCamera(activeStoryboard3DShot)).projection,
      transform: structuredClone(_0x2285a0.transform)
    };
    this.window?.addEventListener?.("pointermove", this._handleMiniMapPointerMove, true);
    this.window?.addEventListener?.("pointerup", this._handleMiniMapPointerUp, true);
    this.window?.addEventListener?.("pointercancel", this._handleMiniMapPointerUp, true);
  }
  _handleMiniMapPointerMove(event) {
    const _miniMapDrag = this._miniMapDrag;
    if (!_miniMapDrag) {
      return;
    }
    event.preventDefault?.();
    event.stopImmediatePropagation?.();
    _miniMapDrag.transform = computeStoryboard3DMiniMapObjectDrag({
      x: event.clientX - _miniMapDrag.rect.left,
      y: event.clientY - _miniMapDrag.rect.top
    }, _miniMapDrag.object, _miniMapDrag.projection);
    this.sceneRuntime?.previewObjectTransform?.(_miniMapDrag.objectId, _miniMapDrag.transform);
    const _0x28def8 = [...(this.root?.querySelectorAll?.(".storyboard-3d-mini-map-canvas [data-object-id]") || [])].find(_0x360a93 => _0x360a93.dataset.objectId === _miniMapDrag.objectId);
    const _0x2c5bc9 = projectStoryboard3DWorldToMiniMapRatio({
      x: _miniMapDrag.transform.position[0],
      z: _miniMapDrag.transform.position[2]
    }, _miniMapDrag.projection);
    _0x28def8?.style?.setProperty?.("--mini-x", _0x2c5bc9.x * 100 + "%");
    _0x28def8?.style?.setProperty?.("--mini-y", _0x2c5bc9.y * 100 + "%");
  }
  _scheduleMiniMapRefresh() {
    if (this._closed || !this.root || this._miniMapRefreshFrame !== null) {
      return;
    }
    const _0x2a9899 = this.window?.requestAnimationFrame?.bind?.(this.window);
    if (typeof _0x2a9899 !== "function") {
      this._refreshMiniMapFromRuntime();
      return;
    }
    this._miniMapRefreshFrame = _0x2a9899(() => {
      this._miniMapRefreshFrame = null;
      this._refreshMiniMapFromRuntime();
    });
  }
  _refreshMiniMapFromRuntime() {
    if (this._closed || !this.root || !this.sceneRuntime) {
      return;
    }
    this._miniMapFootprints = this.sceneRuntime.getMiniMapFootprints?.() || [];
    const snapshot = this.projectStore.getSnapshot();
    const activeStoryboard3DScene = getActiveStoryboard3DScene(snapshot);
    const activeStoryboard3DShot = getActiveStoryboard3DShot(snapshot);
    const _0x471d93 = this.root.querySelector(".storyboard-3d-mini-map-placeholder");
    if (!_0x471d93 || !activeStoryboard3DScene) {
      return;
    }
    const _0x35b386 = this._resolveMiniMapWorldBounds(activeStoryboard3DScene, activeStoryboard3DShot, this._miniMapFootprints);
    const _0x372aa1 = this._getMiniMapCamera(activeStoryboard3DShot);
    _0x471d93.innerHTML = renderMiniMap(activeStoryboard3DScene, activeStoryboard3DShot, {
      expanded: this.miniMapExpanded,
      zoom: this.miniMapZoom,
      footprints: this._miniMapFootprints,
      worldBounds: _0x35b386,
      camera: _0x372aa1
    });
  }
  _getMiniMapCamera(_0x30fb72) {
    return createStoryboard3DMiniMapCameraPose(_0x30fb72, this._miniMapPreviewSceneView || this.sceneRuntime?.getSceneView?.(), this.sceneRuntime?.readCurrentCamera?.());
  }
  _resolveMiniMapWorldBounds(_0x15b99a, _0x26bb5c, _0x873a03 = []) {
    const _0x1f3b17 = (_0x15b99a?.objects || []).filter(_0x5612d9 => _0x5612d9?.visible !== false).map(_0x2554cc => String(_0x2554cc.id || "")).filter(Boolean).sort();
    const _0x27cb76 = _0x1f3b17.join("|");
    const _0x2d36f3 = (_0x873a03 || []).some(_0x236018 => Array.isArray(_0x236018?.points) && _0x236018.points.length >= 3);
    if (!this._miniMapFrame || this._miniMapFrame.sceneId !== _0x15b99a?.id || this._miniMapFrame.objectSignature !== _0x27cb76 || !this._miniMapFrame.hasGeometry && _0x2d36f3) {
      this._miniMapFrame = {
        sceneId: _0x15b99a?.id || "",
        objectSignature: _0x27cb76,
        hasGeometry: _0x2d36f3,
        worldBounds: createMiniMapWorldBounds(_0x15b99a, _0x26bb5c, _0x873a03)
      };
    }
    return this._miniMapFrame.worldBounds;
  }
  _handleMiniMapPointerUp(_0x4c8f23) {
    const _miniMapDrag = this._miniMapDrag;
    if (!_miniMapDrag) {
      return;
    }
    _0x4c8f23?.preventDefault?.();
    _0x4c8f23?.stopImmediatePropagation?.();
    this.window?.removeEventListener?.("pointermove", this._handleMiniMapPointerMove, true);
    this.window?.removeEventListener?.("pointerup", this._handleMiniMapPointerUp, true);
    this.window?.removeEventListener?.("pointercancel", this._handleMiniMapPointerUp, true);
    this.sceneRuntime?.clearObjectTransformPreview?.(_miniMapDrag.objectId);
    this._miniMapDrag = null;
    this._commitObjectTransforms({
      sceneId: _miniMapDrag.sceneId,
      transforms: {
        [_miniMapDrag.objectId]: _miniMapDrag.transform
      },
      activeTool: "move",
      label: "Move object from mini map"
    });
  }
  _handleMiniMapWheel(event) {
    if (!event.target?.closest?.(".storyboard-3d-mini-map-placeholder")) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    this.miniMapZoom = Math.max(0.5, Math.min(3, this.miniMapZoom * Math.exp(-(Number(event.deltaY) || 0) * 0.001)));
    this._render();
  }
  _handleMiniMapWindowMove(event) {
    const _miniMapWindowDrag = this._miniMapWindowDrag;
    if (!_miniMapWindowDrag) {
      return;
    }
    event.preventDefault?.();
    event.stopImmediatePropagation?.();
    this.miniMapWindowOffset = {
      x: Math.max(-_miniMapWindowDrag.maxLeft, Math.min(0, _miniMapWindowDrag.initial.x + event.clientX - _miniMapWindowDrag.startX)),
      y: Math.max(0, Math.min(_miniMapWindowDrag.maxDown, _miniMapWindowDrag.initial.y + event.clientY - _miniMapWindowDrag.startY))
    };
    const _0x3359f4 = this.root?.querySelector?.(".storyboard-3d-mini-map-placeholder");
    _0x3359f4?.style?.setProperty?.("--mini-map-window-x", this.miniMapWindowOffset.x + "px");
    _0x3359f4?.style?.setProperty?.("--mini-map-window-y", this.miniMapWindowOffset.y + "px");
  }
  _handleMiniMapWindowUp(_0x85c12b) {
    if (!this._miniMapWindowDrag) {
      return;
    }
    _0x85c12b?.preventDefault?.();
    _0x85c12b?.stopImmediatePropagation?.();
    this._miniMapWindowDrag = null;
    this.window?.removeEventListener?.("pointermove", this._handleMiniMapWindowMove, true);
    this.window?.removeEventListener?.("pointerup", this._handleMiniMapWindowUp, true);
    this.window?.removeEventListener?.("pointercancel", this._handleMiniMapWindowUp, true);
  }
  _handleOutlineDragStart(_0x139714) {
    const _0x599564 = _0x139714.target?.closest?.(".storyboard-3d-scene-item[data-scene-id]");
    if (_0x599564 && _0x139714.dataTransfer) {
      _0x139714.dataTransfer.effectAllowed = "move";
      _0x139714.dataTransfer.setData("application/x-storyboard3d-scene", _0x599564.dataset.sceneId || "");
      return;
    }
    const _0x10cdc3 = _0x139714.target?.closest?.(".storyboard-3d-shot-card[data-shot-id]");
    if (_0x10cdc3 && _0x139714.dataTransfer) {
      _0x139714.dataTransfer.effectAllowed = "move";
      _0x139714.dataTransfer.setData("application/x-storyboard3d-shot", _0x10cdc3.dataset.shotId || "");
      return;
    }
    const _0xf68107 = _0x139714.target?.closest?.(".storyboard-3d-object-row[data-object-id]");
    if (!_0xf68107 || !_0x139714.dataTransfer) {
      return;
    }
    _0x139714.dataTransfer.effectAllowed = "move";
    _0x139714.dataTransfer.setData("text/storyboard3d-object-id", _0xf68107.dataset.objectId || "");
    _0x139714.dataTransfer.setData("text/plain", _0xf68107.dataset.objectId || "");
  }
  _handleOutlineDragOver(event) {
    if (event.target?.closest?.(".storyboard-3d-scene-item, .storyboard-3d-shot-card")) {
      event.preventDefault();
      if (event.dataTransfer) {
        event.dataTransfer.dropEffect = "move";
      }
      return;
    }
    if (!event.target?.closest?.(".storyboard-3d-outline-list")) {
      return;
    }
    const _0xb59af5 = event.target.closest(".storyboard-3d-object-row");
    if (_0xb59af5 && _0xb59af5.dataset.objectType !== "group") {
      return;
    }
    event.preventDefault();
    if (event.dataTransfer) {
      event.dataTransfer.dropEffect = "move";
    }
  }
  _handleOutlineDrop(event) {
    const _0x2f1369 = event.target?.closest?.(".storyboard-3d-scene-item[data-scene-id]");
    const _0x332c6a = event.dataTransfer?.getData?.("application/x-storyboard3d-scene") || "";
    if (_0x2f1369 && _0x332c6a) {
      event.preventDefault();
      this._executeMutation({
        type: "drag-reorder-scene",
        label: "Reorder scene",
        mutate: _0x17e8a0 => reorderStoryboard3DScene(_0x17e8a0, _0x332c6a, _0x17e8a0.scenes.findIndex(_0x4a503c => _0x4a503c.id === _0x2f1369.dataset.sceneId), {
          now: Date.now()
        })
      });
      this._render();
      return;
    }
    const _0xd9b28c = event.target?.closest?.(".storyboard-3d-shot-card[data-shot-id]");
    const _0x28133e = event.dataTransfer?.getData?.("application/x-storyboard3d-shot") || "";
    if (_0xd9b28c && _0x28133e) {
      event.preventDefault();
      this._executeMutation({
        type: "drag-reorder-shot",
        label: "Reorder shot",
        mutate: _0x1aeb94 => {
          const index = _0x1aeb94.scenes.findIndex(_0x518829 => _0x518829.id === _0x1aeb94.activeSceneId);
          const _0x4c346d = _0x1aeb94.scenes[index];
          if (_0x4c346d) {
            _0x1aeb94.scenes[index] = reorderStoryboard3DShot(_0x4c346d, _0x28133e, _0x4c346d.shots.findIndex(_0x29f821 => _0x29f821.id === _0xd9b28c.dataset.shotId));
          }
          return _0x1aeb94;
        }
      });
      this._render();
      return;
    }
    if (!event.target?.closest?.(".storyboard-3d-outline-list")) {
      return;
    }
    const _0x14913f = event.dataTransfer?.getData?.("text/storyboard3d-object-id") || event.dataTransfer?.getData?.("text/plain") || "";
    if (!_0x14913f) {
      return;
    }
    const _0x286695 = event.target.closest(".storyboard-3d-object-row");
    if (_0x286695 && _0x286695.dataset.objectType !== "group") {
      return;
    }
    event.preventDefault();
    const objectId = _0x286695?.dataset.objectId || null;
    try {
      this._executeMutation({
        type: "drag-object-parent",
        label: "Move object in hierarchy",
        mutate: _0x5532f3 => {
          const index = _0x5532f3.scenes.findIndex(_0x55dbce => _0x55dbce.id === _0x5532f3.activeSceneId);
          if (index >= 0) {
            _0x5532f3.scenes[index] = setStoryboard3DObjectParent(_0x5532f3.scenes[index], _0x14913f, objectId);
          }
          return _0x5532f3;
        }
      });
    } catch (error_4c01c0) {
      this._setMessage(error_4c01c0?.message || String(error_4c01c0));
    }
    this._render();
  }
  _render({
    preserveAssetLibrary = false
  } = {}) {
    if (!this.root) {
      return;
    }
    const _0x19fb8a = captureTimelinePresentation(this.root);
    const scrollTop = this.root.querySelector(".storyboard-3d-outline-list")?.scrollTop || 0;
    const _0x3f1e06 = this.root.querySelector(".storyboard-3d-object-properties-sidebar");
    const objectId = _0x3f1e06?.dataset.objectId || "";
    const scrollTop2 = _0x3f1e06?.querySelector(".storyboard-3d-object-properties-content")?.scrollTop || 0;
    const _0x231b6d = this.root.querySelector(".storyboard-3d-global-settings")?.open === true;
    this._aiModelSelectorController?.destroy?.();
    this._aiModelSelectorController = null;
    const snapshot = this.projectStore.getSnapshot();
    const snapshot2 = this.editorStore.getSnapshot();
    const activeStoryboard3DScene = getActiveStoryboard3DScene(snapshot);
    const activeStoryboard3DShot = getActiveStoryboard3DShot(snapshot);
    const _0x25b821 = snapshot2.selectedObjectIds.at(-1);
    const _0x4195c0 = activeStoryboard3DScene?.objects?.find(_0x54ef64 => _0x54ef64.id === _0x25b821);
    const _0x2e1b39 = snapshot2.assetLibraryOpen ? "assets" : this.rightSidebarMode === "object" && _0x4195c0 ? "object" : ["ai", "perspective"].includes(this.rightSidebarMode) ? this.rightSidebarMode : null;
    this.rightSidebarMode = _0x2e1b39;
    const innerWidth = this.window?.innerWidth || 1440;
    const storyboard3DRightSidebarWidth = normalizeStoryboard3DRightSidebarWidth(this.rightSidebarWidth, innerWidth, _0x2e1b39);
    const _0xbbcb21 = preserveAssetLibrary && _0x2e1b39 === "assets" ? this.root.querySelector(".storyboard-3d-right-sidebar") : null;
    const _0x7a3557 = _0xbbcb21?.contains?.(this.document?.activeElement) ? this.document.activeElement : null;
    _0xbbcb21?.remove?.();
    const viewMode = this.viewportControls?.getSnapshot?.().viewMode || "perspective";
    const _0x51d4da = this.shotTimelineController?.isDrawerOpen?.() === true;
    const height = this.root.getBoundingClientRect?.().height || this.window?.innerHeight || 900;
    const storyboard3DTimelineHeight = normalizeStoryboard3DTimelineHeight(this.timelineHeight, height);
    this.timelineHeight = storyboard3DTimelineHeight;
    const _0x3ceccb = this._getMiniMapCamera(activeStoryboard3DShot);
    const _0x1d6e22 = summarizeStoryboard3DProject(snapshot);
    const _0x2f2149 = this._resolveMiniMapWorldBounds(activeStoryboard3DScene, activeStoryboard3DShot, this._miniMapFootprints);
    const _0xfc7f77 = snapshot2.assetLibraryOpen ? this.assetLibrary.list({
      query: this.assetQuery,
      category: this.assetCategory === "favorite" ? "all" : this.assetCategory,
      limit: 1600
    }).filter(_0xdb492e => this.assetCategory !== "favorite" || this.favoriteAssetIds.has(_0xdb492e.id)) : [];
    const _0x4c2e4d = _0xfc7f77.slice(0, this.assetVisibleLimit).map(_0x4ddbe6 => ({
      ..._0x4ddbe6,
      thumbnailUrl: _0x4ddbe6.thumbnailUrl || storyboard3DAssetThumbnailCache.get(_0x4ddbe6)
    }));
    const element_448062 = this.sceneRuntime ? this.root.querySelector("[data-storyboard-3d-runtime-host]") : null;
    element_448062?.remove?.();
    if (!element_448062) {
      this._disposeSceneRuntime();
    }
    this.root.innerHTML = "<div class=\"storyboard-3d-editor-shell " + (_0x2e1b39 ? "is-right-sidebar-open" : "") + "\">\n      <header class=\"storyboard-3d-editor-topbar\">\n        <div class=\"storyboard-3d-editor-identity\">\n          <span class=\"storyboard-3d-editor-mark\" aria-hidden=\"true\">3D</span>\n          <label>\n            <span>" + escapeHtml(t("storyboard3d.editor.projectName")) + "</span>\n            <input type=\"text\" value=\"" + escapeHtml(snapshot.name) + "\" maxlength=\"120\" data-storyboard-3d-project-name aria-label=\"" + escapeHtml(t("storyboard3d.editor.projectName")) + "\">\n          </label>\n          <span class=\"storyboard-3d-save-status\" data-storyboard-3d-save-status data-status=\"" + escapeHtml(this.projectStore.getSaveStatus()) + "\">" + escapeHtml(getSaveStatusLabel(this.projectStore.getSaveStatus())) + "</span>\n        </div>\n        <nav class=\"storyboard-3d-mode-switcher\" aria-label=\"" + escapeHtml(t("storyboard3d.editor.modeAria")) + "\">\n          <button type=\"button\" class=\"is-active\" aria-pressed=\"true\">" + escapeHtml(t("storyboard3d.editor.editMode")) + "</button>\n          <button type=\"button\" data-storyboard-3d-action=\"open-explore\">" + escapeHtml(t("storyboard3d.editor.exploreMode")) + "</button>\n        </nav>\n        <div class=\"storyboard-3d-topbar-actions\">\n          <button type=\"button\" class=\"storyboard-3d-asset-library-trigger " + (_0x2e1b39 === "assets" ? "is-active" : "") + "\" data-storyboard-3d-action=\"open-asset-library\" aria-controls=\"storyboard3DRightSidebar\" aria-expanded=\"" + (_0x2e1b39 === "assets") + "\"><span aria-hidden=\"true\">◇</span>模型库</button>\n          " + renderNavigationSettings(this.navigationSettings, {
      open: _0x231b6d,
      viewportSettings: this.viewportSettings
    }) + "\n          <button type=\"button\" class=\"storyboard-3d-ai-sidebar-trigger " + (_0x2e1b39 === "ai" ? "is-active" : "") + "\" data-storyboard-3d-action=\"toggle-ai-sidebar\" aria-controls=\"storyboard3DRightSidebar\" aria-expanded=\"" + (_0x2e1b39 === "ai") + "\"><span aria-hidden=\"true\">✦</span>AI 助手</button>\n          <button type=\"button\" data-storyboard-3d-action=\"undo\" title=\"Ctrl+Z\">撤销</button>\n          <button type=\"button\" data-storyboard-3d-action=\"redo\" title=\"Ctrl+Shift+Z\">重做</button>\n          <button type=\"button\" class=\"storyboard-3d-export-trigger\" data-storyboard-3d-action=\"export-storyboard\">导出分镜</button>\n        </div>\n      </header>\n\n      <div class=\"storyboard-3d-editor-main\" style=\"--storyboard-3d-right-sidebar-width:" + storyboard3DRightSidebarWidth + "px\">\n        <main class=\"storyboard-3d-viewport-column " + (_0x51d4da ? "is-timeline-open" : "is-timeline-collapsed") + "\" style=\"--storyboard-3d-timeline-height:" + storyboard3DTimelineHeight + "px\">\n          <section class=\"storyboard-3d-viewport\" tabindex=\"0\" aria-label=\"" + escapeHtml(t("storyboard3d.editor.viewport")) + "\">\n            <div class=\"storyboard-3d-tool-rail\" role=\"toolbar\" aria-label=\"" + escapeHtml(t("storyboard3d.editor.tools")) + "\">\n              " + renderStoryboard3DIconButton({
      action: "add-light",
      icon: "light",
      label: "添加灯光"
    }) + "\n              " + renderStoryboard3DIconButton({
      action: "open-background-perspective",
      icon: "background",
      label: "图像透视匹配",
      active: _0x2e1b39 === "perspective",
      className: "storyboard-3d-background-match-trigger"
    }) + "\n            </div>\n            <div class=\"storyboard-3d-view-controls\" role=\"toolbar\" aria-label=\"视图控制\">\n              " + renderStoryboard3DIconButton({
      action: "set-viewport-view",
      icon: "perspective",
      label: "透视视图",
      active: viewMode === "perspective",
      dataView: "perspective"
    }) + "\n              " + renderStoryboard3DIconButton({
      action: "set-viewport-view",
      icon: "top",
      label: "顶视图",
      active: viewMode === "top",
      dataView: "top"
    }) + "\n              " + renderStoryboard3DIconButton({
      action: "set-viewport-view",
      icon: "front",
      label: "前视图",
      active: viewMode === "front",
      dataView: "front"
    }) + "\n              " + renderStoryboard3DIconButton({
      action: "set-viewport-view",
      icon: "right",
      label: "右视图",
      active: viewMode === "right",
      dataView: "right"
    }) + "\n            </div>\n            <details class=\"storyboard-3d-object-popover\" " + (snapshot2.objectOutlineOpen ? "open" : "") + ">\n              <summary data-storyboard-3d-action=\"toggle-object-outline\"><span>对象</span><small>" + _0x1d6e22.objectCount + "</small></summary>\n              <div class=\"storyboard-3d-object-outline\">\n                <div class=\"storyboard-3d-object-popover-heading\">\n                  <span>" + escapeHtml(activeStoryboard3DScene?.name || "当前场景") + "</span>\n                  <button type=\"button\" data-storyboard-3d-action=\"group-selected\" title=\"将当前选中对象创建为分组\">分组</button>\n                </div>\n                <div class=\"storyboard-3d-outline-filters\"><input type=\"search\" value=\"" + escapeHtml(this.outlineQuery) + "\" placeholder=\"搜索对象\" data-storyboard-3d-outline-query><select data-storyboard-3d-outline-type>" + ["all", "camera", "character", "prop", "light", "group"].map(_0x143e95 => "<option value=\"" + _0x143e95 + "\" " + (_0x143e95 === this.outlineType ? "selected" : "") + ">" + (_0x143e95 === "all" ? "全部类型" : _0x143e95) + "</option>").join("") + "</select></div>\n                <div class=\"storyboard-3d-outline-list\">" + renderObjectOutline(activeStoryboard3DScene, snapshot2.selectedObjectIds, {
      query: this.outlineQuery,
      type: this.outlineType
    }) + "</div>\n              </div>\n            </details>\n            <div class=\"storyboard-3d-viewport-stage\">\n              <div class=\"storyboard-3d-runtime-host\" data-storyboard-3d-runtime-host></div>\n              " + renderBackgroundCalibrationGuide(activeStoryboard3DScene?.background) + "\n              <div class=\"storyboard-3d-runtime-status\" data-storyboard-3d-runtime-status hidden></div>\n            </div>\n            <div class=\"storyboard-3d-viewport-toolbar\" role=\"toolbar\" aria-label=\"常用 3D 工具\">\n              " + renderStoryboard3DToolButton("select", snapshot2.activeTool === "select", this.navigationSettings.preset) + "\n              " + renderStoryboard3DToolButton("move", snapshot2.activeTool === "move", this.navigationSettings.preset) + "\n              " + renderStoryboard3DIconButton({
      action: "toggle-fly-mode",
      icon: "fly",
      label: "飞行模式",
      shortcut: "Shift+F",
      active: snapshot2.flyMode,
      className: "storyboard-3d-fly-mode-button"
    }) + "\n              " + renderStoryboard3DIconButton({
      action: "focus-selection",
      icon: "focus",
      label: "聚焦选中",
      shortcut: "F",
      disabled: snapshot2.selectedObjectIds.length === 0
    }) + "\n              " + renderStoryboard3DIconButton({
      action: "add-shot",
      icon: "camera",
      label: t("storyboard3d.editor.addShot"),
      title: t("storyboard3d.editor.addShotDescription"),
      className: "storyboard-3d-add-shot-control"
    }) + "\n              <span class=\"storyboard-3d-view-controls-separator\" aria-hidden=\"true\"></span>\n              " + renderStoryboard3DToolButton("rotate", snapshot2.activeTool === "rotate", this.navigationSettings.preset) + "\n              " + renderStoryboard3DToolButton("scale", snapshot2.activeTool === "scale", this.navigationSettings.preset) + "\n              <span class=\"storyboard-3d-view-controls-separator\" aria-hidden=\"true\"></span>\n              " + renderStoryboard3DViewportSettingButton({
      field: "transformSpace",
      icon: "transformSpace",
      label: this.viewportSettings.transformSpace === "local" ? "本地坐标" : "世界坐标",
      active: this.viewportSettings.transformSpace === "local",
      hidden: snapshot2.activeTool === "scale"
    }) + "\n              " + renderStoryboard3DViewportSettingButton({
      field: "snapEnabled",
      icon: "snap",
      label: "启用步进吸附",
      active: this.viewportSettings.snapEnabled
    }) + "\n              " + renderStoryboard3DViewportSettingButton({
      field: "groundLock",
      icon: "ground",
      label: "地面吸附",
      active: this.viewportSettings.groundLock,
      hidden: !STORYBOARD_3D_SELECT_MOVE_TOOLS.has(snapshot2.activeTool)
    }) + "\n              " + renderStoryboard3DViewportSettingButton({
      field: "uniformScale",
      icon: "uniform",
      label: "均匀缩放",
      active: this.viewportSettings.uniformScale,
      hidden: snapshot2.activeTool !== "scale"
    }) + "\n            </div>\n            " + renderStoryboard3DIconButton({
      action: "fit-all",
      icon: "fit",
      label: "适配全部",
      shortcut: "Home",
      className: "storyboard-3d-fit-all-control"
    }) + "\n            " + renderStoryboard3DFocalControl(activeStoryboard3DScene, this.viewportFocalLength) + "\n            <div class=\"storyboard-3d-viewport-hud\">\n              <span class=\"storyboard-3d-navigation-status " + (snapshot2.flyMode ? "is-fly-mode" : "") + "\">" + escapeHtml(getStoryboard3DNavigationHelpText({
      flyMode: snapshot2.flyMode,
      preset: this.navigationSettings.preset
    })) + "</span>\n              <span>" + escapeHtml(activeStoryboard3DShot?.shotSize || "MED") + "</span>\n              <span>" + escapeHtml(activeStoryboard3DShot?.shotAngle || "eye") + "</span>\n              <strong>" + escapeHtml(formatFocalLength(this.viewportFocalLength) + "mm") + "</strong>\n            </div>\n            <div class=\"storyboard-3d-mini-map-placeholder " + (this.miniMapExpanded ? "is-expanded" : "") + "\" style=\"--mini-map-window-x:" + this.miniMapWindowOffset.x + "px;--mini-map-window-y:" + this.miniMapWindowOffset.y + "px\">" + renderMiniMap(activeStoryboard3DScene, activeStoryboard3DShot, {
      expanded: this.miniMapExpanded,
      zoom: this.miniMapZoom,
      footprints: this._miniMapFootprints,
      worldBounds: _0x2f2149,
      camera: _0x3ceccb
    }) + "</div>\n          </section>\n          <section class=\"storyboard-3d-shot-dock " + (_0x51d4da ? "is-timeline-open" : "is-timeline-collapsed") + "\" aria-label=\"" + escapeHtml(t("storyboard3d.editor.shots")) + "\">\n            <div class=\"storyboard-3d-shot-strip\">" + renderShotStrip(activeStoryboard3DScene, {
      timelineOpen: _0x51d4da
    }) + "</div>\n            " + renderShotTimelineDrawerHandle(_0x51d4da, storyboard3DTimelineHeight) + "\n            <div class=\"storyboard-3d-timeline-drawer-content\" aria-hidden=\"" + !_0x51d4da + "\" " + (_0x51d4da ? "" : "inert") + ">\n              " + (this.shotTimelineController?.render?.() || "") + "\n            </div>\n          </section>\n        </main>\n        " + (snapshot2.assetLibraryOpen && !_0xbbcb21 ? renderAssetLibraryRightSidebar({
      assets: _0x4c2e4d,
      totalCount: _0xfc7f77.length,
      hasMore: _0xfc7f77.length > _0x4c2e4d.length,
      query: this.assetQuery,
      category: this.assetCategory,
      favoriteIds: this.favoriteAssetIds,
      importState: this.modelImportState,
      sidebarWidth: storyboard3DRightSidebarWidth,
      layoutWidth: innerWidth
    }) : "") + "\n        " + (_0x2e1b39 === "object" ? renderObjectPropertiesRightSidebar({
      object: _0x4195c0,
      selectedBoneName: this.characterBoneSelection.get(_0x4195c0?.id) || "Head",
      characterPoseState: _0x4195c0?.type === "character" ? reconcileCharacterPoseState(_0x4195c0, this.characterImagePoseController.getSnapshot(_0x4195c0.id)) : null,
      assetDescriptor: _0x4195c0?.type === "prop" ? this.assetLibrary.find(_0x4195c0.assetId) : null,
      sceneGroups: activeStoryboard3DScene?.objects?.filter(_0x2eec77 => _0x2eec77.type === "group") || []
    }, {
      sidebarWidth: storyboard3DRightSidebarWidth,
      layoutWidth: innerWidth
    }) : "") + "\n        " + (_0x2e1b39 === "perspective" ? renderBackgroundPerspectiveRightSidebar({
      scene: activeStoryboard3DScene,
      activeShot: activeStoryboard3DShot
    }, {
      sidebarWidth: storyboard3DRightSidebarWidth,
      layoutWidth: innerWidth
    }) : "") + "\n        " + (_0x2e1b39 === "ai" ? renderAIAssistantRightSidebar({
      ...this.aiState,
      modelId: this.aiModelId,
      provider: this.aiProvider,
      canUndoAI: this.commandHistory.getSnapshot().nextUndoLabel === "AI scene transaction"
    }, {
      sidebarWidth: storyboard3DRightSidebarWidth,
      layoutWidth: innerWidth
    }) : "") + "\n      </div>\n\n      " + (this.exploreOpen ? renderShotExplorePanel(this.shotCandidates, this.exploreFilter) : "") + "\n\n      <input type=\"file\" accept=\"" + STORYBOARD_3D_MODEL_ACCEPT + ",.bin,.png,.jpg,.jpeg,.webp,.ktx2\" data-storyboard-3d-model-input multiple hidden>\n      <input type=\"file\" accept=\"image/*\" data-storyboard-3d-background-input hidden>\n      <input type=\"file\" accept=\"image/jpeg,image/png,image/webp,.jpg,.jpeg,.png,.webp\" data-storyboard-3d-pose-image-input hidden>\n      <div class=\"storyboard-3d-editor-message\" data-storyboard-3d-message role=\"status\" aria-live=\"polite\" " + (this._message ? "" : "hidden") + ">" + escapeHtml(this._message) + "</div>\n    </div>";
    const _0x2052c = this.root.querySelector(".storyboard-3d-outline-list");
    if (_0x2052c) {
      _0x2052c.scrollTop = scrollTop;
    }
    const _0x7f2e3b = this.root.querySelector(".storyboard-3d-object-properties-content");
    if (_0x7f2e3b && objectId && objectId === _0x4195c0?.id) {
      _0x7f2e3b.scrollTop = scrollTop2;
    }
    if (_0xbbcb21) {
      this.root.querySelector(".storyboard-3d-editor-main")?.append?.(_0xbbcb21);
      _0x7a3557?.focus?.({
        preventScroll: true
      });
    }
    const _0xe08971 = this.root.querySelector("[data-storyboard-3d-runtime-host]");
    if (element_448062 && _0xe08971 && this.sceneRuntime) {
      _0xe08971.replaceWith(element_448062);
      try {
        this.sceneRuntime.sync({
          project: snapshot,
          sceneId: snapshot.activeSceneId,
          selectedObjectIds: snapshot2.selectedObjectIds,
          activeTool: snapshot2.activeTool
        });
        if (this.viewportControls) {
          const sceneView = this.sceneRuntime.getSceneView();
          this.viewportControls.sceneView = sceneView;
          if (this.viewportControls.viewMode === "perspective") {
            this.viewportControls.perspectiveSceneView = structuredClone(sceneView);
          }
        }
        this._restoreViewportFocalLength();
        const _0xf1f5f2 = element_448062.getBoundingClientRect?.();
        this.sceneRuntime.resize(_0xf1f5f2?.width, _0xf1f5f2?.height);
      } catch (error_19cc3d) {
        this._runtimeError = error_19cc3d?.message || String(error_19cc3d);
        this._disposeSceneRuntime();
      }
    }
    this._syncResponsiveState();
    this._syncHistoryButtons();
    if (!this.sceneRuntime && !this._runtimeError) {
      this._mountSceneRuntime(snapshot, snapshot2);
    }
    if (this._runtimeError) {
      this._showRuntimeFailure(this._runtimeFailureTitle || "3D 视口不可用", this._runtimeError);
    }
    if (this.exploreOpen && this.shotCandidates.length > 0) {
      this._renderShotCandidatePreviews(snapshot, snapshot2);
    }
    this._bindAIAssistantModelSelector();
    this._observeVisibleAssetThumbnails();
    this.shotTimelineController?.syncPreview?.();
    restoreTimelinePresentation(this.root, _0x19fb8a);
  }
  _syncSaveStatus(_0xa9b86d = this.projectStore.getSaveStatus()) {
    const _0x3eeee0 = this.root?.querySelector?.("[data-storyboard-3d-save-status]");
    if (!_0x3eeee0) {
      return;
    }
    _0x3eeee0.dataset.status = _0xa9b86d;
    _0x3eeee0.textContent = getSaveStatusLabel(_0xa9b86d);
  }
  _syncResponsiveState() {
    const element_3f2ca5 = this.root?.querySelector?.(".storyboard-3d-editor-shell");
    if (!element_3f2ca5) {
      return;
    }
    element_3f2ca5.classList.remove("is-inspector-open");
  }
  _applyInspectorWidth(_0x68d95c, _0x4308e2 = null) {
    const _0x557a2a = _0x4308e2 || this.root?.querySelector?.(".storyboard-3d-editor-main");
    const width = _0x557a2a?.getBoundingClientRect?.().width || this.window?.innerWidth || 1200;
    this.inspectorWidth = normalizeStoryboard3DInspectorWidth(_0x68d95c, width);
    _0x557a2a?.style?.setProperty?.("--storyboard-3d-inspector-width", this.inspectorWidth + "px");
    _0x557a2a?.querySelector?.("[data-storyboard-3d-inspector-splitter]")?.setAttribute?.("aria-valuenow", String(this.inspectorWidth));
    return this.inspectorWidth;
  }
  _handleInspectorResizePointerDown(event) {
    const element_2918c6 = event.target?.closest?.("[data-storyboard-3d-inspector-splitter]");
    if (!element_2918c6 || event.isPrimary === false || Number.isFinite(event.button) && event.button !== 0) {
      return;
    }
    const _0x433725 = element_2918c6.closest?.(".storyboard-3d-editor-main");
    const _0x1ecb76 = _0x433725?.getBoundingClientRect?.();
    if (!_0x1ecb76?.width || _0x1ecb76.width < 900) {
      return;
    }
    event.preventDefault?.();
    event.stopImmediatePropagation?.();
    const pointerId = event.pointerId;
    try {
      element_2918c6.setPointerCapture?.(pointerId);
    } catch {}
    this._inspectorResize = {
      pointerId: pointerId,
      splitter: element_2918c6,
      layout: _0x433725,
      bounds: _0x1ecb76
    };
    this.document?.body?.classList?.add?.("storyboard-3d-inspector-resizing");
    this._applyInspectorWidth(_0x1ecb76.right - Number(event.clientX), _0x433725);
    this.window?.addEventListener?.("pointermove", this._handleInspectorResizePointerMove, true);
    this.window?.addEventListener?.("pointerup", this._handleInspectorResizePointerUp, true);
    this.window?.addEventListener?.("pointercancel", this._handleInspectorResizePointerUp, true);
  }
  _handleInspectorResizePointerMove(event) {
    const _inspectorResize = this._inspectorResize;
    if (!_inspectorResize || _inspectorResize.pointerId != null && event.pointerId !== _inspectorResize.pointerId) {
      return;
    }
    event.preventDefault?.();
    event.stopImmediatePropagation?.();
    this._applyInspectorWidth(_inspectorResize.bounds.right - Number(event.clientX), _inspectorResize.layout);
  }
  _handleInspectorResizePointerUp(_0x262151) {
    const _inspectorResize = this._inspectorResize;
    if (!_inspectorResize || _inspectorResize.pointerId != null && _0x262151?.pointerId !== _inspectorResize.pointerId) {
      return;
    }
    _0x262151?.preventDefault?.();
    _0x262151?.stopImmediatePropagation?.();
    this._inspectorResize = null;
    this.document?.body?.classList?.remove?.("storyboard-3d-inspector-resizing");
    try {
      if (_inspectorResize.splitter.hasPointerCapture?.(_inspectorResize.pointerId)) {
        _inspectorResize.splitter.releasePointerCapture?.(_inspectorResize.pointerId);
      }
    } catch {}
    this.window?.removeEventListener?.("pointermove", this._handleInspectorResizePointerMove, true);
    this.window?.removeEventListener?.("pointerup", this._handleInspectorResizePointerUp, true);
    this.window?.removeEventListener?.("pointercancel", this._handleInspectorResizePointerUp, true);
  }
  _applyRightSidebarWidth(_0x5cdad1, _0x404df5 = null) {
    const _0x1d4e5d = _0x404df5 || this.root?.querySelector?.(".storyboard-3d-editor-main");
    const width = _0x1d4e5d?.getBoundingClientRect?.().width || this.window?.innerWidth || 1440;
    this.rightSidebarWidth = normalizeStoryboard3DRightSidebarWidth(_0x5cdad1, width);
    _0x1d4e5d?.style?.setProperty?.("--storyboard-3d-right-sidebar-width", this.rightSidebarWidth + "px");
    _0x1d4e5d?.querySelector?.("[data-storyboard-3d-right-sidebar-splitter]")?.setAttribute?.("aria-valuenow", String(this.rightSidebarWidth));
    return this.rightSidebarWidth;
  }
  _handleRightSidebarResizePointerDown(event) {
    const element_1bb151 = event.target?.closest?.("[data-storyboard-3d-right-sidebar-splitter]");
    if (!element_1bb151 || event.isPrimary === false || Number.isFinite(event.button) && event.button !== 0) {
      return;
    }
    const _0x539bb8 = element_1bb151.closest?.(".storyboard-3d-right-sidebar");
    const _0x944613 = _0x539bb8?.closest?.(".storyboard-3d-editor-main");
    const _0x948b4e = _0x539bb8?.getBoundingClientRect?.();
    if (!_0x948b4e?.width || !_0x944613) {
      return;
    }
    event.preventDefault?.();
    event.stopImmediatePropagation?.();
    const pointerId = event.pointerId;
    try {
      element_1bb151.setPointerCapture?.(pointerId);
    } catch {}
    this._rightSidebarResize = {
      pointerId: pointerId,
      splitter: element_1bb151,
      layout: _0x944613,
      right: _0x948b4e.right
    };
    this.document?.body?.classList?.add?.("storyboard-3d-right-sidebar-resizing");
    this._applyRightSidebarWidth(_0x948b4e.right - Number(event.clientX), _0x944613);
    this.window?.addEventListener?.("pointermove", this._handleRightSidebarResizePointerMove, true);
    this.window?.addEventListener?.("pointerup", this._handleRightSidebarResizePointerUp, true);
    this.window?.addEventListener?.("pointercancel", this._handleRightSidebarResizePointerUp, true);
  }
  _handleRightSidebarResizePointerMove(event) {
    const _rightSidebarResize = this._rightSidebarResize;
    if (!_rightSidebarResize || _rightSidebarResize.pointerId != null && event.pointerId !== _rightSidebarResize.pointerId) {
      return;
    }
    event.preventDefault?.();
    event.stopImmediatePropagation?.();
    this._applyRightSidebarWidth(_rightSidebarResize.right - Number(event.clientX), _rightSidebarResize.layout);
  }
  _handleRightSidebarResizePointerUp(_0x3a81e4) {
    const _rightSidebarResize = this._rightSidebarResize;
    if (!_rightSidebarResize || _rightSidebarResize.pointerId != null && _0x3a81e4?.pointerId !== _rightSidebarResize.pointerId) {
      return;
    }
    _0x3a81e4?.preventDefault?.();
    _0x3a81e4?.stopImmediatePropagation?.();
    this._rightSidebarResize = null;
    this.document?.body?.classList?.remove?.("storyboard-3d-right-sidebar-resizing");
    try {
      if (_rightSidebarResize.splitter.hasPointerCapture?.(_rightSidebarResize.pointerId)) {
        _rightSidebarResize.splitter.releasePointerCapture?.(_rightSidebarResize.pointerId);
      }
    } catch {}
    this.window?.removeEventListener?.("pointermove", this._handleRightSidebarResizePointerMove, true);
    this.window?.removeEventListener?.("pointerup", this._handleRightSidebarResizePointerUp, true);
    this.window?.removeEventListener?.("pointercancel", this._handleRightSidebarResizePointerUp, true);
  }
  _applyTimelineHeight(_0x112e7b, _0x1d36a5 = null) {
    const _0x56674d = _0x1d36a5 || this.root?.querySelector?.(".storyboard-3d-viewport-column");
    const height = _0x56674d?.getBoundingClientRect?.().height || this.root?.getBoundingClientRect?.().height || this.window?.innerHeight || 900;
    this.timelineHeight = normalizeStoryboard3DTimelineHeight(_0x112e7b, height);
    _0x56674d?.style?.setProperty?.("--storyboard-3d-timeline-height", this.timelineHeight + "px");
    _0x56674d?.querySelector?.("[data-storyboard-3d-timeline-resize-handle]")?.setAttribute?.("aria-valuenow", String(this.timelineHeight));
    return this.timelineHeight;
  }
  _handleTimelineResizePointerDown(event) {
    const element_2e1d8a = event.target?.closest?.("[data-storyboard-3d-timeline-resize-handle]");
    if (!element_2e1d8a || event.isPrimary === false || Number.isFinite(event.button) && event.button !== 0) {
      return;
    }
    const _0x2232d6 = element_2e1d8a.closest?.(".storyboard-3d-viewport-column");
    const _0x5d6de = _0x2232d6?.getBoundingClientRect?.();
    const height = element_2e1d8a.closest?.(".storyboard-3d-shot-dock")?.getBoundingClientRect?.().height;
    if (!_0x5d6de?.height) {
      return;
    }
    const pointerId = event.pointerId;
    try {
      element_2e1d8a.setPointerCapture?.(pointerId);
    } catch {}
    this._timelineResize = {
      pointerId: pointerId,
      handle: element_2e1d8a,
      column: _0x2232d6,
      startHeight: Number(height) || this.timelineHeight,
      startY: Number(event.clientY),
      moved: false
    };
    this.window?.addEventListener?.("pointermove", this._handleTimelineResizePointerMove, true);
    this.window?.addEventListener?.("pointerup", this._handleTimelineResizePointerUp, true);
    this.window?.addEventListener?.("pointercancel", this._handleTimelineResizePointerUp, true);
  }
  _handleTimelineResizePointerMove(event) {
    const _timelineResize = this._timelineResize;
    if (!_timelineResize || _timelineResize.pointerId != null && event.pointerId !== _timelineResize.pointerId) {
      return;
    }
    const _0x53e982 = Number(event.clientY);
    if (!Number.isFinite(_0x53e982)) {
      return;
    }
    if (!_timelineResize.moved && Math.abs(_0x53e982 - _timelineResize.startY) < 4) {
      return;
    }
    event.preventDefault?.();
    event.stopImmediatePropagation?.();
    if (!_timelineResize.moved) {
      _timelineResize.moved = true;
      this._suppressTimelineToggleClick = true;
      this.shotTimelineController?.setDrawerOpen?.(true);
      this.document?.body?.classList?.add?.("storyboard-3d-timeline-resizing");
    }
    this._applyTimelineHeight(_timelineResize.startHeight + _timelineResize.startY - _0x53e982, _timelineResize.column);
  }
  _handleTimelineResizePointerUp(_0x19f570) {
    const _timelineResize = this._timelineResize;
    if (!_timelineResize || _timelineResize.pointerId != null && _0x19f570?.pointerId !== _timelineResize.pointerId) {
      return;
    }
    if (_timelineResize.moved) {
      _0x19f570?.preventDefault?.();
      _0x19f570?.stopImmediatePropagation?.();
    }
    this._timelineResize = null;
    this.document?.body?.classList?.remove?.("storyboard-3d-timeline-resizing");
    try {
      if (_timelineResize.handle.hasPointerCapture?.(_timelineResize.pointerId)) {
        _timelineResize.handle.releasePointerCapture?.(_timelineResize.pointerId);
      }
    } catch {}
    this.window?.removeEventListener?.("pointermove", this._handleTimelineResizePointerMove, true);
    this.window?.removeEventListener?.("pointerup", this._handleTimelineResizePointerUp, true);
    this.window?.removeEventListener?.("pointercancel", this._handleTimelineResizePointerUp, true);
    if (_timelineResize.moved) {
      const _0x2a3b98 = () => {
        this._suppressTimelineToggleClick = false;
      };
      if (typeof this.window?.setTimeout === "function") {
        this.window.setTimeout(_0x2a3b98, 0);
      } else {
        globalThis.setTimeout?.(_0x2a3b98, 0);
      }
    }
  }
  _openAssetLibrary() {
    this.assetVisibleLimit = Math.max(32, this.assetVisibleLimit);
    this.rightSidebarMode = "assets";
    this.editorStore.setAssetLibraryOpen(true);
    this._render();
    this.root?.querySelector?.("[data-storyboard-3d-asset-query]")?.focus?.();
  }
  _openBackgroundPerspective() {
    this.rightSidebarMode = "perspective";
    this.editorStore.setAssetLibraryOpen(false);
    this._assetThumbnailObserver?.disconnect?.();
    this._assetThumbnailObserver = null;
    this._render();
  }
  _setSelectedObjects(_0x22505a, {
    openProperties = true
  } = {}) {
    const _0x4ed055 = this.editorStore.setSelectedObjects(_0x22505a);
    if (openProperties && _0x4ed055.selectedObjectIds.length > 0) {
      this.rightSidebarMode = "object";
      if (_0x4ed055.assetLibraryOpen) {
        this.editorStore.setAssetLibraryOpen(false);
      }
      this._assetThumbnailObserver?.disconnect?.();
      this._assetThumbnailObserver = null;
    } else if (_0x4ed055.selectedObjectIds.length === 0 && this.rightSidebarMode === "object") {
      this.rightSidebarMode = Number(this.window?.innerWidth) <= 900 ? null : "ai";
    }
    return _0x4ed055.selectedObjectIds;
  }
  _toggleAIAssistant() {
    const _0x4fb5e0 = this.rightSidebarMode !== "ai";
    this.rightSidebarMode = _0x4fb5e0 ? "ai" : null;
    this.editorStore.setAssetLibraryOpen(false);
    this._assetThumbnailObserver?.disconnect?.();
    this._assetThumbnailObserver = null;
    this._render();
    if (_0x4fb5e0) {
      this.root?.querySelector?.("[data-storyboard-3d-ai-instruction]")?.focus?.();
    }
  }
  _setMessage(_0x140753) {
    this._message = String(_0x140753 || "");
    const _0x1c4d10 = this.root?.querySelector?.("[data-storyboard-3d-message]");
    if (!_0x1c4d10) {
      return;
    }
    _0x1c4d10.textContent = this._message;
    _0x1c4d10.hidden = !this._message;
  }
  async _runAICommand() {
    const _0x51e987 = this.root?.querySelector?.("[data-storyboard-3d-ai-instruction]");
    const _0x3dbdfb = String(_0x51e987?.value || this.aiState.instruction || "").trim();
    if (!_0x3dbdfb) {
      this._setMessage("请先输入要执行的 3D 场景指令。");
      return;
    }
    try {
      await this._requireInstalledModelPack();
    } catch (error_f08d38) {
      this._setMessage(error_f08d38?.message || String(error_f08d38));
      return;
    }
    this.aiController.setInstruction(_0x3dbdfb);
    try {
      const _0x46d3f0 = await this.aiController.submit({
        instruction: _0x3dbdfb
      });
      if (_0x46d3f0) {
        this._setMessage(_0x46d3f0.plan?.summary || "AI 场景指令已执行。");
        const activeStoryboard3DScene = getActiveStoryboard3DScene(this.projectStore.getSnapshot());
        if (activeStoryboard3DScene) {
          this._generateMissingShotThumbnails(activeStoryboard3DScene.id);
        }
      }
    } catch {}
  }
  _persistProject(_0x5d7cb6, _0x2a68a7 = {}) {
    const _0x35768c = this.onProjectChange?.(_0x5d7cb6, _0x2a68a7);
    dispatchWorkspaceEvent(this.window, "storyboard-3d:project-changed", {
      projectId: _0x5d7cb6.id,
      updatedAt: _0x5d7cb6.updatedAt,
      reason: _0x2a68a7.reason
    });
    if (_0x2a68a7.reason === "select-shot") {
      const activeStoryboard3DScene = getActiveStoryboard3DScene(_0x5d7cb6);
      dispatchWorkspaceEvent(this.window, "storyboard-3d:shot-selected", {
        projectId: this.projectId,
        sceneId: activeStoryboard3DScene?.id || "",
        shotId: activeStoryboard3DScene?.activeShotId || ""
      });
    }
    return _0x35768c;
  }
  _getFlyMovementKey(_0x5e75cb) {
    return {
      KeyW: "forward",
      KeyS: "backward",
      KeyA: "left",
      KeyD: "right",
      KeyQ: "down",
      KeyE: "up"
    }[_0x5e75cb] || "";
  }
  _scheduleFlyMovement() {
    if (this._flyFrame != null || this._flyKeys.size === 0) {
      return;
    }
    const _0x52f3cc = this.window?.requestAnimationFrame?.bind(this.window) || globalThis.requestAnimationFrame?.bind(globalThis);
    if (!_0x52f3cc) {
      return;
    }
    this._flyLastTime = this._flyLastTime || this.window?.performance?.now?.() || Date.now();
    this._flyFrame = _0x52f3cc(_0x1bcb13 => {
      this._flyFrame = null;
      if (!this.editorStore.getSnapshot().flyMode || !this.sceneRuntime || this._flyKeys.size === 0) {
        return;
      }
      const _0x403ee3 = Number(_0x1bcb13) || this.window?.performance?.now?.() || Date.now();
      const _0x2a0c63 = Math.max(0, Math.min(0.1, (_0x403ee3 - this._flyLastTime) / 1000));
      this._flyLastTime = _0x403ee3;
      const _flySceneView = this._flySceneView || this.sceneRuntime.getSceneView?.();
      if (!_flySceneView) {
        return;
      }
      const sceneFlyMovement = applySceneFlyMovement(_flySceneView, {
        forward: (this._flyKeys.has("forward") ? 1 : 0) - (this._flyKeys.has("backward") ? 1 : 0),
        right: (this._flyKeys.has("right") ? 1 : 0) - (this._flyKeys.has("left") ? 1 : 0),
        vertical: (this._flyKeys.has("up") ? 1 : 0) - (this._flyKeys.has("down") ? 1 : 0),
        boost: this._flyBoost
      }, _0x2a0c63, {
        speed: 4,
        boostMultiplier: 4
      });
      this._flySceneView = {
        ..._flySceneView,
        ...sceneFlyMovement
      };
      if (this._cameraDrag?.mode === "fly-look") {
        this._cameraDrag.latestSceneView = this._flySceneView;
      }
      this.sceneRuntime.previewSceneView?.(this._flySceneView);
      this._miniMapPreviewSceneView = structuredClone(this._flySceneView);
      this._scheduleMiniMapRefresh();
      if (this.viewportControls) {
        this.viewportControls.sceneView = structuredClone(this._flySceneView);
        this.viewportControls.perspectiveSceneView = structuredClone(this._flySceneView);
      }
      this._scheduleFlyMovement();
    });
  }
  _stopFlyMovementFrame() {
    const _0x38206c = this.window?.cancelAnimationFrame?.bind(this.window) || globalThis.cancelAnimationFrame?.bind(globalThis);
    if (this._flyFrame != null) {
      _0x38206c?.(this._flyFrame);
    }
    this._flyFrame = null;
    this._flyLastTime = 0;
  }
  _finishFlyMovement({
    clearKeys = false
  } = {}) {
    this._stopFlyMovementFrame();
    const _flySceneView = this._flySceneView;
    if (_flySceneView) {
      this.sceneRuntime?.commitSceneView?.(_flySceneView);
    }
    this._flySceneView = null;
    this._miniMapPreviewSceneView = null;
    this._scheduleMiniMapRefresh();
    if (clearKeys) {
      this._flyKeys.clear();
      this._flyBoost = false;
    }
    if (!this._closed && _flySceneView && this.shotTimelineController?.isAutoKeyEnabled?.()) {
      this.shotTimelineController.recordCameraKeyframe(this._readCurrentCameraState());
    }
  }
  _setFlyMode(_0x5250e9) {
    const _0x13a774 = _0x5250e9 === true;
    if (!_0x13a774) {
      this._finishFlyMovement({
        clearKeys: true
      });
    }
    if (_0x13a774 && this.viewportControls?.getSnapshot?.().viewMode !== "perspective") {
      this.viewportControls.showPerspectiveView?.();
    }
    this.editorStore.setFlyMode(_0x13a774);
    this._render();
    this.root?.querySelector?.(".storyboard-3d-viewport")?.focus?.();
    this._setMessage(_0x13a774 ? "飞行模式已开启：WASD 移动，Q/E 升降，右键观察，Shift 加速。" : "飞行模式已关闭。");
  }
  _handleWindowKeyUp(event_305b9a) {
    if (!this.root || !this.editorStore.getSnapshot().flyMode) {
      return;
    }
    const _0xe9f0a3 = this._getFlyMovementKey(event_305b9a.code);
    const _0x460892 = event_305b9a.code === "ShiftLeft" || event_305b9a.code === "ShiftRight";
    if (!_0xe9f0a3 && !_0x460892) {
      return;
    }
    event_305b9a.preventDefault?.();
    event_305b9a.stopImmediatePropagation?.();
    if (_0xe9f0a3) {
      this._flyKeys.delete(_0xe9f0a3);
    }
    if (_0x460892) {
      this._flyBoost = false;
    }
    if (this._flyKeys.size === 0) {
      if (this._cameraDrag?.mode === "fly-look") {
        this._stopFlyMovementFrame();
      } else {
        this._finishFlyMovement();
      }
    }
  }
  _handleWindowBlur() {
    this._finishFlyMovement({
      clearKeys: true
    });
    this._cancelRuntimeSelection();
    this._cancelRuntimeTransform();
    this.shotTimelineController?.stopPlayback?.({
      clear: true
    });
  }
  _toggleNavigationSettings() {
    const _0x97e801 = this.root?.querySelector?.(".storyboard-3d-global-settings");
    if (!_0x97e801) {
      return false;
    }
    _0x97e801.open = !_0x97e801.open;
    return true;
  }
  _handleWindowKeyDown(event) {
    if (!this.root) {
      return;
    }
    if (this.exportController?.root) {
      return;
    }
    if (this.shotTimelineController?.cameraPath?.onKey(event)) {
      return;
    }
    if (this.shotTimelineController?.editing?.handleKey(event)) {
      return;
    }
    const element_39e8af = event.target?.closest?.("[data-storyboard-3d-inspector-splitter]");
    if (element_39e8af && ["ArrowLeft", "ArrowRight"].includes(event.key)) {
      event.preventDefault();
      event.stopImmediatePropagation();
      const _0x127372 = event.shiftKey ? 48 : 16;
      this._applyInspectorWidth(this.inspectorWidth + (event.key === "ArrowLeft" ? _0x127372 : -_0x127372), element_39e8af.closest?.(".storyboard-3d-editor-main"));
      return;
    }
    const element_2249d3 = event.target?.closest?.("[data-storyboard-3d-right-sidebar-splitter]");
    if (element_2249d3 && ["ArrowLeft", "ArrowRight"].includes(event.key)) {
      event.preventDefault();
      event.stopImmediatePropagation();
      const _0x921998 = event.shiftKey ? 48 : 16;
      const _0x1cc6fb = Number.isFinite(this.rightSidebarWidth) ? this.rightSidebarWidth : element_2249d3.closest?.(".storyboard-3d-right-sidebar")?.getBoundingClientRect?.().width;
      this._applyRightSidebarWidth(_0x1cc6fb + (event.key === "ArrowLeft" ? _0x921998 : -_0x921998), element_2249d3.closest?.(".storyboard-3d-editor-main"));
      return;
    }
    const element_4ca6a7 = event.target?.closest?.("[data-storyboard-3d-timeline-resize-handle]");
    if (element_4ca6a7 && ["ArrowUp", "ArrowDown"].includes(event.key)) {
      event.preventDefault();
      event.stopImmediatePropagation();
      const _0x47a952 = event.shiftKey ? 64 : 24;
      this.shotTimelineController?.setDrawerOpen?.(true);
      this._applyTimelineHeight(this.timelineHeight + (event.key === "ArrowUp" ? _0x47a952 : -_0x47a952), element_4ca6a7.closest?.(".storyboard-3d-viewport-column"));
      return;
    }
    if (this.rightSidebarMode) {
      const _0x3b0970 = this.root.querySelector(".storyboard-3d-right-sidebar");
      if (_0x3b0970?.contains?.(event.target)) {
        if (trapTabKey(event, _0x3b0970, this.document)) {
          return;
        }
        event.stopImmediatePropagation();
        return;
      }
    }
    if (trapTabKey(event, this.root, this.document)) {
      return;
    }
    const _0x328d0c = event.target?.matches?.("input, textarea, select, [contenteditable='true']");
    const _0xc70059 = !_0x328d0c && !event.altKey && !event.ctrlKey && !event.metaKey && !event.shiftKey && (event.code === "KeyK" || String(event.key || "").toLowerCase() === "k");
    if (_0xc70059) {
      event.preventDefault();
      event.stopImmediatePropagation();
      if (!event.repeat) {
        this._toggleNavigationSettings();
      }
      return;
    }
    const _0x1900b4 = !_0x328d0c && !event.altKey && !event.ctrlKey && !event.metaKey && !event.shiftKey && (event.code === "Space" || event.key === " ") && !event.target?.closest?.("button, a, [role='button']");
    if (_0x1900b4) {
      event.preventDefault();
      event.stopImmediatePropagation();
      if (!event.repeat) {
        this.shotTimelineController?.togglePlayback?.();
      }
      return;
    }
    if (!_0x328d0c && event.shiftKey && (event.code === "KeyF" || event.key.toLowerCase() === "f")) {
      event.preventDefault();
      event.stopImmediatePropagation();
      this._setFlyMode(!this.editorStore.getSnapshot().flyMode);
      return;
    }
    if (!_0x328d0c && this.editorStore.getSnapshot().flyMode) {
      const _0x4f3f34 = this._getFlyMovementKey(event.code);
      const _0x3ad01b = event.code === "ShiftLeft" || event.code === "ShiftRight";
      if (_0x4f3f34 || _0x3ad01b) {
        event.preventDefault();
        event.stopImmediatePropagation();
        if (_0x4f3f34) {
          this._flyKeys.add(_0x4f3f34);
        }
        if (_0x3ad01b || event.shiftKey) {
          this._flyBoost = true;
        }
        this._scheduleFlyMovement();
        return;
      }
    }
    if (!_0x328d0c && (event.ctrlKey || event.metaKey) && event.key.toLowerCase() === "z") {
      event.preventDefault();
      event.stopImmediatePropagation();
      if (this._cancelRuntimeSelection()) {
        return;
      }
      if (this._cancelRuntimeTransform()) {
        return;
      }
      if (event.shiftKey) {
        this.commandHistory.redo();
      } else {
        this.commandHistory.undo();
      }
      return;
    }
    if (event.key === "Escape") {
      event.preventDefault();
      event.stopImmediatePropagation();
      if (this._cancelRuntimeSelection()) {
        return;
      }
      if (this._cancelRuntimeTransform()) {
        return;
      }
      if (this.editorStore.getSnapshot().flyMode) {
        this._setFlyMode(false);
        return;
      }
      if (this.editorStore.getSnapshot().selectedObjectIds.length > 0) {
        this._setSelectedObjects([]);
        this._render();
        return;
      }
      this.close();
      return;
    }
    const _0x461175 = !_0x328d0c && !event.altKey && !event.ctrlKey && !event.metaKey ? resolveStoryboard3DToolFromShortcut(event.key, this.navigationSettings.preset) : null;
    if (_0x461175) {
      event.preventDefault();
      event.stopImmediatePropagation();
      this.editorStore.setActiveTool(_0x461175);
      this._render();
      return;
    }
    if (!_0x328d0c && !event.shiftKey && event.key.toLowerCase() === "f") {
      event.preventDefault();
      event.stopImmediatePropagation();
      if (!this.viewportControls?.focusSelection?.()) {
        this._setMessage("请先选择一个可见对象。");
      }
      return;
    }
    if (!_0x328d0c && event.key === "Home") {
      event.preventDefault();
      event.stopImmediatePropagation();
      this.viewportControls?.fitAll?.();
      return;
    }
    const _0x29d2e2 = ["Delete", "Backspace"].includes(event.key) || !event.shiftKey && !event.altKey && !event.ctrlKey && !event.metaKey && event.code === "KeyD";
    if (!_0x328d0c && _0x29d2e2) {
      const selectedObjectIds = this.editorStore.getSnapshot().selectedObjectIds;
      if (selectedObjectIds.length > 0) {
        event.preventDefault();
        event.stopImmediatePropagation();
        this._deleteObjects(selectedObjectIds);
        return;
      }
    }
    event.stopImmediatePropagation();
  }
  _addAssetToActiveScene(_0x56a290, {
    position = null
  } = {}) {
    let _0x39655f = "";
    const _0x3da595 = this.sceneRuntime?.resolveViewportGroundPosition?.(0);
    const _0x21724a = Array.isArray(position) ? position.slice(0, 3) : Array.isArray(_0x3da595) ? _0x3da595.slice(0, 3) : resolveStoryboard3DViewportCenterPosition(this.sceneRuntime?.getSceneView?.());
    this._executeMutation({
      type: "add-object",
      label: "Add asset",
      renderOptions: {
        preserveAssetLibrary: true
      },
      mutate: _0x1b2c11 => {
        const _0x2245d4 = _0x1b2c11.scenes.find(_0x2e25a4 => _0x2e25a4.id === _0x1b2c11.activeSceneId);
        if (!_0x2245d4) {
          return _0x1b2c11;
        }
        const assetId = _0x56a290.source?.assetId || _0x56a290.id || "";
        const _0x459058 = _0x56a290.category === "character" && STORYBOARD_3D_BODY_PRESETS.some(_0x532e11 => _0x532e11.id === assetId);
        const _0x40538a = {
          id: createLocalId(_0x459058 ? "character" : "prop"),
          type: _0x459058 ? "character" : "prop",
          name: _0x56a290.name,
          visible: true,
          locked: false,
          transform: {
            position: _0x21724a,
            rotation: [0, 0, 0],
            scale: [1, 1, 1]
          },
          ...(_0x459058 ? {
            bodyPresetId: assetId || "adult-male",
            actionId: "standing",
            actionPlaying: false,
            leftHandPoseId: "relaxed",
            rightHandPoseId: "relaxed",
            boneOverrides: {}
          } : {
            assetId: _0x56a290.source?.assetId || _0x56a290.id,
            ...(_0x56a290.tint ? {
              tint: _0x56a290.tint
            } : {}),
            castShadow: true,
            receiveShadow: true
          })
        };
        _0x2245d4.objects.push(_0x40538a);
        _0x39655f = _0x40538a.id;
        return _0x1b2c11;
      }
    });
    this.assetLibrary.markUsed(_0x56a290.id);
    if (_0x39655f) {
      this._setSelectedObjects([_0x39655f], {
        openProperties: false
      });
      this._render({
        preserveAssetLibrary: true
      });
    }
  }
  _handleClick(event) {
    const element_415d6f = event.target?.closest?.("[data-storyboard-3d-action]");
    if (!element_415d6f || element_415d6f.disabled) {
      return;
    }
    const attribute = element_415d6f.getAttribute("data-storyboard-3d-action");
    if (attribute === "timeline-toggle-drawer" && this._suppressTimelineToggleClick) {
      this._suppressTimelineToggleClick = false;
      event.preventDefault?.();
      event.stopImmediatePropagation?.();
      return;
    }
    if (this.shotTimelineController?.handleClick?.(attribute, element_415d6f, event)) {
      return;
    }
    if (attribute === "set-inspector-tab") {
      const _0x429039 = this.root?.querySelector?.(".storyboard-3d-inspector-dock");
      if (_0x429039) {
        _0x429039.scrollTop = 0;
      }
      this.editorStore.setInspectorTab(element_415d6f.dataset.inspectorTab);
      this._render();
      return;
    }
    if (attribute === "toggle-object-outline") {
      const _0x150f40 = element_415d6f.closest(".storyboard-3d-object-popover");
      this.editorStore.setObjectOutlineOpen(!_0x150f40?.open);
      return;
    }
    if (attribute === "toggle-scene-environment") {
      const _0x54401b = element_415d6f.closest("[data-storyboard-3d-scene-environment]");
      this.sceneEnvironmentOpen = !_0x54401b?.open;
      return;
    }
    if (attribute === "toggle-fly-mode") {
      this._setFlyMode(!this.editorStore.getSnapshot().flyMode);
      return;
    }
    if (attribute === "open-asset-library") {
      this._openAssetLibrary();
      return;
    }
    if (attribute === "open-background-perspective") {
      this._openBackgroundPerspective();
      return;
    }
    if (attribute === "toggle-ai-sidebar") {
      this._toggleAIAssistant();
      return;
    }
    if (attribute === "select-asset-category") {
      this.assetCategory = String(element_415d6f.getAttribute("data-storyboard-3d-asset-category") || "all");
      this.assetVisibleLimit = 32;
      this._render();
      return;
    }
    if (attribute === "rebuild-viewport") {
      this._rebuildSceneRuntime();
      return;
    }
    if (attribute === "focus-selection") {
      if (!this.viewportControls?.focusSelection?.()) {
        this._setMessage("请先选择一个可见对象。");
      }
      return;
    }
    if (attribute === "fit-all") {
      this.viewportControls?.fitAll?.();
      return;
    }
    if (attribute === "reset-focal-length") {
      this._commitFocalLength(STORYBOARD_3D_FOCAL_LENGTH_PRESETS.indexOf(35));
      return;
    }
    if (attribute === "set-viewport-view") {
      const view = element_415d6f.dataset.view;
      if (view === "perspective") {
        this.viewportControls?.showPerspectiveView?.();
      } else {
        this.viewportControls?.showOrthographicView?.(view);
      }
      return;
    }
    if (attribute === "toggle-viewport-setting") {
      const attribute2 = element_415d6f.getAttribute("data-storyboard-3d-viewport-setting-toggle");
      if (!["transformSpace", "snapEnabled", "groundLock", "uniformScale"].includes(attribute2)) {
        return;
      }
      const _0x8de972 = attribute2 === "transformSpace" ? {
        transformSpace: this.viewportSettings.transformSpace === "local" ? "world" : "local"
      } : {
        [attribute2]: this.viewportSettings[attribute2] !== true
      };
      const storyboard3DViewportSettings = this.viewportControls?.updateSettings?.(_0x8de972) || normalizeStoryboard3DViewportSettings({
        ...this.viewportSettings,
        ..._0x8de972
      });
      this._saveTransformSettings(storyboard3DViewportSettings);
      this.sceneRuntime?.setViewportUIPatch?.(this.viewportControls?.getDirectorUIPatch?.() || {});
      this._render();
      return;
    }
    if (attribute === "toggle-top-view") {
      const viewMode = this.viewportControls?.getSnapshot?.().viewMode;
      if (viewMode === "top") {
        this.viewportControls.showPerspectiveView();
      } else {
        this.viewportControls?.showTopView?.();
      }
      return;
    }
    if (attribute === "run-ai-command") {
      this._runAICommand();
      return;
    }
    if (attribute === "toggle-mini-map") {
      this.miniMapExpanded = !this.miniMapExpanded;
      this._render();
      return;
    }
    if (attribute === "cancel-ai-command") {
      this.aiController.cancel();
      return;
    }
    if (attribute === "toggle-ai-voice") {
      if (["starting", "listening", "transcribing", "stopping"].includes(this.aiState.status)) {
        this.aiController.stopVoice();
      } else {
        this.aiController.startVoice({
          language: "zh-CN"
        });
      }
      return;
    }
    if (attribute === "undo") {
      this.commandHistory.undo();
      return;
    }
    if (attribute === "redo") {
      this.commandHistory.redo();
      return;
    }
    if (attribute === "undo-ai-command") {
      if (this.commandHistory.getSnapshot().nextUndoLabel === "AI scene transaction") {
        this.commandHistory.undo();
        this._setMessage("已撤销本次 AI 场景修改。");
        this._syncAIAssistant();
      }
      return;
    }
    if (attribute === "set-tool") {
      this.editorStore.setActiveTool(element_415d6f.dataset.tool);
      this._render();
      return;
    }
    if (["toggle-object-visibility", "toggle-object-lock"].includes(attribute)) {
      const objectId = element_415d6f.dataset.objectId;
      const _0x1afd5a = attribute === "toggle-object-visibility" ? "visible" : "locked";
      this._executeMutation({
        type: "toggle-object-" + _0x1afd5a,
        label: "Toggle object " + _0x1afd5a,
        mutate: _0x525be2 => {
          const _0x59767f = _0x525be2.scenes.find(_0x2f6595 => _0x2f6595.id === _0x525be2.activeSceneId);
          const _0x41237d = _0x59767f?.objects?.find(_0x9db8d => _0x9db8d.id === objectId);
          if (_0x41237d) {
            _0x41237d[_0x1afd5a] = _0x1afd5a === "visible" ? _0x41237d.visible === false : _0x41237d.locked !== true;
          }
          return _0x525be2;
        }
      });
      return;
    }
    if (attribute === "edit-object-name") {
      const objectId = element_415d6f.dataset.objectId;
      const objectType = element_415d6f.dataset.objectType;
      const snapshot = this.editorStore.getSnapshot();
      const shiftKey = event.shiftKey || event.ctrlKey || event.metaKey;
      if (shiftKey) {
        const _0xc97c4e = snapshot.selectedObjectIds.includes(objectId) ? snapshot.selectedObjectIds.filter(_0x3c517a => _0x3c517a !== objectId) : [...snapshot.selectedObjectIds, objectId];
        if (objectType === "camera" && _0xc97c4e.includes(objectId)) {
          if (!this._activateShotForCamera(objectId)) {
            return;
          }
        }
        this._setSelectedObjects(_0xc97c4e);
        this._render();
        return;
      }
      const _0x4d71fb = snapshot.selectedObjectIds.length === 1 && snapshot.selectedObjectIds[0] === objectId && !snapshot.assetLibraryOpen && this.rightSidebarMode === "object";
      if (_0x4d71fb) {
        return;
      }
      if (objectType === "camera" && !this._activateShotForCamera(objectId)) {
        return;
      }
      this._setSelectedObjects([objectId]);
      this._render();
      const _0x344514 = [...(this.root?.querySelectorAll?.("[data-storyboard-3d-outline-name]") || [])].find(_0x28250b => _0x28250b.dataset.objectId === objectId);
      _0x344514?.focus?.();
      _0x344514?.select?.();
      if (objectType === "camera") {
        this._focusCameraObject(objectId);
      }
      return;
    }
    if (attribute === "select-object") {
      const objectId = element_415d6f.dataset.objectId;
      const selectedObjectIds = this.editorStore.getSnapshot().selectedObjectIds;
      const shiftKey = event.shiftKey || event.ctrlKey || event.metaKey;
      const _0x30e20f = !objectId ? [] : shiftKey ? selectedObjectIds.includes(objectId) ? selectedObjectIds.filter(_0x3c94de => _0x3c94de !== objectId) : [...selectedObjectIds, objectId] : [objectId];
      if (element_415d6f.dataset.objectType === "camera" && _0x30e20f.includes(objectId)) {
        if (!this._activateShotForCamera(objectId)) {
          return;
        }
      }
      this._setSelectedObjects(_0x30e20f);
      this._render();
      if (element_415d6f.dataset.objectType === "camera" && _0x30e20f.length === 1) {
        this._focusCameraObject(objectId);
      }
      return;
    }
    if (attribute === "open-explore") {
      this._clearShotCandidates();
      const activeStoryboard3DScene = getActiveStoryboard3DScene(this.projectStore.getSnapshot());
      this.exploreFilter = "all";
      this.exploreVariation = 0;
      this.shotCandidates = generateStoryboard3DShotCandidates(activeStoryboard3DScene, {
        count: 9,
        variation: 0
      });
      this.exploreOpen = true;
      this._render();
      return;
    }
    if (attribute === "filter-explore") {
      this.exploreFilter = ["all", "close", "medium", "wide"].includes(element_415d6f.dataset.exploreFilter) ? element_415d6f.dataset.exploreFilter : "all";
      this._render();
      return;
    }
    if (attribute === "regenerate-explore") {
      const activeStoryboard3DScene = getActiveStoryboard3DScene(this.projectStore.getSnapshot());
      this._clearShotCandidates();
      this.exploreVariation += 1;
      this.shotCandidates = generateStoryboard3DShotCandidates(activeStoryboard3DScene, {
        count: 9,
        variation: this.exploreVariation
      });
      this._render();
      return;
    }
    if (attribute === "close-explore") {
      this.exploreOpen = false;
      this._clearShotCandidates();
      this._render();
      return;
    }
    if (attribute === "preview-candidate") {
      const _0x53130c = this.shotCandidates[Number(element_415d6f.dataset.candidateIndex)];
      const snapshot = this.projectStore.getSnapshot();
      const activeStoryboard3DScene = getActiveStoryboard3DScene(snapshot);
      const activeStoryboard3DShot = getActiveStoryboard3DShot(snapshot);
      if (!_0x53130c || !activeStoryboard3DScene || !activeStoryboard3DShot || !this.sceneRuntime) {
        return;
      }
      const _0x4a025e = structuredClone(snapshot);
      const activeStoryboard3DScene2 = getActiveStoryboard3DScene(_0x4a025e);
      const activeStoryboard3DShot2 = getActiveStoryboard3DShot(_0x4a025e);
      activeStoryboard3DShot2.camera = structuredClone(_0x53130c.camera);
      this.sceneRuntime.sync({
        project: _0x4a025e,
        sceneId: activeStoryboard3DScene2.id,
        selectedObjectIds: [],
        activeTool: "select"
      });
      this.sceneRuntime.renderNow();
      this._setMessage("正在预览 " + _0x53130c.shotSize + " · " + _0x53130c.shotAngle + " 候选机位。");
      return;
    }
    if (attribute === "replace-with-candidate" || attribute === "append-candidate") {
      const _0xe155db = this.shotCandidates[Number(element_415d6f.dataset.candidateIndex)];
      if (!_0xe155db) {
        return;
      }
      this._executeMutation({
        type: attribute === "append-candidate" ? "append-shot-candidate" : "replace-shot-candidate",
        label: attribute === "append-candidate" ? "Append shot candidate" : "Replace shot candidate",
        mutate: _0xc15fbf => {
          const index = _0xc15fbf.scenes.findIndex(_0x4a912c => _0x4a912c.id === _0xc15fbf.activeSceneId);
          if (index < 0) {
            return _0xc15fbf;
          }
          const _0x1e15ce = _0xc15fbf.scenes[index];
          _0xc15fbf.scenes[index] = attribute === "append-candidate" ? appendStoryboard3DShotCandidate(_0x1e15ce, _0xe155db) : replaceStoryboard3DShotWithCandidate(_0x1e15ce, _0x1e15ce.activeShotId, _0xe155db);
          return _0xc15fbf;
        }
      });
      this.exploreOpen = false;
      this._clearShotCandidates();
      this._render();
      const activeStoryboard3DScene = getActiveStoryboard3DScene(this.projectStore.getSnapshot());
      const _0x16a8ee = activeStoryboard3DScene?.shots?.find(_0xec7bb2 => _0xec7bb2.id === activeStoryboard3DScene.activeShotId);
      if (_0x16a8ee) {
        this._setSelectedObjects([_0x16a8ee.cameraId]);
        this._render();
        this._focusCameraObject(_0x16a8ee.cameraId);
        this._generateShotThumbnail(activeStoryboard3DScene.id, _0x16a8ee.id);
      }
      return;
    }
    if (attribute === "add-asset") {
      const assetId = element_415d6f.dataset.assetId;
      const _0x4bab19 = this.assetLibrary.find(assetId);
      if (!_0x4bab19) {
        return;
      }
      const storyboard3DViewportCenterPosition = this.sceneRuntime?.resolveViewportGroundPosition?.(0) || resolveStoryboard3DViewportCenterPosition(this.sceneRuntime?.getSceneView?.());
      if (_0x4bab19.source?.kind === "pack" && !this.importedModelScenes.has(_0x4bab19.id)) {
        this._setMessage("正在加载模型包素材“" + _0x4bab19.name + "”…");
        this._loadPackAsset(_0x4bab19.id).then(() => {
          if (this._closed) {
            return;
          }
          this._addAssetToActiveScene(_0x4bab19, {
            position: storyboard3DViewportCenterPosition
          });
          this._setMessage("模型包素材“" + _0x4bab19.name + "”已加入场景。");
        }).catch(_0x480280 => this._setMessage(_0x480280?.message || String(_0x480280)));
        return;
      }
      this._addAssetToActiveScene(_0x4bab19, {
        position: storyboard3DViewportCenterPosition
      });
      return;
    }
    if (attribute === "toggle-asset-favorite") {
      const assetId = element_415d6f.dataset.assetId;
      if (this.favoriteAssetIds.has(assetId)) {
        this.favoriteAssetIds.delete(assetId);
      } else {
        this.favoriteAssetIds.add(assetId);
      }
      this._render();
      return;
    }
    if (attribute === "load-more-assets") {
      this.assetVisibleLimit = Math.min(1600, this.assetVisibleLimit + 32);
      this._render();
      return;
    }
    if (attribute === "toggle-character-play") {
      const objectId = element_415d6f.dataset.objectId;
      this._executeMutation({
        type: "toggle-character-playback",
        label: "Toggle character playback",
        mutate: _0x2ba6d9 => {
          const _0x5196da = _0x2ba6d9.scenes.find(_0x25b126 => _0x25b126.id === _0x2ba6d9.activeSceneId);
          const _0x1d4164 = _0x5196da?.objects?.find(_0x5ccf27 => _0x5ccf27.id === objectId);
          if (_0x1d4164?.type === "character") {
            Object.assign(_0x1d4164, setStoryboard3DCharacterActionPlayback(_0x1d4164, !_0x1d4164.actionPlaying));
          }
          return _0x2ba6d9;
        }
      });
      return;
    }
    if (attribute === "extract-character-pose") {
      const _0x5a7fe4 = this.root.querySelector("[data-storyboard-3d-pose-image-input]");
      if (!_0x5a7fe4) {
        return;
      }
      _0x5a7fe4.dataset.objectId = String(element_415d6f.dataset.objectId || "");
      _0x5a7fe4.click?.();
      return;
    }
    if (attribute === "cancel-character-pose") {
      const _0x308a7f = String(element_415d6f.dataset.objectId || "");
      this.characterImagePoseController.clear(_0x308a7f);
      this._setMessage("已取消人物姿势识别。");
      return;
    }
    if (attribute === "reset-character-pose") {
      const _0x25c2d0 = String(element_415d6f.dataset.objectId || "");
      this.characterImagePoseController.clear(_0x25c2d0);
      this._executeMutation({
        type: "reset-character-pose",
        label: "Reset character pose",
        mutate: _0x249a1a => {
          for (const _0x57a305 of _0x249a1a.scenes || []) {
            const _0x46854b = _0x57a305.objects?.find(_0x8fcb7a => _0x8fcb7a.id === _0x25c2d0);
            if (_0x46854b?.type !== "character") {
              continue;
            }
            _0x46854b.boneOverrides = {};
            break;
          }
          return _0x249a1a;
        }
      });
      this._setMessage("已重置人物骨骼姿势。");
      return;
    }
    if (attribute === "import-model") {
      this.root.querySelector("[data-storyboard-3d-model-input]")?.click?.();
      return;
    }
    if (attribute === "cancel-model-import") {
      this.modelImportJob?.cancel?.("用户取消了模型导入");
      this.modelImportState = this.modelImportJob?.getSnapshot?.() || this.modelImportState;
      this._render();
      return;
    }
    if (attribute === "add-scene") {
      this._executeMutation({
        type: "add-scene",
        label: "Add scene",
        mutate: _0x396279 => {
          const storyboard3DScene = createStoryboard3DScene({
            name: "场景 " + (_0x396279.scenes.length + 1),
            shotName: "镜头 1"
          });
          _0x396279.scenes.push(storyboard3DScene);
          _0x396279.activeSceneId = storyboard3DScene.id;
          return _0x396279;
        }
      });
      this._setSelectedObjects([]);
      this._render();
      return;
    }
    if (["duplicate-scene", "delete-scene", "move-scene"].includes(attribute)) {
      const sceneId = element_415d6f.dataset.sceneId;
      const _0x2a03d4 = Number(element_415d6f.dataset.direction) || 0;
      const snapshot = this.projectStore.getSnapshot();
      const index = snapshot.scenes.findIndex(_0x48987b => _0x48987b.id === sceneId);
      this._executeMutation({
        type: attribute,
        label: attribute,
        mutate: _0x1689ab => {
          if (attribute === "duplicate-scene") {
            return duplicateStoryboard3DScene(_0x1689ab, sceneId, {
              name: (_0x1689ab.scenes.find(_0x70ece4 => _0x70ece4.id === sceneId)?.name || "场景") + " 副本",
              now: Date.now()
            });
          }
          if (attribute === "delete-scene") {
            return deleteStoryboard3DScene(_0x1689ab, sceneId, {
              now: Date.now()
            });
          }
          return reorderStoryboard3DScene(_0x1689ab, sceneId, index + _0x2a03d4, {
            now: Date.now()
          });
        }
      });
      this._setSelectedObjects([]);
      this._render();
      return;
    }
    if (attribute === "add-shot") {
      const _0x474337 = this._readCurrentCameraState();
      if (!_0x474337) {
        this._setMessage("当前摄像机状态不可用。");
        return;
      }
      const activeStoryboard3DScene = getActiveStoryboard3DScene(this.projectStore.getSnapshot());
      const _0x32d5d1 = guardStoryboard3DBackgroundCameraChange(activeStoryboard3DScene?.background, _0x474337);
      if (!_0x32d5d1.allowed) {
        this._setMessage(_0x32d5d1.reason);
        return;
      }
      this._executeMutation({
        type: "add-shot",
        label: "Add shot from current view",
        mutate: _0x6257f4 => {
          const index = _0x6257f4.scenes.findIndex(_0x290f3a => _0x290f3a.id === _0x6257f4.activeSceneId);
          if (index >= 0) {
            _0x6257f4.scenes[index] = appendShotFromCurrentView({
              scene: _0x6257f4.scenes[index],
              camera: _0x474337
            });
          }
          return _0x6257f4;
        }
      });
      const activeStoryboard3DScene2 = getActiveStoryboard3DScene(this.projectStore.getSnapshot());
      const _0x3726cd = activeStoryboard3DScene2?.shots?.find(_0x1acd6e => _0x1acd6e.id === activeStoryboard3DScene2.activeShotId);
      if (_0x3726cd) {
        this._setSelectedObjects([_0x3726cd.cameraId]);
        this._render();
        this._focusCameraObject(_0x3726cd.cameraId);
        this._generateShotThumbnail(activeStoryboard3DScene2.id, _0x3726cd.id);
      }
      return;
    }
    if (attribute === "replace-shot-camera") {
      const _0x5325e7 = this._readCurrentCameraState();
      const snapshot = this.projectStore.getSnapshot();
      const activeStoryboard3DScene = getActiveStoryboard3DScene(snapshot);
      const shotId = element_415d6f.dataset.shotId;
      if (!_0x5325e7 || !activeStoryboard3DScene) {
        return;
      }
      const _0x63973e = guardStoryboard3DBackgroundCameraChange(activeStoryboard3DScene.background, _0x5325e7);
      if (!_0x63973e.allowed) {
        this._setMessage(_0x63973e.reason);
        return;
      }
      this._executeMutation({
        type: "replace-shot-camera",
        label: "Replace shot camera",
        mutate: _0x451242 => replaceStoryboard3DShotFromCurrentView(_0x451242, {
          sceneId: activeStoryboard3DScene.id,
          shotId: shotId,
          camera: _0x5325e7,
          now: Date.now()
        })
      });
      this._generateShotThumbnail(activeStoryboard3DScene.id, shotId);
      return;
    }
    if (attribute === "group-selected") {
      const selectedObjectIds = this.editorStore.getSnapshot().selectedObjectIds;
      if (selectedObjectIds.length === 0) {
        this._setMessage("请先选择要分组的对象。");
        return;
      }
      let _0x3196de = "";
      this._executeMutation({
        type: "group-objects",
        label: "Group selected objects",
        mutate: _0x1d2a42 => {
          const index = _0x1d2a42.scenes.findIndex(_0x2a04dd => _0x2a04dd.id === _0x1d2a42.activeSceneId);
          if (index < 0) {
            return _0x1d2a42;
          }
          const _0x5c5f75 = groupStoryboard3DSceneObjects(_0x1d2a42.scenes[index], selectedObjectIds, {
            name: "新分组",
            idFactory: createLocalId
          });
          _0x3196de = _0x5c5f75.objects.at(-1)?.id || "";
          _0x1d2a42.scenes[index] = _0x5c5f75;
          return _0x1d2a42;
        }
      });
      if (_0x3196de) {
        this._setSelectedObjects([_0x3196de]);
      }
      this._render();
      return;
    }
    if (attribute === "ungroup-object") {
      const objectId = element_415d6f.dataset.objectId;
      this._executeMutation({
        type: "ungroup-objects",
        label: "Ungroup objects",
        mutate: _0x41fb03 => {
          const index = _0x41fb03.scenes.findIndex(_0x2aceff => _0x2aceff.id === _0x41fb03.activeSceneId);
          if (index >= 0) {
            _0x41fb03.scenes[index] = ungroupStoryboard3DSceneGroup(_0x41fb03.scenes[index], objectId);
          }
          return _0x41fb03;
        }
      });
      this._setSelectedObjects([]);
      this._render();
      return;
    }
    if (attribute === "duplicate-object") {
      const objectId = element_415d6f.dataset.objectId;
      let _0x3a9df8 = "";
      this._executeMutation({
        type: "duplicate-object",
        label: "Duplicate object",
        mutate: _0x289ede => {
          const _0x2c5230 = _0x289ede.scenes.find(_0x403498 => _0x403498.id === _0x289ede.activeSceneId);
          const _0x2b135e = _0x2c5230?.objects?.find(_0x39298a => _0x39298a.id === objectId);
          if (!_0x2b135e) {
            return _0x289ede;
          }
          if (_0x2b135e.type === "camera") {
            const _0x333658 = _0x2c5230.shots?.find(_0x3e4d01 => _0x3e4d01.cameraId === _0x2b135e.id);
            const index = _0x289ede.scenes.findIndex(_0x591667 => _0x591667.id === _0x2c5230.id);
            if (!_0x333658 || index < 0) {
              return _0x289ede;
            }
            const _0x1fecf0 = duplicateStoryboard3DShot(_0x2c5230, _0x333658.id, {
              idFactory: createLocalId
            });
            _0x289ede.scenes[index] = _0x1fecf0;
            _0x3a9df8 = _0x1fecf0.shots.find(_0x2d8f5d => _0x2d8f5d.id === _0x1fecf0.activeShotId)?.cameraId || "";
            return _0x289ede;
          }
          const _0x47d897 = structuredClone(_0x2b135e);
          _0x47d897.id = createLocalId(_0x2b135e.type || "object");
          _0x47d897.name = _0x2b135e.name + " 副本";
          _0x47d897.transform.position[0] += 0.5;
          _0x47d897.transform.position[2] += 0.5;
          _0x2c5230.objects.push(_0x47d897);
          _0x3a9df8 = _0x47d897.id;
          return _0x289ede;
        }
      });
      if (_0x3a9df8) {
        this._setSelectedObjects([_0x3a9df8]);
        this._render();
        const _0x160484 = getActiveStoryboard3DScene(this.projectStore.getSnapshot())?.objects?.find(_0x4cb2ac => _0x4cb2ac.id === _0x3a9df8);
        if (_0x160484?.type === "camera") {
          this._focusCameraObject(_0x3a9df8);
        }
      }
      return;
    }
    if (attribute === "delete-object") {
      this._deleteObjects(element_415d6f.dataset.objectId);
      return;
    }
    if (attribute === "clear-background") {
      const activeStoryboard3DScene = getActiveStoryboard3DScene(this.projectStore.getSnapshot());
      const binaryAssetId = activeStoryboard3DScene?.background?.binaryAssetId;
      this._getBackgroundImageController(activeStoryboard3DScene?.id)?.clear?.();
      this._executeMutation({
        type: "clear-background",
        label: "Clear background",
        mutate: _0x494499 => {
          const _0x4fe35a = _0x494499.scenes.find(_0x2cb783 => _0x2cb783.id === _0x494499.activeSceneId);
          if (_0x4fe35a) {
            delete _0x4fe35a.background;
          }
          return _0x494499;
        }
      });
      if (binaryAssetId) {
        this.binaryAssetRepository.remove(binaryAssetId).catch(() => {});
      }
      return;
    }
    if (attribute === "upload-background") {
      this.root.querySelector("[data-storyboard-3d-background-input]")?.click?.();
      return;
    }
    if (attribute === "analyze-background") {
      this._reanalyzeActiveBackground();
      return;
    }
    if (attribute === "add-light") {
      let _0x1c1609 = "";
      this._executeMutation({
        type: "add-light",
        label: "Add light",
        mutate: _0x4b0902 => {
          const _0x2d995c = _0x4b0902.scenes.find(_0x1ac7e2 => _0x1ac7e2.id === _0x4b0902.activeSceneId);
          if (!_0x2d995c) {
            return _0x4b0902;
          }
          _0x1c1609 = createLocalId("light");
          _0x2d995c.objects.push({
            id: _0x1c1609,
            type: "light",
            name: "灯光 " + (_0x2d995c.objects.filter(_0x4bec24 => _0x4bec24.type === "light").length + 1),
            lightType: "directional",
            color: "#ffffff",
            intensity: 1,
            visible: true,
            locked: false,
            transform: {
              position: [3, 5, 3],
              rotation: [0, 0, 0],
              scale: [1, 1, 1]
            },
            castShadow: true
          });
          return _0x4b0902;
        }
      });
      if (_0x1c1609) {
        this._setSelectedObjects([_0x1c1609]);
        this._render();
      }
      return;
    }
    if (["duplicate-shot", "delete-shot", "move-shot"].includes(attribute)) {
      const shotId = element_415d6f.dataset.shotId;
      const _0x202cc3 = Number(element_415d6f.dataset.direction) || 0;
      this._executeMutation({
        type: attribute,
        label: attribute,
        mutate: _0x6872bf => {
          const index = _0x6872bf.scenes.findIndex(_0x144bce => _0x144bce.id === _0x6872bf.activeSceneId);
          if (index < 0) {
            return _0x6872bf;
          }
          const _0x5b4785 = _0x6872bf.scenes[index];
          if (attribute === "duplicate-shot") {
            _0x6872bf.scenes[index] = duplicateStoryboard3DShot(_0x5b4785, shotId);
          } else if (attribute === "delete-shot") {
            _0x6872bf.scenes[index] = deleteStoryboard3DShot(_0x5b4785, shotId);
          } else {
            const index2 = _0x5b4785.shots.findIndex(_0x1c6f52 => _0x1c6f52.id === shotId);
            _0x6872bf.scenes[index] = reorderStoryboard3DShot(_0x5b4785, shotId, Math.max(0, Math.min(_0x5b4785.shots.length - 1, index2 + _0x202cc3)));
          }
          return _0x6872bf;
        }
      });
      return;
    }
    if (attribute === "close") {
      this.close();
      return;
    }
    if (attribute === "select-scene") {
      this.projectStore.selectScene(element_415d6f.dataset.sceneId);
      this.viewportFocalLength = Number(getActiveStoryboard3DShot(this.projectStore.getSnapshot())?.camera?.focalLength) || 35;
      this._render();
      return;
    }
    if (attribute === "select-shot") {
      const snapshot = this.projectStore.getSnapshot();
      const activeStoryboard3DScene = getActiveStoryboard3DScene(snapshot);
      const _0x47eefc = activeStoryboard3DScene?.shots?.find(_0x59bb37 => _0x59bb37.id === element_415d6f.dataset.shotId);
      const _0x488240 = guardStoryboard3DBackgroundCameraChange(activeStoryboard3DScene?.background, _0x47eefc?.camera);
      if (!_0x488240.allowed) {
        this._setMessage(_0x488240.reason);
        return;
      }
      this.projectStore.selectShot(element_415d6f.dataset.shotId);
      this.viewportFocalLength = Number(_0x47eefc?.camera?.focalLength) || 35;
      this._render();
      return;
    }
    if (attribute === "export-storyboard") {
      this.exportStoryboard();
    }
  }
  _handleInput(_0x3768e7) {
    if (_0x3768e7.target?.matches?.("[data-storyboard-3d-focal-slider]")) {
      this._previewFocalLength(_0x3768e7.target.value);
      return;
    }
    this.shotTimelineController?.handleInput?.(_0x3768e7);
  }
  async _handleChange(_0x532a39) {
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-focal-slider]")) {
      this._commitFocalLength(_0x532a39.target.value);
      return;
    }
    if (this.shotTimelineController?.handleChange?.(_0x532a39)) {
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-pose-image-input]")) {
      const _0x3fda8c = _0x532a39.target.files?.[0];
      const _0x160946 = String(_0x532a39.target.dataset.objectId || "");
      _0x532a39.target.value = "";
      delete _0x532a39.target.dataset.objectId;
      if (!_0x3fda8c || !_0x160946) {
        return;
      }
      try {
        await this.characterImagePoseController.extract({
          objectId: _0x160946,
          file: _0x3fda8c
        });
      } catch (error_48a50c) {
        if (error_48a50c?.name !== "AbortError" && error_48a50c?.code !== "ABORT_ERR") {
          this._setMessage(error_48a50c?.message || String(error_48a50c));
        }
      }
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-navigation-preset]")) {
      this._saveNavigationSettings(createStoryboard3DNavigationPresetSettings(_0x532a39.target.value));
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-navigation-setting]")) {
      const attribute = _0x532a39.target.getAttribute("data-storyboard-3d-navigation-setting");
      const _0x4e2350 = _0x532a39.target.type === "checkbox" ? _0x532a39.target.checked : Number(_0x532a39.target.value);
      this._saveNavigationSettings({
        ...this.navigationSettings,
        [attribute]: _0x4e2350
      });
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-bone-select]")) {
      this.characterBoneSelection.set(_0x532a39.target.dataset.objectId, String(_0x532a39.target.value || "Head"));
      this._render();
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-bone-axis]")) {
      const objectId = _0x532a39.target.dataset.objectId;
      const boneName = _0x532a39.target.dataset.boneName;
      const attribute = _0x532a39.target.getAttribute("data-storyboard-3d-bone-axis");
      const _0x2eb045 = Number(_0x532a39.target.value) || 0;
      this._executeMutation({
        type: "edit-character-bone",
        label: "Edit character bone",
        mutate: _0x5b685b => {
          const _0x2ce2a6 = _0x5b685b.scenes.find(_0x168421 => _0x168421.id === _0x5b685b.activeSceneId);
          const _0x78cf90 = _0x2ce2a6?.objects?.find(_0x1b6826 => _0x1b6826.id === objectId);
          if (_0x78cf90?.type !== "character" || !["x", "y", "z"].includes(attribute)) {
            return _0x5b685b;
          }
          const _0x1d1c35 = quaternionToStoryboard3DEuler(_0x78cf90.boneOverrides?.[boneName]);
          _0x1d1c35[attribute] = _0x2eb045 * Math.PI / 180;
          _0x78cf90.boneOverrides = setStoryboard3DBoneOverride(_0x78cf90.boneOverrides, boneName, _0x1d1c35);
          return _0x5b685b;
        }
      });
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-character-time]")) {
      const objectId = _0x532a39.target.dataset.objectId;
      const _0x5c34dc = Number(_0x532a39.target.value) || 0;
      this._executeMutation({
        type: "seek-character-action",
        label: "Seek character action",
        mutate: _0xdc8b07 => {
          const _0x4bba2f = _0xdc8b07.scenes.find(_0x5928de => _0x5928de.id === _0xdc8b07.activeSceneId);
          const _0x4206a9 = _0x4bba2f?.objects?.find(_0x473123 => _0x473123.id === objectId);
          if (_0x4206a9?.type === "character") {
            Object.assign(_0x4206a9, seekStoryboard3DCharacterAction(_0x4206a9, _0x5c34dc));
          }
          return _0xdc8b07;
        }
      });
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-background-input]")) {
      const _0x399420 = _0x532a39.target.files?.[0];
      _0x532a39.target.value = "";
      if (!_0x399420) {
        return;
      }
      try {
        const activeStoryboard3DScene = getActiveStoryboard3DScene(this.projectStore.getSnapshot());
        if (!activeStoryboard3DScene) {
          return;
        }
        const response_51c93d = await preflightStoryboard3DImageFile(_0x399420, {
          renderer: this.sceneRuntime?.bridge?.renderer
        });
        if (!response_51c93d.ok) {
          throw new Error(response_51c93d.errors.map(_0x3ee969 => _0x3ee969.message).join(" "));
        }
        let _0x55f703 = null;
        let _0x399651 = null;
        try {
          _0x55f703 = await analyzeStoryboard3DBackgroundImage(_0x399420, {
            documentObject: this.document,
            imageBitmapFactory: typeof this.window?.createImageBitmap === "function" ? this.window.createImageBitmap.bind(this.window) : undefined
          });
        } catch (error_28d42e) {
          _0x399651 = error_28d42e;
        }
        const binaryAssetId = activeStoryboard3DScene.background?.binaryAssetId || createLocalId("background");
        await this.binaryAssetRepository.put({
          assetId: binaryAssetId,
          kind: "background",
          descriptor: {
            sceneId: activeStoryboard3DScene.id,
            fileName: _0x399420.name
          },
          primaryFile: _0x399420,
          relatedFiles: []
        });
        const _0x4679ba = this._getBackgroundImageController(activeStoryboard3DScene?.id).load(_0x399420);
        const _0x58660c = {
          imageUrl: _0x4679ba.imageUrl,
          binaryAssetId: binaryAssetId,
          ...(_0x55f703 || {
            calibrationMethod: "unconfigured",
            calibrationConfidence: 0
          })
        };
        if (_0x55f703) {
          this._applyDetectedBackgroundCalibration(_0x58660c, {
            type: "upload-and-calibrate-background",
            label: "Upload and calibrate background"
          });
          this._setMessage(_0x4679ba.fileName + " 已自动匹配地面透视并锁定，匹配度 " + Math.round(_0x55f703.calibrationConfidence * 100) + "%。");
        } else {
          this._executeMutation({
            type: "upload-background",
            label: "Upload background",
            mutate: _0x2c3ee3 => {
              const _0x1a89c8 = _0x2c3ee3.scenes.find(_0x1752bb => _0x1752bb.id === _0x2c3ee3.activeSceneId);
              if (_0x1a89c8) {
                _0x1a89c8.background = updateStoryboard3DBackgroundCalibration(_0x1a89c8.background, _0x58660c);
              }
              return _0x2c3ee3;
            }
          });
          this._setMessage(_0x4679ba.fileName + " 已设置为背景，但自动匹配失败：" + (_0x399651?.message || "请手动调整参数") + "。");
        }
      } catch (error_4619e3) {
        this._setMessage(error_4619e3?.message || String(error_4619e3));
      }
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-scene-name]")) {
      const sceneId = _0x532a39.target.dataset.sceneId;
      const _0x2f3e88 = String(_0x532a39.target.value || "").trim();
      this._executeMutation({
        type: "rename-scene",
        label: "Rename scene",
        mutate: _0x4b0a91 => renameStoryboard3DScene(_0x4b0a91, sceneId, _0x2f3e88, {
          now: Date.now()
        })
      });
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-viewport-setting]")) {
      const attribute = _0x532a39.target.getAttribute("data-storyboard-3d-viewport-setting");
      const _0x23c905 = _0x532a39.target.type === "checkbox" ? _0x532a39.target.checked : _0x532a39.target.value;
      const _0x4eb735 = attribute === "rotationSnapDegrees" ? {
        rotationSnap: Math.max(1, Number(_0x23c905) || 15) * Math.PI / 180
      } : {
        [attribute]: ["translationSnap", "scaleSnap"].includes(attribute) ? Number(_0x23c905) : _0x23c905
      };
      const storyboard3DViewportSettings = this.viewportControls?.updateSettings?.(_0x4eb735) || normalizeStoryboard3DViewportSettings({
        ...this.viewportSettings,
        ..._0x4eb735
      });
      this._saveTransformSettings(storyboard3DViewportSettings);
      this.sceneRuntime?.setViewportUIPatch?.(this.viewportControls?.getDirectorUIPatch?.() || {});
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-outline-query]")) {
      this.outlineQuery = String(_0x532a39.target.value || "").trim();
      queueMicrotask(() => this._render());
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-outline-type]")) {
      this.outlineType = String(_0x532a39.target.value || "all");
      queueMicrotask(() => this._render());
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-asset-query]")) {
      this.assetQuery = String(_0x532a39.target.value || "").trim();
      this.assetVisibleLimit = 32;
      queueMicrotask(() => this._render());
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-camera-field]")) {
      const objectId = _0x532a39.target.dataset.objectId;
      const attribute = _0x532a39.target.getAttribute("data-storyboard-3d-camera-field");
      const value = _0x532a39.target.value;
      this._executeMutation({
        type: "update-camera-" + attribute,
        label: "Update camera " + attribute,
        mutate: _0x2012ed => {
          const _0x53d7b9 = _0x2012ed.scenes.find(_0x266ed0 => _0x266ed0.id === _0x2012ed.activeSceneId);
          const _0x307bc2 = _0x53d7b9?.objects?.find(_0x4abb11 => _0x4abb11.id === objectId);
          if (_0x307bc2?.type !== "camera") {
            return _0x2012ed;
          }
          if (attribute === "aspectRatio") {
            const _0x50303c = String(value || "").trim();
            if (/^\d+(?:\.\d+)?:\d+(?:\.\d+)?$/.test(_0x50303c)) {
              _0x307bc2.aspectRatio = _0x50303c;
            }
          } else {
            const _0x3f596a = Number(value);
            if (!Number.isFinite(_0x3f596a)) {
              return _0x2012ed;
            }
            if (attribute === "focalLength") {
              _0x307bc2.focalLength = Math.max(1, Math.min(200, _0x3f596a));
            }
            if (attribute === "near") {
              _0x307bc2.near = Math.max(0.001, _0x3f596a);
            }
            if (attribute === "far") {
              _0x307bc2.far = Math.max(_0x307bc2.near + 0.001, _0x3f596a);
            }
          }
          syncStoryboard3DShotFromCameraObject(_0x53d7b9, objectId);
          return _0x2012ed;
        }
      });
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-light-field]")) {
      const objectId = _0x532a39.target.dataset.objectId;
      const attribute = _0x532a39.target.getAttribute("data-storyboard-3d-light-field");
      const _0x98d35e = _0x532a39.target.type === "checkbox" ? _0x532a39.target.checked : ["intensity", "distance", "decay", "angleDegrees"].includes(attribute) ? Number(_0x532a39.target.value) : String(_0x532a39.target.value || "");
      this._executeMutation({
        type: "update-light-" + attribute,
        label: "Update light " + attribute,
        mutate: _0x1810c4 => {
          const _0xf43147 = _0x1810c4.scenes.find(_0x48f5b1 => _0x48f5b1.id === _0x1810c4.activeSceneId);
          const _0x26a95b = _0xf43147?.objects?.find(_0x2f3a01 => _0x2f3a01.id === objectId);
          if (_0x26a95b?.type !== "light") {
            return _0x1810c4;
          }
          if (attribute === "intensity") {
            _0x26a95b.intensity = Math.max(0, Number.isFinite(_0x98d35e) ? _0x98d35e : 1);
          }
          if (attribute === "distance") {
            _0x26a95b.distance = Math.max(0, Number.isFinite(_0x98d35e) ? _0x98d35e : 0);
          }
          if (attribute === "decay") {
            _0x26a95b.decay = Math.max(0, Number.isFinite(_0x98d35e) ? _0x98d35e : 2);
          }
          if (attribute === "angleDegrees") {
            _0x26a95b.angle = Math.max(1, Math.min(179, Number.isFinite(_0x98d35e) ? _0x98d35e : 30)) * Math.PI / 180;
          }
          if (attribute === "castShadow") {
            _0x26a95b.castShadow = _0x98d35e === true;
          }
          if (attribute === "color" && /^#[0-9a-f]{6}$/i.test(_0x98d35e)) {
            _0x26a95b.color = _0x98d35e;
          }
          if (attribute === "lightType" && ["ambient", "directional", "point", "spot"].includes(_0x98d35e)) {
            _0x26a95b.lightType = _0x98d35e;
          }
          return _0x1810c4;
        }
      });
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-prop-field]")) {
      const objectId = _0x532a39.target.dataset.objectId;
      const attribute = _0x532a39.target.getAttribute("data-storyboard-3d-prop-field");
      const _0x2f90f8 = _0x532a39.target.type === "checkbox" ? _0x532a39.target.checked : String(_0x532a39.target.value || "");
      this._executeMutation({
        type: "update-prop-" + attribute,
        label: "Update prop " + attribute,
        mutate: _0x4c7dd8 => {
          const _0x2f6d54 = _0x4c7dd8.scenes.find(_0x4bf671 => _0x4bf671.id === _0x4c7dd8.activeSceneId);
          const _0x88d651 = _0x2f6d54?.objects?.find(_0x4f26a3 => _0x4f26a3.id === objectId);
          if (_0x88d651?.type !== "prop") {
            return _0x4c7dd8;
          }
          if (attribute === "tint" && /^#[0-9a-f]{6}$/i.test(_0x2f90f8)) {
            _0x88d651.tint = _0x2f90f8;
          }
          if (["castShadow", "receiveShadow"].includes(attribute)) {
            _0x88d651[attribute] = _0x2f90f8 === true;
          }
          return _0x4c7dd8;
        }
      });
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-shot-field]")) {
      const attribute = _0x532a39.target.getAttribute("data-storyboard-3d-shot-field");
      const shotId = _0x532a39.target.dataset.shotId;
      const _0x385c70 = String(_0x532a39.target.value || "").trim();
      this._executeMutation({
        type: "update-shot-" + attribute,
        label: "Update shot " + attribute,
        mutate: _0xd8cbb0 => {
          const index = _0xd8cbb0.scenes.findIndex(_0x5353be => _0x5353be.id === _0xd8cbb0.activeSceneId);
          if (index < 0) {
            return _0xd8cbb0;
          }
          const _0x4e74b9 = _0xd8cbb0.scenes[index];
          _0xd8cbb0.scenes[index] = attribute === "name" ? renameStoryboard3DShot(_0x4e74b9, shotId, _0x385c70) : describeStoryboard3DShot(_0x4e74b9, shotId, _0x385c70);
          return _0xd8cbb0;
        }
      });
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-ai-instruction]")) {
      this.aiController.setInstruction(_0x532a39.target.value);
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-scene-field]")) {
      const attribute = _0x532a39.target.getAttribute("data-storyboard-3d-scene-field");
      const _0x1278d9 = _0x532a39.target.type === "checkbox" ? _0x532a39.target.checked : String(_0x532a39.target.value || "");
      this._executeMutation({
        type: "update-scene-" + attribute,
        label: "Update scene " + attribute,
        mutate: _0x5061e3 => {
          const _0x4afbd6 = _0x5061e3.scenes.find(_0x26f4a3 => _0x26f4a3.id === _0x5061e3.activeSceneId);
          if (!_0x4afbd6) {
            return _0x5061e3;
          }
          if (["showGrid", "showOutline", "enableShadows"].includes(attribute)) {
            _0x4afbd6.environment[attribute] = _0x1278d9 === true;
          }
          if (["empty", "outdoor", "indoor", "studio"].includes(_0x1278d9)) {
            return applyStoryboard3DEnvironmentPreset(_0x5061e3, _0x4afbd6.id, _0x1278d9, {
              overrides: {
                showGrid: _0x4afbd6.environment.showGrid,
                showOutline: _0x4afbd6.environment.showOutline,
                enableShadows: _0x4afbd6.environment.enableShadows
              },
              now: Date.now()
            });
          }
          return _0x5061e3;
        }
      });
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-background-field]")) {
      const attribute = _0x532a39.target.getAttribute("data-storyboard-3d-background-field");
      const _0x383862 = attribute === "imageUrl" ? String(_0x532a39.target.value || "").trim() : Number(_0x532a39.target.value);
      this._executeMutation({
        type: "update-background-" + attribute,
        label: "Update background " + attribute,
        mutate: _0x5b455f => {
          const _0x254701 = _0x5b455f.scenes.find(_0x2505a3 => _0x2505a3.id === _0x5b455f.activeSceneId);
          if (!_0x254701) {
            return _0x5b455f;
          }
          const _0x123487 = _0x254701.shots?.find(_0xc0f98f => _0xc0f98f.id === _0x254701.activeShotId);
          const storyboard3DBackgroundCalibration = normalizeStoryboard3DBackgroundCalibration(_0x254701.background);
          const _0xe1e79e = attribute === "vanishingPointX" ? {
            vanishingPoint: [_0x383862, storyboard3DBackgroundCalibration.vanishingPoint[1]]
          } : attribute === "vanishingPointY" ? {
            vanishingPoint: [storyboard3DBackgroundCalibration.vanishingPoint[0], _0x383862]
          } : attribute === "imageOffsetX" ? {
            imageOffset: [_0x383862, storyboard3DBackgroundCalibration.imageOffset[1]]
          } : attribute === "imageOffsetY" ? {
            imageOffset: [storyboard3DBackgroundCalibration.imageOffset[0], _0x383862]
          } : {
            [attribute]: _0x383862
          };
          const set = new Set(["horizontalFov", "verticalFov", "horizonY", "horizonSlope", "vanishingPointX", "cameraHeight"]);
          const _0x7a3f75 = updateStoryboard3DBackgroundCalibration(_0x254701.background, {
            ..._0xe1e79e,
            ...(set.has(attribute) ? {
              calibrationMethod: "manual",
              calibrationConfidence: 1
            } : {})
          });
          if (_0x7a3f75.imageUrl && _0x7a3f75.lockedCamera && _0x123487) {
            const storyboard3DBackgroundCamera = deriveStoryboard3DBackgroundCamera(_0x7a3f75, _0x123487.camera);
            setStoryboard3DShotInitialCamera(_0x254701, _0x123487, storyboard3DBackgroundCamera);
            _0x254701.background = setStoryboard3DBackgroundCameraLock(_0x7a3f75, true, _0x123487.camera);
          } else if (_0x7a3f75.imageUrl) {
            _0x254701.background = _0x7a3f75;
          } else {
            delete _0x254701.background;
          }
          return _0x5b455f;
        }
      });
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-background-lock]")) {
      const _0x19e77e = _0x532a39.target.checked === true;
      this._executeMutation({
        type: "set-background-camera-lock",
        label: _0x19e77e ? "Lock background camera" : "Unlock background camera",
        mutate: _0x25f71c => {
          const _0x45cc3c = _0x25f71c.scenes.find(_0x23bfbd => _0x23bfbd.id === _0x25f71c.activeSceneId);
          const _0x7d037c = _0x45cc3c?.shots?.find(_0x1576b3 => _0x1576b3.id === _0x45cc3c.activeShotId);
          if (_0x45cc3c?.background && _0x7d037c?.camera) {
            const _0x469154 = _0x19e77e ? deriveStoryboard3DBackgroundCamera(_0x45cc3c.background, _0x7d037c.camera) : _0x7d037c.camera;
            if (_0x19e77e) {
              setStoryboard3DShotInitialCamera(_0x45cc3c, _0x7d037c, _0x469154);
            }
            _0x45cc3c.background = setStoryboard3DBackgroundCameraLock(_0x45cc3c.background, _0x19e77e, _0x469154);
          }
          return _0x25f71c;
        }
      });
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-character-field]")) {
      const objectId = _0x532a39.target.dataset.objectId;
      const attribute = _0x532a39.target.getAttribute("data-storyboard-3d-character-field");
      const _0x4d2937 = String(_0x532a39.target.value || "");
      this._executeMutation({
        type: "update-character",
        label: "Update character",
        mutate: _0x5a32c8 => {
          const _0x138282 = _0x5a32c8.scenes.find(_0x29837d => _0x29837d.id === _0x5a32c8.activeSceneId);
          const _0x27afdf = _0x138282?.objects?.find(_0x74986a => _0x74986a.id === objectId);
          if (_0x27afdf?.type === "character" && ["bodyPresetId", "actionId", "leftHandPoseId", "rightHandPoseId", "hairId", "characterStyle"].includes(attribute)) {
            _0x27afdf[attribute] = _0x4d2937;
            if (attribute === "actionId") {
              _0x27afdf.actionTime = 0;
              _0x27afdf.actionPlaying = false;
            }
          }
          return _0x5a32c8;
        }
      });
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-character-attachments]")) {
      const objectId = _0x532a39.target.dataset.objectId;
      const _0x9fcdcd = [...new Set(String(_0x532a39.target.value || "").split(",").map(_0x39be0e => _0x39be0e.trim()).filter(Boolean))].slice(0, 32);
      this._executeMutation({
        type: "update-character-attachments",
        label: "Update character attachments",
        mutate: _0x1c0107 => {
          const _0x4b2a70 = _0x1c0107.scenes.find(_0x3bebfe => _0x3bebfe.id === _0x1c0107.activeSceneId);
          const _0x2e6653 = _0x4b2a70?.objects?.find(_0x4e3eea => _0x4e3eea.id === objectId);
          if (_0x2e6653?.type === "character") {
            _0x2e6653.attachmentIds = _0x9fcdcd;
          }
          return _0x1c0107;
        }
      });
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-transform-input]")) {
      const objectId = _0x532a39.target.dataset.objectId;
      const transformField = _0x532a39.target.dataset.transformField;
      const _0xad482f = Math.max(0, Math.min(2, Number(_0x532a39.target.dataset.transformAxis) || 0));
      const snapshot = this.projectStore.getSnapshot();
      const activeStoryboard3DScene = getActiveStoryboard3DScene(snapshot);
      const _0x51b749 = activeStoryboard3DScene?.objects?.find(_0x436e0f => _0x436e0f.id === objectId);
      if (!_0x51b749 || !["position", "rotation", "scale"].includes(transformField) || !canStoryboard3DObjectEditTransformField(_0x51b749, transformField)) {
        return;
      }
      const _0x310d25 = structuredClone(_0x51b749.transform);
      const _0x52051d = Number(_0x532a39.target.value);
      _0x310d25[transformField][_0xad482f] = transformField === "scale" ? Math.max(0.001, Number.isFinite(_0x52051d) ? _0x52051d : _0x310d25[transformField][_0xad482f]) : transformField === "rotation" && Number.isFinite(_0x52051d) ? _0x52051d * Math.PI / 180 : Number.isFinite(_0x52051d) ? _0x52051d : _0x310d25[transformField][_0xad482f];
      this._commitObjectTransforms({
        sceneId: activeStoryboard3DScene.id,
        transforms: {
          [objectId]: _0x310d25
        },
        activeTool: transformField === "position" ? "move" : transformField === "rotation" ? "rotate" : "scale",
        label: "Update " + transformField
      });
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-object-name]")) {
      const objectId = _0x532a39.target.dataset.objectId;
      const _0x267e26 = String(_0x532a39.target.value || "").trim();
      this._executeMutation({
        type: "rename-object",
        label: "Rename object",
        mutate: _0x16e498 => {
          const _0x10370c = _0x16e498.scenes.find(_0x54834c => _0x54834c.id === _0x16e498.activeSceneId);
          const _0x26c33f = _0x10370c?.objects?.find(_0xe6405f => _0xe6405f.id === objectId);
          if (_0x26c33f && _0x267e26 && _0x26c33f.type === "camera") {
            const _0x1b63ba = _0x10370c.shots?.find(_0x245237 => _0x245237.cameraId === objectId);
            if (_0x1b63ba) {
              _0x1b63ba.name = _0x267e26.replace(/\s*摄像机$/, "").trim() || _0x267e26;
              _0x1b63ba.updatedAt = Date.now();
              syncStoryboard3DCameraObjectFromShot(_0x10370c, _0x1b63ba);
            }
          } else if (_0x26c33f && _0x267e26) {
            _0x26c33f.name = _0x267e26;
          }
          return _0x16e498;
        }
      });
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-object-parent]")) {
      const objectId = _0x532a39.target.dataset.objectId;
      const _0x2cfae3 = String(_0x532a39.target.value || "").trim() || null;
      try {
        this._executeMutation({
          type: "set-object-parent",
          label: "Set object parent",
          mutate: _0x4261c1 => {
            const index = _0x4261c1.scenes.findIndex(_0xb22bb6 => _0xb22bb6.id === _0x4261c1.activeSceneId);
            if (index >= 0) {
              _0x4261c1.scenes[index] = setStoryboard3DObjectParent(_0x4261c1.scenes[index], objectId, _0x2cfae3);
            }
            return _0x4261c1;
          }
        });
      } catch (error_4cd843) {
        this._setMessage(error_4cd843?.message || String(error_4cd843));
        this._render();
      }
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-object-flag]")) {
      const objectId = _0x532a39.target.dataset.objectId;
      const attribute = _0x532a39.target.getAttribute("data-storyboard-3d-object-flag");
      const checked = _0x532a39.target.checked;
      this._executeMutation({
        type: "set-object-" + attribute,
        label: "Set object " + attribute,
        mutate: _0x381dcc => {
          const _0xc70b9d = _0x381dcc.scenes.find(_0x4afcc3 => _0x4afcc3.id === _0x381dcc.activeSceneId);
          const _0x4d80d9 = _0xc70b9d?.objects?.find(_0x1f16d3 => _0x1f16d3.id === objectId);
          if (_0x4d80d9 && ["visible", "locked"].includes(attribute)) {
            _0x4d80d9[attribute] = checked;
          }
          return _0x381dcc;
        }
      });
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-project-name]")) {
      const _0x3e0617 = this.projectStore.renameProject(_0x532a39.target.value);
      _0x532a39.target.value = _0x3e0617.name;
      this._render();
      return;
    }
    if (_0x532a39.target?.matches?.("[data-storyboard-3d-model-input]")) {
      const _0x5863d3 = [...(_0x532a39.target.files || [])];
      _0x532a39.target.value = "";
      const _0x1c4fed = _0x5863d3.find(_0x32fd03 => /\.(glb|gltf|fbx|obj|stl)$/i.test(_0x32fd03.name || ""));
      if (!_0x1c4fed) {
        return;
      }
      try {
        this.modelImportJob?.cancel?.("开始新的模型导入");
        this.modelImportJob = createStoryboard3DModelImportJob({
          file: _0x1c4fed,
          relatedFiles: _0x5863d3.filter(_0x326ba1 => _0x326ba1 !== _0x1c4fed),
          importOptions: {
            parsers: this.modelParsers
          },
          onStateChange: _0x257738 => {
            this.modelImportState = _0x257738;
            this._syncModelImportStatus();
          }
        });
        this.modelImportState = this.modelImportJob.getSnapshot();
        this._render();
        const _0x3c03a1 = await this.modelImportJob.start();
        if (!_0x3c03a1) {
          this._render();
          return;
        }
        const storyboard3DTexturePolicy = await applyStoryboard3DTexturePolicy(_0x3c03a1.parsed.scene, {
          renderer: this.sceneRuntime?.bridge?.renderer
        });
        const canonicalStoryboard3DAssetId = await createCanonicalStoryboard3DAssetId(_0x1c4fed);
        const storyboard3DAssetRecord = await createStoryboard3DAssetRecord({
          file: _0x1c4fed,
          format: _0x3c03a1.format,
          parsed: _0x3c03a1.parsed,
          normalization: _0x3c03a1.normalization,
          canonicalAssetId: canonicalStoryboard3DAssetId,
          indexedDbReference: {
            databaseName: STORYBOARD_3D_BINARY_ASSET_DB_NAME,
            storeName: STORYBOARD_3D_BINARY_ASSET_STORE_NAME,
            key: canonicalStoryboard3DAssetId
          }
        });
        const canonicalAssetId = storyboard3DAssetRecord.canonicalAssetId;
        const _0x23bf53 = this.assetLibrary.registerImported({
          id: canonicalAssetId,
          name: _0x1c4fed.name.replace(/\.[^.]+$/, ""),
          tags: [_0x3c03a1.format, "3d", "model"],
          source: {
            kind: "file",
            format: _0x3c03a1.format,
            fileName: _0x1c4fed.name,
            byteLength: _0x1c4fed.size,
            fingerprint: _0x1c4fed.name + ":" + _0x1c4fed.size + ":" + (_0x1c4fed.lastModified || 0)
          },
          normalization: _0x3c03a1.normalization,
          assetRecord: storyboard3DAssetRecord,
          createdAt: Date.now()
        });
        await this.binaryAssetRepository.put({
          assetId: canonicalAssetId,
          kind: "model",
          descriptor: {
            assetDescriptor: _0x23bf53
          },
          primaryFile: _0x1c4fed,
          relatedFiles: _0x5863d3.filter(_0x260eea => _0x260eea !== _0x1c4fed)
        });
        this._setImportedModelScene(canonicalAssetId, _0x3c03a1.parsed.scene, _0x3c03a1.normalization);
        let _0x5e36a8 = "";
        this._executeMutation({
          type: "import-model",
          label: "Import " + _0x3c03a1.format.toUpperCase() + " model",
          mutate: _0x1b1804 => {
            const _0x298f60 = _0x1b1804.scenes.find(_0x1c23f3 => _0x1c23f3.id === _0x1b1804.activeSceneId);
            if (!_0x298f60) {
              return _0x1b1804;
            }
            _0x5e36a8 = createLocalId("prop");
            _0x298f60.objects.push({
              id: _0x5e36a8,
              type: "prop",
              name: _0x23bf53.name,
              assetId: canonicalAssetId,
              visible: true,
              locked: false,
              transform: {
                position: [0, 0, 0],
                rotation: [0, 0, 0],
                scale: [1, 1, 1]
              },
              castShadow: true,
              receiveShadow: true
            });
            return _0x1b1804;
          }
        });
        this.assetLibrary.markUsed(canonicalAssetId);
        if (_0x5e36a8) {
          this._setSelectedObjects([_0x5e36a8], {
            openProperties: false
          });
        }
        const _0x473bf3 = storyboard3DTexturePolicy.optimized.length > 0 ? "，已优化 " + storyboard3DTexturePolicy.optimized.length + " 张超限纹理" : "";
        this._setMessage(_0x1c4fed.name + " 已解析并加入当前场景" + _0x473bf3 + "。");
        this.modelImportState = this.modelImportJob.getSnapshot();
        this._render();
      } catch (error_22d1eb) {
        this.modelImportState = this.modelImportJob?.getSnapshot?.() || this.modelImportState;
        this._setMessage(error_22d1eb?.message || String(error_22d1eb));
        this._render();
      }
      return;
    }
  }
  async load(_0x4da653) {
    const _0x449c18 = this.projectStore.load(_0x4da653);
    this._render();
    return _0x449c18;
  }
  async save() {
    return this.projectStore.save();
  }
  focusObject(_0x2934d1) {
    this._setSelectedObjects(_0x2934d1 ? [_0x2934d1] : []);
  }
  undo() {
    return this.commandHistory.undo();
  }
  redo() {
    return this.commandHistory.redo();
  }
  async renderShot() {
    const activeStoryboard3DShot = getActiveStoryboard3DShot(this.projectStore.getSnapshot());
    if (!activeStoryboard3DShot) {
      throw new Error("当前场景没有可渲染镜头。");
    }
    return this._renderShotFrame(activeStoryboard3DShot, {
      width: 1920,
      height: 1080
    });
  }
  async exportStoryboard() {
    return this.exportController.open();
  }
  close({
    persist = true
  } = {}) {
    if (this._closed) {
      return;
    }
    this._closed = true;
    const _0x46f22e = persist ? this.projectStore.save() : this.projectStore.getSnapshot();
    const activeStoryboard3DScene = getActiveStoryboard3DScene(_0x46f22e);
    const activeStoryboard3DShot = getActiveStoryboard3DShot(_0x46f22e);
    this._finishFlyMovement({
      clearKeys: true
    });
    this.exportController.destroy();
    this._aiModelSelectorController?.destroy?.();
    this._aiModelSelectorController = null;
    this.aiController.destroy();
    this.backgroundCalibrationInteraction?.destroy?.();
    this.backgroundCalibrationInteraction = null;
    this.shotTimelineController?.destroy?.();
    this.modelImportJob?.cancel?.("编辑器已关闭");
    this._clearShotCandidates();
    this.characterImagePoseController.dispose();
    this._disposeSceneRuntime();
    if (this._inspectorResize) {
      this._handleInspectorResizePointerUp({
        pointerId: this._inspectorResize.pointerId
      });
    }
    if (this._rightSidebarResize) {
      this._handleRightSidebarResizePointerUp({
        pointerId: this._rightSidebarResize.pointerId
      });
    }
    if (this._timelineResize) {
      this._handleTimelineResizePointerUp({
        pointerId: this._timelineResize.pointerId
      });
    }
    this._assetThumbnailObserver?.disconnect?.();
    this._assetThumbnailObserver = null;
    this.assetThumbnailRenderer?.dispose?.();
    this.assetThumbnailRenderer = null;
    this.importedModelScenes.forEach(_0x5d9ef4 => {
      disposeCancelledStoryboard3DModelImportResult({
        parsed: {
          scene: _0x5d9ef4
        }
      });
    });
    this.importedModelScenes.clear();
    this._packAssetLoads.clear();
    this._assetThumbnailLoads.clear();
    this._assetThumbnailFailures.clear();
    this.backgroundImageControllers.forEach(_0xdcebe3 => _0xdcebe3.dispose?.());
    this.backgroundImageControllers.clear();
    this.binaryAssetRepository.close();
    this.window?.removeEventListener?.("keydown", this._handleWindowKeyDown, true);
    this.window?.removeEventListener?.("keyup", this._handleWindowKeyUp, true);
    this.window?.removeEventListener?.("blur", this._handleWindowBlur);
    this.window?.removeEventListener?.("resize", this._syncServerAlertOffset);
    this._serverAlertMutationObserver?.disconnect?.();
    this._serverAlertResizeObserver?.disconnect?.();
    this._serverAlertMutationObserver = null;
    this._serverAlertResizeObserver = null;
    this.root?.removeEventListener?.("contextmenu", containWorkspaceContextMenu);
    this.root?.removeEventListener?.("click", this._handleClick);
    this.root?.removeEventListener?.("input", this._handleInput);
    this.root?.removeEventListener?.("change", this._handleChange);
    this.root?.removeEventListener?.("dragstart", this._handleOutlineDragStart);
    this.root?.removeEventListener?.("dragover", this._handleOutlineDragOver);
    this.root?.removeEventListener?.("drop", this._handleOutlineDrop);
    this.root?.removeEventListener?.("pointerdown", this._handleInspectorResizePointerDown);
    this.root?.removeEventListener?.("pointerdown", this._handleRightSidebarResizePointerDown);
    this.root?.removeEventListener?.("pointerdown", this._handleTimelineResizePointerDown);
    this.root?.removeEventListener?.("pointerdown", this._handleMiniMapPointerDown);
    this.root?.removeEventListener?.("wheel", this._handleMiniMapWheel);
    this.window?.removeEventListener?.("pointermove", this._handleMiniMapPointerMove, true);
    this.window?.removeEventListener?.("pointerup", this._handleMiniMapPointerUp, true);
    this.window?.removeEventListener?.("pointercancel", this._handleMiniMapPointerUp, true);
    this.window?.removeEventListener?.("pointermove", this._handleMiniMapWindowMove, true);
    this.window?.removeEventListener?.("pointerup", this._handleMiniMapWindowUp, true);
    this.window?.removeEventListener?.("pointercancel", this._handleMiniMapWindowUp, true);
    this.window?.removeEventListener?.("pointermove", this._handleInspectorResizePointerMove, true);
    this.window?.removeEventListener?.("pointerup", this._handleInspectorResizePointerUp, true);
    this.window?.removeEventListener?.("pointercancel", this._handleInspectorResizePointerUp, true);
    this.window?.removeEventListener?.("pointermove", this._handleRightSidebarResizePointerMove, true);
    this.window?.removeEventListener?.("pointerup", this._handleRightSidebarResizePointerUp, true);
    this.window?.removeEventListener?.("pointercancel", this._handleRightSidebarResizePointerUp, true);
    this.window?.removeEventListener?.("pointermove", this._handleTimelineResizePointerMove, true);
    this.window?.removeEventListener?.("pointerup", this._handleTimelineResizePointerUp, true);
    this.window?.removeEventListener?.("pointercancel", this._handleTimelineResizePointerUp, true);
    this.root?.remove?.();
    this.root = null;
    this.document?.body?.classList?.remove?.("storyboard-3d-editor-open");
    this.document?.body?.classList?.remove?.("storyboard-3d-timeline-resizing");
    this._unsubscribeProject?.();
    this._unsubscribeEditor?.();
    this.projectStore.destroy();
    this.editorStore.destroy();
    this.commandHistory.clear();
    const _0x2739c3 = {
      projectId: _0x46f22e.id,
      activeSceneId: activeStoryboard3DScene?.id || "",
      activeShotId: activeStoryboard3DShot?.id || "",
      previewUrl: activeStoryboard3DShot?.thumbnailUrl || ""
    };
    dispatchWorkspaceEvent(this.window, "storyboard-3d:editor-closed", _0x2739c3);
    this.onClose?.(_0x2739c3, _0x46f22e);
  }
}
export function openStoryboard3DEditor(_0xa442dc) {
  const storyboard3DEditorWorkspace = new Storyboard3DEditorWorkspace(_0xa442dc);
  storyboard3DEditorWorkspace.mount();
  return storyboard3DEditorWorkspace;
}
