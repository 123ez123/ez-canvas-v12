import { normalizeDirectorSceneSettings } from "./directorSceneSettings.js";
import { DIRECTOR_AXIS_VIEWS, transformDirectorScene, findDirectorObstacleRoute, sampleDirectorGroundRoute } from "./directorSceneAuthoring.js";
import { authorDirectorPath } from "./directorPathAuthoring.js";
import { validateStoryboard3DBackgroundImageFile } from "./backgroundImageController.js";
const escape = _0x47fe1e => String(_0x47fe1e ?? "").replaceAll("&", "&amp;").replaceAll("\"", "&quot;").replaceAll("<", "&lt;");
export class DirectorScenePanel {
  constructor(_0x4b64df) {
    this.panel = _0x4b64df;
    this.transform = {
      x: 0,
      y: 0,
      z: 0,
      yaw: 0,
      scale: 1
    };
    this.loading = false;
    this.disposed = false;
  }
  render() {
    const {
      scene: scene
    } = this.panel.context();
    if (!scene) {
      return "";
    }
    const directorSceneSettings = normalizeDirectorSceneSettings(scene.directorSettings);
    return "<fieldset data-director-scene aria-busy=\"" + this.loading + "\"><legend>场景与全景</legend><div class=\"storyboard-3d-director-fields\">\n      " + DIRECTOR_AXIS_VIEWS.map(([_0x26dde5, _0x4794ae]) => "<button data-storyboard-3d-action=\"timeline-scene-view\" data-view=\"" + _0x26dde5 + "\">" + _0x4794ae + "视图</button>").join("") + "\n      <button data-storyboard-3d-action=\"timeline-scene-perspective\">透视图</button><button data-storyboard-3d-action=\"timeline-scene-quad\">四视图</button>\n      <label>显示<select data-director-scene=\"displayMode\">" + [["solid", "实体"], ["transparent", "半透明"], ["clay", "灰模"]].map(([_0x2bd227, _0x39014d]) => "<option value=\"" + _0x2bd227 + "\" " + (directorSceneSettings.displayMode === _0x2bd227 ? "selected" : "") + ">" + _0x39014d + "</option>").join("") + "</select></label>\n      <label><input type=\"checkbox\" data-director-scene=\"labels\" " + (directorSceneSettings.labels ? "checked" : "") + ">对象标签</label><label><input type=\"checkbox\" data-director-scene=\"groundVisible\" " + (directorSceneSettings.groundVisible ? "checked" : "") + ">显示地面</label>\n      <label>地面高度 / 米<input type=\"number\" step=\"0.1\" data-director-scene=\"groundHeight\" value=\"" + directorSceneSettings.groundHeight + "\"></label><label>地面透明度<input type=\"number\" min=\"0\" max=\"1\" step=\"0.05\" data-director-scene=\"groundOpacity\" value=\"" + directorSceneSettings.groundOpacity + "\"></label>\n      <button data-storyboard-3d-action=\"timeline-scene-ground\">选中物体贴合模型表面</button><button data-storyboard-3d-action=\"timeline-scene-path-ground\">路线贴合模型表面</button><button data-storyboard-3d-action=\"timeline-scene-avoid\">路线绕开障碍</button>\n    </div><details><summary>场景整体变换（含所有镜头与轨迹）</summary><div class=\"storyboard-3d-director-fields\">" + Object.entries(this.transform).map(([_0x1ae120, _0x25221c]) => "<label>" + (_0x1ae120 === "yaw" ? "旋转 / 度" : _0x1ae120 === "scale" ? "缩放" : "平移 " + _0x1ae120.toUpperCase() + " / 米") + "<input type=\"number\" step=\"0.1\" data-director-scene-transform=\"" + _0x1ae120 + "\" value=\"" + _0x25221c + "\"></label>").join("") + "<button data-storyboard-3d-action=\"timeline-scene-transform\">应用整体变换</button></div></details>\n    <div class=\"storyboard-3d-director-fields\"><label><input type=\"checkbox\" data-director-panorama=\"enabled\" " + (directorSceneSettings.panorama.enabled ? "checked" : "") + ">球面全景</label>\n      <label>" + (this.loading ? "正在导入全景…" : "导入全景图片") + "<input type=\"file\" accept=\"image/*\" data-director-panorama-file " + (this.loading ? "disabled" : "") + "></label>\n      <label>历史<select data-director-panorama=\"assetId\"><option value=\"\">选择全景</option>" + directorSceneSettings.panorama.history.map(_0x425744 => "<option value=\"" + escape(_0x425744.assetId) + "\" " + (directorSceneSettings.panorama.assetId === _0x425744.assetId ? "selected" : "") + ">" + escape(_0x425744.name) + "</option>").join("") + "</select></label>\n      <label>半径 / 米<input type=\"number\" min=\"5\" max=\"2000\" value=\"" + directorSceneSettings.panorama.radius + "\" data-director-panorama=\"radius\"></label>\n      " + directorSceneSettings.panorama.rotation.map((_0x41563f, _0x1ab93e) => "<label>" + ["俯仰", "方位", "倾斜"][_0x1ab93e] + " / 度<input type=\"number\" step=\"1\" value=\"" + _0x41563f * 180 / Math.PI + "\" data-director-panorama=\"rotation-" + _0x1ab93e + "\"></label>").join("") + "\n    </div>" + (this.loading ? "<progress aria-label=\"正在导入全景\"></progress>" : "") + "</fieldset>";
  }
  mutate(_0x2a0bdb, _0x25a6f1) {
    const {
      scene: scene,
      project: project
    } = this.panel.context();
    try {
      this.panel.timeline.commitMutation({
        type: "director-scene",
        label: _0x2a0bdb,
        mutate: _0x497c64 => {
          if (_0x497c64.id !== project.id) {
            return _0x497c64;
          }
          const _0x415b1 = _0x497c64.scenes.find(_0x1ac884 => _0x1ac884.id === scene.id);
          if (_0x415b1) {
            _0x415b1.directorSettings = normalizeDirectorSceneSettings(_0x415b1.directorSettings);
            _0x25a6f1(_0x415b1, _0x497c64);
          }
          return _0x497c64;
        }
      });
    } catch (error_81b77f) {
      this.panel.timeline.setMessage?.(error_81b77f.message);
    }
  }
  change(_0x27935a) {
    const target = _0x27935a.target;
    if (target.matches?.("[data-director-panorama-file]")) {
      const _0x272290 = target.files?.[0];
      target.value = "";
      if (_0x272290) {
        this.importPanorama(_0x272290);
      }
      return true;
    }
    if (target.matches?.("[data-director-scene-transform]")) {
      this.transform[target.dataset.directorSceneTransform] = Number(target.value);
      return true;
    }
    if (target.matches?.("[data-director-scene]")) {
      this.mutate("调整场景显示", _0x1eb5b9 => {
        _0x1eb5b9.directorSettings[target.dataset.directorScene] = target.type === "checkbox" ? target.checked : target.type === "number" ? Number(target.value) : target.value;
      });
      return true;
    }
    if (target.matches?.("[data-director-panorama]")) {
      this.mutate("调整全景背景", _0x49d05f => {
        const [_0x30985b, _0x2552dc] = target.dataset.directorPanorama.split("-");
        if (_0x2552dc != null) {
          _0x49d05f.directorSettings.panorama.rotation[Number(_0x2552dc)] = Number(target.value) * Math.PI / 180;
        } else {
          _0x49d05f.directorSettings.panorama[_0x30985b] = target.type === "checkbox" ? target.checked : target.type === "number" ? Number(target.value) : target.value;
        }
      });
      return true;
    }
    return false;
  }
  click(_0x1493dd, _0x390238) {
    if (!_0x1493dd.startsWith("timeline-scene-")) {
      return false;
    }
    const _0x34fe3e = this.panel.timeline.getRuntime?.();
    const {
      object: object,
      scene: scene
    } = this.panel.context();
    if (!_0x34fe3e) {
      return true;
    }
    if (_0x1493dd === "timeline-scene-view") {
      const _0x2c3195 = DIRECTOR_AXIS_VIEWS.find(([_0x32498d]) => _0x32498d === _0x390238.dataset.view);
      const sceneView = _0x34fe3e.getSceneView();
      if (_0x2c3195 && sceneView) {
        _0x34fe3e.setViewProjection("orthographic");
        _0x34fe3e.commitSceneView({
          ...sceneView,
          orbitYaw: _0x2c3195[2],
          orbitPitch: _0x2c3195[3]
        });
      }
    }
    if (_0x1493dd === "timeline-scene-perspective") {
      _0x34fe3e.setViewProjection("perspective");
    }
    if (_0x1493dd === "timeline-scene-quad") {
      this.panel.timeline.multiView?.toggle();
    }
    if (_0x1493dd === "timeline-scene-transform") {
      this.mutate("整体变换场景", _0xdb93e1 => Object.assign(_0xdb93e1, transformDirectorScene(_0xdb93e1, this.transform)));
    }
    if (_0x1493dd === "timeline-scene-ground" && object && !object.locked) {
      const _0x3df5b9 = _0x34fe3e.directorScene.surfaceHeight(object.transform.position[0], object.transform.position[2], [object.id]);
      const objectGroundPosition = _0x34fe3e.resolveObjectGroundPosition(object.id) || 0;
      this.mutate("贴合模型表面", _0x2d51de => {
        _0x2d51de.objects.find(_0x5b13ae => _0x5b13ae.id === object.id).transform.position[1] = _0x3df5b9 + objectGroundPosition;
      });
    }
    if (["timeline-scene-path-ground", "timeline-scene-avoid"].includes(_0x1493dd)) {
      const cameraPath = this.panel.timeline.cameraPath;
      const _0x13751f = cameraPath.points().map(_0x45d21a => _0x45d21a.camera.position);
      const _0x5d07b7 = scene.objects.find(_0x1c6e61 => _0x1c6e61.id === cameraPath.objectId);
      if (!_0x5d07b7 || _0x5d07b7.locked || _0x13751f.length < 2) {
        this.panel.timeline.setMessage?.("请先选择已解锁物体的路线，至少设置两个控制点。");
        return true;
      }
      try {
        const _0x3699fa = _0x1493dd === "timeline-scene-avoid" ? findDirectorObstacleRoute(_0x13751f[0], _0x13751f.at(-1), _0x34fe3e.directorScene.obstacles([_0x5d07b7.id])) : _0x13751f;
        const objectGroundPosition = _0x34fe3e.resolveObjectGroundPosition(_0x5d07b7.id) || 0;
        const _0x53ae5d = sampleDirectorGroundRoute(_0x3699fa, (_0x239532, _0x2fb17a) => _0x34fe3e.directorScene.surfaceHeight(_0x239532, _0x2fb17a, [_0x5d07b7.id]), objectGroundPosition);
        const _0x1a400a = cameraPath.points();
        cameraPath.commit(_0x2927d7 => authorDirectorPath(_0x2927d7, {
          object: _0x5d07b7,
          points: _0x53ae5d,
          start: _0x1a400a[0].time,
          duration: _0x1a400a.at(-1).time - _0x1a400a[0].time,
          smooth: false
        }));
      } catch (error_5c27a6) {
        this.panel.timeline.setMessage?.(error_5c27a6.message);
      }
    }
    return true;
  }
  async importPanorama(_0x56e0bd) {
    if (this.loading) {
      return;
    }
    const response_43b64d = validateStoryboard3DBackgroundImageFile(_0x56e0bd);
    if (!response_43b64d.ok) {
      this.panel.timeline.setMessage?.(response_43b64d.errors[0].message);
      return;
    }
    const {
      project: project,
      scene: scene
    } = this.panel.context();
    const _0x15c12e = "panorama-" + globalThis.crypto.randomUUID();
    this.loading = true;
    this.panel.timeline.requestRender?.();
    try {
      await this.panel.timeline.getBinaryAssetRepository().put({
        assetId: _0x15c12e,
        kind: "background",
        descriptor: {
          sceneId: scene.id,
          fileName: _0x56e0bd.name,
          projection: "equirectangular"
        },
        primaryFile: _0x56e0bd,
        relatedFiles: []
      });
      if (this.disposed || this.panel.context().project.id !== project.id) {
        return;
      }
      this.panel.timeline.commitMutation({
        type: "director-panorama",
        label: "导入全景背景",
        mutate: _0x1540b6 => {
          if (_0x1540b6.id !== project.id) {
            return _0x1540b6;
          }
          const _0x45e81b = _0x1540b6.scenes.find(_0x1110c1 => _0x1110c1.id === scene.id);
          if (!_0x45e81b) {
            return _0x1540b6;
          }
          _0x45e81b.directorSettings = normalizeDirectorSceneSettings(_0x45e81b.directorSettings);
          Object.assign(_0x45e81b.directorSettings.panorama, {
            assetId: _0x15c12e,
            enabled: true,
            history: [..._0x45e81b.directorSettings.panorama.history, {
              assetId: _0x15c12e,
              name: _0x56e0bd.name
            }]
          });
          return _0x1540b6;
        }
      });
    } catch (error_147d71) {
      if (!this.disposed) {
        this.panel.timeline.setMessage?.("全景导入失败：" + error_147d71.message);
      }
    } finally {
      this.loading = false;
      if (!this.disposed) {
        this.panel.timeline.requestRender?.();
      }
    }
  }
  destroy() {
    this.disposed = true;
  }
}
