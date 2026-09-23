import * as ThreeRuntime from "../panoramaSceneNode/threeRuntime.js";
import { clientToViewportNdc, intersectRayWithAxisPlane } from "../../core/math.js";
export class DirectorMultiView {
  constructor(_0x455d8a) {
    this.timeline = _0x455d8a;
    this.scale = 12;
    this.offset = [0, 1, 0];
  }
  identity() {
    const {
      project: project,
      scene: scene
    } = this.timeline._context();
    return project.id + ":" + scene.id;
  }
  toggle() {
    if (this.layer) {
      this.destroy();
      return;
    }
    this.timeline.cameraPath.stop();
    const _0xd271b1 = this.timeline.getRuntime?.();
    if (!_0xd271b1?.bridge?.scene) {
      return;
    }
    this.runtime = _0xd271b1;
    this.owner = this.identity();
    const document = this.timeline.window.document;
    const parentElement = _0xd271b1.bridge.renderer.domElement.parentElement;
    this.layer = document.createElement("div");
    this.layer.className = "storyboard-3d-director-quad";
    this.layer.innerHTML = "<canvas data-director-quad tabindex=\"0\" aria-label=\"四视图，拖动选中物体，滚轮缩放，右键拖动平移\"></canvas><span>透视</span><span>俯视</span><span>正视</span><span>右视</span><button type=\"button\" data-director-quad-close>关闭四视图</button>";
    parentElement.append(this.layer);
    this.canvas = this.layer.querySelector("canvas");
    this.renderer = new ThreeRuntime.WebGLRenderer({
      canvas: this.canvas,
      antialias: true,
      alpha: true
    });
    this.renderer.outputColorSpace = _0xd271b1.bridge.renderer.outputColorSpace;
    this.renderer.toneMapping = _0xd271b1.bridge.renderer.toneMapping;
    this.renderer.toneMappingExposure = _0xd271b1.bridge.renderer.toneMappingExposure;
    this.cameras = [new ThreeRuntime.PerspectiveCamera(), ...Array.from({
      length: 3
    }, () => new ThreeRuntime.OrthographicCamera())];
    this.abort = new this.timeline.window.AbortController();
    const signal = this.abort.signal;
    this.layer.addEventListener("pointerdown", _0x41a959 => this.down(_0x41a959), {
      capture: true,
      signal: signal
    });
    this.layer.addEventListener("contextmenu", event_1800af => event_1800af.preventDefault(), {
      signal: signal
    });
    this.layer.querySelector("button").addEventListener("click", () => this.destroy(), {
      signal: signal
    });
    this.layer.addEventListener("wheel", event_4f1fef => {
      event_4f1fef.preventDefault();
      event_4f1fef.stopPropagation();
      this.scale = Math.max(1, Math.min(1000, this.scale * (event_4f1fef.deltaY > 0 ? 1.1 : 0.9)));
    }, {
      signal: signal,
      passive: false
    });
    this.layer.addEventListener("keydown", event => {
      if (event.key === "Escape") {
        event.preventDefault();
        event.stopImmediatePropagation();
        if (this.cancel) {
          this.cancel();
        } else {
          this.destroy();
        }
      }
    }, {
      capture: true,
      signal: signal
    });
    let _0x227d0d = 0;
    const _0x43d6bf = _0x501182 => {
      if (!this.layer?.isConnected || _0xd271b1.disposed || this.owner !== this.identity()) {
        this.destroy();
        return;
      }
      if (_0x501182 - _0x227d0d > 33) {
        this.paint();
        _0x227d0d = _0x501182;
      }
      this.frame = this.timeline.window.requestAnimationFrame(_0x43d6bf);
    };
    this.canvas.focus();
    this.frame = this.timeline.window.requestAnimationFrame(_0x43d6bf);
  }
  paint() {
    const _0x598d68 = Math.max(2, this.canvas.clientWidth);
    const _0x1d99b9 = Math.max(2, this.canvas.clientHeight);
    const _0x2b9cea = Math.floor(_0x598d68 / 2);
    const _0x4989d3 = Math.floor(_0x1d99b9 / 2);
    if (this.canvas.width !== _0x598d68 || this.canvas.height !== _0x1d99b9) {
      this.renderer.setSize(_0x598d68, _0x1d99b9, false);
    }
    const camera = this.runtime.bridge.camera;
    const vector3 = new ThreeRuntime.Vector3(...this.offset);
    const _0x2d14aa = this.cameras[0];
    _0x2d14aa.position.copy(camera.position);
    _0x2d14aa.quaternion.copy(camera.quaternion);
    Object.assign(_0x2d14aa, {
      aspect: _0x2b9cea / _0x4989d3,
      near: camera.near,
      far: camera.far,
      fov: camera.fov || 35
    });
    _0x2d14aa.updateProjectionMatrix();
    [[0, 1, 0], [0, 0, 1], [1, 0, 0]].forEach((_0x35d6a6, _0x5b0cad) => {
      const _0x4feded = this.cameras[_0x5b0cad + 1];
      _0x4feded.position.copy(vector3).addScaledVector(new ThreeRuntime.Vector3(..._0x35d6a6), 1000);
      _0x4feded.up.set(0, _0x5b0cad === 0 ? 0 : 1, _0x5b0cad === 0 ? -1 : 0);
      _0x4feded.lookAt(vector3);
      Object.assign(_0x4feded, {
        left: -this.scale * _0x2b9cea / _0x4989d3 / 2,
        right: this.scale * _0x2b9cea / _0x4989d3 / 2,
        top: this.scale / 2,
        bottom: -this.scale / 2,
        near: 0.01,
        far: 3000
      });
      _0x4feded.updateProjectionMatrix();
      _0x4feded.updateMatrixWorld();
    });
    this.runtime.bridge._withCleanCaptureFrame(() => {
      this.renderer.setScissorTest(true);
      this.cameras.forEach((_0x444018, _0x535801) => {
        const _0x50b5af = _0x535801 % 2 * _0x2b9cea;
        const _0xd34454 = _0x535801 < 2 ? _0x4989d3 : 0;
        this.renderer.setViewport(_0x50b5af, _0xd34454, _0x2b9cea, _0x4989d3);
        this.renderer.setScissor(_0x50b5af, _0xd34454, _0x2b9cea, _0x4989d3);
        this.renderer.render(this.runtime.bridge.scene, _0x444018);
      });
      this.renderer.setScissorTest(false);
    });
  }
  ray(event, _0x57fe5f) {
    const boundingClientRect = this.canvas.getBoundingClientRect();
    const _0x1a9430 = {
      left: boundingClientRect.left + _0x57fe5f % 2 * boundingClientRect.width / 2,
      top: boundingClientRect.top + Math.floor(_0x57fe5f / 2) * boundingClientRect.height / 2,
      width: boundingClientRect.width / 2,
      height: boundingClientRect.height / 2
    };
    const _0x19bfb3 = clientToViewportNdc(event.clientX, event.clientY, _0x1a9430);
    if (!_0x19bfb3) {
      return null;
    }
    const raycaster = new ThreeRuntime.Raycaster();
    raycaster.setFromCamera(_0x19bfb3, this.cameras[_0x57fe5f]);
    return raycaster.ray;
  }
  down(event) {
    if (event.target !== this.canvas || ![0, 2].includes(event.button)) {
      return;
    }
    event.preventDefault();
    event.stopImmediatePropagation();
    this.canvas.focus();
    const boundingClientRect = this.canvas.getBoundingClientRect();
    const _0x773333 = (event.clientX >= boundingClientRect.left + boundingClientRect.width / 2 ? 1 : 0) + (event.clientY >= boundingClientRect.top + boundingClientRect.height / 2 ? 2 : 0);
    const {
      project: project,
      scene: scene,
      editorState: editorState
    } = this.timeline._context();
    const _0x1ce723 = scene.objects.find(_0x5e5936 => _0x5e5936.id === editorState.selectedObjectIds.at(-1));
    const _0xcbb9f7 = event.button === 2;
    if (!_0xcbb9f7 && (!_0x1ce723 || _0x1ce723.locked || _0x1ce723.type === "group")) {
      this.timeline.setMessage?.("请先在对象列表选择一个已解锁物体。");
      return;
    }
    const previewTransform = !_0xcbb9f7 && (this.timeline.getPreviewTransform(_0x1ce723.id) || _0x1ce723.transform);
    const _0x41f2e4 = _0x773333 === 2 ? 2 : _0x773333 === 3 ? 0 : 1;
    const _0x51ed40 = _0xcbb9f7 ? [...this.offset] : [...previewTransform.position];
    const _0x5af659 = this.ray(event, _0x773333);
    const _0x1dd9f5 = _0x5af659 && intersectRayWithAxisPlane(_0x5af659.origin.toArray(), _0x5af659.direction.toArray(), _0x41f2e4, _0x51ed40[_0x41f2e4]);
    if (!_0x1dd9f5) {
      return;
    }
    const _0x572a12 = JSON.stringify(scene);
    const abortController = new this.timeline.window.AbortController();
    let _0x16b6d7 = _0x51ed40;
    this.cancel?.();
    this.cancel = () => {
      abortController.abort();
      if (!_0xcbb9f7) {
        this.runtime.clearObjectTransformPreview(_0x1ce723.id);
      }
      this.cancel = null;
    };
    this.timeline.window.addEventListener("pointermove", event_1b1539 => {
      if (event_1b1539.pointerId !== event.pointerId) {
        return;
      }
      const _0xc36e34 = this.ray(event_1b1539, _0x773333);
      const _0x4030eb = _0xc36e34 && intersectRayWithAxisPlane(_0xc36e34.origin.toArray(), _0xc36e34.direction.toArray(), _0x41f2e4, _0x51ed40[_0x41f2e4]);
      if (!_0x4030eb) {
        return;
      }
      _0x16b6d7 = _0x51ed40.map((_0x1f587, _0xded9e4) => _0x1f587 + (_0x4030eb[_0xded9e4] - _0x1dd9f5[_0xded9e4]) * (_0xcbb9f7 ? -1 : 1));
      if (_0xcbb9f7) {
        this.offset = _0x16b6d7;
      } else {
        this.runtime.previewObjectTransforms({
          [_0x1ce723.id]: {
            ...previewTransform,
            position: _0x16b6d7
          }
        });
      }
    }, {
      signal: abortController.signal
    });
    this.timeline.window.addEventListener("pointercancel", () => this.cancel?.(), {
      signal: abortController.signal
    });
    this.timeline.window.addEventListener("pointerup", event_e88e9b => {
      if (event_e88e9b.pointerId !== event.pointerId) {
        return;
      }
      this.cancel?.();
      if (_0xcbb9f7 || this.owner !== this.identity() || _0x572a12 !== JSON.stringify(this.timeline._context().scene)) {
        return;
      }
      if (this.timeline.recordObjectTransforms({
        [_0x1ce723.id]: {
          ...previewTransform,
          position: _0x16b6d7
        }
      }, "move")) {
        this.timeline.requestRender?.();
        return;
      }
      this.timeline.commitMutation({
        type: "director-quad-transform",
        label: "四视图移动物体",
        mutate: _0x2fdffe => {
          if (_0x2fdffe.id === project.id) {
            const _0x183c69 = _0x2fdffe.scenes.find(_0x4b41c6 => _0x4b41c6.id === scene.id)?.objects.find(_0xfab3ac => _0xfab3ac.id === _0x1ce723.id);
            if (_0x183c69) {
              _0x183c69.transform.position = [..._0x16b6d7];
            }
          }
          return _0x2fdffe;
        }
      });
    }, {
      signal: abortController.signal
    });
  }
  destroy() {
    this.cancel?.();
    this.abort?.abort();
    if (this.frame != null) {
      this.timeline.window.cancelAnimationFrame(this.frame);
    }
    this.frame = null;
    this.renderer?.dispose();
    this.renderer?.forceContextLoss();
    this.renderer = null;
    this.layer?.remove();
    this.layer = null;
  }
}
