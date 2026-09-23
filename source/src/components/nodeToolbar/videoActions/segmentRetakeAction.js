import { generateId } from "../../../core/math.js";
import { commit } from "../../../modules/history.js";
import { t } from "../../../i18n/index.js";
import { GENERATION_MANUAL_DISPLAY_SIZE_FIELD } from "../../shared/generationDisplayPolicy.js";
import { SEGMENT_RETAKE_PHASE_EDITING, decorateSegmentRetakeParameterNodeData } from "../../../modules/videoRetake/segmentRetakeModelPolicy.js";
import { getSegmentRetakePreferredModelId } from "../../../modules/videoRetake/segmentRetakeModelPreference.js";
import { getModelManifest } from "../../../manifests/index.js";
function text(_0xb38f17, _0x2ef8e9 = {}) {
  return t("segmentRetake." + _0xb38f17, _0x2ef8e9);
}
function pickSourceMediaKey(_0x2530c4 = {}, _0xf85679 = {}) {
  return String(_0xf85679.localPath || _0xf85679.videoUrl || _0xf85679.src || _0x2530c4.localPath || _0x2530c4.videoUrl || _0x2530c4.src || "").trim();
}
export function bindVideoSegmentRetakeAction(_0x450f15) {
  const {
    toolbarEl: toolbarEl,
    nodeData: nodeData,
    store: store,
    calcSafeSpawnPosNearNode: calcSafeSpawnPosNearNode,
    getAIGenerationNodeSize: getAIGenerationNodeSize,
    _getCurrentVideoSource: _getCurrentVideoSource,
    _getCurrentVideoUrl: _getCurrentVideoUrl,
    _getCurrentVideoPlaybackUrl: _getCurrentVideoPlaybackUrl,
    _getCurrentVideoLocalPath: _getCurrentVideoLocalPath,
    _resolveCurrentVideoDurationSec: _resolveCurrentVideoDurationSec,
    closeToolbarMoreMenu: closeToolbarMoreMenu
  } = _0x450f15;
  const element_1edb72 = toolbarEl.querySelector(".act-segment-retake");
  if (!element_1edb72) {
    return () => {};
  }
  let _0x59829a = false;
  const _0x371c2d = async event_20ba58 => {
    event_20ba58.preventDefault();
    event_20ba58.stopPropagation();
    if (_0x59829a) {
      return;
    }
    _0x59829a = true;
    element_1edb72.disabled = true;
    element_1edb72.setAttribute("aria-busy", "true");
    closeToolbarMoreMenu?.();
    try {
      const {
        node: node,
        item: item
      } = _getCurrentVideoSource();
      const _0x3470ac = String(_getCurrentVideoPlaybackUrl?.() || "").trim();
      const _0x2302f8 = String(_getCurrentVideoUrl?.() || "").trim() || _0x3470ac;
      const _0x5fc699 = String(_getCurrentVideoLocalPath?.() || "").trim();
      if (!node || !_0x2302f8) {
        window.showToast?.(text("errors.invalidSource"), "error");
        return;
      }
      const _0x1556e9 = Number(await _resolveCurrentVideoDurationSec?.(_0x3470ac || _0x2302f8));
      if (!Number.isFinite(_0x1556e9) || _0x1556e9 < 4) {
        window.showToast?.(text("errors.durationTooShort"), "warn");
        return;
      }
      const state = store.getState();
      const _0x4fb3cd = state.nodes?.[node.id] || node;
      const _0x39a533 = Number(item?.videoWidth || _0x4fb3cd.width) || 512;
      const _0x16bd89 = Number(item?.videoHeight || _0x4fb3cd.height) || 288;
      const aIGenerationNodeSize = getAIGenerationNodeSize(_0x39a533, _0x16bd89);
      const _0x2fee2c = Math.max(560, aIGenerationNodeSize.width);
      const _0x6f1efa = Math.max(1, Math.round(aIGenerationNodeSize.height * (_0x2fee2c / Math.max(1, aIGenerationNodeSize.width))));
      const _0x479ada = calcSafeSpawnPosNearNode(state.nodes || {}, _0x4fb3cd, _0x2fee2c, _0x6f1efa);
      const id = generateId("ai-video-retake");
      const sourceMediaKey = pickSourceMediaKey(_0x4fb3cd, item);
      const _0x219ac0 = Math.min(30, _0x1556e9);
      const segmentRetakePreferredModelId = getSegmentRetakePreferredModelId();
      const modelManifest = getModelManifest(segmentRetakePreferredModelId);
      const _0x401108 = decorateSegmentRetakeParameterNodeData({
        id: id,
        type: "ai-video",
        x: _0x479ada.x,
        y: _0x479ada.y,
        width: _0x2fee2c,
        height: _0x6f1efa,
        fixedSize: true,
        needsAutoResize: false,
        [GENERATION_MANUAL_DISPLAY_SIZE_FIELD]: true,
        name: text("nodeName"),
        model: segmentRetakePreferredModelId,
        provider: modelManifest?.provider || "apimart",
        aspectRatio: "adaptive",
        resolution: "720p",
        duration: -1,
        prompt: "",
        generationParams: {
          aspectRatio: "adaptive",
          duration: -1,
          resolution: "720p",
          omniReferenceTaskType: "edit"
        },
        segmentRetake: {
          version: 1,
          phase: SEGMENT_RETAKE_PHASE_EDITING,
          sourceNodeId: _0x4fb3cd.id,
          sourceMediaKey: sourceMediaKey,
          sourceUrl: _0x2302f8,
          sourceLocalPath: _0x5fc699,
          sourceDurationSec: _0x1556e9,
          range: {
            startSec: 0,
            endSec: _0x219ac0,
            durationSec: _0x219ac0
          },
          annotations: []
        }
      });
      store.batch(() => {
        store.addNode(_0x401108);
        store.addEdge({
          id: generateId("edge-retake-video"),
          sourceId: _0x4fb3cd.id,
          targetId: id,
          refSlot: "referenceVideo",
          sourceMediaKey: sourceMediaKey
        });
        store.setSelectedNodes([id]);
      });
      commit();
      window._triggerLocalCacheSave?.();
      window.v2FocusOnNode?.(id, 100, 500, 1.5);
    } catch (error_48c0f2) {
      window.showToast?.(error_48c0f2?.message || text("errors.createFailed"), "error");
    } finally {
      _0x59829a = false;
      if (element_1edb72.isConnected) {
        element_1edb72.disabled = false;
        element_1edb72.removeAttribute("aria-busy");
      }
    }
  };
  element_1edb72.addEventListener("click", _0x371c2d);
  return () => element_1edb72.removeEventListener("click", _0x371c2d);
}
