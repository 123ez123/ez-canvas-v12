import AppStoreDefault from "../core/stores/appStore.js";
import { addPanoramaSceneCamera, addPanoramaSceneCameraKeyframe, addPanoramaSceneCube, addPanoramaSceneMannequin, addPanoramaSceneMannequinGrid, capturePanoramaSceneViewport, applyPanoramaSceneMannequinPose, clearPanoramaSceneSelection, deletePanoramaSceneCamera, deletePanoramaSceneCameraKeyframe, deleteSelectedPanoramaSceneObject, focusPanoramaSceneSelection, resetPanoramaSceneView, setPanoramaSceneCollapsed, setPanoramaSceneCaptureMode, setPanoramaSceneEditing, setPanoramaSceneEnvironmentMode, setPanoramaSceneGridPlacement, setPanoramaSceneInteractionOptions, setPanoramaSceneMode, setPanoramaSceneSelection, setPanoramaSceneSelectionBatch, setPanoramaSceneSelectionObjects, setPanoramaSceneTool, updatePanoramaSceneLoadState, updatePanoramaSceneCameraTimeline, updatePanoramaSceneObjectTransform, uploadPanoramaSceneImage, applyPanoramaSceneViewCommit, syncPanorama360FromIncomingImageEdge, upsertPanoramaSceneCameraAtSlot } from "../modules/panoramaSceneNode/sceneNodeActions.js";
import { getPanoramaSceneState } from "../modules/panoramaSceneNode/sceneNodeSelectors.js";
import { PanoramaScene3DBridge } from "../modules/panoramaSceneNode/scene3dBridge.js";
import { preloadPanoramaCharacterModels } from "../modules/panoramaSceneNode/characterModelRegistry.js";
import { PanoramaSceneInteraction } from "../modules/interaction/PanoramaSceneInteraction.js";
import { createContextMenuIcon } from "../modules/interaction/contextMenuIcons.js";
import { PANORAMA_SCENE_TOOLBAR_HTML } from "./panoramaScene/PanoramaSceneToolbar.js";
import { PANORAMA_360_MODE_TOOLBAR_HTML, PANORAMA_SCENE_MODE_TOOLBAR_HTML } from "./panoramaScene/PanoramaModeToolbar.js";
import { PANORAMA_SCENE_CORNER_TOOLBAR_HTML } from "./panoramaScene/PanoramaSceneCornerToolbar.js";
import { PANORAMA_SCENE_BOTTOM_TOOLBAR_HTML } from "./panoramaScene/PanoramaSceneBottomToolbar.js";
import { createCameraPresetList, renderCameraPresetList } from "./panoramaScene/CameraPresetList.js";
import { createMannequinQuickMenu, getPanoramaMannequinColorLabel, getPanoramaMannequinGenderLabel, PANORAMA_MANNEQUIN_COLOR_OPTIONS, PANORAMA_MANNEQUIN_GENDER_OPTIONS, resolvePanoramaSceneColorToken, renderMannequinQuickMenu } from "./panoramaScene/MannequinQuickMenu.js";
import { createSceneAssetBrowser, renderSceneAssetBrowser } from "./panoramaScene/SceneAssetBrowser.js";
import { createMannequinPosePanel, renderMannequinPosePanel } from "./panoramaScene/MannequinPosePanel.js";
import { createCameraTimelinePanel, renderCameraTimelinePanel, setCameraTimelineDisplayTime } from "./panoramaScene/CameraTimelinePanel.js";
import { normalizeCameraTimeline, sampleCameraTimeline } from "../modules/panoramaSceneNode/cameraTimeline.js";
import { getShortcutLabel as getShortcutLabel2, getShortcutKeys, resolveShortcutActionForEvent } from "../modules/shortcuts.js";
import * as ThreeRuntime from "../modules/panoramaSceneNode/threeRuntime.js";
import { createDefaultSceneView, PANORAMA_360_NODE_TYPE } from "../modules/panoramaSceneNode/sceneNode.js";
import { SCENE_DEFAULT_FOCAL_LENGTH_MM, SCENE_FOCAL_LENGTH_MAX_MM, SCENE_FOCAL_LENGTH_MIN_MM, cameraPoseToSceneViewFromReference, focalLengthToFov } from "../core/panoramaSceneMath.js";
import { onLocaleChange, t } from "../i18n/index.js";
const POINTER_TOOL_ICON = "<svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"16\" height=\"16\"><path d=\"m5 3 10 8-6 1 2 7-3 1-2-7-4 3z\"/></svg>";
const BOX_SELECT_TOOL_ICON = "<svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"16\" height=\"16\"><rect x=\"4\" y=\"5\" width=\"16\" height=\"14\" rx=\"2\"/><path d=\"M8 9h8v6H8z\" stroke-dasharray=\"2 2\"/></svg>";
const PANORAMA_360_IMAGE_SOURCE_TYPES = new Set(["source-image", "ai-image", "image"]);
function panoramaSceneText(_0x6d0020, _0x46491d = {}) {
  return t("panoramaSceneNode." + _0x6d0020, _0x46491d);
}
function isPanorama360ImageSourceType(_0x230280) {
  return PANORAMA_360_IMAGE_SOURCE_TYPES.has(String(_0x230280 || "").trim());
}
function createElementFromHtml(_0x6d972e) {
  const element = document.createElement("template");
  element.innerHTML = _0x6d972e.trim();
  return element.content.firstElementChild;
}
function removeConfiguredToolbarActions(element_394b12, _0x2c792c = []) {
  if (!element_394b12) {
    return;
  }
  const set = new Set((Array.isArray(_0x2c792c) ? _0x2c792c : []).map(_0x32379d => String(_0x32379d || "").trim()).filter(Boolean));
  if (set.size < 1) {
    return;
  }
  element_394b12.querySelectorAll("button").forEach(element_4022b2 => {
    const _0xb4b594 = [...set].some(_0x1a773b => element_4022b2.classList.contains("act-" + _0x1a773b));
    if (_0xb4b594) {
      element_4022b2.remove();
    }
  });
}
function attachUiStop(element_16c4b2, {
  wheel = false
} = {}) {
  if (!element_16c4b2) {
    return;
  }
  element_16c4b2.dataset.uiStop = "1";
  element_16c4b2.addEventListener("pointerdown", event_1369a5 => event_1369a5.stopPropagation());
  if (wheel) {
    element_16c4b2.addEventListener("wheel", event_4ecc71 => {
      event_4ecc71.stopPropagation();
    }, {
      passive: false
    });
  }
}
function getShortcutLabel(_0x3cc4bd) {
  const shortcutKeys = getShortcutKeys(_0x3cc4bd);
  if (shortcutKeys.length > 0) {
    return "[" + shortcutKeys.join("+") + "]";
  } else {
    return "";
  }
}
function buildTooltipText(_0x4e5d0e, _0x5ca218) {
  const shortcutLabel = getShortcutLabel(_0x5ca218);
  if (shortcutLabel) {
    return _0x4e5d0e + " " + shortcutLabel;
  } else {
    return _0x4e5d0e;
  }
}
function cameraTimelineSampleToDraft(_0x3b6b49) {
  if (!_0x3b6b49) {
    return null;
  }
  const vector3 = new ThreeRuntime.Vector3(_0x3b6b49.position.x, _0x3b6b49.position.y, _0x3b6b49.position.z);
  const vector32 = new ThreeRuntime.Vector3(_0x3b6b49.target.x, _0x3b6b49.target.y, _0x3b6b49.target.z);
  const _0x142f7b = new ThreeRuntime.Matrix4().lookAt(vector3, vector32, new ThreeRuntime.Vector3(0, 1, 0));
  const _0x40e0c4 = new ThreeRuntime.Quaternion().setFromRotationMatrix(_0x142f7b).normalize();
  const _0x19779c = new ThreeRuntime.Euler().setFromQuaternion(_0x40e0c4, "YXZ");
  return {
    kind: "camera",
    position: {
      ..._0x3b6b49.position
    },
    target: {
      ..._0x3b6b49.target
    },
    quaternion: {
      x: _0x40e0c4.x,
      y: _0x40e0c4.y,
      z: _0x40e0c4.z,
      w: _0x40e0c4.w
    },
    rotation: {
      x: _0x19779c.x,
      y: _0x19779c.y,
      z: _0x19779c.z
    },
    fov: _0x3b6b49.fov,
    disableSmoothing: true
  };
}
function normalizeCameraSlot(_0x1ecba5) {
  const _0x167539 = Number(_0x1ecba5);
  if (!Number.isInteger(_0x167539)) {
    return null;
  }
  if (_0x167539 < 1 || _0x167539 > 10) {
    return null;
  }
  return _0x167539;
}
function resolveCameraSlotEntries(_0x4d53f0 = []) {
  const _0x1ed5bc = Array.isArray(_0x4d53f0) ? _0x4d53f0 : [];
  const set = new Set();
  const _0x24c7fd = [];
  _0x1ed5bc.forEach(_0x5dcd1a => {
    const cameraSlot = normalizeCameraSlot(_0x5dcd1a?.slot);
    if (!cameraSlot || set.has(cameraSlot)) {
      return;
    }
    set.add(cameraSlot);
    _0x24c7fd.push({
      camera: _0x5dcd1a,
      slot: cameraSlot
    });
  });
  _0x1ed5bc.forEach(_0x24f3d7 => {
    if (_0x24c7fd.some(_0x1adcb2 => _0x1adcb2.camera?.id === _0x24f3d7?.id)) {
      return;
    }
    for (let _0x261751 = 1; _0x261751 <= 10; _0x261751 += 1) {
      if (set.has(_0x261751)) {
        continue;
      }
      set.add(_0x261751);
      _0x24c7fd.push({
        camera: _0x24f3d7,
        slot: _0x261751
      });
      break;
    }
  });
  return _0x24c7fd.sort((_0x4f6902, _0x45adc1) => _0x4f6902.slot - _0x45adc1.slot);
}
function lerp(_0x499ce8, _0x2a220a, _0x1cdaea) {
  return _0x499ce8 + (_0x2a220a - _0x499ce8) * _0x1cdaea;
}
function smootherstep(_0x248c1a) {
  const _0x136fe5 = Math.max(0, Math.min(1, Number(_0x248c1a) || 0));
  return _0x136fe5 * _0x136fe5 * _0x136fe5 * (_0x136fe5 * (_0x136fe5 * 6 - 15) + 10);
}
function interpolateVector3(_0x5cbd63, _0x2071f2, _0x33f790) {
  return {
    x: lerp(Number(_0x5cbd63?.x) || 0, Number(_0x2071f2?.x) || 0, _0x33f790),
    y: lerp(Number(_0x5cbd63?.y) || 0, Number(_0x2071f2?.y) || 0, _0x33f790),
    z: lerp(Number(_0x5cbd63?.z) || 0, Number(_0x2071f2?.z) || 0, _0x33f790)
  };
}
function cloneVector3(_0x4e2961) {
  return interpolateVector3(_0x4e2961, _0x4e2961, 1);
}
function quaternionToRotation(_0xa3a172) {
  const quaternion = _0xa3a172?.clone?.() || new ThreeRuntime.Quaternion();
  const _0x17ba1f = new ThreeRuntime.Euler(0, 0, 0, "YXZ").setFromQuaternion(quaternion, "YXZ");
  return {
    x: _0x17ba1f.x,
    y: _0x17ba1f.y,
    z: _0x17ba1f.z
  };
}
function areSceneViewsEquivalent(_0x4b6bf2, _0x3b6875, _0x48ecac = 0.00001) {
  if (!_0x4b6bf2 || !_0x3b6875) {
    return false;
  }
  return Math.abs((Number(_0x4b6bf2?.target?.x) || 0) - (Number(_0x3b6875?.target?.x) || 0)) <= _0x48ecac && Math.abs((Number(_0x4b6bf2?.target?.y) || 0) - (Number(_0x3b6875?.target?.y) || 0)) <= _0x48ecac && Math.abs((Number(_0x4b6bf2?.target?.z) || 0) - (Number(_0x3b6875?.target?.z) || 0)) <= _0x48ecac && Math.abs((Number(_0x4b6bf2?.orbitYaw) || 0) - (Number(_0x3b6875?.orbitYaw) || 0)) <= _0x48ecac && Math.abs((Number(_0x4b6bf2?.orbitPitch) || 0) - (Number(_0x3b6875?.orbitPitch) || 0)) <= _0x48ecac && Math.abs((Number(_0x4b6bf2?.orbitDistance) || 0) - (Number(_0x3b6875?.orbitDistance) || 0)) <= _0x48ecac;
}
const PANORAMA_CAPTURE_MODE_OPTIONS = [{
  key: "adaptive",
  labelKey: "adaptive",
  iconClass: "is-adaptive"
}, {
  key: "9:16",
  labelKey: "vertical",
  ratio: 9 / 16,
  iconClass: "is-9-16"
}, {
  key: "2.35:1",
  labelKey: "cinema",
  ratio: 2.35,
  iconClass: "is-2-35-1"
}];
function normalizeCaptureMode(_0x3ad9ea) {
  if (PANORAMA_CAPTURE_MODE_OPTIONS.some(_0x244e01 => _0x244e01.key === _0x3ad9ea)) {
    return _0x3ad9ea;
  } else {
    return "adaptive";
  }
}
function getCaptureModeMeta(_0x187ec0) {
  const captureMode = normalizeCaptureMode(_0x187ec0);
  return PANORAMA_CAPTURE_MODE_OPTIONS.find(_0x14c690 => _0x14c690.key === captureMode) || PANORAMA_CAPTURE_MODE_OPTIONS[0];
}
function getCaptureModeLabel(_0x11049f) {
  const _0x1374fd = typeof _0x11049f === "string" ? getCaptureModeMeta(_0x11049f) : _0x11049f;
  const _0xf3f527 = String(_0x1374fd?.labelKey || "").trim();
  if (_0xf3f527) {
    return panoramaSceneText("capture.modes." + _0xf3f527);
  } else {
    return String(_0x1374fd?.key || "");
  }
}
function computeCaptureFrameRect(_0x42da, _0x28d1b9, _0x45f7f4) {
  const _0x2974a6 = Math.max(0, Number(_0x42da) || 0);
  const _0x5900a2 = Math.max(0, Number(_0x28d1b9) || 0);
  if (_0x2974a6 <= 0 || _0x5900a2 <= 0) {
    return {
      x: 0,
      y: 0,
      width: 0,
      height: 0
    };
  }
  const captureMode = normalizeCaptureMode(_0x45f7f4);
  if (captureMode === "adaptive") {
    return {
      x: 0,
      y: 0,
      width: _0x2974a6,
      height: _0x5900a2
    };
  }
  const ratio = getCaptureModeMeta(captureMode).ratio;
  if (!(ratio > 0)) {
    return {
      x: 0,
      y: 0,
      width: _0x2974a6,
      height: _0x5900a2
    };
  }
  const _0x9b9a1e = _0x2974a6 / _0x5900a2;
  if (_0x9b9a1e >= ratio) {
    const _0x5872ba = _0x5900a2 * ratio;
    return {
      x: (_0x2974a6 - _0x5872ba) / 2,
      y: 0,
      width: _0x5872ba,
      height: _0x5900a2
    };
  }
  const _0x33703d = _0x2974a6 / ratio;
  return {
    x: 0,
    y: (_0x5900a2 - _0x33703d) / 2,
    width: _0x2974a6,
    height: _0x33703d
  };
}
export function resolveNextPanoramaMouseTool(_0x2998e7) {
  if (String(_0x2998e7 || "").trim() === "box-select") {
    return "navigate";
  } else {
    return "box-select";
  }
}
async function decodeImageBlob(_0x5cb3b1) {
  if (typeof createImageBitmap === "function") {
    return createImageBitmap(_0x5cb3b1);
  }
  const promise = await new Promise((_0x5b6be9, _0x300ce1) => {
    const objectURL = URL.createObjectURL(_0x5cb3b1);
    const image = new Image();
    image.onload = () => {
      URL.revokeObjectURL(objectURL);
      _0x5b6be9(image);
    };
    image.onerror = _0x41c8de => {
      URL.revokeObjectURL(objectURL);
      _0x300ce1(_0x41c8de);
    };
    image.src = objectURL;
  });
  return promise;
}
function closeDecodedImage(_0x16c8c0) {
  if (_0x16c8c0 && typeof _0x16c8c0.close === "function") {
    _0x16c8c0.close();
  }
}
async function canvasToPngBlob(_0x5186f4) {
  return new Promise((_0x3aeea2, _0x11cecb) => {
    _0x5186f4.toBlob(_0x5f871c => {
      if (_0x5f871c) {
        _0x3aeea2(_0x5f871c);
        return;
      }
      _0x11cecb(new Error(panoramaSceneText("errors.captureCropFailed")));
    }, "image/png");
  });
}
async function cropCaptureBlobToFrame({
  blob: _0xd23035,
  viewportWidth: _0x2ad622,
  viewportHeight: _0x10c779,
  mode: _0x2e4427
}) {
  if (!(_0xd23035 instanceof Blob)) {
    return null;
  }
  const captureMode = normalizeCaptureMode(_0x2e4427);
  if (captureMode === "adaptive") {
    return _0xd23035;
  }
  const captureFrameRect = computeCaptureFrameRect(_0x2ad622, _0x10c779, captureMode);
  if (captureFrameRect.width <= 0 || captureFrameRect.height <= 0) {
    return _0xd23035;
  }
  const _0xfd89fa = await decodeImageBlob(_0xd23035);
  try {
    const _0x223d82 = Number(_0xfd89fa.width) || Number(_0xfd89fa.videoWidth) || 0;
    const _0x174b0b = Number(_0xfd89fa.height) || Number(_0xfd89fa.videoHeight) || 0;
    if (_0x223d82 <= 0 || _0x174b0b <= 0) {
      return _0xd23035;
    }
    const _0x15540b = _0x223d82 / Math.max(1, _0x2ad622);
    const _0x54c0a4 = _0x174b0b / Math.max(1, _0x10c779);
    const _0x3ba82b = Math.max(0, Math.round(captureFrameRect.x * _0x15540b));
    const _0x5e5ead = Math.max(0, Math.round(captureFrameRect.y * _0x54c0a4));
    const _0x4354a8 = Math.min(_0x223d82 - _0x3ba82b, Math.max(1, Math.round(captureFrameRect.width * _0x15540b)));
    const _0x12ed91 = Math.min(_0x174b0b - _0x5e5ead, Math.max(1, Math.round(captureFrameRect.height * _0x54c0a4)));
    const element = document.createElement("canvas");
    element.width = _0x4354a8;
    element.height = _0x12ed91;
    const context = element.getContext("2d");
    if (!context) {
      throw new Error(panoramaSceneText("errors.captureCropFailed"));
    }
    context.drawImage(_0xfd89fa, _0x3ba82b, _0x5e5ead, _0x4354a8, _0x12ed91, 0, 0, _0x4354a8, _0x12ed91);
    return canvasToPngBlob(element);
  } finally {
    closeDecodedImage(_0xfd89fa);
  }
}
export class PanoramaSceneNode {
  constructor(_0xf11b9d) {
    this._data = _0xf11b9d;
    this.id = _0xf11b9d.id;
    this._isPanorama360 = String(_0xf11b9d?.type || "").trim() === PANORAMA_360_NODE_TYPE;
    this.el = document.createElement("div");
    this.el.className = "v2-node-component panorama-scene-component";
    this.el.classList.toggle("is-panorama-360", this._isPanorama360);
    this._sceneState = getPanoramaSceneState(_0xf11b9d);
    this._openMenuKey = null;
    this._menuHideTimer = null;
    this._resizeObserver = null;
    this._bridge = null;
    this._interaction = null;
    this._unsubscribeViewport = null;
    this._unsubscribeSelection = null;
    this._unsubscribePanoramaIncomingSync = null;
    this._isSelected = false;
    this._isNodeHovered = false;
    this._isUnmounted = false;
    this._contextMenuTarget = null;
    this._cameraJumpRaf = 0;
    this._cameraJumpToken = 0;
    this._pendingCameraJumpCommit = null;
    this._pendingCameraJumpReleaseRaf = 0;
    this._timelinePlaybackRaf = 0;
    this._timelinePlaybackStartedAt = 0;
    this._timelinePlaybackStartTime = 0;
    this._timelinePreviewTime = 0;
    this._isTimelinePlaying = false;
    this._hasRequestedCharacterPreload = false;
    this._defaultSceneFocalLength = SCENE_DEFAULT_FOCAL_LENGTH_MM;
    this._browserFullscreenOverlayEl = null;
    this._browserFullscreenAnchorEl = null;
    this._browserFullscreenExitBtnEl = null;
    this._unsubscribeLocale = null;
    this._handleToolbarClick = this._handleToolbarClick.bind(this);
    this._handleFileInputChange = this._handleFileInputChange.bind(this);
    this._handleViewportPointerDown = this._handleViewportPointerDown.bind(this);
    this._handleViewportContextMenu = this._handleViewportContextMenu.bind(this);
    this._handleGlobalPointerDown = this._handleGlobalPointerDown.bind(this);
    this._handleViewportDoubleClick = this._handleViewportDoubleClick.bind(this);
    this._handleNodePointerEnter = this._handleNodePointerEnter.bind(this);
    this._handleNodePointerLeave = this._handleNodePointerLeave.bind(this);
    this._handleBottomToolbarPointerEnter = this._handleBottomToolbarPointerEnter.bind(this);
    this._handleBottomToolbarPointerLeave = this._handleBottomToolbarPointerLeave.bind(this);
    this._handleCaptureMenuClick = this._handleCaptureMenuClick.bind(this);
    this._handleWindowResize = this._handleWindowResize.bind(this);
    this._handleShortcutsUpdated = this._handleShortcutsUpdated.bind(this);
    this._handleCameraShortcutEvent = this._handleCameraShortcutEvent.bind(this);
    this._handleCaptureShortcutEvent = this._handleCaptureShortcutEvent.bind(this);
    this._handleWindowKeyDown = this._handleWindowKeyDown.bind(this);
    this._handleWindowKeyUp = this._handleWindowKeyUp.bind(this);
    this._handleWindowBlur = this._handleWindowBlur.bind(this);
  }
  mount() {
    this._isUnmounted = false;
    Object.assign(this.el.style, {
      display: "flex",
      flexDirection: "column",
      height: "100%",
      overflow: "visible",
      pointerEvents: "auto",
      cursor: "default",
      position: "relative"
    });
    this._shellEl = document.createElement("div");
    this._shellEl.className = "panorama-scene-shell";
    this._viewportEl = document.createElement("div");
    this._viewportEl.className = "panorama-scene-viewport";
    this._viewportEl.dataset.sceneInteraction = "panorama";
    this._viewportEl.tabIndex = 0;
    this._viewportEl.addEventListener("pointerdown", this._handleViewportPointerDown);
    this._viewportEl.addEventListener("contextmenu", this._handleViewportContextMenu);
    this._viewportEl.addEventListener("dblclick", this._handleViewportDoubleClick);
    this._overlayEl = document.createElement("div");
    this._overlayEl.className = "panorama-scene-overlay";
    this._infoDockEl = document.createElement("div");
    this._infoDockEl.className = "panorama-scene-fixed-info-dock";
    this._infoDockEl.style.transform = "none";
    this._sceneToolbarEl = createElementFromHtml(PANORAMA_SCENE_TOOLBAR_HTML);
    removeConfiguredToolbarActions(this._sceneToolbarEl, this._data?.panoramaToolbar?.hiddenActions);
    this._sceneToolbarEl.addEventListener("click", this._handleToolbarClick);
    attachUiStop(this._sceneToolbarEl);
    const _0xb1b7b4 = this._isPanorama360 ? PANORAMA_360_MODE_TOOLBAR_HTML : PANORAMA_SCENE_MODE_TOOLBAR_HTML;
    this._editToolbarEl = createElementFromHtml(_0xb1b7b4);
    removeConfiguredToolbarActions(this._editToolbarEl, this._data?.panoramaToolbar?.hiddenActions);
    this._editToolbarEl.addEventListener("click", this._handleToolbarClick);
    attachUiStop(this._editToolbarEl);
    this._cornerToolbarEl = createElementFromHtml(PANORAMA_SCENE_CORNER_TOOLBAR_HTML);
    this._cornerToolbarEl.addEventListener("click", this._handleToolbarClick);
    attachUiStop(this._cornerToolbarEl);
    this._bottomToolbarEl = createElementFromHtml(PANORAMA_SCENE_BOTTOM_TOOLBAR_HTML);
    this._bottomToolbarEl.addEventListener("click", this._handleToolbarClick);
    this._bottomToolbarEl.addEventListener("pointerover", this._handleBottomToolbarPointerEnter);
    this._bottomToolbarEl.addEventListener("pointerout", this._handleBottomToolbarPointerLeave);
    attachUiStop(this._bottomToolbarEl);
    this._bottomToolbarAnchorEl = document.createElement("div");
    this._bottomToolbarAnchorEl.className = "panorama-scene-bottom-toolbar-anchor";
    this._bottomToolbarAnchorEl.appendChild(this._bottomToolbarEl);
    this._bottomToolbarPopoverLayerEl = document.createElement("div");
    this._bottomToolbarPopoverLayerEl.className = "panorama-scene-bottom-toolbar-popovers";
    this._bottomToolbarEl.appendChild(this._bottomToolbarPopoverLayerEl);
    this._cameraListEl = createCameraPresetList();
    attachUiStop(this._cameraListEl);
    this._cameraListEl.addEventListener("mouseenter", () => this._openMenu("camera"));
    this._cameraListEl.addEventListener("mouseleave", () => this._scheduleMenuHide("camera"));
    this._mannequinMenuEl = createMannequinQuickMenu({
      onSelectGender: ({
        gender: _0x2d7f41
      }) => {
        setPanoramaSceneGridPlacement({
          nodeId: this.id,
          patch: {
            gender: _0x2d7f41 === "female" ? "female" : "male"
          }
        });
      },
      onSelectColor: ({
        colorKey: _0x286840,
        gender: _0x5cff7d
      }) => {
        const _0x5bcf81 = _0x5cff7d === "female" ? "female" : "male";
        this._selectNodeOnCanvas();
        setPanoramaSceneGridPlacement({
          nodeId: this.id,
          patch: {
            colorKey: _0x286840,
            gender: _0x5bcf81
          }
        });
        addPanoramaSceneMannequin({
          nodeId: this.id,
          gender: _0x5bcf81,
          colorKey: _0x286840,
          viewPose: this._bridge?.readCurrentViewPose?.()
        });
        this._closeMenus();
      }
    });
    attachUiStop(this._mannequinMenuEl);
    this._mannequinMenuEl.addEventListener("mouseenter", () => this._openMenu("mannequin"));
    this._mannequinMenuEl.addEventListener("mouseleave", () => this._scheduleMenuHide("mannequin"));
    this._assetBrowserEl = createSceneAssetBrowser({
      onSelect: _0x54f130 => {
        this._selectNodeOnCanvas();
        addPanoramaSceneCube({
          nodeId: this.id,
          assetId: _0x54f130,
          viewPose: this._bridge?.readCurrentViewPose?.()
        });
        this._closeMenus();
      }
    });
    attachUiStop(this._assetBrowserEl, {
      wheel: true
    });
    this._assetBrowserEl.addEventListener("mouseenter", () => this._openMenu("assets"));
    this._assetBrowserEl.addEventListener("mouseleave", () => this._scheduleMenuHide("assets"));
    const _0x13a073 = () => this._sceneState?.selection?.selectedObjectType === "mannequin" ? this._sceneState.selection.selectedObjectId : null;
    this._posePanelEl = createMannequinPosePanel({
      onApplyPreset: _0x1f3ac5 => {
        const _0x2b337f = _0x13a073();
        if (!_0x2b337f) {
          return;
        }
        applyPanoramaSceneMannequinPose({
          nodeId: this.id,
          mannequinId: _0x2b337f,
          poseId: _0x1f3ac5
        });
        this._bridge?.clearDraftMannequinBonePose?.(_0x2b337f);
      },
      onPreview: _0x31cfca => {
        const _0x5b8c9b = _0x13a073();
        if (!_0x5b8c9b) {
          return;
        }
        this._bridge?.setDraftMannequinBonePose?.(_0x5b8c9b, _0x31cfca);
      },
      onCommit: _0x2826a7 => {
        const _0x222314 = _0x13a073();
        if (!_0x222314) {
          return;
        }
        applyPanoramaSceneMannequinPose({
          nodeId: this.id,
          mannequinId: _0x222314,
          poseId: "custom",
          bonePose: _0x2826a7
        });
        this._bridge?.clearDraftMannequinBonePose?.(_0x222314);
      },
      onSaveCustom: _0x5b0a94 => {
        const _0xfc43f2 = _0x13a073();
        if (!_0xfc43f2) {
          return;
        }
        applyPanoramaSceneMannequinPose({
          nodeId: this.id,
          mannequinId: _0xfc43f2,
          poseId: "custom",
          customPose: {
            ..._0x5b0a94,
            id: "custom-pose-" + Date.now()
          }
        });
        this._bridge?.clearDraftMannequinBonePose?.(_0xfc43f2);
      }
    });
    attachUiStop(this._posePanelEl, {
      wheel: true
    });
    this._posePanelEl.addEventListener("mouseenter", () => this._openMenu("pose"));
    this._posePanelEl.addEventListener("mouseleave", () => this._scheduleMenuHide("pose"));
    this._timelinePanelEl = createCameraTimelinePanel({
      onAddKeyframe: _0x448035 => {
        addPanoramaSceneCameraKeyframe({
          nodeId: this.id,
          keyframe: {
            time: _0x448035
          },
          viewPose: this._bridge?.readCurrentViewPose?.()
        });
      },
      onPlayToggle: () => this._toggleCameraTimelinePlayback(),
      onScrub: _0xb53954 => this._previewCameraTimelineAt(_0xb53954),
      onScrubCommit: _0x145054 => {
        this._timelinePreviewTime = _0x145054;
        updatePanoramaSceneCameraTimeline({
          nodeId: this.id,
          patch: {
            currentTime: _0x145054
          }
        });
      },
      onDeleteKeyframe: _0x3c9fa4 => {
        deletePanoramaSceneCameraKeyframe({
          nodeId: this.id,
          keyframeId: _0x3c9fa4
        });
      },
      onSettingsChange: _0x12061a => {
        updatePanoramaSceneCameraTimeline({
          nodeId: this.id,
          patch: _0x12061a
        });
      }
    });
    attachUiStop(this._timelinePanelEl, {
      wheel: true
    });
    this._gridPanelEl = this._createGridPanel();
    attachUiStop(this._gridPanelEl, {
      wheel: true
    });
    this._gridPanelEl.addEventListener("mouseenter", () => this._openMenu("grid"));
    this._gridPanelEl.addEventListener("mouseleave", () => this._scheduleMenuHide("grid"));
    this._captureMenuEl = this._createCaptureMenu();
    attachUiStop(this._captureMenuEl);
    this._captureMenuEl.addEventListener("mouseenter", () => this._openMenu("capture"));
    this._captureMenuEl.addEventListener("mouseleave", () => this._scheduleMenuHide("capture"));
    this._captureMenuEl.addEventListener("click", this._handleCaptureMenuClick);
    this._focusMenuEl = this._createFocusMenu();
    attachUiStop(this._focusMenuEl, {
      wheel: true
    });
    this._focusMenuEl.addEventListener("mouseenter", () => this._openMenu("focus"));
    this._focusMenuEl.addEventListener("mouseleave", () => this._scheduleMenuHide("focus"));
    this._statusEl = document.createElement("div");
    this._statusEl.className = "panorama-scene-fixed-status";
    this._statusEl.style.transform = "none";
    this._statusContentEl = document.createElement("div");
    this._statusContentEl.className = "panorama-scene-fixed-status__content";
    this._statusEl.appendChild(this._statusContentEl);
    attachUiStop(this._statusEl);
    this._errorEl = document.createElement("div");
    this._errorEl.className = "panorama-scene-error";
    attachUiStop(this._errorEl);
    this._hintEl = document.createElement("div");
    this._hintEl.className = "panorama-scene-fixed-hint";
    this._hintEl.style.transform = "none";
    this._hintContentEl = document.createElement("div");
    this._hintContentEl.className = "panorama-scene-fixed-hint__content";
    this._hintEl.appendChild(this._hintContentEl);
    attachUiStop(this._hintEl);
    this._contextMenuEl = document.createElement("div");
    this._contextMenuEl.className = "panorama-scene-object-menu";
    this._contextMenuEl.hidden = true;
    const element = document.createElement("button");
    element.type = "button";
    element.className = "panorama-scene-object-menu__item act-delete-selected";
    const element2 = document.createElement("span");
    element2.className = "panorama-scene-object-menu__icon";
    element2.setAttribute("aria-hidden", "true");
    const contextMenuIcon = createContextMenuIcon("delete");
    if (contextMenuIcon) {
      element2.appendChild(contextMenuIcon);
    }
    const element3 = document.createElement("span");
    element3.className = "panorama-scene-object-menu__label";
    element3.textContent = panoramaSceneText("contextMenu.deleteObject");
    const element4 = document.createElement("span");
    element4.className = "v2-menu-kbd panorama-scene-object-menu__kbd";
    element4.dataset.shortcutAction = "delete";
    element.appendChild(element2);
    element.appendChild(element3);
    element.appendChild(element4);
    this._contextMenuEl.appendChild(element);
    attachUiStop(this._contextMenuEl);
    element.addEventListener("click", () => {
      if (this._contextMenuTarget?.type === "camera" && this._contextMenuTarget?.cameraId) {
        deletePanoramaSceneCamera({
          nodeId: this.id,
          cameraId: this._contextMenuTarget.cameraId
        });
      } else {
        deleteSelectedPanoramaSceneObject({
          nodeId: this.id
        });
      }
      this._closeObjectContextMenu();
    });
    this._captureSafeFrameEl = document.createElement("div");
    this._captureSafeFrameEl.className = "panorama-scene-capture-safe-frame";
    this._captureSafeFrameEl.hidden = true;
    this._captureSafeFrameLabelEl = document.createElement("div");
    this._captureSafeFrameLabelEl.className = "panorama-scene-capture-safe-frame__label";
    this._captureSafeFrameEl.appendChild(this._captureSafeFrameLabelEl);
    this._bottomToolbarPopoverLayerEl.appendChild(this._captureMenuEl);
    this._bottomToolbarPopoverLayerEl.appendChild(this._cameraListEl);
    this._bottomToolbarPopoverLayerEl.appendChild(this._focusMenuEl);
    this._bottomToolbarPopoverLayerEl.appendChild(this._mannequinMenuEl);
    this._bottomToolbarPopoverLayerEl.appendChild(this._assetBrowserEl);
    this._bottomToolbarPopoverLayerEl.appendChild(this._posePanelEl);
    this._bottomToolbarPopoverLayerEl.appendChild(this._gridPanelEl);
    this._overlayEl.appendChild(this._captureSafeFrameEl);
    this._overlayEl.appendChild(this._timelinePanelEl);
    this._overlayEl.appendChild(this._contextMenuEl);
    this._overlayEl.appendChild(this._errorEl);
    this._infoDockEl.appendChild(this._hintEl);
    this._infoDockEl.appendChild(this._statusEl);
    this._shellEl.appendChild(this._viewportEl);
    this._shellEl.appendChild(this._overlayEl);
    this._shellEl.appendChild(this._cornerToolbarEl);
    this._shellEl.appendChild(this._infoDockEl);
    this._shellEl.appendChild(this._bottomToolbarAnchorEl);
    this.el.appendChild(this._sceneToolbarEl);
    this.el.appendChild(this._editToolbarEl);
    this._browserFullscreenAnchorEl = document.createElement("div");
    this._browserFullscreenAnchorEl.className = "panorama-scene-browser-fullscreen-anchor";
    this._browserFullscreenAnchorEl.hidden = true;
    this.el.appendChild(this._browserFullscreenAnchorEl);
    this.el.appendChild(this._shellEl);
    this.el.addEventListener("pointerenter", this._handleNodePointerEnter);
    this.el.addEventListener("pointerleave", this._handleNodePointerLeave);
    this._fileInput = document.createElement("input");
    this._fileInput.className = "panorama-scene-file-input";
    this._fileInput.type = "file";
    this._fileInput.accept = "image/*";
    this._fileInput.style.display = "none";
    this._fileInput.addEventListener("change", this._handleFileInputChange);
    this.el.appendChild(this._fileInput);
    this._bridge = new PanoramaScene3DBridge({
      container: this._viewportEl,
      onPanoramaStatusChange: ({
        isLoaded: _0x46e3d6,
        error: _0x3b5d43
      }) => {
        updatePanoramaSceneLoadState({
          nodeId: this.id,
          isLoaded: _0x46e3d6,
          error: _0x3b5d43
        });
      }
    });
    this._bridge.setDefaultSceneFocalLength?.(this._defaultSceneFocalLength);
    this._interaction = new PanoramaSceneInteraction({
      viewportEl: this._viewportEl,
      overlayEl: this._overlayEl,
      bridge: this._bridge,
      getSceneState: () => getPanoramaSceneState(AppStoreDefault.getStateRaw().nodes[this.id]),
      onViewCommit: _0xd70468 => {
        applyPanoramaSceneViewCommit({
          nodeId: this.id,
          ..._0xd70468
        });
      },
      onObjectCommit: ({
        objectType: _0x1615ce,
        objectId: _0x447d2a,
        pose: _0x3855f7
      }) => {
        updatePanoramaSceneObjectTransform({
          nodeId: this.id,
          objectType: _0x1615ce,
          objectId: _0x447d2a,
          pose: _0x3855f7
        });
      },
      onSelectionChange: (_0xe58ed2, _0x1711b2) => {
        this._selectNodeOnCanvas();
        setPanoramaSceneSelection({
          nodeId: this.id,
          objectType: _0xe58ed2,
          objectId: _0x1711b2
        });
      },
      onSelectionBatchChange: (_0x1eee38, _0x38a434, _0x153b47 = null) => {
        this._selectNodeOnCanvas();
        setPanoramaSceneSelectionBatch({
          nodeId: this.id,
          objectType: _0x1eee38,
          objectIds: _0x38a434,
          groupId: _0x153b47
        });
      },
      onSelectionObjectsChange: (_0x4f1ab1, _0x10119c = {}) => {
        this._selectNodeOnCanvas();
        setPanoramaSceneSelectionObjects({
          nodeId: this.id,
          objects: _0x4f1ab1,
          activeObjectType: _0x10119c.activeObjectType || null,
          activeObjectId: _0x10119c.activeObjectId || null,
          groupId: _0x10119c.groupId || null
        });
      },
      onSelectionClear: () => {
        clearPanoramaSceneSelection({
          nodeId: this.id
        });
      },
      onObjectBatchCommit: ({
        targets: _0x294d2c
      }) => {
        updatePanoramaSceneObjectTransform({
          nodeId: this.id,
          targets: _0x294d2c
        });
      }
    });
    this._interaction.attach();
    this._resizeObserver = new ResizeObserver(_0x3b9f83 => {
      const contentRect = _0x3b9f83?.[0]?.contentRect;
      this._bridge?.resize(contentRect?.width, contentRect?.height);
      this._positionMenus();
    });
    this._resizeObserver.observe(this._viewportEl);
    this._unsubscribeSelection = AppStoreDefault.subscribeSelector(_0x5400f7 => {
      const _0x4e980a = Array.isArray(_0x5400f7.selectedNodeIds) ? _0x5400f7.selectedNodeIds : [];
      return _0x4e980a.includes(this.id);
    }, _0x340f3a => {
      const _0x22e100 = this._isSelected === true;
      const _0x342b24 = _0x340f3a === true;
      this._isSelected = _0x342b24;
      if (_0x22e100 && !_0x342b24 && this._sceneState?.ui?.isEditing === true) {
        this._exitEditing();
      }
      this._syncAttachedUiVisibility(this._shouldShowBottomToolbar());
    });
    this._unsubscribeViewport = AppStoreDefault.subscribeSelector(_0x3fa6bb => {
      const viewport = _0x3fa6bb.viewport || {
        x: 0,
        y: 0,
        zoom: 1
      };
      return (viewport.x || 0) + "|" + (viewport.y || 0) + "|" + (viewport.zoom || 1);
    }, () => {
      this._positionMenus();
    });
    if (this._isPanorama360) {
      this._unsubscribePanoramaIncomingSync = AppStoreDefault.subscribeSelector(_0x47c3ea => this._buildPanorama360IncomingImageSignature(_0x47c3ea), () => {
        syncPanorama360FromIncomingImageEdge({
          nodeId: this.id
        });
      });
    }
    window.addEventListener("resize", this._handleWindowResize);
    window.addEventListener("pointerdown", this._handleGlobalPointerDown, true);
    window.addEventListener("keydown", this._handleWindowKeyDown, true);
    window.addEventListener("keyup", this._handleWindowKeyUp, true);
    window.addEventListener("blur", this._handleWindowBlur);
    window.addEventListener("shortcuts-updated", this._handleShortcutsUpdated);
    window.addEventListener("panorama-scene:camera-shortcut", this._handleCameraShortcutEvent);
    window.addEventListener("panorama-scene:capture-shortcut", this._handleCaptureShortcutEvent);
    this._unsubscribeLocale = onLocaleChange(() => this._syncLocaleTexts());
    this.update(this._data);
    if (this._isPanorama360) {
      syncPanorama360FromIncomingImageEdge({
        nodeId: this.id
      });
    }
    return this.el;
  }
  _handleShortcutsUpdated() {
    this._syncToolbarState();
    this._syncContextMenuShortcutLabel();
  }
  _syncContextMenuShortcutLabel() {
    const _0x3c6b55 = this._contextMenuEl?.querySelector?.(".panorama-scene-object-menu__kbd");
    if (_0x3c6b55) {
      _0x3c6b55.textContent = getShortcutLabel2("delete");
    }
  }
  _resolveCameraBySlot(_0x40d2da) {
    const cameraSlot = normalizeCameraSlot(_0x40d2da);
    if (!cameraSlot) {
      return null;
    }
    const cameraSlotEntries = resolveCameraSlotEntries(this._sceneState?.cameras || []);
    const _0x8ad915 = cameraSlotEntries.find(_0x442a46 => _0x442a46.slot === cameraSlot);
    if (_0x8ad915) {
      return {
        ..._0x8ad915
      };
    } else {
      return null;
    }
  }
  _cancelCameraJumpAnimation({
    clearDraft = true
  } = {}) {
    this._cameraJumpToken += 1;
    if (this._cameraJumpRaf) {
      cancelAnimationFrame(this._cameraJumpRaf);
      this._cameraJumpRaf = 0;
    }
    if (this._pendingCameraJumpReleaseRaf) {
      cancelAnimationFrame(this._pendingCameraJumpReleaseRaf);
      this._pendingCameraJumpReleaseRaf = 0;
    }
    this._pendingCameraJumpCommit = null;
    if (clearDraft) {
      this._bridge?.clearDraftView?.();
    }
  }
  _setDefaultSceneFocalLength(_0x4d3dfc) {
    const _0x15493d = Math.max(SCENE_FOCAL_LENGTH_MIN_MM, Math.min(SCENE_FOCAL_LENGTH_MAX_MM, Number(_0x4d3dfc) || SCENE_DEFAULT_FOCAL_LENGTH_MM));
    this._defaultSceneFocalLength = _0x15493d;
    this._bridge?.setDefaultSceneFocalLength?.(_0x15493d);
  }
  _getDefaultSceneFocalLength() {
    return this._bridge?.getDefaultSceneFocalLength?.() || this._defaultSceneFocalLength || SCENE_DEFAULT_FOCAL_LENGTH_MM;
  }
  _isDefaultSceneView(_0x2eedf0) {
    const defaultSceneView = createDefaultSceneView();
    return Math.abs((Number(_0x2eedf0?.target?.x) || 0) - defaultSceneView.target.x) < 1e-9 && Math.abs((Number(_0x2eedf0?.target?.y) || 0) - defaultSceneView.target.y) < 1e-9 && Math.abs((Number(_0x2eedf0?.target?.z) || 0) - defaultSceneView.target.z) < 1e-9 && Math.abs((Number(_0x2eedf0?.orbitYaw) || 0) - defaultSceneView.orbitYaw) < 1e-9 && Math.abs((Number(_0x2eedf0?.orbitPitch) || 0) - defaultSceneView.orbitPitch) < 1e-9 && Math.abs((Number(_0x2eedf0?.orbitDistance) || 0) - defaultSceneView.orbitDistance) < 1e-9;
  }
  _maybeReleasePendingCameraJumpDraft() {
    const _pendingCameraJumpCommit = this._pendingCameraJumpCommit;
    if (!_pendingCameraJumpCommit || this._pendingCameraJumpReleaseRaf) {
      return;
    }
    const sceneView = this._sceneState?.viewport?.sceneView || null;
    const _0x1fe274 = this._getDefaultSceneFocalLength();
    if (!areSceneViewsEquivalent(sceneView, _pendingCameraJumpCommit.targetSceneView)) {
      return;
    }
    if (Math.abs(_0x1fe274 - _pendingCameraJumpCommit.targetFocalLength) > 0.000001) {
      return;
    }
    const token = _pendingCameraJumpCommit.token;
    this._pendingCameraJumpReleaseRaf = requestAnimationFrame(() => {
      this._pendingCameraJumpReleaseRaf = 0;
      const _pendingCameraJumpCommit2 = this._pendingCameraJumpCommit;
      if (!_pendingCameraJumpCommit2 || _pendingCameraJumpCommit2.token !== token) {
        return;
      }
      const sceneView2 = this._sceneState?.viewport?.sceneView || null;
      const _0xc007ff = this._getDefaultSceneFocalLength();
      if (!areSceneViewsEquivalent(sceneView2, _pendingCameraJumpCommit2.targetSceneView)) {
        return;
      }
      if (Math.abs(_0xc007ff - _pendingCameraJumpCommit2.targetFocalLength) > 0.000001) {
        return;
      }
      this._pendingCameraJumpCommit = null;
      this._bridge?.clearDraftView?.();
    });
  }
  _maybePreloadCharacterModels(_0x3e6b57 = null) {
    if (this._isPanorama360) {
      return;
    }
    if (this._hasRequestedCharacterPreload) {
      return;
    }
    const _0xa10448 = this._sceneState?.ui?.isEditing === true;
    const _0xe94a8a = _0x3e6b57?.ui?.isEditing === true;
    if (!_0xa10448 || _0xe94a8a) {
      return;
    }
    this._hasRequestedCharacterPreload = true;
    preloadPanoramaCharacterModels().catch(() => {});
  }
  _commitCameraJumpTarget({
    targetPose: _0x2fc656,
    referenceSceneView: _0x369795,
    targetFocalLength: _0x4dc5cd
  }) {
    const _0x4f6548 = cameraPoseToSceneViewFromReference(_0x2fc656, _0x369795);
    this._pendingCameraJumpCommit = {
      token: this._cameraJumpToken,
      targetSceneView: _0x4f6548,
      targetFocalLength: _0x4dc5cd
    };
    this._setDefaultSceneFocalLength(_0x4dc5cd);
    applyPanoramaSceneViewCommit({
      nodeId: this.id,
      sceneView: _0x4f6548,
      activeView: "default",
      activeCameraId: null
    });
    return _0x4f6548;
  }
  _animateCameraActivation(_0x386a0d) {
    if (!this._supportsCameraFeatures()) {
      return;
    }
    const _0x20c6d5 = (this._sceneState?.cameras || []).find(_0xb6b34c => _0xb6b34c.id === _0x386a0d) || null;
    if (!_0x20c6d5 || this._sceneState?.mode !== "scene") {
      return;
    }
    const _0x7dec2 = _0x5c69f1 => {
      const quaternion = _0x5c69f1?.quaternion;
      if (Number.isFinite(Number(quaternion?.x)) && Number.isFinite(Number(quaternion?.y)) && Number.isFinite(Number(quaternion?.z)) && Number.isFinite(Number(quaternion?.w))) {
        return new ThreeRuntime.Quaternion(Number(quaternion.x), Number(quaternion.y), Number(quaternion.z), Number(quaternion.w)).normalize();
      }
      const rotation = _0x5c69f1?.rotation || {
        x: 0,
        y: 0,
        z: 0
      };
      return new ThreeRuntime.Quaternion().setFromEuler(new ThreeRuntime.Euler(Number(rotation.x) || 0, Number(rotation.y) || 0, Number(rotation.z) || 0, "YXZ"));
    };
    const _0x11f102 = _0x7dec2(_0x20c6d5);
    const sceneView = this._sceneState?.viewport?.sceneView || createDefaultSceneView();
    const _0x38a536 = {
      kind: "camera",
      position: cloneVector3(_0x20c6d5.position),
      quaternion: {
        x: _0x11f102.x,
        y: _0x11f102.y,
        z: _0x11f102.z,
        w: _0x11f102.w
      },
      rotation: _0x20c6d5.rotation || quaternionToRotation(_0x11f102)
    };
    const _0x43c742 = Number.isFinite(Number(_0x20c6d5?.focalLength)) ? Number(_0x20c6d5.focalLength) : SCENE_DEFAULT_FOCAL_LENGTH_MM;
    const _0x44e3d1 = focalLengthToFov(_0x43c742);
    _0x38a536.fov = _0x44e3d1;
    this._cancelCameraJumpAnimation({
      clearDraft: false
    });
    const _0x377d04 = this._bridge?.readCurrentViewPose?.();
    if (!_0x377d04?.position) {
      this._commitCameraJumpTarget({
        targetPose: _0x38a536,
        referenceSceneView: sceneView,
        targetFocalLength: _0x43c742
      });
      return;
    }
    const _cameraJumpToken = this._cameraJumpToken;
    const _0x348933 = _0x7dec2(_0x377d04);
    const _0x349741 = {
      kind: "camera",
      position: cloneVector3(_0x377d04.position),
      quaternion: {
        x: _0x348933.x,
        y: _0x348933.y,
        z: _0x348933.z,
        w: _0x348933.w
      },
      rotation: _0x377d04.rotation || quaternionToRotation(_0x348933),
      fov: Number.isFinite(Number(_0x377d04.fov)) ? Number(_0x377d04.fov) : 58
    };
    const _0x555000 = 450;
    const _0x495ddf = performance.now();
    const _0x128f80 = _0x1f7d79 => {
      const _0x3a55ad = interpolateVector3(_0x349741.position, _0x38a536.position, _0x1f7d79);
      const _0x9360f6 = new ThreeRuntime.Quaternion(_0x349741.quaternion.x, _0x349741.quaternion.y, _0x349741.quaternion.z, _0x349741.quaternion.w).slerp(new ThreeRuntime.Quaternion(_0x38a536.quaternion.x, _0x38a536.quaternion.y, _0x38a536.quaternion.z, _0x38a536.quaternion.w), _0x1f7d79);
      const _0x5e424f = lerp(_0x349741.fov, _0x38a536.fov, _0x1f7d79);
      this._bridge?.setDraftView?.({
        kind: "camera",
        position: _0x3a55ad,
        quaternion: {
          x: _0x9360f6.x,
          y: _0x9360f6.y,
          z: _0x9360f6.z,
          w: _0x9360f6.w
        },
        rotation: quaternionToRotation(_0x9360f6),
        fov: _0x5e424f,
        disableSmoothing: true
      });
    };
    _0x128f80(0);
    const _0xce6916 = _0x354853 => {
      if (_cameraJumpToken !== this._cameraJumpToken) {
        return;
      }
      const _0x39665b = Math.max(0, _0x354853 - _0x495ddf);
      const _0x4a0da0 = Math.min(1, _0x39665b / _0x555000);
      const _0x2b6920 = smootherstep(_0x4a0da0);
      _0x128f80(_0x2b6920);
      if (_0x4a0da0 < 1) {
        this._cameraJumpRaf = requestAnimationFrame(_0xce6916);
        return;
      }
      this._cameraJumpRaf = 0;
      this._commitCameraJumpTarget({
        targetPose: _0x38a536,
        referenceSceneView: sceneView,
        targetFocalLength: _0x43c742
      });
      this._maybeReleasePendingCameraJumpDraft();
    };
    this._cameraJumpRaf = requestAnimationFrame(_0xce6916);
  }
  _saveCurrentViewToCameraSlot(_0x28bb78) {
    if (!this._supportsCameraFeatures()) {
      return;
    }
    const _0x47b137 = this._bridge?.readCurrentViewPose?.();
    if (!_0x47b137) {
      return;
    }
    upsertPanoramaSceneCameraAtSlot({
      nodeId: this.id,
      slot: _0x28bb78,
      viewPose: _0x47b137
    });
  }
  _previewCameraTimelineAt(_0x13a9c7, {
    fromPlayback = false
  } = {}) {
    if (!fromPlayback) {
      this._stopCameraTimelinePlayback({
        clearDraft: false
      });
    }
    const cameraTimeline = normalizeCameraTimeline(this._sceneState?.cameraTimeline);
    const _0x4517a5 = sampleCameraTimeline(cameraTimeline, _0x13a9c7);
    if (!_0x4517a5) {
      return;
    }
    const _0xcec7f3 = cameraTimelineSampleToDraft(_0x4517a5);
    if (!_0xcec7f3) {
      return;
    }
    this._timelinePreviewTime = _0x4517a5.time;
    this._bridge?.setDraftView?.(_0xcec7f3);
    setCameraTimelineDisplayTime(this._timelinePanelEl, _0x4517a5.time);
  }
  _stopCameraTimelinePlayback({
    clearDraft = false
  } = {}) {
    if (this._timelinePlaybackRaf) {
      cancelAnimationFrame(this._timelinePlaybackRaf);
      this._timelinePlaybackRaf = 0;
    }
    this._isTimelinePlaying = false;
    if (clearDraft) {
      this._bridge?.clearDraftView?.();
    }
    renderCameraTimelinePanel(this._timelinePanelEl, this._sceneState?.cameraTimeline, {
      currentTime: this._timelinePreviewTime,
      isPlaying: false
    });
  }
  _toggleCameraTimelinePlayback() {
    if (this._isTimelinePlaying) {
      this._stopCameraTimelinePlayback({
        clearDraft: false
      });
      return;
    }
    const cameraTimeline = normalizeCameraTimeline(this._sceneState?.cameraTimeline);
    if (cameraTimeline.keyframes.length < 2) {
      return;
    }
    this._isTimelinePlaying = true;
    this._timelinePlaybackStartTime = this._timelinePreviewTime >= cameraTimeline.duration ? 0 : this._timelinePreviewTime || cameraTimeline.currentTime;
    this._timelinePlaybackStartedAt = performance.now();
    const _0x5043e7 = _0x51d74e => {
      if (!this._isTimelinePlaying) {
        return;
      }
      const cameraTimeline2 = normalizeCameraTimeline(this._sceneState?.cameraTimeline);
      const _0x4d7478 = (_0x51d74e - this._timelinePlaybackStartedAt) / 1000;
      let _0xd5273d = this._timelinePlaybackStartTime + _0x4d7478;
      if (cameraTimeline2.loop && cameraTimeline2.duration > 0) {
        _0xd5273d %= cameraTimeline2.duration;
      } else if (_0xd5273d >= cameraTimeline2.duration) {
        this._previewCameraTimelineAt(cameraTimeline2.duration, {
          fromPlayback: true
        });
        this._stopCameraTimelinePlayback({
          clearDraft: false
        });
        return;
      }
      this._previewCameraTimelineAt(_0xd5273d, {
        fromPlayback: true
      });
      this._timelinePlaybackRaf = requestAnimationFrame(_0x5043e7);
    };
    renderCameraTimelinePanel(this._timelinePanelEl, cameraTimeline, {
      currentTime: this._timelinePreviewTime,
      isPlaying: true
    });
    this._timelinePlaybackRaf = requestAnimationFrame(_0x5043e7);
  }
  _handleCameraShortcutEvent(_0x15ff28) {
    if (!this._supportsCameraFeatures()) {
      return;
    }
    const detail = _0x15ff28?.detail || {};
    if (detail.nodeId !== this.id) {
      return;
    }
    if (!this._isEditing()) {
      return;
    }
    const cameraSlot = normalizeCameraSlot(detail.slot);
    if (!cameraSlot) {
      return;
    }
    if (detail.mode === "save") {
      this._saveCurrentViewToCameraSlot(cameraSlot);
      return;
    }
    const _0x391137 = this._resolveCameraBySlot(cameraSlot);
    if (!_0x391137?.camera?.id) {
      return;
    }
    this._animateCameraActivation(_0x391137.camera.id);
  }
  _handleCaptureShortcutEvent(_0x51f9b2) {
    const detail = _0x51f9b2?.detail || {};
    if (detail.nodeId !== this.id) {
      return;
    }
    if (!this._isEditing()) {
      return;
    }
    this._handleToolbarAction("capture");
  }
  _createCaptureMenu() {
    const element = document.createElement("div");
    element.className = "panorama-capture-menu";
    element.hidden = true;
    element.innerHTML = "\n      <div class=\"panorama-capture-menu__grid\">\n        " + PANORAMA_CAPTURE_MODE_OPTIONS.map(_0x22be5e => {
      const captureModeLabel = getCaptureModeLabel(_0x22be5e);
      return "\n            <button\n              type=\"button\"\n              class=\"panorama-capture-menu__item\"\n              data-capture-mode=\"" + _0x22be5e.key + "\"\n              aria-label=\"" + panoramaSceneText("capture.modeAria", {
        label: captureModeLabel
      }) + "\"\n            >\n              <span class=\"panorama-capture-menu__icon " + _0x22be5e.iconClass + "\" aria-hidden=\"true\">\n                <span class=\"panorama-capture-menu__icon-shape\"></span>\n              </span>\n              <span class=\"panorama-capture-menu__label\">" + captureModeLabel + "</span>\n            </button>\n          ";
    }).join("") + "\n      </div>\n    ";
    return element;
  }
  _handleCaptureMenuClick(_0x5e2184) {
    const _0xfb4d17 = _0x5e2184.target?.closest?.("[data-capture-mode]");
    if (!(_0xfb4d17 instanceof HTMLButtonElement)) {
      return;
    }
    const captureMode = _0xfb4d17.dataset.captureMode || "adaptive";
    this._selectNodeOnCanvas();
    setPanoramaSceneCaptureMode({
      nodeId: this.id,
      mode: captureMode,
      showSafeFrame: captureMode !== "adaptive"
    });
  }
  _createFocusMenu() {
    const element = document.createElement("div");
    element.className = "panorama-scene-focus-menu";
    element.hidden = true;
    const element2 = document.createElement("div");
    element2.className = "panorama-scene-focus-menu__header";
    const element3 = document.createElement("span");
    element3.className = "panorama-scene-focus-menu__title";
    element3.textContent = panoramaSceneText("focus.title");
    element2.appendChild(element3);
    const element4 = document.createElement("span");
    element4.className = "panorama-scene-focus-menu__value";
    element2.appendChild(element4);
    const element5 = document.createElement("input");
    element5.className = "panorama-scene-focus-menu__slider";
    element5.type = "range";
    element5.min = String(SCENE_FOCAL_LENGTH_MIN_MM);
    element5.max = String(SCENE_FOCAL_LENGTH_MAX_MM);
    element5.step = "1";
    element5.setAttribute("aria-label", panoramaSceneText("focus.sliderAria"));
    const _0x2da727 = () => {
      const _0x33321a = Math.max(SCENE_FOCAL_LENGTH_MIN_MM, Math.min(SCENE_FOCAL_LENGTH_MAX_MM, Number(this._getDefaultSceneFocalLength()) || SCENE_DEFAULT_FOCAL_LENGTH_MM));
      element5.value = String(_0x33321a);
      element4.textContent = String(Math.round(_0x33321a));
    };
    element5.addEventListener("input", event_4e1d7e => {
      const _0x3a977f = Math.max(SCENE_FOCAL_LENGTH_MIN_MM, Math.min(SCENE_FOCAL_LENGTH_MAX_MM, Number(event_4e1d7e.currentTarget?.value) || SCENE_DEFAULT_FOCAL_LENGTH_MM));
      element4.textContent = String(Math.round(_0x3a977f));
      this._setDefaultSceneFocalLength(_0x3a977f);
    });
    element.appendChild(element2);
    element.appendChild(element5);
    element._syncValue = _0x2da727;
    _0x2da727();
    return element;
  }
  _resolveCaptureMode() {
    return normalizeCaptureMode(this._sceneState?.capture?.mode);
  }
  _resolveCaptureFrameRect() {
    const clientWidth = this._viewportEl?.clientWidth || 0;
    const clientHeight = this._viewportEl?.clientHeight || 0;
    return computeCaptureFrameRect(clientWidth, clientHeight, this._resolveCaptureMode());
  }
  _syncCaptureMenuState() {
    if (!this._captureMenuEl) {
      return;
    }
    const _0x104418 = this._resolveCaptureMode();
    this._captureMenuEl.querySelectorAll("[data-capture-mode]").forEach(element_4b1640 => {
      const _0x20ec00 = element_4b1640.dataset.captureMode === _0x104418;
      element_4b1640.classList.toggle("is-active", _0x20ec00);
      element_4b1640.setAttribute("aria-pressed", _0x20ec00 ? "true" : "false");
    });
  }
  _syncCaptureSafeFrame() {
    if (!this._captureSafeFrameEl || !this._captureSafeFrameLabelEl) {
      return;
    }
    const _0x5999c5 = this._resolveCaptureMode();
    const _0x189c0d = this._isEditing() && this._isNodeSelected() && _0x5999c5 !== "adaptive" && this._sceneState?.capture?.showSafeFrame === true;
    this._captureSafeFrameEl.hidden = !_0x189c0d;
    this._captureSafeFrameEl.classList.toggle("is-visible", _0x189c0d);
    this._captureSafeFrameEl.classList.toggle("is-adaptive", _0x5999c5 === "adaptive");
    if (!_0x189c0d) {
      return;
    }
    const _0x2e6444 = this._resolveCaptureFrameRect();
    this._captureSafeFrameEl.style.left = _0x2e6444.x + "px";
    this._captureSafeFrameEl.style.top = _0x2e6444.y + "px";
    this._captureSafeFrameEl.style.width = _0x2e6444.width + "px";
    this._captureSafeFrameEl.style.height = _0x2e6444.height + "px";
    this._captureSafeFrameLabelEl.textContent = getCaptureModeLabel(_0x5999c5);
  }
  async _captureViewportByCurrentMode() {
    const _0x33dd6c = await this._bridge?.captureBlob?.({
      includeEditorOverlays: false
    });
    if (!_0x33dd6c) {
      return null;
    }
    return cropCaptureBlobToFrame({
      blob: _0x33dd6c,
      viewportWidth: this._viewportEl?.clientWidth || 0,
      viewportHeight: this._viewportEl?.clientHeight || 0,
      mode: this._resolveCaptureMode()
    });
  }
  _createGridPanel() {
    const element = document.createElement("div");
    element.className = "panorama-grid-panel";
    element.innerHTML = "\n      <div class=\"panorama-grid-panel__title\">" + panoramaSceneText("grid.title") + "</div>\n      <div class=\"panorama-grid-panel__metrics-row\">\n        <label class=\"panorama-grid-panel__metric-item\">\n          <span class=\"panorama-grid-panel__metric-label\" data-grid-label=\"rows\">" + panoramaSceneText("grid.rows") + "</span>\n          <div class=\"panorama-grid-panel__metric-control rh-stepper\">\n            <div class=\"rh-stepper-value panorama-grid-panel__metric-stepper\" data-grid-field=\"rows\" role=\"spinbutton\" aria-label=\"" + panoramaSceneText("grid.rowsAria") + "\" aria-valuenow=\"1\" tabindex=\"0\">1</div>\n          </div>\n        </label>\n        <label class=\"panorama-grid-panel__metric-item\">\n          <span class=\"panorama-grid-panel__metric-label\" data-grid-label=\"cols\">" + panoramaSceneText("grid.cols") + "</span>\n          <div class=\"panorama-grid-panel__metric-control rh-stepper\">\n            <div class=\"rh-stepper-value panorama-grid-panel__metric-stepper\" data-grid-field=\"cols\" role=\"spinbutton\" aria-label=\"" + panoramaSceneText("grid.colsAria") + "\" aria-valuenow=\"1\" tabindex=\"0\">1</div>\n          </div>\n        </label>\n      </div>\n      <div class=\"panorama-grid-panel__metrics-row\">\n        <label class=\"panorama-grid-panel__metric-item\">\n          <span class=\"panorama-grid-panel__metric-label\" data-grid-label=\"spacingX\">" + panoramaSceneText("grid.spacingX") + "</span>\n          <div class=\"panorama-grid-panel__metric-control rh-stepper\">\n            <div class=\"rh-stepper-value panorama-grid-panel__metric-stepper\" data-grid-field=\"spacingX\" role=\"spinbutton\" aria-label=\"" + panoramaSceneText("grid.spacingXAria") + "\" aria-valuenow=\"1.0\" tabindex=\"0\">1.0</div>\n          </div>\n        </label>\n        <label class=\"panorama-grid-panel__metric-item\">\n          <span class=\"panorama-grid-panel__metric-label\" data-grid-label=\"spacingZ\">" + panoramaSceneText("grid.spacingZ") + "</span>\n          <div class=\"panorama-grid-panel__metric-control rh-stepper\">\n            <div class=\"rh-stepper-value panorama-grid-panel__metric-stepper\" data-grid-field=\"spacingZ\" role=\"spinbutton\" aria-label=\"" + panoramaSceneText("grid.spacingZAria") + "\" aria-valuenow=\"1.0\" tabindex=\"0\">1.0</div>\n          </div>\n        </label>\n      </div>\n      <div class=\"panorama-grid-panel__appearance-row\">\n        <div class=\"panorama-grid-panel__appearance-group panorama-grid-panel__appearance-group--gender\">\n          <span class=\"panorama-grid-panel__appearance-label\" data-grid-label=\"gender\">" + panoramaSceneText("grid.gender") + "</span>\n          <div class=\"panorama-grid-panel__appearance-options panorama-grid-panel__appearance-options--gender\">\n            " + PANORAMA_MANNEQUIN_GENDER_OPTIONS.map(([_0x221c86,, _0x173a27]) => {
      const panoramaMannequinGenderLabel = getPanoramaMannequinGenderLabel(_0x221c86);
      return "<button type=\"button\" class=\"panorama-mannequin-menu__gender-btn\" data-grid-gender=\"" + _0x221c86 + "\" aria-label=\"" + panoramaSceneText("grid.setGenderAria", {
        label: panoramaMannequinGenderLabel
      }) + "\">" + _0x173a27 + "</button>";
    }).join("") + "\n          </div>\n        </div>\n        <div class=\"panorama-grid-panel__appearance-group panorama-grid-panel__appearance-group--color\">\n          <span class=\"panorama-grid-panel__appearance-label\" data-grid-label=\"color\">" + panoramaSceneText("grid.color") + "</span>\n          <div class=\"panorama-grid-panel__appearance-options panorama-grid-panel__appearance-options--color\">\n            " + PANORAMA_MANNEQUIN_COLOR_OPTIONS.map(([_0xe09019]) => {
      const panoramaMannequinColorLabel = getPanoramaMannequinColorLabel(_0xe09019);
      return "<button type=\"button\" class=\"panorama-mannequin-menu__color-btn\" data-grid-color=\"" + _0xe09019 + "\" aria-label=\"" + panoramaSceneText("grid.setColorAria", {
        label: panoramaMannequinColorLabel
      }) + "\"></button>";
    }).join("") + "\n          </div>\n        </div>\n      </div>\n      <button type=\"button\" class=\"panorama-grid-panel__apply\">" + panoramaSceneText("grid.apply") + "</button>\n    ";
    const _0x552221 = {
      rows: {
        min: 1,
        max: 12,
        step: 1,
        precision: 0
      },
      cols: {
        min: 1,
        max: 12,
        step: 1,
        precision: 0
      },
      spacingX: {
        min: 0.5,
        max: 8,
        step: 0.1,
        precision: 1
      },
      spacingZ: {
        min: 0.5,
        max: 8,
        step: 0.1,
        precision: 1
      }
    };
    const _0x1b421d = (_0x1da765, _0x325a4c) => {
      const _0x3e2a18 = _0x552221[_0x1da765];
      if (!_0x3e2a18) {
        return null;
      }
      const _0x3b246e = Number(_0x325a4c);
      if (!Number.isFinite(_0x3b246e)) {
        return null;
      }
      const _0x3c72b8 = Math.min(_0x3e2a18.max, Math.max(_0x3e2a18.min, _0x3b246e));
      if (_0x3e2a18.precision === 0) {
        return Math.round(_0x3c72b8);
      }
      return Number(_0x3c72b8.toFixed(_0x3e2a18.precision));
    };
    const _0x200fda = (_0x1639c9, _0x50f670) => {
      const _0x27471f = _0x552221[_0x1639c9];
      if (!_0x27471f || !Number.isFinite(Number(_0x50f670))) {
        return "";
      }
      if (_0x27471f.precision === 0) {
        return String(Math.round(Number(_0x50f670)));
      } else {
        return Number(_0x50f670).toFixed(_0x27471f.precision);
      }
    };
    const _0x3bcde9 = (element_5634c6, _0x123712, _0x5840f4) => {
      if (!element_5634c6) {
        return;
      }
      const _0x395e94 = _0x200fda(_0x123712, _0x5840f4);
      if (element_5634c6.tagName === "INPUT") {
        element_5634c6.value = _0x395e94;
      } else {
        element_5634c6.textContent = _0x395e94;
        element_5634c6.setAttribute("aria-valuenow", String(_0x5840f4));
      }
    };
    const _0x3d92cf = (_0x1b376d, _0x5908d9) => {
      const _0x5bdee1 = _0x1b421d(_0x1b376d, _0x5908d9);
      if (!Number.isFinite(_0x5bdee1)) {
        return;
      }
      setPanoramaSceneGridPlacement({
        nodeId: this.id,
        patch: {
          [_0x1b376d]: _0x5bdee1
        }
      });
      const _0x48c9a5 = element.querySelector("[data-grid-field=\"" + _0x1b376d + "\"]");
      _0x3bcde9(_0x48c9a5, _0x1b376d, _0x5bdee1);
    };
    Object.keys(_0x552221).forEach(_0x1fb367 => {
      const _0x354e1a = _0x552221[_0x1fb367];
      const _0x443de9 = element.querySelector("[data-grid-field=\"" + _0x1fb367 + "\"]");
      if (!_0x443de9) {
        return;
      }
      let _0x8fc308 = null;
      let _0x5aa66b = false;
      const _0x23b914 = () => {
        const _0x36da0b = _0x1b421d(_0x1fb367, this._sceneState?.gridPlacement?.[_0x1fb367]);
        if (Number.isFinite(_0x36da0b)) {
          return _0x36da0b;
        }
        const _0xb49c16 = _0x1b421d(_0x1fb367, _0x443de9.getAttribute("aria-valuenow"));
        if (Number.isFinite(_0xb49c16)) {
          return _0xb49c16;
        }
        return _0x354e1a.min;
      };
      const _0x5a2d2c = event_264bca => {
        if (!_0x8fc308) {
          return;
        }
        const _0x8cd0e6 = event_264bca.clientX - _0x8fc308.x;
        if (!_0x8fc308.moved && Math.abs(_0x8cd0e6) >= 3) {
          _0x8fc308.moved = true;
        }
        const _0x2b3c4f = Math.trunc(_0x8cd0e6 / 6);
        const _0x7932bf = _0x8fc308.v + _0x2b3c4f * _0x354e1a.step;
        if (_0x7932bf === _0x8fc308.last) {
          return;
        }
        _0x8fc308.last = _0x7932bf;
        _0x3d92cf(_0x1fb367, _0x7932bf);
      };
      const _0x221c2a = () => {
        if (!_0x8fc308) {
          return;
        }
        const moved = _0x8fc308.moved;
        _0x8fc308.el.classList.remove("is-dragging");
        document.removeEventListener("mousemove", _0x5a2d2c);
        document.removeEventListener("mouseup", _0x221c2a);
        if (moved) {
          _0x5aa66b = true;
          this._suppressDocClickOnce = true;
        }
        _0x8fc308 = null;
      };
      const _0x20bb3d = _0xa7c26d => {
        const _0x225eb5 = _0x23b914();
        const element2 = document.createElement("input");
        element2.className = "rh-stepper-input panorama-grid-panel__metric-stepper-input";
        element2.type = "number";
        element2.step = String(_0x354e1a.step);
        element2.min = String(_0x354e1a.min);
        element2.max = String(_0x354e1a.max);
        element2.value = _0x200fda(_0x1fb367, _0x225eb5);
        _0xa7c26d.replaceWith(element2);
        element2.focus();
        element2.select();
        const _0x275d54 = _0x5e5310 => {
          const _0x2fbe61 = _0x5e5310 ? element2.value : _0x225eb5;
          const _0x32074d = _0x1b421d(_0x1fb367, _0x2fbe61);
          const _0x1c5430 = Number.isFinite(_0x32074d) ? _0x32074d : _0x225eb5;
          const element3 = document.createElement("div");
          element3.className = "rh-stepper-value panorama-grid-panel__metric-stepper";
          element3.dataset.gridField = _0x1fb367;
          element3.setAttribute("role", "spinbutton");
          element3.setAttribute("tabindex", "0");
          const attribute = _0xa7c26d.getAttribute("aria-label") || _0x1fb367;
          element3.setAttribute("aria-label", attribute);
          element3.setAttribute("aria-valuenow", String(_0x1c5430));
          element3.textContent = _0x200fda(_0x1fb367, _0x1c5430);
          element2.replaceWith(element3);
          if (_0x5e5310) {
            _0x3d92cf(_0x1fb367, _0x1c5430);
          } else {
            _0x3bcde9(element3, _0x1fb367, _0x1c5430);
          }
          _0x59275d(element3);
        };
        element2.onkeydown = _0x50f62f => {
          if (_0x50f62f.key === "Enter") {
            _0x275d54(true);
          }
          if (_0x50f62f.key === "Escape") {
            _0x275d54(false);
          }
        };
        element2.onblur = () => _0x275d54(true);
      };
      const _0x59275d = element_44d684 => {
        element_44d684.onclick = event_2e3e85 => {
          event_2e3e85.stopPropagation();
          if (_0x5aa66b) {
            _0x5aa66b = false;
            return;
          }
          _0x20bb3d(element_44d684);
        };
        element_44d684.onkeydown = event => {
          const _0x4100df = event.key === "ArrowRight" ? 1 : event.key === "ArrowLeft" ? -1 : 0;
          if (_0x4100df) {
            event.preventDefault();
            event.stopPropagation();
            const _0x1b2ce9 = _0x23b914();
            _0x3d92cf(_0x1fb367, _0x1b2ce9 + _0x4100df * _0x354e1a.step);
            return;
          }
          if (event.key === "Enter" || event.key === " ") {
            event.preventDefault();
            event.stopPropagation();
            _0x20bb3d(element_44d684);
          }
        };
        element_44d684.onmousedown = event => {
          if (event.button !== 0) {
            return;
          }
          event.preventDefault();
          _0x5aa66b = false;
          const _0x2cc41a = _0x23b914();
          _0x8fc308 = {
            x: event.clientX,
            v: _0x2cc41a,
            moved: false,
            last: _0x2cc41a,
            el: element_44d684
          };
          element_44d684.classList.add("is-dragging");
          document.addEventListener("mousemove", _0x5a2d2c);
          document.addEventListener("mouseup", _0x221c2a);
        };
      };
      _0x59275d(_0x443de9);
    });
    element.querySelectorAll("[data-grid-gender]").forEach(element_36b2ac => {
      element_36b2ac.addEventListener("click", () => {
        const _0x6dbf39 = element_36b2ac.dataset.gridGender === "female" ? "female" : "male";
        setPanoramaSceneGridPlacement({
          nodeId: this.id,
          patch: {
            gender: _0x6dbf39
          }
        });
      });
    });
    element.querySelectorAll("[data-grid-color]").forEach(element_d70782 => {
      element_d70782.addEventListener("click", () => {
        const gridColor = element_d70782.dataset.gridColor || "blue";
        setPanoramaSceneGridPlacement({
          nodeId: this.id,
          patch: {
            colorKey: gridColor
          }
        });
      });
    });
    element.querySelector(".panorama-grid-panel__apply")?.addEventListener("click", () => {
      this._selectNodeOnCanvas();
      addPanoramaSceneMannequinGrid({
        nodeId: this.id,
        viewPose: this._bridge?.readCurrentViewPose?.()
      });
      this._openMenuKey = null;
      this._syncOverlayState();
    });
    return element;
  }
  _isNodeSelected() {
    return this._isSelected === true;
  }
  _handleWindowResize() {
    this._positionMenus();
    this._syncCaptureSafeFrame();
  }
  _isBrowserFullscreen() {
    return !!this._browserFullscreenOverlayEl;
  }
  async _enterBrowserFullscreen() {
    if (this._isBrowserFullscreen() || !this._shellEl) {
      return;
    }
    const element = document.createElement("div");
    element.className = "panorama-scene-browser-fullscreen";
    const element2 = document.createElement("button");
    element2.type = "button";
    element2.className = "panorama-scene-browser-fullscreen__exit";
    element2.textContent = panoramaSceneText("toolbar.exitFullscreen");
    element2.setAttribute("aria-label", panoramaSceneText("toolbar.exitFullscreen"));
    element2.addEventListener("click", () => {
      this._exitBrowserFullscreen();
    });
    this._browserFullscreenExitBtnEl = element2;
    element.appendChild(element2);
    element.appendChild(this._shellEl);
    document.body.appendChild(element);
    this._browserFullscreenOverlayEl = element;
    this._syncToolbarState();
    this._syncOverlayState();
    this._positionMenus();
    this._bridge?.resize();
  }
  async _exitBrowserFullscreen({
    skipSync = false
  } = {}) {
    if (!this._isBrowserFullscreen()) {
      return;
    }
    const _browserFullscreenOverlayEl = this._browserFullscreenOverlayEl;
    this._browserFullscreenOverlayEl = null;
    this._browserFullscreenExitBtnEl = null;
    if (this._shellEl && this.el?.isConnected) {
      if (this._browserFullscreenAnchorEl?.parentElement === this.el) {
        this.el.insertBefore(this._shellEl, this._browserFullscreenAnchorEl.nextSibling);
      } else {
        this.el.appendChild(this._shellEl);
      }
    }
    _browserFullscreenOverlayEl?.remove?.();
    if (skipSync) {
      return;
    }
    this._syncToolbarState();
    this._syncOverlayState();
    this._positionMenus();
    this._bridge?.resize();
  }
  _handleOwnedNavigationKeyDown(event, _0x241ec8) {
    if (!_0x241ec8 || event.ctrlKey || event.metaKey || event.altKey) {
      return false;
    }
    if (!event.repeat && (event.key === "f" || event.key === "F")) {
      event.preventDefault();
      event.stopPropagation();
      if (event.shiftKey) {
        setPanoramaSceneInteractionOptions({
          nodeId: this.id,
          patch: {
            navigationMode: this._sceneState?.ui?.navigationMode === "fly" ? "orbit" : "fly"
          }
        });
      } else {
        focusPanoramaSceneSelection({
          nodeId: this.id,
          frame: this._bridge?.readSelectionFrame?.()
        });
      }
      return true;
    }
    return this._sceneState?.ui?.navigationMode === "fly" && this._interaction?.handleFlightKeyDown?.(event) === true;
  }
  _handleWindowKeyDown(event) {
    if (event.key === "Escape" && this._isBrowserFullscreen()) {
      event.preventDefault();
      event.stopPropagation();
      event.stopImmediatePropagation?.();
      this._exitBrowserFullscreen();
      return;
    }
    if (!this._isEditing()) {
      return;
    }
    if (this._contextMenuEl?.hidden === false && resolveShortcutActionForEvent(event, ["delete"]) === "delete") {
      event.preventDefault?.();
      event.stopPropagation?.();
      event.stopImmediatePropagation?.();
      this._contextMenuEl.querySelector?.(".act-delete-selected")?.click?.();
      return;
    }
    const target = event.target;
    const isContentEditable = target instanceof HTMLElement && (target.isContentEditable || target.tagName === "INPUT" || target.tagName === "TEXTAREA" || target.tagName === "SELECT");
    const _0x4cf2e2 = target instanceof HTMLElement && (this.el?.contains?.(target) || this._browserFullscreenOverlayEl?.contains?.(target));
    if (!isContentEditable && this._handleOwnedNavigationKeyDown(event, _0x4cf2e2)) {
      event.stopImmediatePropagation?.();
      return;
    }
    if (event.defaultPrevented) {
      return;
    }
    if (isContentEditable) {
      return;
    }
  }
  _handleWindowKeyUp(event_9d3483) {
    if (!this._isEditing()) {
      return;
    }
    if (this._interaction?.handleFlightKeyUp?.(event_9d3483)) {
      event_9d3483.stopImmediatePropagation?.();
    }
  }
  _handleWindowBlur() {
    this._interaction?.cancelFlightNavigation?.({
      commit: true
    });
  }
  _syncAttachedUiVisibility(_0x1f3663) {
    if (this._bottomToolbarAnchorEl) {
      this._bottomToolbarAnchorEl.hidden = !_0x1f3663;
    }
    const _isNodeHovered = this._isNodeSelected() || this._isNodeHovered;
    if (this._infoDockEl) {
      this._infoDockEl.hidden = !_isNodeHovered;
    }
  }
  _handleNodePointerEnter() {
    this._isNodeHovered = true;
    this._syncAttachedUiVisibility(this._shouldShowBottomToolbar());
  }
  _handleNodePointerLeave(_0xc4294b) {
    const relatedTarget = _0xc4294b.relatedTarget;
    if (relatedTarget && this.el.contains(relatedTarget)) {
      return;
    }
    this._isNodeHovered = false;
    this._closeObjectContextMenu();
    this._syncAttachedUiVisibility(this._shouldShowBottomToolbar());
  }
  _selectNodeOnCanvas({
    preserveExistingSelection = false
  } = {}) {
    const selectedNodeIds = AppStoreDefault.getStateRaw().selectedNodeIds || [];
    if (preserveExistingSelection && selectedNodeIds.includes(this.id)) {
      return;
    }
    if (selectedNodeIds.length === 1 && selectedNodeIds[0] === this.id) {
      return;
    }
    AppStoreDefault.setSelectedNodes([this.id]);
  }
  _isEditing() {
    return this._sceneState?.ui?.isEditing === true && this._data?.isCollapsed !== true;
  }
  _shouldShowBottomToolbar() {
    const _0x4def18 = this._isNodeSelected();
    return this._isEditing() && _0x4def18;
  }
  _resolveMouseTool() {
    return this._sceneState?.ui?.mouseTool || (this._sceneState?.ui?.activeTool === "box-select" ? "box-select" : "navigate");
  }
  _toggleMouseTool() {
    const _0x3651e4 = String(this._sceneState?.ui?.mouseTool || this._sceneState?.ui?.activeTool || "").trim();
    const nextPanoramaMouseTool = resolveNextPanoramaMouseTool(_0x3651e4);
    setPanoramaSceneTool({
      nodeId: this.id,
      tool: nextPanoramaMouseTool
    });
  }
  _resolveTransformTool() {
    return this._sceneState?.ui?.transformTool || (this._sceneState?.ui?.activeTool === "move" || this._sceneState?.ui?.activeTool === "rotate" || this._sceneState?.ui?.activeTool === "scale" ? this._sceneState.ui.activeTool : "move");
  }
  _supportsPanoramaUpload() {
    return this._isPanorama360 === true;
  }
  _supportsCubeCreation() {
    return this._isPanorama360 !== true;
  }
  _supportsCameraFeatures() {
    return this._isPanorama360 !== true;
  }
  _buildPanorama360IncomingImageSignature(_0x4ed4b8) {
    if (!this._isPanorama360) {
      return "";
    }
    const nodes = _0x4ed4b8?.nodes || {};
    const _0x76e48f = nodes[this.id];
    if (!_0x76e48f) {
      return "";
    }
    const _0x51173c = String(_0x76e48f.parentId || "").trim();
    const _0xdff044 = Object.values(_0x4ed4b8?.edges || {});
    const _0x346646 = [];
    _0xdff044.forEach(_0x29ca18 => {
      if (!_0x29ca18) {
        return;
      }
      const _0x303ed6 = _0x29ca18.targetId === this.id;
      const _0x1a3d16 = !!_0x51173c && _0x29ca18.targetId === _0x51173c;
      if (!_0x303ed6 && !_0x1a3d16) {
        return;
      }
      const _0x12a5d8 = nodes[_0x29ca18.sourceId];
      if (!_0x12a5d8 || !isPanorama360ImageSourceType(_0x12a5d8.type)) {
        return;
      }
      const _0x39a8d7 = typeof _0x12a5d8._bizRev === "number" || typeof _0x12a5d8._bizRev === "string" ? String(_0x12a5d8._bizRev) : "";
      const _0x3f2b72 = Array.isArray(_0x12a5d8.images) ? _0x12a5d8.images : [];
      const _0x4ef5e9 = Number(_0x12a5d8.mainImageIndex);
      const _0x3bf06c = Number.isFinite(_0x4ef5e9) ? Math.max(0, Math.min(_0x3f2b72.length - 1, Math.trunc(_0x4ef5e9))) : 0;
      const _0xd20b8d = _0x3f2b72[_0x3bf06c] || _0x3f2b72[0] || null;
      const _0x5e3a6b = [String(_0x12a5d8.localPath || "").trim(), String(_0x12a5d8.originalLocalPath || "").trim(), String(_0x12a5d8.displayLocalPath || "").trim(), String(_0x12a5d8.thumbLocalPath || "").trim(), String(_0x12a5d8.imageUrl || "").trim(), String(_0x12a5d8.src || "").trim(), String(_0x12a5d8.thumbUrl || "").trim(), String(_0x12a5d8.fileName || "").trim(), String(_0x12a5d8.mainImageIndex || "").trim(), String(_0xd20b8d?.localPath || "").trim(), String(_0xd20b8d?.originalLocalPath || "").trim(), String(_0xd20b8d?.displayLocalPath || "").trim(), String(_0xd20b8d?.thumbLocalPath || "").trim(), String(_0xd20b8d?.imageUrl || "").trim(), String(_0xd20b8d?.thumbUrl || "").trim()].join(":");
      _0x346646.push(_0x29ca18.id + ":" + _0x29ca18.sourceId + ":" + Number(_0x29ca18.createdAt || 0) + ":" + _0x39a8d7 + ":" + _0x5e3a6b);
    });
    _0x346646.sort((_0x471866, _0xed4233) => _0x471866.localeCompare(_0xed4233));
    return _0x346646.join("|");
  }
  _enterEditing() {
    this._selectNodeOnCanvas();
    if (this._data?.isCollapsed) {
      setPanoramaSceneCollapsed({
        nodeId: this.id,
        isCollapsed: false
      });
    }
    setPanoramaSceneEditing({
      nodeId: this.id,
      isEditing: true
    });
    requestAnimationFrame(() => this._viewportEl?.focus());
  }
  _exitEditing() {
    this._closeMenus();
    this._interaction?.cancelFlightNavigation?.({
      commit: true
    });
    setPanoramaSceneEditing({
      nodeId: this.id,
      isEditing: false
    });
  }
  async _handleFileInputChange(_0x29258f) {
    if (!this._supportsPanoramaUpload()) {
      _0x29258f.target.value = "";
      return;
    }
    const _0x501a0c = _0x29258f.target.files?.[0];
    if (!_0x501a0c) {
      return;
    }
    this._selectNodeOnCanvas();
    const _0xc25ab2 = await uploadPanoramaSceneImage({
      nodeId: this.id,
      file: _0x501a0c
    });
    if (_0xc25ab2 && this._isPanorama360) {
      this._enterEditing();
    }
    _0x29258f.target.value = "";
  }
  _handleViewportPointerDown(event_344ef4) {
    const _0x3d63d6 = this._isEditing();
    this._selectNodeOnCanvas({
      preserveExistingSelection: !_0x3d63d6
    });
    this._closeObjectContextMenu();
    if (!_0x3d63d6) {
      return;
    }
    if (this._openMenuKey) {
      this._openMenuKey = null;
      this._syncOverlayState();
    }
    this._viewportEl.focus?.();
    event_344ef4.stopPropagation();
  }
  _handleViewportContextMenu(event) {
    if (!this._isEditing()) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    if (this._sceneState?.ui?.navigationMode === "fly") {
      this._closeObjectContextMenu();
      return;
    }
    this._selectNodeOnCanvas();
    const _0x6ba91d = this._bridge?.pick?.(event.clientX, event.clientY);
    if (_0x6ba91d?.objectType && _0x6ba91d?.objectId) {
      setPanoramaSceneSelection({
        nodeId: this.id,
        objectType: _0x6ba91d.objectType,
        objectId: _0x6ba91d.objectId
      });
    } else if (!this._sceneState?.selection?.selectedObjectId) {
      this._closeObjectContextMenu();
      return;
    }
    this._openObjectContextMenu(event.clientX, event.clientY, {
      type: "selection"
    });
  }
  _handleGlobalPointerDown(_0x436a4e) {
    if (!this._contextMenuEl || this._contextMenuEl.hidden) {
      return;
    }
    if (this._contextMenuEl.contains(_0x436a4e.target)) {
      return;
    }
    this._closeObjectContextMenu();
  }
  _openObjectContextMenu(_0x2089a0, _0x295ea1, _0x3c163f = {
    type: "selection"
  }) {
    if (!this._contextMenuEl || !this._overlayEl) {
      return;
    }
    const boundingClientRect = this._overlayEl.getBoundingClientRect();
    if (!boundingClientRect.width || !boundingClientRect.height) {
      return;
    }
    const offsetWidth = this._contextMenuEl.offsetWidth || 132;
    const offsetHeight = this._contextMenuEl.offsetHeight || 44;
    const _0x1d4ac2 = Math.max(0, Math.min(_0x2089a0 - boundingClientRect.left, boundingClientRect.width - offsetWidth));
    const _0x20f1c4 = Math.max(0, Math.min(_0x295ea1 - boundingClientRect.top, boundingClientRect.height - offsetHeight));
    this._contextMenuEl.style.left = _0x1d4ac2 + "px";
    this._contextMenuEl.style.top = _0x20f1c4 + "px";
    this._contextMenuTarget = _0x3c163f;
    this._contextMenuEl.hidden = false;
    this._contextMenuEl.classList.add("is-visible");
  }
  _closeObjectContextMenu() {
    if (!this._contextMenuEl) {
      return;
    }
    this._contextMenuTarget = null;
    this._contextMenuEl.classList.remove("is-visible");
    this._contextMenuEl.hidden = true;
  }
  _handleViewportDoubleClick(event) {
    event.preventDefault();
    event.stopPropagation();
    if (this._isEditing() && this._sceneState?.mode === "scene") {
      const _0x345dfa = this._bridge?.pick?.(event.clientX, event.clientY);
      if (_0x345dfa?.objectType && _0x345dfa?.objectId) {
        this._selectNodeOnCanvas();
        setPanoramaSceneSelection({
          nodeId: this.id,
          objectType: _0x345dfa.objectType,
          objectId: _0x345dfa.objectId
        });
        focusPanoramaSceneSelection({
          nodeId: this.id,
          frame: this._bridge?.readObjectFrame?.(_0x345dfa.objectType, _0x345dfa.objectId)
        });
        return;
      }
    }
    this._enterEditing();
  }
  _openPanoramaFilePicker() {
    if (!this._supportsPanoramaUpload()) {
      return;
    }
    this._fileInput?.click();
  }
  _openMenu(_0x53580d) {
    if (!_0x53580d) {
      return;
    }
    clearTimeout(this._menuHideTimer);
    this._openMenuKey = _0x53580d;
    this._positionMenus();
    this._syncOverlayState();
  }
  _closeMenus() {
    clearTimeout(this._menuHideTimer);
    this._openMenuKey = null;
    this._syncOverlayState();
  }
  _scheduleMenuHide(_0xc5f4ee) {
    clearTimeout(this._menuHideTimer);
    if (this._openMenuKey === _0xc5f4ee) {
      this._openMenuKey = null;
      this._syncOverlayState();
    }
  }
  _handleBottomToolbarPointerEnter(_0x3c202f) {
    const element_884050 = _0x3c202f.target?.closest?.("button");
    if (!element_884050) {
      return;
    }
    if (element_884050.classList.contains("act-capture")) {
      this._openMenu("capture");
      return;
    }
    if (!this._isPanorama360 && element_884050.classList.contains("act-focus")) {
      this._openMenu("focus");
      return;
    }
    if (element_884050.classList.contains("act-mannequin-entry")) {
      if (!this._supportsCubeCreation()) {
        return;
      }
      this._openMenu("mannequin");
      return;
    }
    if (element_884050.classList.contains("act-asset-library")) {
      if (!this._supportsCubeCreation()) {
        return;
      }
      this._openMenu("assets");
      return;
    }
    if (element_884050.classList.contains("act-pose-editor")) {
      if (!this._supportsCubeCreation()) {
        return;
      }
      this._openMenu("pose");
      return;
    }
    if (element_884050.classList.contains("act-grid")) {
      if (!this._supportsCubeCreation()) {
        return;
      }
      this._openMenu("grid");
      return;
    }
    if (this._supportsCameraFeatures() && element_884050.classList.contains("act-camera")) {
      this._openMenu("camera");
      return;
    }
  }
  _handleBottomToolbarPointerLeave(_0x34f85b) {
    const relatedTarget = _0x34f85b.relatedTarget;
    if (relatedTarget && (this._bottomToolbarEl?.contains(relatedTarget) || this._captureMenuEl?.contains(relatedTarget) || this._cameraListEl?.contains(relatedTarget) || this._focusMenuEl?.contains(relatedTarget) || this._mannequinMenuEl?.contains(relatedTarget) || this._assetBrowserEl?.contains(relatedTarget) || this._posePanelEl?.contains(relatedTarget) || this._gridPanelEl?.contains(relatedTarget))) {
      return;
    }
    const element_f55f00 = _0x34f85b.target?.closest?.("button");
    if (!element_f55f00) {
      return;
    }
    if (element_f55f00.classList.contains("act-capture")) {
      this._scheduleMenuHide("capture");
      return;
    }
    if (!this._isPanorama360 && element_f55f00.classList.contains("act-focus")) {
      this._scheduleMenuHide("focus");
      return;
    }
    if (element_f55f00.classList.contains("act-mannequin-entry")) {
      if (!this._supportsCubeCreation()) {
        return;
      }
      this._scheduleMenuHide("mannequin");
      return;
    }
    if (element_f55f00.classList.contains("act-asset-library")) {
      this._scheduleMenuHide("assets");
      return;
    }
    if (element_f55f00.classList.contains("act-pose-editor")) {
      this._scheduleMenuHide("pose");
      return;
    }
    if (element_f55f00.classList.contains("act-grid")) {
      if (!this._supportsCubeCreation()) {
        return;
      }
      this._scheduleMenuHide("grid");
      return;
    }
    if (this._supportsCameraFeatures() && element_f55f00.classList.contains("act-camera")) {
      this._scheduleMenuHide("camera");
    }
  }
  async _handleToolbarAction(_0x607b4e) {
    const _sceneState = this._sceneState;
    switch (_0x607b4e) {
      case "enter-edit":
        this._enterEditing();
        return;
      case "exit-edit":
        this._exitEditing();
        return;
      case "upload-panorama":
        if (!this._supportsPanoramaUpload()) {
          return;
        }
        this._openPanoramaFilePicker();
        return;
      case "fullscreen":
        if (!this._isEditing()) {
          this._enterEditing();
        }
        if (this._isBrowserFullscreen()) {
          await this._exitBrowserFullscreen();
        } else {
          await this._enterBrowserFullscreen();
        }
        return;
      case "navigate":
        {
          this._toggleMouseTool();
        }
        return;
      case "fly-mode":
        setPanoramaSceneInteractionOptions({
          nodeId: this.id,
          patch: {
            navigationMode: _sceneState?.ui?.navigationMode === "fly" ? "orbit" : "fly"
          }
        });
        requestAnimationFrame(() => this._viewportEl?.focus());
        return;
      case "frame-selection":
        focusPanoramaSceneSelection({
          nodeId: this.id,
          frame: this._bridge?.readSelectionFrame?.()
        });
        return;
      case "move":
      case "rotate":
      case "scale":
        this._closeMenus();
        setPanoramaSceneTool({
          nodeId: this.id,
          tool: _0x607b4e
        });
        return;
      case "transform-space":
        setPanoramaSceneInteractionOptions({
          nodeId: this.id,
          patch: {
            transformSpace: _sceneState?.ui?.transformSpace === "local" ? "world" : "local"
          }
        });
        return;
      case "snap-toggle":
        setPanoramaSceneInteractionOptions({
          nodeId: this.id,
          patch: {
            snapEnabled: _sceneState?.ui?.snapEnabled !== true
          }
        });
        return;
      case "ground-lock":
        setPanoramaSceneInteractionOptions({
          nodeId: this.id,
          patch: {
            groundLock: _sceneState?.ui?.groundLock !== true
          }
        });
        return;
      case "uniform-scale":
        setPanoramaSceneInteractionOptions({
          nodeId: this.id,
          patch: {
            uniformScale: _sceneState?.ui?.uniformScale !== true
          }
        });
        return;
      case "environment-toggle":
        setPanoramaSceneEnvironmentMode({
          nodeId: this.id,
          environmentMode: _sceneState.environmentMode === "day" ? "night" : "day"
        });
        return;
      case "collapse-node":
        {
          const _0x56bd5d = this._data?.isCollapsed === true;
          setPanoramaSceneCollapsed({
            nodeId: this.id,
            isCollapsed: !_0x56bd5d,
            enterEditingOnExpand: _0x56bd5d
          });
          if (_0x56bd5d) {
            requestAnimationFrame(() => this._viewportEl?.focus());
          }
        }
        return;
      case "cube":
        if (!this._supportsCubeCreation()) {
          return;
        }
        addPanoramaSceneCube({
          nodeId: this.id,
          viewPose: this._bridge?.readCurrentViewPose?.()
        });
        return;
      case "asset-library":
        if (!this._supportsCubeCreation()) {
          return;
        }
        this._openMenu("assets");
        return;
      case "mannequin-entry":
        if (!this._supportsCubeCreation()) {
          return;
        }
        this._openMenu("mannequin");
        return;
      case "pose-editor":
        if (!this._supportsCubeCreation()) {
          return;
        }
        this._openMenu("pose");
        return;
      case "camera":
        if (!this._supportsCameraFeatures()) {
          return;
        }
        {
          addPanoramaSceneCamera({
            nodeId: this.id,
            viewPose: this._bridge?.readCurrentViewPose?.()
          });
        }
        this._openMenuKey = "camera";
        this._syncOverlayState();
        return;
      case "timeline":
        if (!this._supportsCameraFeatures()) {
          return;
        }
        {
          const _0x3741da = _sceneState?.ui?.showTimeline !== true;
          setPanoramaSceneInteractionOptions({
            nodeId: this.id,
            patch: {
              showTimeline: _0x3741da
            }
          });
          if (!_0x3741da) {
            this._stopCameraTimelinePlayback({
              clearDraft: true
            });
          }
        }
        return;
      case "focus":
        if (this._isPanorama360 || this._sceneState?.mode !== "scene") {
          return;
        }
        if (this._openMenuKey === "focus") {
          this._setDefaultSceneFocalLength(SCENE_DEFAULT_FOCAL_LENGTH_MM);
          this._focusMenuEl?._syncValue?.();
          return;
        }
        this._openMenu("focus");
        return;
      case "capture":
        await capturePanoramaSceneViewport({
          nodeId: this.id,
          captureBlob: () => this._captureViewportByCurrentMode()
        });
        return;
      case "reset-view":
        this._setDefaultSceneFocalLength(SCENE_DEFAULT_FOCAL_LENGTH_MM);
        resetPanoramaSceneView({
          nodeId: this.id
        });
        return;
      case "grid":
        if (!this._supportsCubeCreation()) {
          return;
        }
        this._openMenu("grid");
        return;
      case "toggle-panorama-mode":
        this._closeMenus();
        setPanoramaSceneMode({
          nodeId: this.id,
          mode: this._supportsPanoramaUpload() ? "panorama" : "scene"
        });
        return;
      default:
        return;
    }
  }
  _handleToolbarClick(event) {
    const element_3fad45 = event.target.closest("button");
    if (!element_3fad45) {
      return;
    }
    const _0x57c755 = Array.from(element_3fad45.classList).find(_0x202951 => _0x202951.startsWith("act-"));
    if (!_0x57c755) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    this._selectNodeOnCanvas();
    const _0x4ae9a8 = _0x57c755.slice(4);
    this._handleToolbarAction(_0x4ae9a8);
  }
  _syncGridPanelValues() {
    if (!this._gridPanelEl) {
      return;
    }
    const gridPlacement = this._sceneState.gridPlacement;
    const _0x3a870f = (_0xd9504c, _0x27f927, _0xa826c3 = 0) => {
      const element_2210e7 = this._gridPanelEl.querySelector("[data-grid-field=\"" + _0xd9504c + "\"]");
      if (!element_2210e7) {
        return;
      }
      if (!Number.isFinite(Number(_0x27f927))) {
        return;
      }
      const _0xd7030b = _0xa826c3 > 0 ? Number(_0x27f927).toFixed(_0xa826c3) : String(Math.round(Number(_0x27f927)));
      if (element_2210e7.tagName === "INPUT") {
        element_2210e7.value = _0xd7030b;
      } else {
        element_2210e7.textContent = _0xd7030b;
        element_2210e7.setAttribute("aria-valuenow", String(_0x27f927));
      }
    };
    _0x3a870f("rows", gridPlacement.rows, 0);
    _0x3a870f("cols", gridPlacement.cols, 0);
    _0x3a870f("spacingX", gridPlacement.spacingX, 1);
    _0x3a870f("spacingZ", gridPlacement.spacingZ, 1);
    const _0x1cd624 = gridPlacement.gender === "female" ? "female" : "male";
    this._gridPanelEl.querySelectorAll("[data-grid-gender]").forEach(element_2f2675 => {
      element_2f2675.classList.toggle("is-active", element_2f2675.dataset.gridGender === _0x1cd624);
    });
    const set = new Set(PANORAMA_MANNEQUIN_COLOR_OPTIONS.map(([_0x25d0f3]) => _0x25d0f3));
    const _0x1b4579 = set.has(gridPlacement.colorKey) ? gridPlacement.colorKey : "blue";
    this._gridPanelEl.querySelectorAll("[data-grid-color]").forEach(element_31cf78 => {
      const gridColor = element_31cf78.dataset.gridColor;
      element_31cf78.classList.toggle("is-active", gridColor === _0x1b4579);
      element_31cf78.style.setProperty("--panorama-scene-swatch-token", "var(--" + resolvePanoramaSceneColorToken(gridColor) + ")");
    });
  }
  _syncLocaleTexts() {
    const _0x48a7a8 = (element_36df74, _0x2a1452) => {
      if (!element_36df74) {
        return;
      }
      element_36df74.dataset.tooltip = _0x2a1452;
      element_36df74.setAttribute("aria-label", _0x2a1452);
    };
    const _0x35e63e = (_0x158131, _0x33ef7d) => {
      const _0x57d428 = [this.el, this._browserFullscreenOverlayEl].filter(Boolean);
      _0x57d428.forEach(element_24f8b7 => {
        element_24f8b7.querySelectorAll?.(_0x158131)?.forEach(_0x4e8d2f => _0x48a7a8(_0x4e8d2f, _0x33ef7d));
      });
    };
    const _0x3f4dfc = (_0x317674, _0x2671bd) => {
      const _0x2ebc49 = this.el?.querySelector?.(_0x317674) || this._browserFullscreenOverlayEl?.querySelector?.(_0x317674);
      if (_0x2ebc49) {
        _0x2ebc49.textContent = _0x2671bd;
      }
    };
    _0x35e63e(".act-enter-edit", panoramaSceneText("toolbar.edit"));
    _0x35e63e(".act-exit-edit", panoramaSceneText("toolbar.closeEdit"));
    _0x35e63e(".act-fly-mode", panoramaSceneText("toolbar.flyMode"));
    _0x35e63e(".act-frame-selection", panoramaSceneText("toolbar.frameSelection"));
    _0x35e63e(".act-upload-panorama", panoramaSceneText("toolbar.uploadPanorama"));
    _0x35e63e(".act-cube", panoramaSceneText("toolbar.createCube"));
    _0x35e63e(".act-mannequin-entry", panoramaSceneText("toolbar.mannequin"));
    _0x35e63e(".act-grid", panoramaSceneText("toolbar.grid"));
    _0x35e63e(".act-capture", panoramaSceneText("toolbar.capture"));
    _0x35e63e(".act-camera", panoramaSceneText("toolbar.createCameraBookmark"));
    _0x35e63e(".act-focus", panoramaSceneText("toolbar.focus"));
    _0x35e63e(".act-reset-view", panoramaSceneText("toolbar.resetView"));
    _0x35e63e(".act-environment-toggle", panoramaSceneText("toolbar.switchEnvironment"));
    const _0x2b5885 = this._contextMenuEl?.querySelector?.(".panorama-scene-object-menu__label");
    if (_0x2b5885) {
      _0x2b5885.textContent = panoramaSceneText("contextMenu.deleteObject");
    }
    this._syncContextMenuShortcutLabel();
    this._browserFullscreenExitBtnEl?.setAttribute("aria-label", panoramaSceneText("toolbar.exitFullscreen"));
    if (this._browserFullscreenExitBtnEl) {
      this._browserFullscreenExitBtnEl.textContent = panoramaSceneText("toolbar.exitFullscreen");
    }
    this._captureMenuEl?.querySelectorAll?.("[data-capture-mode]")?.forEach(element_db1650 => {
      const captureModeLabel = getCaptureModeLabel(element_db1650.dataset.captureMode || "adaptive");
      element_db1650.setAttribute("aria-label", panoramaSceneText("capture.modeAria", {
        label: captureModeLabel
      }));
      const _0x2ed8a6 = element_db1650.querySelector(".panorama-capture-menu__label");
      if (_0x2ed8a6) {
        _0x2ed8a6.textContent = captureModeLabel;
      }
    });
    _0x3f4dfc(".panorama-scene-focus-menu__title", panoramaSceneText("focus.title"));
    this._focusMenuEl?.querySelector?.(".panorama-scene-focus-menu__slider")?.setAttribute("aria-label", panoramaSceneText("focus.sliderAria"));
    _0x3f4dfc(".panorama-grid-panel__title", panoramaSceneText("grid.title"));
    _0x3f4dfc("[data-grid-label=\"rows\"]", panoramaSceneText("grid.rows"));
    _0x3f4dfc("[data-grid-label=\"cols\"]", panoramaSceneText("grid.cols"));
    _0x3f4dfc("[data-grid-label=\"spacingX\"]", panoramaSceneText("grid.spacingX"));
    _0x3f4dfc("[data-grid-label=\"spacingZ\"]", panoramaSceneText("grid.spacingZ"));
    _0x3f4dfc("[data-grid-label=\"gender\"]", panoramaSceneText("grid.gender"));
    _0x3f4dfc("[data-grid-label=\"color\"]", panoramaSceneText("grid.color"));
    this._gridPanelEl?.querySelector?.("[data-grid-field=\"rows\"]")?.setAttribute("aria-label", panoramaSceneText("grid.rowsAria"));
    this._gridPanelEl?.querySelector?.("[data-grid-field=\"cols\"]")?.setAttribute("aria-label", panoramaSceneText("grid.colsAria"));
    this._gridPanelEl?.querySelector?.("[data-grid-field=\"spacingX\"]")?.setAttribute("aria-label", panoramaSceneText("grid.spacingXAria"));
    this._gridPanelEl?.querySelector?.("[data-grid-field=\"spacingZ\"]")?.setAttribute("aria-label", panoramaSceneText("grid.spacingZAria"));
    this._gridPanelEl?.querySelectorAll?.("[data-grid-gender]")?.forEach(element_3eac12 => {
      const panoramaMannequinGenderLabel = getPanoramaMannequinGenderLabel(element_3eac12.dataset.gridGender);
      element_3eac12.setAttribute("aria-label", panoramaSceneText("grid.setGenderAria", {
        label: panoramaMannequinGenderLabel
      }));
    });
    this._gridPanelEl?.querySelectorAll?.("[data-grid-color]")?.forEach(element_15fa85 => {
      const panoramaMannequinColorLabel = getPanoramaMannequinColorLabel(element_15fa85.dataset.gridColor);
      element_15fa85.setAttribute("aria-label", panoramaSceneText("grid.setColorAria", {
        label: panoramaMannequinColorLabel
      }));
    });
    _0x3f4dfc(".panorama-grid-panel__apply", panoramaSceneText("grid.apply"));
    renderMannequinQuickMenu(this._mannequinMenuEl, this._sceneState);
    renderSceneAssetBrowser(this._assetBrowserEl);
    renderMannequinPosePanel(this._posePanelEl, this._sceneState);
    renderCameraTimelinePanel(this._timelinePanelEl, this._sceneState?.cameraTimeline, {
      currentTime: this._timelinePreviewTime,
      isPlaying: this._isTimelinePlaying
    });
    this._renderCameraPresetList();
    this._syncToolbarState();
    this._syncHintAndStatus();
    this._syncCaptureSafeFrame();
  }
  _renderCameraPresetList() {
    renderCameraPresetList(this._cameraListEl, this._sceneState, {
      onActivate: _0xf381a0 => {
        this._animateCameraActivation(_0xf381a0);
        this._openMenuKey = null;
        this._syncOverlayState();
      },
      onDelete: _0x1d4285 => {
        deletePanoramaSceneCamera({
          nodeId: this.id,
          cameraId: _0x1d4285
        });
      },
      onContextMenu: ({
        cameraId: _0x5bfcf7,
        clientX: _0x32218e,
        clientY: _0xa561bd
      }) => {
        this._openObjectContextMenu(_0x32218e, _0xa561bd, {
          type: "camera",
          cameraId: _0x5bfcf7
        });
      }
    });
  }
  _syncToolbarState() {
    const _0x2790ea = this._resolveMouseTool();
    const _0x110fe2 = this._resolveTransformTool();
    this._editToolbarEl.querySelectorAll(".act-navigate, .act-move, .act-rotate, .act-scale").forEach(element_161b53 => {
      const _0x4843a4 = Array.from(element_161b53.classList).find(_0x4ae789 => _0x4ae789.startsWith("act-"));
      const _0x37fe86 = _0x4843a4?.slice(4);
      const _0x84d759 = _0x37fe86 === "navigate";
      const _0x37696b = _0x84d759 ? _0x2790ea === "navigate" || _0x2790ea === "box-select" : _0x37fe86 === _0x110fe2;
      element_161b53.classList.toggle("active", _0x37696b);
    });
    const element_10aaa2 = this._editToolbarEl.querySelector(".act-navigate");
    if (element_10aaa2) {
      const _0x3cf79b = _0x2790ea === "box-select";
      element_10aaa2.classList.toggle("is-box-select", _0x3cf79b);
      const tooltipText = buildTooltipText(_0x3cf79b ? panoramaSceneText("toolbar.boxSelectMouse") : panoramaSceneText("toolbar.mouseMode"), "panorama-scene-tool-toggle-mouse");
      element_10aaa2.dataset.tooltip = tooltipText;
      element_10aaa2.setAttribute("aria-label", tooltipText);
      const _0x22d5a5 = _0x3cf79b ? BOX_SELECT_TOOL_ICON : POINTER_TOOL_ICON;
      if (element_10aaa2.innerHTML !== _0x22d5a5) {
        element_10aaa2.innerHTML = _0x22d5a5;
      }
    }
    const element_22e0ce = this._editToolbarEl.querySelector(".act-fly-mode");
    if (element_22e0ce) {
      const _0x55c566 = this._sceneState?.ui?.navigationMode === "fly";
      const _0x2370c7 = panoramaSceneText("toolbar.flyMode");
      element_22e0ce.classList.toggle("active", _0x55c566);
      element_22e0ce.dataset.tooltip = _0x2370c7;
      element_22e0ce.setAttribute("aria-label", _0x2370c7);
    }
    const element_3bb624 = this._editToolbarEl.querySelector(".act-frame-selection");
    if (element_3bb624) {
      const _0x176d65 = Boolean(this._sceneState?.selection?.selectedObjectId);
      const _0x43b1d8 = panoramaSceneText("toolbar.frameSelection");
      element_3bb624.disabled = !_0x176d65;
      element_3bb624.dataset.tooltip = _0x43b1d8;
      element_3bb624.setAttribute("aria-label", _0x43b1d8);
    }
    const element_1b89c6 = this._editToolbarEl.querySelector(".act-move");
    if (element_1b89c6) {
      const tooltipText = buildTooltipText(panoramaSceneText("toolbar.move"), "panorama-scene-tool-move");
      element_1b89c6.dataset.tooltip = tooltipText;
      element_1b89c6.setAttribute("aria-label", tooltipText);
    }
    const element_396c90 = this._editToolbarEl.querySelector(".act-rotate");
    if (element_396c90) {
      const tooltipText = buildTooltipText(panoramaSceneText("toolbar.rotate"), "panorama-scene-tool-rotate");
      element_396c90.dataset.tooltip = tooltipText;
      element_396c90.setAttribute("aria-label", tooltipText);
    }
    const element_55de60 = this._editToolbarEl.querySelector(".act-scale");
    if (element_55de60) {
      const tooltipText = buildTooltipText(panoramaSceneText("toolbar.scale"), "panorama-scene-tool-scale");
      element_55de60.dataset.tooltip = tooltipText;
      element_55de60.setAttribute("aria-label", tooltipText);
    }
    const element_35a61b = this._editToolbarEl.querySelector(".act-transform-space");
    if (element_35a61b) {
      const _0x535e3b = this._sceneState?.ui?.transformSpace === "local";
      const _0x52bd9f = panoramaSceneText(_0x535e3b ? "toolbar.transformLocal" : "toolbar.transformWorld");
      element_35a61b.classList.toggle("active", _0x535e3b);
      element_35a61b.dataset.tooltip = _0x52bd9f;
      element_35a61b.setAttribute("aria-label", _0x52bd9f);
    }
    const element_29bd81 = this._editToolbarEl.querySelector(".act-snap-toggle");
    if (element_29bd81) {
      element_29bd81.classList.toggle("active", this._sceneState?.ui?.snapEnabled === true);
    }
    const element_2937f4 = this._editToolbarEl.querySelector(".act-ground-lock");
    if (element_2937f4) {
      element_2937f4.classList.toggle("active", this._sceneState?.ui?.groundLock === true);
      element_2937f4.hidden = _0x110fe2 !== "move";
    }
    const element_3792d0 = this._editToolbarEl.querySelector(".act-uniform-scale");
    if (element_3792d0) {
      element_3792d0.classList.toggle("active", this._sceneState?.ui?.uniformScale === true);
      element_3792d0.hidden = _0x110fe2 !== "scale";
    }
    const element_2d4faa = this._cornerToolbarEl.querySelector(".act-environment-toggle");
    if (element_2d4faa) {
      const _0x2a10b4 = this._sceneState.environmentMode === "day" ? panoramaSceneText("toolbar.switchToNight") : panoramaSceneText("toolbar.switchToDay");
      element_2d4faa.dataset.tooltip = _0x2a10b4;
      element_2d4faa.setAttribute("aria-label", _0x2a10b4);
      element_2d4faa.hidden = false;
      element_2d4faa.setAttribute("aria-hidden", "false");
    }
    const element_58fde5 = this._sceneToolbarEl.querySelector(".act-upload-panorama");
    if (element_58fde5) {
      const _0x1b72e5 = this._supportsPanoramaUpload();
      element_58fde5.hidden = !_0x1b72e5;
      element_58fde5.setAttribute("aria-hidden", _0x1b72e5 ? "false" : "true");
    }
    const element_2397b6 = this._bottomToolbarEl.querySelector(".act-cube");
    if (element_2397b6) {
      const _0x3aedb6 = this._supportsCubeCreation();
      element_2397b6.hidden = !_0x3aedb6;
      element_2397b6.setAttribute("aria-hidden", _0x3aedb6 ? "false" : "true");
    }
    const _0x4a6375 = this._bottomToolbarEl.querySelector(".act-asset-library");
    if (_0x4a6375) {
      const _0x4157f7 = this._supportsCubeCreation();
      _0x4a6375.hidden = !_0x4157f7;
      _0x4a6375.disabled = !_0x4157f7;
    }
    const element_27fe63 = this._bottomToolbarEl.querySelector(".act-mannequin-entry");
    if (element_27fe63) {
      const _0x246c6e = this._supportsCubeCreation();
      element_27fe63.hidden = !_0x246c6e;
      element_27fe63.setAttribute("aria-hidden", _0x246c6e ? "false" : "true");
      element_27fe63.disabled = !_0x246c6e;
      if (!_0x246c6e && this._openMenuKey === "mannequin") {
        this._openMenuKey = null;
      }
    }
    const _0x2c142e = this._bottomToolbarEl.querySelector(".act-pose-editor");
    if (_0x2c142e) {
      const _0x52b1a3 = this._sceneState?.selection?.selectedObjectType === "mannequin" && Boolean(this._sceneState?.selection?.selectedObjectId);
      _0x2c142e.hidden = !this._supportsCubeCreation();
      _0x2c142e.disabled = !_0x52b1a3;
    }
    const element_42b5df = this._bottomToolbarEl.querySelector(".act-grid");
    if (element_42b5df) {
      const _0x94234b = this._supportsCubeCreation();
      element_42b5df.hidden = !_0x94234b;
      element_42b5df.setAttribute("aria-hidden", _0x94234b ? "false" : "true");
      element_42b5df.disabled = !_0x94234b;
      const _0x359cfe = panoramaSceneText("toolbar.grid");
      element_42b5df.dataset.tooltip = _0x359cfe;
      element_42b5df.setAttribute("aria-label", _0x359cfe);
      if (!_0x94234b && this._openMenuKey === "grid") {
        this._openMenuKey = null;
      }
    }
    const element_19f594 = this._bottomToolbarEl.querySelector(".act-camera");
    if (element_19f594) {
      const _0x5d88f5 = this._supportsCameraFeatures();
      const _0x27ee25 = this._sceneState.cameras.length >= 10;
      element_19f594.hidden = !_0x5d88f5;
      element_19f594.setAttribute("aria-hidden", _0x5d88f5 ? "false" : "true");
      element_19f594.disabled = !_0x5d88f5;
      element_19f594.classList.toggle("is-limit-reached", _0x5d88f5 && _0x27ee25);
      element_19f594.setAttribute("aria-disabled", !_0x5d88f5 || _0x27ee25 ? "true" : "false");
      const tooltipText = buildTooltipText(panoramaSceneText("toolbar.createCameraBookmark"), "panorama-scene-camera-create");
      element_19f594.dataset.tooltip = tooltipText;
      element_19f594.setAttribute("aria-label", tooltipText);
      if (!_0x5d88f5 && this._openMenuKey === "camera") {
        this._openMenuKey = null;
      }
    }
    const element_3d656d = this._bottomToolbarEl.querySelector(".act-timeline");
    if (element_3d656d) {
      const _0x539422 = this._supportsCameraFeatures();
      element_3d656d.hidden = !_0x539422;
      element_3d656d.disabled = !_0x539422;
      element_3d656d.classList.toggle("active", this._sceneState?.ui?.showTimeline === true);
    }
    const element_1735de = this._bottomToolbarEl.querySelector(".act-focus");
    if (element_1735de) {
      const _0x215ac6 = !this._isPanorama360 && this._sceneState?.mode === "scene";
      element_1735de.hidden = !_0x215ac6;
      element_1735de.setAttribute("aria-hidden", _0x215ac6 ? "false" : "true");
      element_1735de.disabled = !_0x215ac6;
      const _0x281f3d = panoramaSceneText("toolbar.focus");
      element_1735de.dataset.tooltip = _0x281f3d;
      element_1735de.setAttribute("aria-label", _0x281f3d);
      if (!_0x215ac6 && this._openMenuKey === "focus") {
        this._openMenuKey = null;
      }
    }
    const element_3cbff2 = this._bottomToolbarEl.querySelector(".act-reset-view");
    if (element_3cbff2) {
      const tooltipText = buildTooltipText(panoramaSceneText("toolbar.resetView"), "panorama-scene-reset-view");
      element_3cbff2.dataset.tooltip = tooltipText;
      element_3cbff2.setAttribute("aria-label", tooltipText);
    }
    const element_57a66b = this._bottomToolbarEl.querySelector(".act-capture");
    if (element_57a66b) {
      const captureModeMeta = getCaptureModeMeta(this._resolveCaptureMode());
      const tooltipText = buildTooltipText(panoramaSceneText("toolbar.captureWithMode", {
        mode: getCaptureModeLabel(captureModeMeta)
      }), "panorama-scene-capture");
      element_57a66b.dataset.tooltip = tooltipText;
      element_57a66b.setAttribute("aria-label", tooltipText);
    }
    this._syncCaptureMenuState();
    const _0x2bd8fb = [this._sceneToolbarEl?.querySelector(".act-collapse-node"), this._editToolbarEl?.querySelector(".act-collapse-node")].filter(Boolean);
    _0x2bd8fb.forEach(element_213b39 => {
      const _0x2cefbb = this._data?.isCollapsed === true;
      const _0x483aaa = _0x2cefbb ? panoramaSceneText("toolbar.expand") : panoramaSceneText("toolbar.collapse");
      element_213b39.dataset.tooltip = _0x483aaa;
      element_213b39.setAttribute("aria-label", _0x483aaa);
      element_213b39.classList.toggle("is-collapsed", _0x2cefbb);
    });
    const _0x1f15ef = this.el?.querySelectorAll?.(".act-fullscreen") || [];
    if (_0x1f15ef.length > 0) {
      const _0x12c448 = this._isBrowserFullscreen();
      const _0x44e617 = _0x12c448 ? panoramaSceneText("toolbar.exitFullscreen") : panoramaSceneText("toolbar.fullscreen");
      _0x1f15ef.forEach(element_436cf9 => {
        element_436cf9.dataset.tooltip = _0x44e617;
        element_436cf9.setAttribute("aria-label", _0x44e617);
        element_436cf9.classList.toggle("active", _0x12c448);
      });
    }
  }
  _syncHintAndStatus() {
    const _0x7afc3b = this._isEditing();
    const selection = this._sceneState.selection;
    const _0x33fe61 = this._resolveMouseTool();
    if (_0x7afc3b) {
      const _0x5b1bed = selection.selectedObjectId ? selection.selectedObjectType === "camera" ? panoramaSceneText("status.cameraSelected") : panoramaSceneText("status.objectSelected") : panoramaSceneText("status.noObjectSelected");
      const _0x1730f8 = this._supportsPanoramaUpload() ? panoramaSceneText("status.panoramaMode") : panoramaSceneText("status.sceneMode");
      this._statusContentEl.textContent = panoramaSceneText("status.editing", {
        mode: _0x1730f8,
        selection: _0x5b1bed
      });
    } else if (this._data?.isCollapsed) {
      this._statusContentEl.textContent = panoramaSceneText("status.collapsed");
    } else {
      this._statusContentEl.textContent = panoramaSceneText("status.normalNode");
    }
    const error = this._sceneState.panorama.error || this._sceneState.capture.error || "";
    this._errorEl.textContent = error;
    this._errorEl.classList.toggle("is-visible", !!error);
    if (this._data?.isCollapsed) {
      this._hintContentEl.textContent = panoramaSceneText("hint.doubleClickEdit");
    } else if (!_0x7afc3b) {
      this._hintContentEl.textContent = this._supportsPanoramaUpload() ? panoramaSceneText("hint.clickEditPanorama") : panoramaSceneText("hint.clickEditScene");
    } else if (this._supportsPanoramaUpload() || this._sceneState.mode === "panorama") {
      this._hintContentEl.textContent = panoramaSceneText("hint.panoramaControls");
    } else if (_0x33fe61 === "box-select") {
      this._hintContentEl.textContent = panoramaSceneText("hint.boxSelect");
    } else if (this._sceneState?.ui?.navigationMode === "fly") {
      this._hintContentEl.textContent = panoramaSceneText("hint.flyControls");
    } else {
      this._hintContentEl.textContent = panoramaSceneText("hint.defaultMouse");
    }
  }
  _positionMenus() {
    if (!this._bottomToolbarPopoverLayerEl || !this._bottomToolbarEl) {
      return;
    }
    if (this._bottomToolbarEl.offsetWidth <= 0 || this._bottomToolbarEl.offsetHeight <= 0) {
      return;
    }
    const _0x7941d9 = _0x53919c => {
      if (!(_0x53919c instanceof HTMLElement)) {
        return null;
      }
      const offsetWidth = _0x53919c.offsetWidth || 0;
      const offsetHeight = _0x53919c.offsetHeight || 0;
      if (offsetWidth <= 0 || offsetHeight <= 0) {
        return null;
      }
      return {
        x: (_0x53919c.offsetLeft || 0) + offsetWidth / 2,
        y: _0x53919c.offsetTop || 0
      };
    };
    const _0x45ef40 = _0x7941d9(this._bottomToolbarEl.querySelector(".act-mannequin-entry"));
    if (_0x45ef40) {
      this._mannequinMenuEl.style.left = _0x45ef40.x + "px";
      this._mannequinMenuEl.style.top = _0x45ef40.y + "px";
    }
    const _0x4c595a = _0x7941d9(this._bottomToolbarEl.querySelector(".act-asset-library"));
    if (_0x4c595a) {
      this._assetBrowserEl.style.left = _0x4c595a.x + "px";
      this._assetBrowserEl.style.top = _0x4c595a.y + "px";
    }
    const _0x2a2a83 = _0x7941d9(this._bottomToolbarEl.querySelector(".act-pose-editor"));
    if (_0x2a2a83) {
      this._posePanelEl.style.left = _0x2a2a83.x + "px";
      this._posePanelEl.style.top = _0x2a2a83.y + "px";
    }
    const _0x32c4f6 = _0x7941d9(this._bottomToolbarEl.querySelector(".act-grid"));
    if (_0x32c4f6) {
      this._gridPanelEl.style.left = _0x32c4f6.x + "px";
      this._gridPanelEl.style.top = _0x32c4f6.y + "px";
    }
    const _0xd2b41c = _0x7941d9(this._bottomToolbarEl.querySelector(".act-capture"));
    if (_0xd2b41c) {
      this._captureMenuEl.style.left = _0xd2b41c.x + "px";
      this._captureMenuEl.style.top = _0xd2b41c.y + "px";
    }
    const _0x6232d0 = _0x7941d9(this._bottomToolbarEl.querySelector(".act-focus"));
    if (_0x6232d0) {
      this._focusMenuEl.style.left = _0x6232d0.x + "px";
      this._focusMenuEl.style.top = _0x6232d0.y + "px";
    }
    const _0x18b148 = _0x7941d9(this._bottomToolbarEl.querySelector(".act-camera"));
    if (_0x18b148) {
      this._cameraListEl.style.left = _0x18b148.x + "px";
      this._cameraListEl.style.top = _0x18b148.y + "px";
    }
  }
  _syncOverlayState() {
    const _0x29a180 = this._isEditing();
    const _0x356fa4 = this._data?.isCollapsed === true;
    const _0xd0046f = this._isNodeSelected();
    const _0x1d1e8b = !_0x29a180;
    const _0x54f403 = _0x29a180 && !_0x356fa4 && _0xd0046f;
    const _0x474785 = _0x54f403;
    const _0xa3f25e = _0x54f403;
    this.el.classList.toggle("is-editing", _0x29a180);
    this.el.classList.toggle("is-collapsed", _0x356fa4);
    this.el.classList.toggle("is-panorama-mode", this._sceneState.mode === "panorama");
    const _0x104e7a = this._sceneState?.environmentMode === "day" ? "day" : "night";
    this.el.dataset.panoramaEnv = _0x104e7a;
    this._viewportEl.dataset.envMode = _0x104e7a;
    this._viewportEl.dataset.sceneType = this._sceneState?.type || "";
    this._sceneToolbarEl.classList.toggle("is-hidden", !_0x1d1e8b);
    this._sceneToolbarEl.classList.remove("is-node-collapsed");
    this._editToolbarEl.classList.toggle("is-hidden", !_0x54f403);
    this._editToolbarEl.classList.remove("is-node-collapsed");
    this._cornerToolbarEl.classList.toggle("is-hidden", !_0xa3f25e);
    this._cornerToolbarEl.classList.toggle("is-collapsed-state", _0x356fa4);
    this._bottomToolbarEl.classList.toggle("is-hidden", !_0x474785);
    this._statusEl.style.transform = "none";
    this._hintEl.style.transform = "none";
    if (!_0x54f403) {
      this._closeObjectContextMenu();
    }
    const _0x15e1d5 = _0x54f403 && this._supportsCameraFeatures() && this._sceneState.cameras.length > 0 && this._openMenuKey === "camera";
    const _0x4fef59 = _0x54f403 && !this._isPanorama360 && this._sceneState?.mode === "scene" && this._openMenuKey === "focus";
    const _0x48088a = _0x54f403 && this._openMenuKey === "capture";
    const _0x2ad162 = _0x54f403 && this._supportsCubeCreation() && this._openMenuKey === "grid";
    const _0x5c7d28 = _0x54f403 && this._supportsCubeCreation() && this._openMenuKey === "mannequin";
    const _0x4bdb55 = _0x54f403 && this._supportsCubeCreation() && this._openMenuKey === "assets";
    const _0x2e859b = _0x54f403 && this._supportsCubeCreation() && this._openMenuKey === "pose" && this._sceneState?.selection?.selectedObjectType === "mannequin";
    const _0x1d7112 = _0x54f403 && this._supportsCameraFeatures() && this._sceneState?.ui?.showTimeline === true;
    this.el.classList.toggle("has-camera-timeline", _0x1d7112);
    this._captureMenuEl.classList.toggle("is-visible", _0x48088a);
    this._cameraListEl.classList.toggle("is-visible", _0x15e1d5);
    this._focusMenuEl.classList.toggle("is-visible", _0x4fef59);
    this._gridPanelEl.classList.toggle("is-visible", _0x2ad162);
    this._mannequinMenuEl.classList.toggle("is-visible", _0x5c7d28);
    this._assetBrowserEl.classList.toggle("is-visible", _0x4bdb55);
    this._posePanelEl.classList.toggle("is-visible", _0x2e859b);
    this._timelinePanelEl.classList.toggle("is-visible", _0x1d7112);
    this._captureMenuEl.hidden = !_0x48088a;
    this._cameraListEl.hidden = !_0x15e1d5;
    this._focusMenuEl.hidden = !_0x4fef59;
    this._gridPanelEl.hidden = !_0x2ad162;
    this._mannequinMenuEl.hidden = !_0x5c7d28;
    this._assetBrowserEl.hidden = !_0x4bdb55;
    this._posePanelEl.hidden = !_0x2e859b;
    this._timelinePanelEl.hidden = !_0x1d7112;
    if (!_0x1d7112 && this._isTimelinePlaying) {
      this._stopCameraTimelinePlayback({
        clearDraft: true
      });
    }
    if (_0x4fef59) {
      this._focusMenuEl?._syncValue?.();
    }
    this._statusEl.classList.toggle("is-visible", true);
    this._hintEl.classList.toggle("is-visible", true);
    this._syncAttachedUiVisibility(_0x474785);
    this._syncCaptureSafeFrame();
    const element_3e8e66 = this._bottomToolbarEl?.querySelector(".act-focus");
    if (element_3e8e66) {
      const _0x11b2a0 = _0x4fef59 ? "" : panoramaSceneText("toolbar.focus");
      if (_0x11b2a0) {
        element_3e8e66.dataset.tooltip = _0x11b2a0;
      } else {
        element_3e8e66.removeAttribute("data-tooltip");
      }
      element_3e8e66.setAttribute("aria-label", panoramaSceneText("toolbar.focus"));
    }
    this._positionMenus();
  }
  update(_0x4533fc) {
    const _sceneState = this._sceneState;
    this._data = _0x4533fc;
    this._isPanorama360 = String(_0x4533fc?.type || "").trim() === PANORAMA_360_NODE_TYPE;
    this.el.classList.toggle("is-panorama-360", this._isPanorama360);
    this._sceneState = getPanoramaSceneState(_0x4533fc);
    if (!this._sceneState.ui.isEditing) {
      this._openMenuKey = null;
    }
    this._maybePreloadCharacterModels(_sceneState);
    if (!this._isPanorama360 && this._sceneState?.mode === "scene" && (!_sceneState || !this._isDefaultSceneView(_sceneState?.viewport?.sceneView) && this._isDefaultSceneView(this._sceneState?.viewport?.sceneView))) {
      this._setDefaultSceneFocalLength(SCENE_DEFAULT_FOCAL_LENGTH_MM);
    } else {
      this._bridge?.setDefaultSceneFocalLength?.(this._defaultSceneFocalLength);
    }
    this._syncToolbarState();
    this._syncGridPanelValues();
    renderMannequinQuickMenu(this._mannequinMenuEl, this._sceneState);
    renderSceneAssetBrowser(this._assetBrowserEl);
    renderMannequinPosePanel(this._posePanelEl, this._sceneState);
    const cameraTimeline = normalizeCameraTimeline(this._sceneState?.cameraTimeline);
    if (!this._isTimelinePlaying) {
      this._timelinePreviewTime = cameraTimeline.currentTime;
    }
    renderCameraTimelinePanel(this._timelinePanelEl, cameraTimeline, {
      currentTime: this._timelinePreviewTime,
      isPlaying: this._isTimelinePlaying
    });
    this._renderCameraPresetList();
    this._syncHintAndStatus();
    this._syncCaptureMenuState();
    this._syncOverlayState();
    this._bridge?.sync?.(this._sceneState);
    this._maybeReleasePendingCameraJumpDraft();
  }
  unmount() {
    this._isUnmounted = true;
    clearTimeout(this._menuHideTimer);
    this._fileInput?.removeEventListener("change", this._handleFileInputChange);
    this._viewportEl?.removeEventListener("pointerdown", this._handleViewportPointerDown);
    this._viewportEl?.removeEventListener("contextmenu", this._handleViewportContextMenu);
    this._viewportEl?.removeEventListener("dblclick", this._handleViewportDoubleClick);
    this.el?.removeEventListener("pointerenter", this._handleNodePointerEnter);
    this.el?.removeEventListener("pointerleave", this._handleNodePointerLeave);
    this._sceneToolbarEl?.removeEventListener("click", this._handleToolbarClick);
    this._editToolbarEl?.removeEventListener("click", this._handleToolbarClick);
    this._cornerToolbarEl?.removeEventListener("click", this._handleToolbarClick);
    this._bottomToolbarEl?.removeEventListener("click", this._handleToolbarClick);
    this._bottomToolbarEl?.removeEventListener("pointerover", this._handleBottomToolbarPointerEnter);
    this._bottomToolbarEl?.removeEventListener("pointerout", this._handleBottomToolbarPointerLeave);
    this._captureMenuEl?.removeEventListener("click", this._handleCaptureMenuClick);
    this._unsubscribeSelection?.();
    this._unsubscribeSelection = null;
    this._unsubscribeViewport?.();
    this._unsubscribeViewport = null;
    this._unsubscribePanoramaIncomingSync?.();
    this._unsubscribePanoramaIncomingSync = null;
    this._unsubscribeLocale?.();
    this._unsubscribeLocale = null;
    window.removeEventListener("resize", this._handleWindowResize);
    window.removeEventListener("pointerdown", this._handleGlobalPointerDown, true);
    window.removeEventListener("keydown", this._handleWindowKeyDown, true);
    window.removeEventListener("keyup", this._handleWindowKeyUp, true);
    window.removeEventListener("blur", this._handleWindowBlur);
    window.removeEventListener("shortcuts-updated", this._handleShortcutsUpdated);
    window.removeEventListener("panorama-scene:camera-shortcut", this._handleCameraShortcutEvent);
    window.removeEventListener("panorama-scene:capture-shortcut", this._handleCaptureShortcutEvent);
    this._exitBrowserFullscreen({
      skipSync: true
    });
    if (this._cameraJumpRaf) {
      cancelAnimationFrame(this._cameraJumpRaf);
      this._cameraJumpRaf = 0;
    }
    if (this._pendingCameraJumpReleaseRaf) {
      cancelAnimationFrame(this._pendingCameraJumpReleaseRaf);
      this._pendingCameraJumpReleaseRaf = 0;
    }
    this._pendingCameraJumpCommit = null;
    this._stopCameraTimelinePlayback({
      clearDraft: true
    });
    this._resizeObserver?.disconnect();
    this._interaction?.detach?.();
    this._bridge?.dispose?.();
  }
}
