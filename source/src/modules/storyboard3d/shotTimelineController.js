import { STORYBOARD_3D_OBJECT_ANIMATION_PROPERTIES, getStoryboard3DObjectAnimationTrack, normalizeStoryboard3DShotAnimation, removeStoryboard3DAnimationKeyframe, sampleStoryboard3DShotAnimation, updateStoryboard3DShotAnimationSettings, upsertStoryboard3DCameraKeyframe, upsertStoryboard3DObjectKeyframe } from "./shotAnimation.js";
import { syncStoryboard3DCameraObjectFromShot } from "./projectModel.js";
import { DirectorTimelinePanel } from "./directorTimelinePanel.js";
import { TimelineKeyframeDrag } from "./timelineKeyframeDrag.js";
import { DirectorCameraPathController } from "./directorCameraPathController.js";
import { DirectorTimelineEditing } from "./directorTimelineEditing.js";
import { renderDirectorCameraKeyEditor } from "./directorCameraKeyEditor.js";
import { DirectorClipTimeline } from "./directorClipTimeline.js";
import { DirectorMultiView } from "./directorMultiView.js";
const PROPERTY_LABELS = Object.freeze({
  position: "位置",
  rotation: "旋转",
  scale: "缩放"
});
const TOOL_PROPERTIES = Object.freeze({
  move: "position",
  rotate: "rotation",
  scale: "scale"
});
function escapeHtml(_0x7d9be9) {
  return String(_0x7d9be9 ?? "").replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;").replace(/'/g, "&#39;");
}
function clamp(_0x2b7baa, _0xb73133, _0x23f45f) {
  return Math.min(_0x23f45f, Math.max(_0xb73133, Number(_0x2b7baa) || 0));
}
function getSceneContext(_0x1d4e1b) {
  const _0x3bf8f1 = Array.isArray(_0x1d4e1b?.scenes) ? _0x1d4e1b.scenes : [];
  const _0x3ab8ff = _0x3bf8f1.find(_0x49a730 => _0x49a730.id === _0x1d4e1b?.activeSceneId) || _0x3bf8f1[0] || null;
  const _0x12fd96 = Array.isArray(_0x3ab8ff?.shots) ? _0x3ab8ff.shots : [];
  const _0x149257 = _0x12fd96.find(_0x1a63b4 => _0x1a63b4.id === _0x3ab8ff?.activeShotId) || _0x12fd96[0] || null;
  return {
    scene: _0x3ab8ff,
    shot: _0x149257
  };
}
function createObjectTransforms(_0xc0c792) {
  return Object.fromEntries((_0xc0c792?.objects || []).map(_0x567795 => [_0x567795.id, _0x567795.transform]));
}
function cloneCameraState(_0x53803d) {
  return {
    ..._0x53803d,
    position: [..._0x53803d.position],
    target: [..._0x53803d.target]
  };
}
function normalizeAnimation(_0x3b669f, _0x48599c) {
  return normalizeStoryboard3DShotAnimation(_0x48599c?.animation, {
    camera: _0x48599c?.camera,
    objectIds: new Set((_0x3b669f?.objects || []).map(_0x2f6d48 => _0x2f6d48.id)),
    objectTransforms: createObjectTransforms(_0x3b669f)
  });
}
function getKeyframeCount(_0x332c8b) {
  return _0x332c8b.cameraKeyframes.length + _0x332c8b.objectTracks.reduce((_0x52dd2f, _0x3597a4) => _0x52dd2f + STORYBOARD_3D_OBJECT_ANIMATION_PROPERTIES.reduce((_0x12b5ae, _0xbb447b) => _0x12b5ae + _0x3597a4[_0xbb447b + "Keyframes"].length, 0), 0);
}
function formatFrameTime(_0x3540f4, _0x25f89e) {
  return Math.round(_0x3540f4 * _0x25f89e) + "f";
}
function renderKeyframes(_0x137c5f, _0x32faf1, _0x476f59 = {}) {
  return _0x137c5f.map(_0x11d2b3 => {
    const _0x2bf016 = _0x32faf1.duration > 0 ? _0x11d2b3.time / _0x32faf1.duration * 100 : 0;
    const _0xe09534 = _0x476f59.keyframeId === _0x11d2b3.id;
    return "<button type=\"button\" class=\"storyboard-3d-timeline-keyframe " + (_0xe09534 ? "is-selected" : "") + "\" style=\"--storyboard-3d-keyframe-position:" + _0x2bf016 + "%\" data-storyboard-3d-action=\"timeline-select-keyframe\" data-keyframe-id=\"" + escapeHtml(_0x11d2b3.id) + "\" data-keyframe-type=\"" + escapeHtml(_0x476f59.type || "") + "\" data-object-id=\"" + escapeHtml(_0x476f59.objectId || "") + "\" data-property=\"" + escapeHtml(_0x476f59.property || "") + "\" data-keyframe-time=\"" + _0x11d2b3.time + "\" aria-label=\"关键帧 " + _0x11d2b3.time.toFixed(2) + " 秒，第 " + formatFrameTime(_0x11d2b3.time, _0x32faf1.fps) + "\" title=\"" + _0x11d2b3.time.toFixed(2) + "s · " + formatFrameTime(_0x11d2b3.time, _0x32faf1.fps) + "\"></button>";
  }).join("");
}
function renderPropertyLinks(_0x2dcd01, _0x5c4ade) {
  return STORYBOARD_3D_OBJECT_ANIMATION_PROPERTIES.map(_0x2e12e1 => "<button type=\"button\" class=\"storyboard-3d-timeline-property-link " + (_0x5c4ade === _0x2e12e1 ? "is-active" : "") + "\" data-storyboard-3d-action=\"timeline-set-object-property\" data-object-id=\"" + escapeHtml(_0x2dcd01) + "\" data-property=\"" + _0x2e12e1 + "\">" + PROPERTY_LABELS[_0x2e12e1] + "</button>").join("<span aria-hidden=\"true\">/</span>");
}
function renderAddKeyframeButton({
  action: _0x24b6c2,
  label: _0x344631,
  objectId = "",
  property = ""
}) {
  return "<button type=\"button\" class=\"storyboard-3d-timeline-row-add\" data-storyboard-3d-action=\"" + _0x24b6c2 + "\" data-object-id=\"" + escapeHtml(objectId) + "\" data-property=\"" + escapeHtml(property) + "\" aria-label=\"为" + escapeHtml(_0x344631) + "添加关键帧\" title=\"为" + escapeHtml(_0x344631) + "添加关键帧\">+</button>";
}
function renderTimelineLane({
  animation: _0x3b5372,
  keyframes: _0x160316,
  selection: _0x1267cb,
  className = "",
  label: _0x595a6e
}) {
  return "<div class=\"storyboard-3d-timeline-lane " + className + "\" data-timeline-lane-label=\"" + escapeHtml(_0x595a6e || "") + "\">\n    <span class=\"storyboard-3d-timeline-lane-line\" aria-hidden=\"true\"></span>\n    " + renderKeyframes(_0x160316, _0x3b5372, _0x1267cb) + "\n  </div>";
}
function renderCameraTrack(_0x378dc9, _0x22f5c5) {
  return "<div class=\"storyboard-3d-timeline-row is-camera\">\n    <div class=\"storyboard-3d-timeline-track-label\">\n      <div><strong>摄像机</strong><small>位置 / 目标 / 焦距</small></div>\n      " + renderAddKeyframeButton({
    action: "timeline-add-camera-keyframe",
    label: "摄像机"
  }) + "\n    </div>\n    " + renderTimelineLane({
    animation: _0x378dc9,
    keyframes: _0x378dc9.cameraKeyframes,
    selection: {
      ..._0x22f5c5,
      type: "camera"
    },
    className: "is-camera",
    label: "摄像机"
  }) + "\n  </div>";
}
function renderObjectTrack({
  object: _0x567174,
  animation: _0x1ec753,
  activeProperty: _0x3b8595,
  expanded: _0x56215f,
  selected: _0x141a57,
  selectedKeyframe: _0x441c56
}) {
  const storyboard3DObjectAnimationTrack = getStoryboard3DObjectAnimationTrack(_0x1ec753, _0x567174.id) || {
    positionKeyframes: [],
    rotationKeyframes: [],
    scaleKeyframes: []
  };
  const _0x121c9c = _0x567174.name + " · " + PROPERTY_LABELS[_0x3b8595];
  const _0x36c962 = "<div class=\"storyboard-3d-timeline-object-summary " + (_0x141a57 ? "is-selected" : "") + "\">\n    <button type=\"button\" class=\"storyboard-3d-timeline-disclosure " + (_0x56215f ? "is-expanded" : "") + "\" data-storyboard-3d-action=\"timeline-toggle-object\" data-object-id=\"" + escapeHtml(_0x567174.id) + "\" aria-label=\"" + (_0x56215f ? "折叠" : "展开") + escapeHtml(_0x567174.name) + "轨道\" aria-expanded=\"" + _0x56215f + "\">" + (_0x56215f ? "折叠" : "展开") + "</button>\n    <div><strong>" + escapeHtml(_0x567174.name) + "</strong><span>" + renderPropertyLinks(_0x567174.id, _0x3b8595) + "</span></div>\n    " + (_0x56215f ? "" : renderAddKeyframeButton({
    action: "timeline-add-object-keyframe",
    label: _0x121c9c,
    objectId: _0x567174.id,
    property: _0x3b8595
  })) + "\n  </div>";
  if (!_0x56215f) {
    return "<div class=\"storyboard-3d-timeline-row is-object is-" + _0x3b8595 + " " + (_0x141a57 ? "is-selected" : "") + "\">\n      " + _0x36c962 + "\n      " + renderTimelineLane({
      animation: _0x1ec753,
      keyframes: storyboard3DObjectAnimationTrack[_0x3b8595 + "Keyframes"],
      selection: {
        ..._0x441c56,
        type: "object",
        objectId: _0x567174.id,
        property: _0x3b8595
      },
      className: "is-" + _0x3b8595,
      label: _0x121c9c
    }) + "\n    </div>";
  }
  const _0x39bc10 = STORYBOARD_3D_OBJECT_ANIMATION_PROPERTIES.map(_0x4574b5 => "<div class=\"storyboard-3d-timeline-row is-object-property is-" + _0x4574b5 + "\">\n      <div class=\"storyboard-3d-timeline-property-label\"><span aria-hidden=\"true\"></span>" + PROPERTY_LABELS[_0x4574b5] + renderAddKeyframeButton({
    action: "timeline-add-object-keyframe",
    label: _0x567174.name + " · " + PROPERTY_LABELS[_0x4574b5],
    objectId: _0x567174.id,
    property: _0x4574b5
  }) + "</div>\n      " + renderTimelineLane({
    animation: _0x1ec753,
    keyframes: storyboard3DObjectAnimationTrack[_0x4574b5 + "Keyframes"],
    selection: {
      ..._0x441c56,
      type: "object",
      objectId: _0x567174.id,
      property: _0x4574b5
    },
    className: "is-" + _0x4574b5,
    label: _0x567174.name + " · " + PROPERTY_LABELS[_0x4574b5]
  }) + "\n    </div>").join("");
  return "<div class=\"storyboard-3d-timeline-object-group " + (_0x141a57 ? "is-selected" : "") + "\">\n    <div class=\"storyboard-3d-timeline-row is-object-summary\">" + _0x36c962 + "<div class=\"storyboard-3d-timeline-lane is-summary\"></div></div>\n    " + _0x39bc10 + "\n  </div>";
}
function renderRuler(_0x518f7c, _0x9d3655) {
  const _0x30fc10 = 6;
  const _0x266517 = Array.from({
    length: _0x30fc10 + 1
  }, (_0x2ef051, _0x1d2389) => {
    const _0x3af09e = _0x518f7c.duration * _0x1d2389 / _0x30fc10;
    return "<span style=\"--storyboard-3d-tick-position:" + _0x1d2389 / _0x30fc10 * 100 + "%\"><strong>" + _0x3af09e.toFixed(_0x3af09e % 1 === 0 ? 0 : 1) + "s</strong><small>" + formatFrameTime(_0x3af09e, _0x518f7c.fps) + "</small></span>";
  }).join("");
  return "<div class=\"storyboard-3d-timeline-row is-ruler\">\n    <div class=\"storyboard-3d-timeline-ruler-label\">轨道</div>\n    <div class=\"storyboard-3d-timeline-ruler\">\n      " + _0x266517 + "\n      <input type=\"range\" min=\"0\" max=\"" + _0x518f7c.duration + "\" step=\"" + 1 / _0x518f7c.fps + "\" value=\"" + _0x9d3655 + "\" data-storyboard-3d-timeline-scrubber aria-label=\"镜头动画播放头\">\n    </div>\n  </div>";
}
function findSelectedKeyframe(_0x1db730, _0x5babfe) {
  if (!_0x5babfe?.keyframeId) {
    return null;
  }
  if (_0x5babfe.type === "camera") {
    const _0x238f48 = _0x1db730.cameraKeyframes.find(_0x58699f => _0x58699f.id === _0x5babfe.keyframeId);
    if (_0x238f48) {
      return {
        ..._0x5babfe,
        keyframe: _0x238f48
      };
    } else {
      return null;
    }
  }
  const _0x6f7c84 = _0x1db730.objectTracks.find(_0x2d9547 => _0x2d9547.objectId === _0x5babfe.objectId);
  const _0x1a0e33 = _0x6f7c84?.[_0x5babfe.property + "Keyframes"]?.find(_0x2b0291 => _0x2b0291.id === _0x5babfe.keyframeId);
  if (_0x1a0e33) {
    return {
      ..._0x5babfe,
      keyframe: _0x1a0e33
    };
  } else {
    return null;
  }
}
function renderSelectedKeyframeEditor(_0x358af1, _0x55128a, _0x80c52e) {
  const selectedKeyframe = findSelectedKeyframe(_0x358af1, _0x55128a);
  if (!selectedKeyframe) {
    return "<footer class=\"storyboard-3d-timeline-key-editor is-empty\"><span>选择关键帧后可编辑数值与缓动</span></footer>";
  }
  const {
    keyframe: keyframe
  } = selectedKeyframe;
  const _0x187299 = "<label class=\"storyboard-3d-timeline-easing\">时间 / 秒<input type=\"number\" min=\"0\" max=\"3600\" step=\"" + 1 / _0x358af1.fps + "\" value=\"" + keyframe.time + "\" data-storyboard-3d-timeline-key-time></label><button type=\"button\" data-storyboard-3d-action=\"timeline-copy-keyframe\">复制到播放头</button>";
  const _0x34c1e1 = _0x80c52e?.objects?.find(_0x3f6860 => _0x3f6860.id === selectedKeyframe.objectId);
  if (selectedKeyframe.type === "camera") {
    return "<footer class=\"storyboard-3d-timeline-key-editor\">\n      <strong>摄像机关键帧</strong><span>" + keyframe.time.toFixed(2) + "s · " + formatFrameTime(keyframe.time, _0x358af1.fps) + "</span>\n      <span>焦距 " + Number(keyframe.camera.focalLength).toFixed(1) + "mm</span>\n      " + renderDirectorCameraKeyEditor(keyframe) + "\n      " + _0x187299 + "\n      <button type=\"button\" data-storyboard-3d-action=\"timeline-delete-keyframe\">删除关键帧</button>\n    </footer>";
  }
  const _0x24fa2b = selectedKeyframe.property === "rotation";
  return "<footer class=\"storyboard-3d-timeline-key-editor\" data-selected-object-id=\"" + escapeHtml(selectedKeyframe.objectId) + "\" data-selected-property=\"" + selectedKeyframe.property + "\">\n    <strong>" + escapeHtml(_0x34c1e1?.name || selectedKeyframe.objectId) + " · " + PROPERTY_LABELS[selectedKeyframe.property] + "</strong>\n    <span>" + keyframe.time.toFixed(2) + "s · " + formatFrameTime(keyframe.time, _0x358af1.fps) + "</span>\n    " + _0x187299 + "\n    <div class=\"storyboard-3d-timeline-key-values\">" + ["X", "Y", "Z"].map((_0x3d7094, _0xb2d1b2) => "<label><span>" + _0x3d7094 + (_0x24fa2b ? "°" : "") + "</span><input type=\"number\" step=\"" + (_0x24fa2b ? "1" : "0.01") + "\" value=\"" + (_0x24fa2b ? Number(keyframe.value[_0xb2d1b2]) * 180 / Math.PI : Number(keyframe.value[_0xb2d1b2])).toFixed(_0x24fa2b ? 1 : 2) + "\" data-storyboard-3d-timeline-key-value=\"" + _0xb2d1b2 + "\"></label>").join("") + "</div>\n    <label class=\"storyboard-3d-timeline-easing\"><span>缓动</span><select data-storyboard-3d-timeline-key-easing>" + [["linear", "线性"], ["ease-in", "渐入"], ["ease-out", "渐出"], ["ease-in-out", "渐入渐出"]].map(([_0x1fff70, _0x5215de]) => "<option value=\"" + _0x1fff70 + "\" " + (keyframe.easing === _0x1fff70 ? "selected" : "") + ">" + _0x5215de + "</option>").join("") + "</select></label>\n    <button type=\"button\" data-storyboard-3d-action=\"timeline-delete-keyframe\">删除关键帧</button>\n  </footer>";
}
export function renderStoryboard3DShotTimeline({
  scene: _0x28c0f8,
  shot: _0x12c679,
  selectedObjectIds = [],
  activeTool = "select",
  currentTime = 0,
  playing = false,
  autoKey = false,
  expandedObjectIds = new Set(),
  activeProperties = new Map(),
  selectedKeyframe = null,
  directorPanel = "",
  editingToolbar = "",
  clipTracks = ""
} = {}) {
  if (!_0x28c0f8 || !_0x12c679) {
    return "";
  }
  const animation = normalizeAnimation(_0x28c0f8, _0x12c679);
  const _0x300e61 = clamp(currentTime, 0, animation.duration);
  const _0x1c79e6 = selectedObjectIds.at(-1) || "";
  const _0x231696 = (_0x28c0f8.objects || []).filter(_0x194932 => _0x194932.visible !== false && _0x194932.type !== "group" && _0x194932.type !== "camera");
  const _0x49ed14 = _0x231696.map(_0xca221 => renderObjectTrack({
    object: _0xca221,
    animation: animation,
    activeProperty: activeProperties.get(_0xca221.id) || TOOL_PROPERTIES[activeTool] || "position",
    expanded: expandedObjectIds.has(_0xca221.id),
    selected: _0xca221.id === _0x1c79e6,
    selectedKeyframe: selectedKeyframe
  })).join("");
  const _0x1c0833 = animation.duration > 0 ? _0x300e61 / animation.duration * 100 : 0;
  const _0x51f4b1 = Math.round(animation.duration * animation.fps);
  return "<section class=\"storyboard-3d-shot-timeline " + (playing ? "is-playing" : "") + "\" data-storyboard-3d-shot-timeline data-shot-id=\"" + escapeHtml(_0x12c679.id) + "\" style=\"--storyboard-3d-playhead-position:" + _0x1c0833 + "%\">\n    <header class=\"storyboard-3d-timeline-toolbar\">\n      <div class=\"storyboard-3d-timeline-playback\">\n        <button type=\"button\" data-storyboard-3d-action=\"timeline-go-start\">首帧</button>\n        <button type=\"button\" class=\"storyboard-3d-timeline-play\" data-storyboard-3d-action=\"timeline-toggle-play\">" + (playing ? "暂停" : "播放") + "</button>\n        <button type=\"button\" data-storyboard-3d-action=\"timeline-go-end\">末帧</button>\n      </div>\n      <output data-storyboard-3d-timeline-frame>" + Math.round(_0x300e61 * animation.fps) + "f</output><span>/ " + _0x51f4b1 + "f</span>\n      <label><span>时长</span><input type=\"number\" min=\"0.1\" max=\"3600\" step=\"0.5\" value=\"" + animation.duration + "\" data-storyboard-3d-timeline-setting=\"duration\"></label>\n      <label><span>FPS</span><select data-storyboard-3d-timeline-setting=\"fps\">" + [12, 24, 25, 30, 50, 60].map(_0x32ba51 => "<option value=\"" + _0x32ba51 + "\" " + (animation.fps === _0x32ba51 ? "selected" : "") + ">" + _0x32ba51 + "</option>").join("") + "</select></label>\n      <label class=\"storyboard-3d-timeline-auto-key\"><input type=\"checkbox\" data-storyboard-3d-timeline-auto-key " + (autoKey ? "checked" : "") + "><span>自动 K 帧</span></label>\n      <label><input type=\"checkbox\" data-storyboard-3d-timeline-setting=\"loop\" " + (animation.loop ? "checked" : "") + ">循环</label>\n      <button type=\"button\" data-storyboard-3d-action=\"timeline-director-toggle\" aria-expanded=\"" + Boolean(directorPanel) + "\">导演编排</button>\n      <strong>当前镜头独立时间轴 · " + escapeHtml(_0x12c679.name) + "</strong>\n      <small>" + getKeyframeCount(animation) + " 个关键帧</small>\n    </header>\n    <div class=\"storyboard-3d-timeline-grid\">" + editingToolbar + "\n      " + directorPanel + "\n      <div class=\"storyboard-3d-timeline-tracks\">\n      " + renderRuler(animation, _0x300e61) + "\n      " + renderCameraTrack(animation, selectedKeyframe) + "\n      " + clipTracks + "\n      " + (_0x49ed14 || "<div class=\"storyboard-3d-timeline-empty\">选择或添加模型后即可创建变换关键帧</div>") + "\n      <div class=\"storyboard-3d-timeline-playhead\" aria-hidden=\"true\"><span></span></div>\n      </div>\n    </div>\n    " + renderSelectedKeyframeEditor(animation, selectedKeyframe, _0x28c0f8) + "\n  </section>";
}
export class Storyboard3DShotTimelineController {
  constructor({
    windowObject = globalThis.window,
    getProject: _0x5ea942,
    getEditorState: _0x444075,
    getRoot: _0x303c4a,
    getRuntime: _0x120e89,
    getBinaryAssetRepository: _0x203e30,
    getImportedModel: _0x215189,
    importProject: _0x8c35be,
    sendResults: _0x39ff2f,
    getGenerationContext: _0x9fc8f3,
    requestGeneration: _0x40aede,
    readCurrentCamera: _0xa97e2f,
    previewSample: _0x494925,
    clearPreview: _0x4fc2f1,
    commitMutation: _0x1fb938,
    requestRender: _0x44d9d8,
    expandDirectorPanel: _0x4eaa03,
    setMessage: _0x17ef2e
  } = {}) {
    this.window = windowObject;
    this.getProject = _0x5ea942;
    this.getEditorState = _0x444075;
    this.getRoot = _0x303c4a;
    this.getRuntime = _0x120e89;
    this.getBinaryAssetRepository = _0x203e30;
    this.getImportedModel = _0x215189;
    this.importProject = _0x8c35be;
    this.sendResults = _0x39ff2f;
    this.getGenerationContext = _0x9fc8f3;
    this.requestGeneration = _0x40aede;
    this.readCurrentCamera = _0xa97e2f;
    this.previewSample = _0x494925;
    this.clearPreview = _0x4fc2f1;
    this.commitMutation = _0x1fb938;
    this.requestRender = _0x44d9d8;
    this.expandDirectorPanel = _0x4eaa03;
    this.setMessage = _0x17ef2e;
    this.currentTimes = new Map();
    this.activeProperties = new Map();
    this.expandedObjectIds = new Set();
    this.selectedKeyframe = null;
    this.drawerOpen = false;
    this.autoKey = false;
    this.playing = false;
    this.playbackFrame = null;
    this.playbackStartedAt = 0;
    this.playbackStartTime = 0;
    this.activeShotId = "";
    this.hasPreview = false;
    this.directorPanel = new DirectorTimelinePanel(this);
    this.cameraPath = new DirectorCameraPathController(this);
    this.editing = new DirectorTimelineEditing(this);
    this.clips = new DirectorClipTimeline(this);
    this.multiView = new DirectorMultiView(this);
    this.keyframeDrag = new TimelineKeyframeDrag(this);
  }
  _context() {
    const _0x453892 = this.getProject?.();
    const {
      scene: scene,
      shot: shot
    } = getSceneContext(_0x453892);
    const _0x46c10f = this.getEditorState?.() || {};
    return {
      project: _0x453892,
      scene: scene,
      shot: shot,
      editorState: _0x46c10f
    };
  }
  _timeForShot(_0x5c2a02) {
    const storyboard3DShotAnimation = normalizeStoryboard3DShotAnimation(_0x5c2a02?.animation, {
      camera: _0x5c2a02?.camera
    });
    return clamp(this.currentTimes.get(_0x5c2a02?.id) || 0, 0, storyboard3DShotAnimation.duration);
  }
  _setTime(_0x1595b7, _0x30e246) {
    if (!_0x1595b7?.id) {
      return 0;
    }
    const storyboard3DShotAnimation = normalizeStoryboard3DShotAnimation(_0x1595b7.animation, {
      camera: _0x1595b7.camera
    });
    const _0x27fc42 = clamp(_0x30e246, 0, storyboard3DShotAnimation.duration);
    this.currentTimes.set(_0x1595b7.id, _0x27fc42);
    return _0x27fc42;
  }
  _syncShot(_0x146339) {
    const id = _0x146339?.id || "";
    if (id === this.activeShotId) {
      return;
    }
    if (this.cameraPath.active) {
      this.cameraPath.stop();
    }
    this.stopPlayback({
      render: false,
      clear: true
    });
    this.activeShotId = id;
    this.selectedKeyframe = null;
    this.hasPreview = false;
  }
  render() {
    this.keyframeDrag.bind();
    const {
      scene: scene,
      shot: shot,
      editorState: editorState
    } = this._context();
    if (!scene || !shot) {
      return "";
    }
    this._syncShot(shot);
    return renderStoryboard3DShotTimeline({
      scene: scene,
      shot: shot,
      selectedObjectIds: editorState.selectedObjectIds || [],
      activeTool: editorState.activeTool,
      currentTime: this._timeForShot(shot),
      playing: this.playing,
      autoKey: this.autoKey,
      expandedObjectIds: this.expandedObjectIds,
      activeProperties: this.activeProperties,
      selectedKeyframe: this.selectedKeyframe,
      directorPanel: this.directorPanel.render(),
      editingToolbar: this.editing.render(),
      clipTracks: this.clips.render(normalizeAnimation(scene, shot))
    });
  }
  _mutateAnimation(_0x55f514, _0x138190, _0x1769a5) {
    this.commitMutation?.({
      type: _0x55f514,
      label: _0x138190,
      mutate: _0x1ec02b => {
        const {
          scene: scene,
          shot: shot
        } = getSceneContext(_0x1ec02b);
        if (!scene || !shot) {
          return _0x1ec02b;
        }
        shot.animation = _0x1769a5(normalizeAnimation(scene, shot), {
          scene: scene,
          shot: shot
        });
        const _0x36239a = shot.animation.cameraKeyframes[0];
        if (_0x36239a?.camera) {
          shot.camera = cloneCameraState(_0x36239a.camera);
          syncStoryboard3DCameraObjectFromShot(scene, shot);
        }
        shot.updatedAt = Date.now();
        return _0x1ec02b;
      }
    });
  }
  _sampleAt(_0x48e467) {
    const {
      scene: scene,
      shot: shot
    } = this._context();
    if (!scene || !shot) {
      return null;
    }
    const _0x1989e9 = this._setTime(shot, _0x48e467);
    const _0x31125d = sampleStoryboard3DShotAnimation(shot.animation, _0x1989e9, {
      camera: shot.camera,
      objectTransforms: createObjectTransforms(scene),
      objects: scene.objects
    });
    this.hasPreview = true;
    if (!this.cameraPath.preview(_0x31125d)) {
      this.previewSample?.(_0x31125d);
    }
    this._syncDisplay(_0x1989e9, shot);
    return _0x31125d;
  }
  _syncDisplay(_0x34a9d3, _0x1fa9d8) {
    const _0xe710bd = this.getRoot?.();
    const element_351380 = _0xe710bd?.querySelector?.("[data-storyboard-3d-shot-timeline]");
    if (!element_351380 || element_351380.dataset.shotId !== _0x1fa9d8?.id) {
      return;
    }
    const storyboard3DShotAnimation = normalizeStoryboard3DShotAnimation(_0x1fa9d8.animation, {
      camera: _0x1fa9d8.camera
    });
    const _0x4ff443 = storyboard3DShotAnimation.duration > 0 ? _0x34a9d3 / storyboard3DShotAnimation.duration * 100 : 0;
    element_351380.style.setProperty("--storyboard-3d-playhead-position", _0x4ff443 + "%");
    const _0x237741 = element_351380.querySelector?.("[data-storyboard-3d-timeline-frame]");
    if (_0x237741) {
      _0x237741.textContent = Math.round(_0x34a9d3 * storyboard3DShotAnimation.fps) + "f";
    }
    const _0x22e82d = element_351380.querySelector?.("[data-storyboard-3d-timeline-scrubber]");
    if (_0x22e82d) {
      _0x22e82d.value = String(_0x34a9d3);
    }
  }
  _schedulePlayback() {
    const _0x66201b = this.window?.requestAnimationFrame?.bind(this.window) || globalThis.requestAnimationFrame?.bind(globalThis);
    if (!_0x66201b || !this.playing) {
      return;
    }
    this.playbackFrame = _0x66201b(_0x1407a3 => {
      if (!this.playing) {
        return;
      }
      const {
        shot: shot
      } = this._context();
      if (!shot) {
        return this.stopPlayback();
      }
      const storyboard3DShotAnimation = normalizeStoryboard3DShotAnimation(shot.animation, {
        camera: shot.camera
      });
      const _0x24755c = Math.max(0, (_0x1407a3 - this.playbackStartedAt) / 1000);
      let _0x178b03 = this.playbackStartTime + _0x24755c * (this.playbackRate || 1);
      if (storyboard3DShotAnimation.loop && storyboard3DShotAnimation.duration > 0) {
        _0x178b03 %= storyboard3DShotAnimation.duration;
      }
      if (!storyboard3DShotAnimation.loop && _0x178b03 >= storyboard3DShotAnimation.duration) {
        this._sampleAt(storyboard3DShotAnimation.duration);
        this.stopPlayback({
          clear: false
        });
        return;
      }
      this._sampleAt(_0x178b03);
      this._schedulePlayback();
    });
  }
  startPlayback() {
    const {
      shot: shot
    } = this._context();
    if (!shot) {
      return false;
    }
    const storyboard3DShotAnimation = normalizeStoryboard3DShotAnimation(shot.animation, {
      camera: shot.camera
    });
    const _0x5db43a = this._timeForShot(shot);
    this.playing = true;
    this.playbackStartTime = _0x5db43a >= storyboard3DShotAnimation.duration ? 0 : _0x5db43a;
    this.currentTimes.set(shot.id, this.playbackStartTime);
    this.playbackStartedAt = this.window?.performance?.now?.() || globalThis.performance?.now?.() || Date.now();
    this.requestRender?.();
    this._sampleAt(this.playbackStartTime);
    this._schedulePlayback();
    return true;
  }
  stopPlayback({
    render = true,
    clear = false
  } = {}) {
    const _0x47f917 = this.window?.cancelAnimationFrame?.bind(this.window) || globalThis.cancelAnimationFrame?.bind(globalThis);
    if (this.playbackFrame != null) {
      _0x47f917?.(this.playbackFrame);
    }
    const playing = this.playing;
    this.playbackFrame = null;
    this.playing = false;
    if (clear) {
      this.hasPreview = false;
      this.clearPreview?.();
    }
    if (render && playing) {
      this.requestRender?.();
    }
  }
  togglePlayback() {
    if (this.playing) {
      this.stopPlayback({
        clear: false
      });
      return true;
    }
    return this.startPlayback();
  }
  _activeProperty(_0x1d64a0, _0x4d8117) {
    return this.activeProperties.get(_0x1d64a0) || TOOL_PROPERTIES[_0x4d8117] || "position";
  }
  isDrawerOpen() {
    return this.drawerOpen;
  }
  _syncDrawerPresentation() {
    const _0xd763ec = this.getRoot?.();
    const element_499137 = _0xd763ec?.querySelector?.(".storyboard-3d-viewport-column");
    const element_4acf84 = _0xd763ec?.querySelector?.(".storyboard-3d-shot-dock");
    const element_c4ec1d = _0xd763ec?.querySelector?.(".storyboard-3d-shot-keyframe-trigger");
    const element_1e001b = _0xd763ec?.querySelector?.(".storyboard-3d-timeline-drawer-handle");
    const element_4c2c96 = _0xd763ec?.querySelector?.(".storyboard-3d-timeline-drawer-content");
    if (!element_499137 || !element_4acf84 || !element_c4ec1d || !element_1e001b || !element_4c2c96) {
      return false;
    }
    const drawerOpen = this.drawerOpen;
    element_499137.classList.toggle("is-timeline-open", drawerOpen);
    element_499137.classList.toggle("is-timeline-collapsed", !drawerOpen);
    element_4acf84.classList.toggle("is-timeline-open", drawerOpen);
    element_4acf84.classList.toggle("is-timeline-collapsed", !drawerOpen);
    element_c4ec1d.classList.toggle("is-active", drawerOpen);
    element_c4ec1d.setAttribute("aria-expanded", String(drawerOpen));
    element_1e001b.classList.toggle("is-open", drawerOpen);
    element_1e001b.setAttribute("aria-expanded", String(drawerOpen));
    const _0x550ea0 = drawerOpen ? "下拉收起关键帧时间轴" : "上拉展开关键帧时间轴";
    element_1e001b.setAttribute("aria-label", _0x550ea0);
    element_4c2c96.setAttribute("aria-hidden", String(!drawerOpen));
    element_4c2c96.inert = !drawerOpen;
    if (drawerOpen) {
      element_4c2c96.removeAttribute("inert");
    } else {
      element_4c2c96.setAttribute("inert", "");
    }
    return true;
  }
  setDrawerOpen(_0x24796f) {
    const _0x559270 = _0x24796f === true;
    if (_0x559270 === this.drawerOpen) {
      return false;
    }
    this.drawerOpen = _0x559270;
    if (!_0x559270) {
      this.directorPanel.mobile.disconnect({
        render: false
      });
      this.multiView.destroy();
      this.cameraPath.stop();
      this.stopPlayback({
        render: false,
        clear: true
      });
    }
    if (!this._syncDrawerPresentation()) {
      this.requestRender?.();
    }
    return true;
  }
  handleClick(_0x1bd511, _0x4bc6d3, _0x158b81) {
    if (!String(_0x1bd511 || "").startsWith("timeline-")) {
      return false;
    }
    if (_0x1bd511 === "timeline-select-keyframe" && this.keyframeDrag.consumeClick(_0x158b81)) {
      return true;
    }
    if (this.editing.handleClick(_0x1bd511, _0x4bc6d3, _0x158b81)) {
      return true;
    }
    if (this.clips.handleClick(_0x1bd511, _0x4bc6d3, _0x158b81)) {
      return true;
    }
    if (this.directorPanel.handleClick(_0x1bd511, _0x4bc6d3, _0x158b81)) {
      return true;
    }
    if (_0x1bd511 === "timeline-toggle-drawer") {
      this.setDrawerOpen(!this.drawerOpen);
      return true;
    }
    const {
      scene: scene,
      shot: shot,
      editorState: editorState
    } = this._context();
    if (!scene || !shot) {
      return true;
    }
    if (_0x1bd511 === "timeline-toggle-play") {
      this.togglePlayback();
      return true;
    }
    if (_0x1bd511 === "timeline-go-start" || _0x1bd511 === "timeline-go-end") {
      this.stopPlayback({
        render: false,
        clear: false
      });
      const animation = normalizeAnimation(scene, shot);
      this._sampleAt(_0x1bd511 === "timeline-go-start" ? 0 : animation.duration);
      this.requestRender?.();
      return true;
    }
    if (_0x1bd511 === "timeline-toggle-object") {
      const objectId = _0x4bc6d3.dataset.objectId;
      if (this.expandedObjectIds.has(objectId)) {
        this.expandedObjectIds.delete(objectId);
      } else {
        this.expandedObjectIds.add(objectId);
      }
      this.requestRender?.();
      return true;
    }
    if (_0x1bd511 === "timeline-set-object-property") {
      const objectId = _0x4bc6d3.dataset.objectId;
      const property = _0x4bc6d3.dataset.property;
      if (STORYBOARD_3D_OBJECT_ANIMATION_PROPERTIES.includes(property)) {
        this.activeProperties.set(objectId, property);
        this.requestRender?.();
      }
      return true;
    }
    if (_0x1bd511 === "timeline-add-camera-keyframe") {
      const _0x54c321 = this.readCurrentCamera?.();
      if (!_0x54c321) {
        this.setMessage?.("当前摄像机状态不可用。");
        return true;
      }
      const _0x1fa0f2 = this._timeForShot(shot);
      this._mutateAnimation("add-camera-keyframe", "Add camera keyframe", _0x30fc2e => upsertStoryboard3DCameraKeyframe(_0x30fc2e, {
        time: _0x1fa0f2,
        camera: _0x54c321
      }));
      this.setMessage?.("已在 " + formatFrameTime(_0x1fa0f2, normalizeAnimation(scene, shot).fps) + " 添加摄像机关键帧。");
      return true;
    }
    if (_0x1bd511 === "timeline-add-object-keyframe") {
      const objectId = _0x4bc6d3.dataset.objectId || editorState.selectedObjectIds?.at(-1);
      const property = _0x4bc6d3.dataset.property || this._activeProperty(objectId, editorState.activeTool);
      const _0x5f4873 = scene.objects.find(_0x5f2988 => _0x5f2988.id === objectId);
      if (!_0x5f4873 || !STORYBOARD_3D_OBJECT_ANIMATION_PROPERTIES.includes(property)) {
        return true;
      }
      const _0x5e527c = this._timeForShot(shot);
      this._mutateAnimation("add-object-keyframe", "Add object keyframe", _0x2efef1 => upsertStoryboard3DObjectKeyframe(_0x2efef1, {
        objectId: objectId,
        property: property,
        time: _0x5e527c,
        transform: _0x5f4873.transform
      }));
      this.setMessage?.("已为“" + _0x5f4873.name + "”的" + PROPERTY_LABELS[property] + "添加关键帧。");
      return true;
    }
    if (_0x1bd511 === "timeline-select-keyframe") {
      this.stopPlayback({
        render: false,
        clear: false
      });
      this.selectedKeyframe = {
        shotId: shot.id,
        type: _0x4bc6d3.dataset.keyframeType,
        objectId: _0x4bc6d3.dataset.objectId || "",
        property: _0x4bc6d3.dataset.property || "",
        keyframeId: _0x4bc6d3.dataset.keyframeId
      };
      this._sampleAt(Number(_0x4bc6d3.dataset.keyframeTime) || 0);
      this.requestRender?.();
      return true;
    }
    if (_0x1bd511 === "timeline-copy-keyframe") {
      const selectedKeyframe = this.selectedKeyframe;
      const _0x2aa041 = this._timeForShot(shot);
      this._mutateAnimation("copy-animation-keyframe", "复制关键帧", _0xa2d98e => {
        const selectedKeyframe2 = findSelectedKeyframe(_0xa2d98e, selectedKeyframe);
        if (!selectedKeyframe2) {
          return _0xa2d98e;
        }
        if (selectedKeyframe.type === "camera") {
          return upsertStoryboard3DCameraKeyframe(_0xa2d98e, {
            ...selectedKeyframe2.keyframe,
            time: _0x2aa041
          });
        } else {
          return upsertStoryboard3DObjectKeyframe(_0xa2d98e, {
            ...selectedKeyframe,
            ...selectedKeyframe2.keyframe,
            time: _0x2aa041
          });
        }
      });
      return true;
    }
    if (_0x1bd511 === "timeline-delete-keyframe") {
      if (!this.selectedKeyframe) {
        return true;
      }
      const _0x1a1497 = {
        ...this.selectedKeyframe
      };
      this._mutateAnimation("delete-animation-keyframe", "Delete animation keyframe", _0x418e8f => removeStoryboard3DAnimationKeyframe(_0x418e8f, _0x1a1497));
      this.selectedKeyframe = null;
      return true;
    }
    return true;
  }
  handleInput(_0xa5183d) {
    if (_0xa5183d.target?.matches?.("[data-storyboard-3d-timeline-scrubber]")) {
      this.stopPlayback({
        render: false,
        clear: false
      });
      this._sampleAt(Number(_0xa5183d.target.value) || 0);
      return true;
    }
    return false;
  }
  handleChange(_0x71cb8f) {
    if (this.editing.handleChange(_0x71cb8f)) {
      return true;
    }
    if (this.directorPanel.handleChange(_0x71cb8f)) {
      return true;
    }
    const {
      scene: scene,
      shot: shot
    } = this._context();
    if (!scene || !shot) {
      return false;
    }
    if (_0x71cb8f.target?.matches?.("[data-storyboard-3d-timeline-auto-key]")) {
      this.autoKey = _0x71cb8f.target.checked === true;
      this.requestRender?.();
      return true;
    }
    if (_0x71cb8f.target?.matches?.("[data-storyboard-3d-timeline-setting]")) {
      const storyboard3dTimelineSetting = _0x71cb8f.target.dataset.storyboard3dTimelineSetting;
      const _0x5f5376 = storyboard3dTimelineSetting === "loop" ? _0x71cb8f.target.checked : Number(_0x71cb8f.target.value);
      this._mutateAnimation("update-animation-settings", "Update animation settings", _0x181381 => updateStoryboard3DShotAnimationSettings(_0x181381, {
        [storyboard3dTimelineSetting]: _0x5f5376
      }));
      return true;
    }
    if (_0x71cb8f.target?.matches?.("[data-storyboard-3d-timeline-key-time]")) {
      const _0x389e8d = Number(_0x71cb8f.target.value);
      if (!Number.isFinite(_0x389e8d)) {
        return true;
      }
      this._mutateAnimation("move-animation-keyframe", "移动关键帧", _0x244bf8 => {
        const selectedKeyframe = findSelectedKeyframe(_0x244bf8, this.selectedKeyframe);
        if (!selectedKeyframe) {
          return _0x244bf8;
        }
        const _0x447191 = Math.max(0, Math.min(3600, Math.round(_0x389e8d * _0x244bf8.fps) / _0x244bf8.fps));
        const _0x3e017a = selectedKeyframe.type === "camera" ? _0x244bf8.cameraKeyframes : _0x244bf8.objectTracks.find(_0x2316e9 => _0x2316e9.objectId === selectedKeyframe.objectId)?.[selectedKeyframe.property + "Keyframes"];
        if (_0x3e017a.some(_0x50620e => _0x50620e.id !== selectedKeyframe.keyframe.id && Math.abs(_0x50620e.time - _0x447191) < 0.5 / _0x244bf8.fps)) {
          this.setMessage?.("该帧已有关键帧，请选择其他时间。");
          return _0x244bf8;
        }
        selectedKeyframe.keyframe.time = _0x447191;
        return normalizeStoryboard3DShotAnimation(_0x244bf8);
      });
      return true;
    }
    if (_0x71cb8f.target?.matches?.("[data-storyboard-3d-timeline-key-value]")) {
      const selectedKeyframe = this.selectedKeyframe;
      if (!selectedKeyframe || selectedKeyframe.type !== "object") {
        return true;
      }
      const _0x34179a = Number(_0x71cb8f.target.dataset.storyboard3dTimelineKeyValue);
      const _0x8404d1 = Number(_0x71cb8f.target.value);
      const _0x10ff1b = selectedKeyframe.property === "rotation" ? _0x8404d1 * Math.PI / 180 : _0x8404d1;
      this._mutateAnimation("update-animation-keyframe", "Update animation keyframe", _0x1439a0 => {
        const _0x3a92b8 = _0x1439a0.objectTracks.find(_0x3be48a => _0x3be48a.objectId === selectedKeyframe.objectId);
        const _0x413412 = _0x3a92b8?.[selectedKeyframe.property + "Keyframes"]?.find(_0x4ccca3 => _0x4ccca3.id === selectedKeyframe.keyframeId);
        if (_0x413412 && _0x34179a >= 0 && _0x34179a < 3 && Number.isFinite(_0x10ff1b)) {
          _0x413412.value[_0x34179a] = _0x10ff1b;
        }
        return normalizeStoryboard3DShotAnimation(_0x1439a0);
      });
      return true;
    }
    if (_0x71cb8f.target?.matches?.("[data-storyboard-3d-timeline-key-easing]")) {
      const selectedKeyframe = this.selectedKeyframe;
      if (!selectedKeyframe || selectedKeyframe.type !== "object") {
        return true;
      }
      const _0x3bef29 = String(_0x71cb8f.target.value || "ease-in-out");
      this._mutateAnimation("update-animation-easing", "Update animation easing", _0x4176c6 => {
        const _0x3f274b = _0x4176c6.objectTracks.find(_0x54d4fa => _0x54d4fa.objectId === selectedKeyframe.objectId);
        const _0x14f781 = _0x3f274b?.[selectedKeyframe.property + "Keyframes"]?.find(_0x111f0f => _0x111f0f.id === selectedKeyframe.keyframeId);
        if (_0x14f781) {
          _0x14f781.easing = _0x3bef29;
        }
        return normalizeStoryboard3DShotAnimation(_0x4176c6);
      });
      return true;
    }
    return false;
  }
  isAutoKeyEnabled() {
    return this.autoKey;
  }
  recordCameraKeyframe(_0x5d9b40) {
    if (!this.autoKey || !_0x5d9b40) {
      return false;
    }
    const {
      shot: shot
    } = this._context();
    if (!shot) {
      return false;
    }
    const _0x585acf = this._timeForShot(shot);
    this._mutateAnimation("auto-key-camera", "Auto key camera", _0x1a41be => upsertStoryboard3DCameraKeyframe(_0x1a41be, {
      time: _0x585acf,
      camera: _0x5d9b40
    }));
    return true;
  }
  recordObjectTransforms(_0x34a81e, _0x48863e) {
    if (!this.autoKey) {
      return false;
    }
    const {
      scene: scene,
      shot: shot
    } = this._context();
    if (!scene || !shot) {
      return false;
    }
    const _0x29190a = TOOL_PROPERTIES[_0x48863e] || "position";
    const _0x431759 = this._timeForShot(shot);
    this._mutateAnimation("auto-key-objects", "Auto key objects", _0x187996 => {
      let _0x5e8376 = _0x187996;
      Object.entries(_0x34a81e || {}).forEach(([_0xf43dce, _0x11e681]) => {
        _0x5e8376 = upsertStoryboard3DObjectKeyframe(_0x5e8376, {
          objectId: _0xf43dce,
          property: _0x29190a,
          time: _0x431759,
          transform: _0x11e681
        });
      });
      return _0x5e8376;
    });
    return true;
  }
  getPreviewTransform(_0x5120e8) {
    if (!this.hasPreview) {
      return null;
    }
    const {
      scene: scene,
      shot: shot
    } = this._context();
    if (!scene || !shot) {
      return null;
    }
    return sampleStoryboard3DShotAnimation(shot.animation, this._timeForShot(shot), {
      camera: shot.camera,
      objectTransforms: createObjectTransforms(scene)
    }).objectTransforms[_0x5120e8] || null;
  }
  syncPreview() {
    this.editing.sync();
    this.clips.bind();
    this.cameraPath.sync();
    if (this.directorPanel.mobile.pairing) {
      this.directorPanel.mobile.sync();
      return;
    }
    if (!this.hasPreview || this.playing) {
      return;
    }
    const {
      shot: shot
    } = this._context();
    if (shot) {
      this._sampleAt(this._timeForShot(shot));
    }
  }
  destroy() {
    this.multiView.destroy();
    this.editing.destroy();
    this.clips.destroy();
    this.cameraPath.destroy();
    this.keyframeDrag.destroy();
    this.directorPanel.destroy();
    this.stopPlayback({
      render: false,
      clear: true
    });
    this.currentTimes.clear();
    this.activeProperties.clear();
    this.expandedObjectIds.clear();
    this.selectedKeyframe = null;
    this.drawerOpen = false;
  }
}
export function createStoryboard3DShotTimelineController(_0x20175f) {
  return new Storyboard3DShotTimelineController(_0x20175f);
}
