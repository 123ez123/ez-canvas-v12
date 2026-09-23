import { STORYBOARD_3D_ACTIONS } from "./characterRig.js";
import { DIRECTOR_CAMERA_MOTIONS, applyDirectorCameraMotion, applyDirectorObjectPath } from "./directorAuthoring.js";
import { normalizeStoryboard3DShotAnimation, upsertStoryboard3DCameraKeyframe } from "./shotAnimation.js";
import { DIRECTOR_CAMERA_PRESETS, createDirectorCameraPreset } from "./directorCameraPresets.js";
import { renderDirectorFollowPanel, changeDirectorFollow, clickDirectorFollow } from "./directorFollowPanel.js";
import { DirectorCharacterPanel } from "./directorCharacterPanel.js";
import { DirectorScenePanel } from "./directorScenePanel.js";
import { DirectorDeliveryPanel } from "./directorDeliveryPanel.js";
import { DirectorGenerationPanel } from "./directorGenerationPanel.js";
import { DirectorMobileCamera } from "./directorMobileCamera.js";
const escapeHtml = _0x2d2e98 => String(_0x2d2e98 ?? "").replaceAll("&", "&amp;").replaceAll("\"", "&quot;").replaceAll("<", "&lt;").replaceAll(">", "&gt;");
const options = (_0x5f5a42, _0xe3d5b1) => _0x5f5a42.map(([_0x4121f6, _0x46ece8]) => "<option value=\"" + escapeHtml(_0x4121f6) + "\" " + (_0x4121f6 === _0xe3d5b1 ? "selected" : "") + ">" + escapeHtml(_0x46ece8) + "</option>").join("");
const input = (_0x58c092, _0x595ae9, _0x4fe1e5, _0x59236c = "") => "<label>" + _0x58c092 + "<input type=\"number\" step=\"0.1\" value=\"" + _0x4fe1e5 + "\" data-director-field=\"" + _0x595ae9 + "\" " + _0x59236c + "></label>";
export class DirectorTimelinePanel {
  constructor(_0x20b95a) {
    this.timeline = _0x20b95a;
    this.characters = new DirectorCharacterPanel(this);
    this.scenePanel = new DirectorScenePanel(this);
    this.delivery = new DirectorDeliveryPanel(this);
    this.generation = new DirectorGenerationPanel(this);
    this.mobile = new DirectorMobileCamera(this);
    this.open = false;
    this.drafts = new Map();
  }
  draft(_0x3e85f2, _0x1c149e) {
    const _0x4a9515 = _0x3e85f2.id + ":" + (_0x1c149e?.id || "camera");
    if (!this.drafts.has(_0x4a9515)) {
      this.drafts.set(_0x4a9515, {
        preset: "push",
        cameraPreset: "front-medium",
        duration: 3,
        amount: 3,
        append: false,
        start: 0,
        actionId: "walking-left",
        speed: 1,
        orient: true,
        points: [],
        span: 12,
        pathDuration: 3
      });
    }
    return this.drafts.get(_0x4a9515);
  }
  context() {
    const _0x9beec3 = this.timeline._context();
    const _0x407b91 = _0x9beec3.scene?.objects.find(_0x33e4ee => _0x33e4ee.id === _0x9beec3.editorState.selectedObjectIds?.at(-1));
    return {
      ..._0x9beec3,
      object: _0x407b91 && !["group", "camera", "light"].includes(_0x407b91.type) ? _0x407b91 : null
    };
  }
  render() {
    if (!this.open) {
      return "";
    }
    const {
      scene: scene,
      shot: shot,
      object: object
    } = this.context();
    if (!shot) {
      return "";
    }
    const _0x470fc9 = this.draft(shot, object);
    const storyboard3DShotAnimation = normalizeStoryboard3DShotAnimation(shot.animation);
    const cameraConstraint = storyboard3DShotAnimation.cameraConstraint;
    const _0x51a197 = [["", "无"], ...scene.objects.filter(_0x36d7d6 => !["camera", "group", "light"].includes(_0x36d7d6.type)).map(_0x267242 => [_0x267242.id, _0x267242.name])];
    const position = object?.transform.position || [0, 0, 0];
    const _0x23980d = _0x470fc9.points.map(_0x368b45 => 50 + (_0x368b45[0] - position[0]) / _0x470fc9.span * 100 + "," + (50 + (_0x368b45[2] - position[2]) / _0x470fc9.span * 100));
    const _0x27acab = storyboard3DShotAnimation.actionClips.filter(_0x650e01 => _0x650e01.objectId === object?.id);
    return "<div class=\"storyboard-3d-director-panel\" data-director-panel>\n      " + this.timeline.cameraPath.render(storyboard3DShotAnimation) + "\n      " + this.characters.render() + "\n      " + this.scenePanel.render() + "\n      " + this.delivery.render() + "\n      " + this.generation.render() + "\n      " + this.mobile.render() + "\n      <fieldset><legend>摄像机运镜</legend><div class=\"storyboard-3d-director-fields\">\n        <label>机位<select data-director-field=\"cameraPreset\">" + options(DIRECTOR_CAMERA_PRESETS.map(_0x3b2f48 => [_0x3b2f48.id, _0x3b2f48.name]), _0x470fc9.cameraPreset) + "</select></label><button type=\"button\" data-storyboard-3d-action=\"timeline-director-camera-preset\">应用到当前帧</button>\n      </div><div class=\"storyboard-3d-director-fields\">\n        <label>预设<select data-director-field=\"preset\">" + options(DIRECTOR_CAMERA_MOTIONS, _0x470fc9.preset) + "</select></label>\n        " + input("时长 / 秒", "duration", _0x470fc9.duration, "min=\"0.1\" max=\"3600\"") + input("移动距离 / 米", "amount", _0x470fc9.amount, "min=\"0.1\" max=\"100\"") + "\n        <label><input type=\"checkbox\" data-director-field=\"append\" " + (_0x470fc9.append ? "checked" : "") + ">追加到末尾</label>\n        <button type=\"button\" data-storyboard-3d-action=\"timeline-director-motion\">应用运镜</button>\n      </div><div class=\"storyboard-3d-director-fields\">\n        <label>跟随目标<select data-director-constraint=\"followObjectId\">" + options(_0x51a197, cameraConstraint.followObjectId) + "</select></label>\n        <label>注视目标<select data-director-constraint=\"lookAtObjectId\">" + options(_0x51a197, cameraConstraint.lookAtObjectId) + "</select></label>\n        <label><input type=\"checkbox\" data-director-constraint=\"followHeading\" " + (cameraConstraint.followHeading ? "checked" : "") + ">跟随朝向</label>\n        <label>注视高度 / 米<input type=\"number\" step=\"0.1\" value=\"" + cameraConstraint.lookAtOffset[1] + "\" data-director-constraint=\"lookAtHeight\"></label>\n      </div>" + renderDirectorFollowPanel(storyboard3DShotAnimation, _0x51a197) + "</fieldset>\n      <fieldset><legend>" + escapeHtml(object?.name || "选择角色或物体后编排走位与动作") + "</legend>\n        <div class=\"storyboard-3d-director-fields\">" + input("开始 / 秒", "start", _0x470fc9.start, "min=\"0\" max=\"3599.9\"") + input("走位 / 动作时长", "pathDuration", _0x470fc9.pathDuration, "min=\"0.1\" max=\"3600\"") + "\n          " + input("地图范围 / 米", "span", _0x470fc9.span, "min=\"2\" max=\"200\"") + "\n          <label><input type=\"checkbox\" data-director-field=\"orient\" " + (_0x470fc9.orient ? "checked" : "") + ">朝向路径</label>\n        </div>\n        <div class=\"storyboard-3d-director-path-row\"><button type=\"button\" class=\"storyboard-3d-director-path-map\" data-storyboard-3d-action=\"timeline-director-point\" aria-label=\"俯视走位图，点击添加路径点\" " + (object ? "" : "disabled") + ">\n          <svg viewBox=\"0 0 100 100\" aria-hidden=\"true\"><path d=\"M50 0V100 M0 50H100\"/><polyline points=\"" + _0x23980d.join(" ") + "\"/>" + _0x23980d.map((_0xbb730f, _0x219531) => "<circle cx=\"" + _0xbb730f.split(",")[0] + "\" cy=\"" + _0xbb730f.split(",")[1] + "\" r=\"1.8\"/><text x=\"" + (Number(_0xbb730f.split(",")[0]) + 2) + "\" y=\"" + (Number(_0xbb730f.split(",")[1]) - 2) + "\">" + (_0x219531 + 1) + "</text>").join("") + "<text x=\"52\" y=\"8\">−Z</text><text x=\"89\" y=\"48\">+X</text></svg>\n        </button><div class=\"storyboard-3d-director-path-points\">\n          " + (_0x470fc9.points.map((_0x372ba1, _0x5f153e) => "<div><b>" + (_0x5f153e + 1) + "</b>" + _0x372ba1.map((_0x2af823, _0x662cf) => "<input aria-label=\"路径点 " + (_0x5f153e + 1) + " " + ["X", "Y", "Z"][_0x662cf] + "\" type=\"number\" step=\"0.1\" value=\"" + _0x2af823.toFixed(2) + "\" data-director-point=\"" + _0x5f153e + "\" data-axis=\"" + _0x662cf + "\">").join("") + "<button type=\"button\" data-storyboard-3d-action=\"timeline-director-remove-point\" data-index=\"" + _0x5f153e + "\" aria-label=\"删除路径点 " + (_0x5f153e + 1) + "\">×</button></div>").join("") || "点击俯视图设置走位；首点自动使用物体当前位置。") + "\n        </div></div><div class=\"storyboard-3d-director-fields\"><button type=\"button\" data-storyboard-3d-action=\"timeline-director-path\" " + (object && _0x470fc9.points.length > 1 ? "" : "disabled") + ">生成走位关键帧</button><button type=\"button\" data-storyboard-3d-action=\"timeline-director-clear-path\">清空路径草稿</button></div>\n        " + (object?.type === "character" ? "<div class=\"storyboard-3d-director-fields\"><label>动作<select data-director-field=\"actionId\">" + options(STORYBOARD_3D_ACTIONS.map(_0x5b1f9a => [_0x5b1f9a.id, _0x5b1f9a.name]), _0x470fc9.actionId) + "</select></label>" + input("播放倍速", "speed", _0x470fc9.speed, "min=\"0.1\" max=\"4\"") + "<button type=\"button\" data-storyboard-3d-action=\"timeline-director-add-clip\">添加动作片段</button></div>\n        <div class=\"storyboard-3d-director-clips\">" + _0x27acab.map(_0x394ab4 => "<div data-director-clip=\"" + escapeHtml(_0x394ab4.id) + "\"><strong>" + escapeHtml(STORYBOARD_3D_ACTIONS.find(_0x3a39e7 => _0x3a39e7.id === _0x394ab4.actionId)?.name) + "</strong>" + ["start", "end", "speed"].map(_0x4c6232 => "<label>" + {
      start: "开始",
      end: "结束",
      speed: "倍速"
    }[_0x4c6232] + "<input type=\"number\" step=\"0.1\" value=\"" + _0x394ab4[_0x4c6232] + "\" data-director-clip-field=\"" + _0x4c6232 + "\"></label>").join("") + "<button type=\"button\" data-storyboard-3d-action=\"timeline-director-copy-clip\" data-clip-id=\"" + escapeHtml(_0x394ab4.id) + "\">复制到末尾</button><button type=\"button\" data-storyboard-3d-action=\"timeline-director-delete-clip\" data-clip-id=\"" + escapeHtml(_0x394ab4.id) + "\">删除</button></div>").join("") + "</div>" : "") + "\n      </fieldset>\n    </div>";
  }
  mutate(_0x210edc, _0x46bf85) {
    this.timeline.stopPlayback({
      render: false
    });
    this.timeline._mutateAnimation("director-motion", _0x210edc, _0x46bf85);
    const {
      shot: shot
    } = this.context();
    if (shot) {
      this.timeline._sampleAt(this.timeline._timeForShot(shot));
    }
  }
  handleClick(_0x862d5d, element_ded2d9, event) {
    if (this.mobile.click(_0x862d5d)) {
      return true;
    }
    if (this.generation.click(_0x862d5d, element_ded2d9)) {
      return true;
    }
    if (this.delivery.click(_0x862d5d, element_ded2d9)) {
      return true;
    }
    if (this.scenePanel.click(_0x862d5d, element_ded2d9)) {
      return true;
    }
    if (this.characters.click(_0x862d5d)) {
      return true;
    }
    if (clickDirectorFollow(this, _0x862d5d, element_ded2d9)) {
      return true;
    }
    if (this.timeline.cameraPath.handleClick(_0x862d5d)) {
      return true;
    }
    if (!_0x862d5d.startsWith("timeline-director-")) {
      return false;
    }
    if (_0x862d5d === "timeline-director-toggle") {
      this.open = !this.open;
      if (!this.open) {
        this.timeline.cameraPath.stop();
        this.mobile.disconnect({
          render: false
        });
      }
      if (this.open) {
        this.timeline.expandDirectorPanel?.();
      }
      this.timeline.requestRender?.();
      return true;
    }
    const {
      scene: scene,
      shot: shot,
      object: object
    } = this.context();
    if (!shot || element_ded2d9.disabled) {
      return true;
    }
    const _0x2cb43e = this.draft(shot, object);
    try {
      switch (_0x862d5d) {
        case "timeline-director-camera-preset":
          this.mutate("应用机位预设", _0x3b17f6 => upsertStoryboard3DCameraKeyframe(_0x3b17f6, {
            time: this.timeline._timeForShot(shot),
            camera: createDirectorCameraPreset(scene, {
              preset: _0x2cb43e.cameraPreset,
              objectId: object?.id,
              camera: shot.camera
            })
          }));
          break;
        case "timeline-director-motion":
          this.mutate("应用摄像机运镜", _0x164603 => applyDirectorCameraMotion(_0x164603, {
            ..._0x2cb43e,
            camera: _0x164603.cameraConstraint.followObjectId ? shot.camera : this.timeline.readCurrentCamera?.() || shot.camera
          }));
          break;
        case "timeline-director-point":
          {
            if (!object || !event || _0x2cb43e.points.length >= 100) {
              break;
            }
            const boundingClientRect = element_ded2d9.getBoundingClientRect();
            if (!_0x2cb43e.points.length) {
              _0x2cb43e.points.push([...object.transform.position]);
            }
            const position = object.transform.position;
            _0x2cb43e.points.push([position[0] + ((event.clientX - boundingClientRect.left) / boundingClientRect.width - 0.5) * _0x2cb43e.span, position[1], position[2] + ((event.clientY - boundingClientRect.top) / boundingClientRect.height - 0.5) * _0x2cb43e.span]);
            break;
          }
        case "timeline-director-remove-point":
          _0x2cb43e.points.splice(Number(element_ded2d9.dataset.index), 1);
          break;
        case "timeline-director-clear-path":
          _0x2cb43e.points = [];
          break;
        case "timeline-director-path":
          this.mutate("生成物体走位", _0x61e21a => applyDirectorObjectPath(_0x61e21a, {
            ..._0x2cb43e,
            duration: _0x2cb43e.pathDuration,
            object: object
          }));
          break;
        case "timeline-director-add-clip":
          if (object?.type !== "character") {
            break;
          }
          this.mutate("添加角色动作片段", _0x26bd37 => normalizeStoryboard3DShotAnimation({
            ..._0x26bd37,
            actionClips: [..._0x26bd37.actionClips, {
              id: "clip-" + globalThis.crypto.randomUUID(),
              objectId: object.id,
              actionId: _0x2cb43e.actionId,
              start: _0x2cb43e.start,
              end: _0x2cb43e.start + _0x2cb43e.pathDuration,
              speed: _0x2cb43e.speed
            }]
          }));
          break;
        case "timeline-director-delete-clip":
          this.mutate("删除动作片段", _0x1ce52e => ({
            ..._0x1ce52e,
            actionClips: _0x1ce52e.actionClips.filter(_0x291cb4 => _0x291cb4.id !== element_ded2d9.dataset.clipId)
          }));
          break;
        case "timeline-director-copy-clip":
          this.mutate("复制动作片段", _0x4faa3f => {
            const _0x5f238d = _0x4faa3f.actionClips.find(_0xb75a4f => _0xb75a4f.id === element_ded2d9.dataset.clipId);
            if (!_0x5f238d) {
              return _0x4faa3f;
            }
            const _0x12f32d = Math.max(..._0x4faa3f.actionClips.filter(_0x74db8c => _0x74db8c.objectId === _0x5f238d.objectId).map(_0x5a9e92 => _0x5a9e92.end));
            if (_0x12f32d + _0x5f238d.end - _0x5f238d.start > 3600) {
              throw new Error("动作片段超过时长上限。");
            }
            return normalizeStoryboard3DShotAnimation({
              ..._0x4faa3f,
              actionClips: [..._0x4faa3f.actionClips, {
                ..._0x5f238d,
                id: "clip-" + globalThis.crypto.randomUUID(),
                start: _0x12f32d,
                end: _0x12f32d + _0x5f238d.end - _0x5f238d.start
              }]
            });
          });
          break;
      }
      this.timeline.requestRender?.();
    } catch (error_57d088) {
      this.timeline.setMessage?.(error_57d088.message);
    }
    return true;
  }
  handleChange(_0x28cef9) {
    if (this.generation.change(_0x28cef9)) {
      return true;
    }
    if (this.delivery.change(_0x28cef9)) {
      return true;
    }
    if (this.scenePanel.change(_0x28cef9)) {
      return true;
    }
    if (this.characters.change(_0x28cef9)) {
      return true;
    }
    if (changeDirectorFollow(this, _0x28cef9)) {
      return true;
    }
    if (this.timeline.cameraPath.handleChange(_0x28cef9)) {
      return true;
    }
    const target = _0x28cef9.target;
    const {
      shot: shot,
      object: object
    } = this.context();
    if (!shot) {
      return false;
    }
    const _0x50af3e = this.draft(shot, object);
    if (target.matches?.("[data-director-field]")) {
      const directorField = target.dataset.directorField;
      _0x50af3e[directorField] = target.type === "checkbox" ? target.checked : target.type === "number" ? Number(target.value) : target.value;
      if (directorField === "span") {
        _0x50af3e.span = Math.max(2, Math.min(200, Number(_0x50af3e.span) || 12));
      }
      if (directorField === "span") {
        this.refreshMap();
      }
      return true;
    }
    if (target.matches?.("[data-director-point]")) {
      const _0x42131e = _0x50af3e.points[Number(target.dataset.directorPoint)];
      const _0x4f09cd = Number(target.value);
      if (_0x42131e && Number.isFinite(_0x4f09cd)) {
        _0x42131e[Number(target.dataset.axis)] = _0x4f09cd;
      }
      this.refreshMap();
      return true;
    }
    if (target.matches?.("[data-director-constraint]")) {
      const directorConstraint = target.dataset.directorConstraint;
      this.mutate("修改摄像机跟随与注视", _0x51ed16 => {
        if (directorConstraint === "lookAtHeight") {
          _0x51ed16.cameraConstraint.lookAtOffset[1] = Number(target.value) || 0;
        } else {
          _0x51ed16.cameraConstraint[directorConstraint] = target.type === "checkbox" ? target.checked : target.value;
        }
        return normalizeStoryboard3DShotAnimation(_0x51ed16);
      });
      return true;
    }
    if (target.matches?.("[data-director-clip-field]")) {
      const directorClip = target.closest("[data-director-clip]")?.dataset.directorClip;
      if (shot.animation.actionClips.find(_0x46a7f1 => _0x46a7f1.id === directorClip)?.[target.dataset.directorClipField] === Number(target.value)) {
        return true;
      }
      this.mutate("调整动作片段", _0x3685a0 => {
        const _0x27e3c2 = _0x3685a0.actionClips.find(_0x55c07c => _0x55c07c.id === directorClip);
        if (_0x27e3c2) {
          _0x27e3c2[target.dataset.directorClipField] = Number(target.value);
        }
        return normalizeStoryboard3DShotAnimation(_0x3685a0);
      });
      return true;
    }
    return false;
  }
  refreshMap() {
    const _0x420c20 = this.timeline.getRoot?.()?.querySelector(".storyboard-3d-director-path-map svg");
    if (!_0x420c20) {
      return;
    }
    const element = _0x420c20.ownerDocument.createElement("template");
    element.innerHTML = this.render();
    const _0x3e4f31 = element.content.querySelector(".storyboard-3d-director-path-map svg");
    if (_0x3e4f31) {
      _0x420c20.replaceWith(_0x3e4f31);
    }
  }
  destroy() {
    this.mobile.destroy();
    this.delivery.destroy();
    this.scenePanel.destroy();
    this.drafts.clear();
  }
}
