import { DIRECTOR_CHARACTER_COLORS, DIRECTOR_POSE_CHANNELS, applyDirectorPoseChannel, createDirectorCrowd } from "./directorCharacterAuthoring.js";
import { STORYBOARD_3D_BODY_PRESETS, quaternionToStoryboard3DEuler } from "./characterRig.js";
const escape = _0x3080ae => String(_0x3080ae ?? "").replaceAll("&", "&amp;").replaceAll("\"", "&quot;").replaceAll("<", "&lt;");
export class DirectorCharacterPanel {
  constructor(_0x2bb36c) {
    this.panel = _0x2bb36c;
    this.poseName = "自定义姿势";
    this.poseId = "";
    this.crowd = {
      rows: 2,
      cols: 3,
      spacing: 1.8,
      yaw: 0
    };
  }
  render() {
    const {
      project: project,
      object: object
    } = this.panel.context();
    if (object?.type !== "character") {
      return "";
    }
    const heightCm = object.heightCm || (STORYBOARD_3D_BODY_PRESETS.find(_0x11373c => _0x11373c.id === object.bodyPresetId)?.height || 1.78) * 100;
    return "<fieldset data-director-character><legend>角色造型与群众</legend><div class=\"storyboard-3d-director-fields\">\n      <label>身高 / 厘米<input type=\"number\" min=\"55\" max=\"230\" step=\"1\" value=\"" + heightCm + "\" data-director-character=\"heightCm\"></label>\n      <label>辨识色<select data-director-character=\"colorKey\">" + DIRECTOR_CHARACTER_COLORS.map((_0x4dac32, _0x1de36c) => "<option value=\"" + _0x4dac32 + "\" " + (_0x4dac32 === (object.colorKey || "blue") ? "selected" : "") + ">" + ["蓝", "红", "绿", "黄", "紫", "青", "白", "黑"][_0x1de36c] + "</option>").join("") + "</select></label>\n    </div><details><summary>语义姿势调节</summary><div class=\"storyboard-3d-director-fields\">" + DIRECTOR_POSE_CHANNELS.map(([_0xd8a11d, _0x3ee643, _0x4f467a, _0x2b8745, _0x271d04], _0x31df7f) => {
      const _0x2b966c = quaternionToStoryboard3DEuler(object.boneOverrides?.[_0x3ee643])[_0x4f467a] * 180 / Math.PI;
      return "<label>" + _0xd8a11d + "<input type=\"range\" min=\"" + _0x2b8745 + "\" max=\"" + _0x271d04 + "\" step=\"1\" value=\"" + _0x2b966c + "\" data-director-pose-channel=\"" + _0x31df7f + "\"><output>" + _0x2b966c.toFixed(0) + "°</output></label>";
    }).join("") + "</div></details><div class=\"storyboard-3d-director-fields\">\n      <label>姿势名称<input maxlength=\"120\" data-director-pose-name value=\"" + escape(this.poseName) + "\"></label><button data-storyboard-3d-action=\"timeline-character-save-pose\">保存当前姿势</button>\n      <label>项目姿势库<select data-director-pose-id><option value=\"\">选择姿势</option>" + (project.poseLibrary || []).map(_0x288961 => "<option value=\"" + escape(_0x288961.id) + "\" " + (_0x288961.id === this.poseId ? "selected" : "") + ">" + escape(_0x288961.name) + "</option>").join("") + "</select></label><button data-storyboard-3d-action=\"timeline-character-apply-pose\">应用姿势</button><button data-storyboard-3d-action=\"timeline-character-delete-pose\">移除姿势</button>\n    </div><div class=\"storyboard-3d-director-fields\">" + Object.entries(this.crowd).map(([_0x37a719, _0x4f39bf], _0x7adcba) => "<label>" + ["行数", "列数", "间距 / 米", "朝向 / 度"][_0x7adcba] + "<input type=\"number\" step=\"" + (_0x37a719 === "spacing" ? 0.1 : 1) + "\" value=\"" + _0x4f39bf + "\" data-director-crowd=\"" + _0x37a719 + "\"></label>").join("") + "<button data-storyboard-3d-action=\"timeline-character-crowd\">创建群众阵列</button></div></fieldset>";
  }
  mutate(_0x46451f, _0x2f5bd2, {
    requireUnlocked = true
  } = {}) {
    const {
      scene: scene,
      object: object
    } = this.panel.context();
    if (object?.type !== "character") {
      return;
    }
    if (requireUnlocked && object.locked) {
      this.panel.timeline.setMessage?.("请先解锁角色。");
      return;
    }
    this.panel.timeline.stopPlayback({
      render: false
    });
    try {
      this.panel.timeline.commitMutation({
        type: "director-character",
        label: _0x46451f,
        mutate: _0x3973ef => {
          const _0x2df72b = _0x3973ef.scenes.find(_0x3d890f => _0x3d890f.id === scene.id);
          const _0x26dd9b = _0x2df72b?.objects.find(_0x4734b1 => _0x4734b1.id === object.id);
          if (_0x26dd9b?.type === "character") {
            _0x2f5bd2(_0x3973ef, _0x2df72b, _0x26dd9b);
          }
          return _0x3973ef;
        }
      });
    } catch (error_4b66b3) {
      this.panel.timeline.setMessage?.(error_4b66b3.message);
    }
  }
  change(_0x2f23c4) {
    const target = _0x2f23c4.target;
    if (target.matches?.("[data-director-pose-name]")) {
      this.poseName = target.value;
      return true;
    }
    if (target.matches?.("[data-director-pose-id]")) {
      this.poseId = target.value;
      return true;
    }
    if (target.matches?.("[data-director-crowd]")) {
      this.crowd[target.dataset.directorCrowd] = Number(target.value);
      return true;
    }
    if (target.matches?.("[data-director-character]")) {
      this.mutate("调整角色造型", (_0x576e9c, _0x323c18, _0x580db8) => {
        _0x580db8[target.dataset.directorCharacter] = target.type === "number" ? Number(target.value) : target.value;
      });
      return true;
    }
    if (target.matches?.("[data-director-pose-channel]")) {
      this.mutate("调整角色姿势", (_0x116e65, _0x2f486e, _0x1ab57c) => Object.assign(_0x1ab57c, applyDirectorPoseChannel(_0x1ab57c, Number(target.dataset.directorPoseChannel), Number(target.value))));
      return true;
    }
    return false;
  }
  click(_0xb3205) {
    if (!_0xb3205.startsWith("timeline-character-")) {
      return false;
    }
    this.mutate("角色姿势与群众编排", (_0x5b79d7, _0x2facfb, _0x5a692c) => {
      if (_0xb3205 === "timeline-character-save-pose") {
        if ((_0x5b79d7.poseLibrary || []).length >= 200) {
          throw new Error("项目姿势库最多保存 200 项。");
        }
        const {
          actionId: actionId,
          actionTime: actionTime,
          leftHandPoseId: leftHandPoseId,
          rightHandPoseId: rightHandPoseId,
          boneOverrides: boneOverrides
        } = _0x5a692c;
        const _0x4a02f5 = {
          id: "pose-" + globalThis.crypto.randomUUID(),
          name: this.poseName.trim() || "自定义姿势",
          actionId: actionId,
          actionTime: actionTime,
          leftHandPoseId: leftHandPoseId,
          rightHandPoseId: rightHandPoseId,
          boneOverrides: structuredClone(boneOverrides || {})
        };
        (_0x5b79d7.poseLibrary ||= []).push(_0x4a02f5);
        this.poseId = _0x4a02f5.id;
      }
      if (_0xb3205 === "timeline-character-delete-pose") {
        _0x5b79d7.poseLibrary = (_0x5b79d7.poseLibrary || []).filter(_0x211489 => _0x211489.id !== this.poseId);
      }
      if (_0xb3205 === "timeline-character-apply-pose") {
        const _0x21c31 = _0x5b79d7.poseLibrary?.find(_0x389198 => _0x389198.id === this.poseId);
        if (!_0x21c31) {
          return;
        }
        const {
          id: id,
          name: name,
          ..._0x3425da
        } = _0x21c31;
        Object.assign(_0x5a692c, structuredClone(_0x3425da), {
          actionPlaying: false
        });
      }
      if (_0xb3205 === "timeline-character-crowd") {
        _0x2facfb.objects = createDirectorCrowd(_0x2facfb, _0x5a692c, this.crowd).objects;
      }
    }, {
      requireUnlocked: _0xb3205 !== "timeline-character-save-pose" && _0xb3205 !== "timeline-character-delete-pose"
    });
    this.panel.timeline.requestRender?.();
    return true;
  }
}
