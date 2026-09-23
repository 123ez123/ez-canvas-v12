import { addDirectorCameraPathPoint, readDirectorCameraPath, removeDirectorCameraPathPoint, updateDirectorCameraPathPoint } from "./directorCameraPath.js";
import { normalizeStoryboard3DShotAnimation } from "./shotAnimation.js";
import { renderDirectorCameraPathPanel } from "./directorCameraPathPanel.js";
import { adjustSpatialCamera } from "../../core/math.js";
import { authorDirectorPath } from "./directorPathAuthoring.js";
import { smoothDirectorKeys, sampleSpatialCurve } from "./directorCurves.js";
import { DirectorCurveEditor } from "./directorCurveEditor.js";
export class DirectorCameraPathController {
  constructor(_0x39b7a9) {
    this.timeline = _0x39b7a9;
    this.curves = new DirectorCurveEditor(this);
    this.active = false;
    this.drawing = false;
    this.plane = 1;
    this.planeOffset = 1.6;
    this.selectedId = "";
    this.drawMode = "points";
    this.drawDuration = 3;
    this.objectId = "";
    this.frame = null;
    this.onDown = _0xe7696a => this.pointerDown(_0xe7696a);
    this.onMove = _0x2b32f4 => this.pointerMove(_0x2b32f4);
    this.onUp = _0x228543 => this.pointerEnd(_0x228543);
    this.onCancel = _0x5a112c => this.pointerEnd(_0x5a112c, true);
    this.onKey = event => {
      if (this.curves.key(event)) {
        return true;
      }
      const _0x253eb4 = event.target.closest?.("[data-camera-path-point]");
      if (this.active && _0x253eb4 && ["Enter", " "].includes(event.key)) {
        event.preventDefault();
        event.stopImmediatePropagation();
        this.select(this.points()[Number(_0x253eb4.dataset.cameraPathPoint)]?.id);
        return true;
      }
      if (!this.active || event.key !== "Escape") {
        return;
      }
      event.preventDefault();
      event.stopImmediatePropagation();
      if (this.curves.cancel) {
        this.curves.cancel();
      } else if (this.cancelDrawing) {
        this.cancelDrawing();
      } else if (this.drag) {
        this.pointerEnd(null, true);
      } else {
        this.stop();
        this.timeline.requestRender?.();
      }
      return true;
    };
    this.onWheel = event => {
      if (this.objectId || !event.altKey || !event.target.closest?.("[data-camera-path-monitor]") || !this.selected()) {
        return;
      }
      event.preventDefault();
      event.stopImmediatePropagation();
      this.change({
        camera: adjustSpatialCamera(this.selected().camera, 0, -event.deltaY, true)
      });
    };
  }
  context() {
    return this.timeline._context();
  }
  identity() {
    const {
      project: project,
      scene: scene,
      shot: shot
    } = this.context();
    return project?.id + ":" + scene?.id + ":" + shot?.id;
  }
  points() {
    const animation = this.context().shot?.animation;
    if (!this.objectId) {
      return readDirectorCameraPath(animation);
    }
    const set = new Set(animation?.objectPaths?.[this.objectId]?.pointIds || []);
    return (animation?.objectTracks?.find(_0x42e1be => _0x42e1be.objectId === this.objectId)?.positionKeyframes || []).filter(_0x5be87a => set.has(_0x5be87a.id)).map(_0x40dfce => ({
      ..._0x40dfce,
      camera: {
        ...this.context().shot.camera,
        position: _0x40dfce.value
      }
    }));
  }
  selected() {
    return this.points().find(_0x23b821 => _0x23b821.id === this.selectedId) || this.points()[0];
  }
  render(_0x22b0c1) {
    return renderDirectorCameraPathPanel(this, _0x22b0c1);
  }
  commit(_0x1c2d19) {
    if (this.objectId && this.context().scene?.objects.find(_0xdd0ce6 => _0xdd0ce6.id === this.objectId)?.locked) {
      throw new Error("请先解锁物体再编辑路径。");
    }
    this.timeline.stopPlayback({
      render: false
    });
    this.timeline._mutateAnimation("camera-path", "编辑摄像机轨道", _0x1bc366 => normalizeStoryboard3DShotAnimation(_0x1c2d19(_0x1bc366)));
    const _0x499bf4 = this.selected();
    if (_0x499bf4) {
      this.timeline._sampleAt(_0x499bf4.time);
    }
    this.timeline.requestRender?.();
  }
  change(_0x5f1cb8) {
    const _0x5bf30b = this.selected();
    if (!_0x5bf30b) {
      return;
    }
    try {
      this.commit(_0x164b6d => {
        if (!this.objectId) {
          return updateDirectorCameraPathPoint(_0x164b6d, _0x5bf30b.id, _0x5f1cb8);
        }
        const _0x44ab94 = _0x164b6d.objectTracks.find(_0x3c52d0 => _0x3c52d0.objectId === this.objectId);
        const _0x3627ab = _0x44ab94?.positionKeyframes.find(_0x4cbba2 => _0x4cbba2.id === _0x5bf30b.id);
        if (!_0x3627ab) {
          return _0x164b6d;
        }
        if (_0x5f1cb8.camera) {
          _0x3627ab.value = [..._0x5f1cb8.camera.position];
        }
        if (_0x5f1cb8.time != null) {
          const _0x154951 = Math.round(Number(_0x5f1cb8.time) * _0x164b6d.fps) / _0x164b6d.fps;
          if (_0x154951 < 0 || _0x154951 > 3600 || _0x44ab94.positionKeyframes.some(_0x426eda => _0x426eda.id !== _0x5bf30b.id && Math.abs(_0x426eda.time - _0x154951) < 0.5 / _0x164b6d.fps)) {
            throw new Error("该时间无效或已有控制点。");
          }
          const time = _0x3627ab.time;
          _0x3627ab.time = _0x154951;
          const _0x2053a8 = _0x44ab94.rotationKeyframes.find(_0x2447c9 => Math.abs(_0x2447c9.time - time) < 0.5 / _0x164b6d.fps);
          if (_0x2053a8) {
            _0x2053a8.time = _0x154951;
          }
        }
        if (_0x5f1cb8.easing) {
          _0x3627ab.easing = _0x5f1cb8.easing;
          delete _0x3627ab.easingCurve;
        }
        for (const _0xb6126e of ["inTangent", "outTangent", "easingCurve"]) {
          if (Object.hasOwn(_0x5f1cb8, _0xb6126e)) {
            if (_0x5f1cb8[_0xb6126e]) {
              _0x3627ab[_0xb6126e] = [..._0x5f1cb8[_0xb6126e]];
            } else {
              delete _0x3627ab[_0xb6126e];
            }
          }
        }
        return _0x164b6d;
      });
    } catch (error_45011c) {
      this.timeline.setMessage?.(error_45011c.message);
    }
  }
  handleClick(_0x27d484) {
    if (!_0x27d484.startsWith("timeline-camera-path-")) {
      return false;
    }
    try {
      if (_0x27d484 === "timeline-camera-path-edit") {
        if (this.active) {
          this.stop();
        } else {
          this.timeline.stopPlayback({
            render: false,
            clear: true
          });
          this.active = true;
          this.owner = this.identity();
          this.drawing = !this.points().length;
          this.timeline.multiView?.destroy();
          this.selectedId = this.selected()?.id || "";
          this.sync();
        }
      } else if (_0x27d484 === "timeline-camera-path-draw") {
        this.drawing = !this.drawing;
      } else if (_0x27d484 === "timeline-camera-path-focus") {
        const _0x5cf84c = this.viewport?.frameSceneView(this.points().map(_0x19a7dd => _0x19a7dd.camera.position));
        if (_0x5cf84c) {
          this.timeline.getRuntime?.()?.setViewProjection("perspective");
          this.timeline.getRuntime?.()?.commitSceneView(_0x5cf84c);
        }
      } else if (_0x27d484 === "timeline-camera-path-smooth") {
        this.commit(_0x5434a5 => {
          const set = new Set(this.points().map(_0x26fe64 => _0x26fe64.id));
          const _0x2ba5fb = this.objectId ? _0x5434a5.objectTracks.find(_0x4adc62 => _0x4adc62.objectId === this.objectId)?.positionKeyframes || [] : _0x5434a5.cameraKeyframes;
          smoothDirectorKeys(_0x2ba5fb.filter(_0x3b14a0 => set.has(_0x3b14a0.id)));
          return _0x5434a5;
        });
      } else if (_0x27d484 === "timeline-camera-path-linear") {
        this.commit(_0x499d75 => {
          const set = new Set(this.points().map(_0x5726d5 => _0x5726d5.id));
          const _0x1e96b8 = this.objectId ? _0x499d75.objectTracks.find(_0x3db35a => _0x3db35a.objectId === this.objectId)?.positionKeyframes || [] : _0x499d75.cameraKeyframes;
          _0x1e96b8.filter(_0x143c6f => set.has(_0x143c6f.id)).forEach(_0x5233c3 => {
            delete _0x5233c3.inTangent;
            delete _0x5233c3.outTangent;
          });
          return _0x499d75;
        });
      } else if (_0x27d484 === "timeline-camera-path-delete" && this.selected()) {
        this.commit(_0x130f6f => {
          if (!this.objectId) {
            return removeDirectorCameraPathPoint(_0x130f6f, this.selected().id);
          }
          const _0x4254ed = _0x130f6f.objectTracks.find(_0x1411e4 => _0x1411e4.objectId === this.objectId);
          const _0x119b8c = this.selected();
          _0x4254ed.positionKeyframes = _0x4254ed.positionKeyframes.filter(_0x5b2155 => _0x5b2155.id !== _0x119b8c.id);
          _0x4254ed.rotationKeyframes = _0x4254ed.rotationKeyframes.filter(_0x451762 => Math.abs(_0x451762.time - _0x119b8c.time) >= 0.5 / _0x130f6f.fps);
          return _0x130f6f;
        });
      }
      this.timeline.requestRender?.();
    } catch (error_407121) {
      this.timeline.setMessage?.(error_407121.message);
    }
    return true;
  }
  handleChange(_0x37134a) {
    if (this.curves.change(_0x37134a)) {
      return true;
    }
    const target = _0x37134a.target;
    if (target.matches?.("[data-camera-path-object]")) {
      this.objectId = target.value === "camera" ? "" : this.context().scene.objects.filter(_0x42eb05 => !["camera", "light", "group"].includes(_0x42eb05.type))[Number(target.value)]?.id || "";
      this.selectedId = "";
      this.planeOffset = this.context().scene.objects.find(_0x51271d => _0x51271d.id === this.objectId)?.transform.position[this.plane] ?? 1.6;
      this.timeline.requestRender?.();
      return true;
    }
    if (target.matches?.("[data-camera-path-draw-mode]")) {
      this.drawMode = target.value;
      return true;
    }
    if (target.matches?.("[data-camera-path-draw-duration]")) {
      this.drawDuration = Math.max(0.1, Math.min(3600, Number(target.value) || 3));
      return true;
    }
    if (target.matches?.("[data-camera-path-selection]")) {
      this.select(this.points()[Number(target.value)]?.id);
      return true;
    }
    if (target.matches?.("[data-camera-path-plane]")) {
      this.plane = Number(target.value);
      this.planeOffset = this.selected()?.camera.position[this.plane] || 0;
      this.timeline.requestRender?.();
      return true;
    }
    if (target.matches?.("[data-camera-path-easing]")) {
      this.change({
        easing: target.value
      });
      return true;
    }
    if (!target.matches?.("[data-camera-path-field]")) {
      return false;
    }
    const cameraPathField = target.dataset.cameraPathField;
    const _0x4e1b84 = Number(target.value);
    if (!Number.isFinite(_0x4e1b84)) {
      return true;
    }
    if (cameraPathField === "planeOffset") {
      this.planeOffset = _0x4e1b84;
      return true;
    }
    const _0xd9ca76 = this.selected();
    if (!_0xd9ca76) {
      return true;
    }
    if (cameraPathField === "time") {
      if (_0xd9ca76.time !== _0x4e1b84) {
        this.change({
          time: _0x4e1b84
        });
      }
      return true;
    }
    const _0x58525b = structuredClone(_0xd9ca76.camera);
    const [_0x1107e9, _0x35d23d] = cameraPathField.split("-");
    if (_0x35d23d != null) {
      _0x58525b[_0x1107e9][Number(_0x35d23d)] = _0x4e1b84;
    } else {
      _0x58525b[_0x1107e9] = _0x1107e9 === "roll" ? _0x4e1b84 * Math.PI / 180 : _0x4e1b84;
      if (_0x1107e9 === "focalLength") {
        delete _0x58525b.fov;
      }
    }
    if (JSON.stringify(_0x58525b) !== JSON.stringify(_0xd9ca76.camera)) {
      this.change({
        camera: _0x58525b
      });
    }
    return true;
  }
  select(_0x5a382a) {
    this.selectedId = _0x5a382a || "";
    const _0x2f2fa0 = this.selected();
    if (_0x2f2fa0) {
      this.timeline._sampleAt(_0x2f2fa0.time);
    }
    this.timeline.requestRender?.();
  }
  preview(_0x3cd3cf) {
    if (!this.active) {
      return false;
    }
    this.timeline.getRuntime?.()?.previewTimelineSample({
      ..._0x3cd3cf,
      camera: null
    });
    this.monitorCamera = _0x3cd3cf.camera;
    return true;
  }
  sync() {
    if (!this.active) {
      return;
    }
    if (this.owner !== this.identity()) {
      this.stop();
      return;
    }
    const _0xbbc2bf = this.timeline.getRuntime?.();
    if (!_0xbbc2bf || _0xbbc2bf.disposed) {
      return;
    }
    const directorViewport = _0xbbc2bf.getDirectorViewport();
    const parentElement = directorViewport.canvas.parentElement;
    if (this.viewport !== directorViewport || this.layer?.parentElement !== parentElement) {
      this.detach();
      this.viewport = directorViewport;
      const ownerDocument = parentElement.ownerDocument;
      this.layer = ownerDocument.createElement("div");
      this.layer.className = "storyboard-3d-camera-path-overlay";
      this.layer.innerHTML = "<svg data-camera-path-overlay aria-label=\"摄像机轨道控制点\"></svg><div class=\"storyboard-3d-camera-path-monitor\"><span>镜头监看</span><canvas data-camera-path-monitor aria-label=\"镜头监看，拖动调整朝向\"></canvas></div>";
      parentElement.append(this.layer);
      this.svg = this.layer.querySelector("svg");
      this.monitorCanvas = this.layer.querySelector("canvas");
      this.root = this.timeline.getRoot();
      this.root.addEventListener("pointerdown", this.onDown, true);
      this.root.addEventListener("wheel", this.onWheel, {
        capture: true,
        passive: false
      });
    }
    if (this.frame == null) {
      const _0x1849b3 = () => {
        this.frame = null;
        if (!this.active || this.owner !== this.identity() || !this.layer?.isConnected) {
          this.stop();
          return;
        }
        this.paint();
        this.frame = this.timeline.window.requestAnimationFrame(_0x1849b3);
      };
      this.frame = this.timeline.window.requestAnimationFrame(_0x1849b3);
    }
  }
  paint() {
    const _0x5972ce = this.points();
    const _0x3b1f8b = _0x5972ce.map(_0x10d428 => _0x10d428.id + ":" + Boolean(_0x10d428.inTangent || _0x10d428.outTangent)).join("|");
    if (_0x3b1f8b !== this.svg.dataset.keys) {
      this.svg.replaceChildren();
      this.svg.dataset.keys = _0x3b1f8b;
      const ownerDocument = this.svg.ownerDocument;
      for (let _0x2dc457 = 0; _0x2dc457 < Math.max(0, _0x5972ce.length - 1); _0x2dc457++) {
        const elementNS = ownerDocument.createElementNS("http://www.w3.org/2000/svg", _0x5972ce[_0x2dc457].outTangent || _0x5972ce[_0x2dc457 + 1].inTangent ? "path" : "line");
        elementNS.dataset.segment = String(_0x2dc457);
        this.svg.append(elementNS);
      }
      _0x5972ce.forEach((_0x5ef537, _0x20e77e) => {
        const elementNS = ownerDocument.createElementNS("http://www.w3.org/2000/svg", "circle");
        elementNS.dataset.cameraPathPoint = String(_0x20e77e);
        elementNS.setAttribute("r", "9");
        elementNS.setAttribute("tabindex", "0");
        elementNS.setAttribute("role", "button");
        elementNS.setAttribute("aria-label", "摄像机控制点 " + (_0x20e77e + 1));
        this.svg.append(elementNS);
      });
    }
    const _0x3ced3b = _0x5972ce.map(_0xb238bc => this.viewport.project(this.drag?.id === _0xb238bc.id ? this.drag.camera.position : _0xb238bc.camera.position));
    this.svg.querySelectorAll("[data-segment]").forEach((element_42b43d, _0x5adeab) => {
      if (element_42b43d.tagName === "path") {
        const _0x2d2797 = Array.from({
          length: 25
        }, (_0x2c8268, _0x5215a2) => this.viewport.project(sampleSpatialCurve(_0x5972ce[_0x5adeab], _0x5972ce[_0x5adeab + 1], _0x5215a2 / 24, "camera")));
        let _0x153a80 = false;
        const _0x1b384b = _0x2d2797.map(_0x51559b => {
          if (!_0x51559b) {
            _0x153a80 = false;
            return "";
          }
          const _0x3af406 = "" + (_0x153a80 ? "L" : "M") + _0x51559b.x + " " + _0x51559b.y;
          _0x153a80 = true;
          return _0x3af406;
        }).join(" ");
        element_42b43d.setAttribute("d", _0x1b384b);
        return;
      }
      const _0x5f8aeb = _0x3ced3b[_0x5adeab];
      const _0xc7540d = _0x3ced3b[_0x5adeab + 1];
      element_42b43d.style.display = _0x5f8aeb && _0xc7540d ? "" : "none";
      if (_0x5f8aeb && _0xc7540d) {
        for (const [_0x2c1138, _0x32cf8d] of Object.entries({
          x1: _0x5f8aeb.x,
          y1: _0x5f8aeb.y,
          x2: _0xc7540d.x,
          y2: _0xc7540d.y
        })) {
          element_42b43d.setAttribute(_0x2c1138, _0x32cf8d);
        }
      }
    });
    this.svg.querySelectorAll("circle").forEach((element_2d116d, _0x348c27) => {
      const _0x2f83ae = _0x3ced3b[_0x348c27];
      element_2d116d.style.display = _0x2f83ae ? "" : "none";
      if (_0x2f83ae) {
        element_2d116d.setAttribute("cx", _0x2f83ae.x);
        element_2d116d.setAttribute("cy", _0x2f83ae.y);
      }
      element_2d116d.classList.toggle("is-selected", _0x5972ce[_0x348c27].id === this.selected()?.id);
    });
    this.layer.classList.toggle("is-drawing", this.drawing);
    const camera = !this.objectId && this.drag?.camera || this.monitorCamera || !this.objectId && this.selected()?.camera || this.context().shot.camera;
    const _0x3c588b = this.timeline.window.performance.now();
    if (!this.monitorPending && (!this.monitorPaintAt || _0x3c588b - this.monitorPaintAt > 33)) {
      this.monitorPaintAt = _0x3c588b;
      this.monitorPending = true;
      Promise.resolve(this.viewport.renderMonitor(this.monitorCanvas, camera)).catch(_0x46eee4 => {
        this.timeline.setMessage?.("镜头监看失败：" + _0x46eee4.message);
        this.stop();
      }).finally(() => {
        this.monitorPending = false;
      });
    }
  }
  pointerDown(event) {
    if (this.curves.down(event)) {
      return;
    }
    if (!this.active || event.button !== 0 || this.timeline.playing) {
      return;
    }
    const _0x285d66 = event.target.closest?.("[data-camera-path-monitor]");
    if (_0x285d66 && this.objectId) {
      event.preventDefault();
      event.stopImmediatePropagation();
      return;
    }
    const _0x19ce4d = event.target.closest?.("[data-camera-path-point]");
    const _0x97aa56 = event.target === this.viewport?.canvas || event.target === this.svg;
    if (!_0x19ce4d && !_0x285d66 && (!this.drawing || !_0x97aa56)) {
      return;
    }
    event.preventDefault();
    event.stopImmediatePropagation();
    if (!_0x19ce4d && !_0x285d66) {
      const _0x167ecb = this.viewport.pointOnPlane(event.clientX, event.clientY, this.plane, this.planeOffset);
      if (!_0x167ecb) {
        this.timeline.setMessage?.("当前视角与编辑平面平行，请旋转视角或切换编辑平面。");
        return;
      }
      if (this.drawMode === "freehand") {
        this.startFreehand(event, _0x167ecb);
        return;
      }
      try {
        if (this.objectId) {
          const _0x4dd0c0 = this.context().scene.objects.find(_0x3f6846 => _0x3f6846.id === this.objectId);
          const _0x584011 = this.points();
          this.commit(_0x3e1b7 => authorDirectorPath(_0x3e1b7, {
            object: _0x4dd0c0,
            points: [...(_0x584011.length ? _0x584011.map(_0x20831e => _0x20831e.camera.position) : [_0x4dd0c0.transform.position]), _0x167ecb],
            start: _0x584011[0]?.time ?? this.timeline._timeForShot(this.context().shot),
            duration: Math.max(1, _0x584011.length)
          }));
          this.selectedId = this.points().at(-1)?.id || "";
          this.select(this.selectedId);
          return;
        }
        const _0x4918c0 = structuredClone(this.selected()?.camera || this.context().shot.camera);
        _0x4918c0.position = _0x167ecb;
        this.commit(_0x3e6873 => {
          const _0x56df18 = addDirectorCameraPathPoint(_0x3e6873, _0x4918c0);
          this.selectedId = _0x56df18.cameraPath.pointIds.at(-1);
          return _0x56df18;
        });
      } catch (error_5d0d4e) {
        this.timeline.setMessage?.(error_5d0d4e.message);
      }
      return;
    }
    const _0x9777a = _0x19ce4d ? this.points()[Number(_0x19ce4d.dataset.cameraPathPoint)] : this.selected();
    if (!_0x9777a) {
      return;
    }
    this.selectedId = _0x9777a.id;
    this.timeline._sampleAt(_0x9777a.time);
    const _0x51302a = structuredClone(_0x9777a.camera);
    this.drag = {
      id: _0x9777a.id,
      base: structuredClone(_0x51302a),
      camera: _0x51302a,
      monitor: Boolean(_0x285d66),
      x: event.clientX,
      y: event.clientY,
      origin: this.viewport.pointOnPlane(event.clientX, event.clientY, this.plane, _0x51302a.position[this.plane]),
      snapshot: JSON.stringify(this.context().shot.animation),
      target: event.target,
      pointerId: event.pointerId
    };
    event.target.setPointerCapture?.(event.pointerId);
    const window = this.timeline.window;
    window.addEventListener("pointermove", this.onMove, true);
    window.addEventListener("pointerup", this.onUp, true);
    window.addEventListener("pointercancel", this.onCancel, true);
    event.target.addEventListener("lostpointercapture", this.onCancel);
  }
  pointerMove(event) {
    const drag = this.drag;
    if (!drag || event.pointerId !== drag.pointerId) {
      return;
    }
    event.preventDefault();
    event.stopImmediatePropagation();
    if (drag.monitor) {
      drag.camera = adjustSpatialCamera(drag.base, event.clientX - drag.x, event.clientY - drag.y);
    } else {
      const _0x555860 = this.viewport.pointOnPlane(event.clientX, event.clientY, this.plane, drag.base.position[this.plane]);
      if (_0x555860 && drag.origin) {
        drag.camera.position = drag.base.position.map((_0x41b7ed, _0x43985f) => _0x41b7ed + _0x555860[_0x43985f] - drag.origin[_0x43985f]);
      }
    }
  }
  startFreehand(_0x1b7e87, _0x3286e1) {
    const _0x27b26f = this.identity();
    const _0x43fd5a = JSON.stringify(this.context().shot.animation);
    const _0x2d6ef5 = [_0x3286e1];
    const abortController = new this.timeline.window.AbortController();
    this.cancelDrawing = () => {
      abortController.abort();
      this.cancelDrawing = null;
      this.freehandLine?.remove();
      this.freehandLine = null;
    };
    this.freehandLine = this.svg.ownerDocument.createElementNS("http://www.w3.org/2000/svg", "polyline");
    this.svg.append(this.freehandLine);
    const _0x489f1b = event => {
      const _0x1b5b21 = this.viewport.pointOnPlane(event.clientX, event.clientY, this.plane, this.planeOffset);
      if (!_0x1b5b21 || _0x2d6ef5.length >= 100 || Math.hypot(..._0x1b5b21.map((_0x1cfdca, _0x453bd4) => _0x1cfdca - _0x2d6ef5.at(-1)[_0x453bd4])) < 0.04) {
        return;
      }
      _0x2d6ef5.push(_0x1b5b21);
      this.freehandLine.setAttribute("points", _0x2d6ef5.map(_0x352b55 => this.viewport.project(_0x352b55)).filter(Boolean).map(_0x5dc482 => _0x5dc482.x + "," + _0x5dc482.y).join(" "));
    };
    this.timeline.window.addEventListener("pointermove", _0x489f1b, {
      signal: abortController.signal
    });
    this.timeline.window.addEventListener("pointercancel", () => this.cancelDrawing?.(), {
      signal: abortController.signal
    });
    this.timeline.window.addEventListener("pointerup", () => {
      this.cancelDrawing?.();
      if (_0x27b26f !== this.identity() || _0x43fd5a !== JSON.stringify(this.context().shot.animation)) {
        return;
      }
      try {
        this.commit(_0x1f6eb6 => authorDirectorPath(_0x1f6eb6, {
          points: _0x2d6ef5,
          camera: this.selected()?.camera || this.context().shot.camera,
          object: this.context().scene.objects.find(_0x657b88 => _0x657b88.id === this.objectId),
          start: this.timeline._timeForShot(this.context().shot),
          duration: this.drawDuration,
          smooth: true
        }));
      } catch (error_17b916) {
        this.timeline.setMessage?.(error_17b916.message);
      }
    }, {
      once: true,
      signal: abortController.signal
    });
  }
  pointerEnd(event_3b2dfb, _0x3195cb = false) {
    const drag = this.drag;
    if (!drag || event_3b2dfb && event_3b2dfb.pointerId !== drag.pointerId) {
      return;
    }
    event_3b2dfb?.stopImmediatePropagation();
    this.drag = null;
    const window = this.timeline.window;
    window.removeEventListener("pointermove", this.onMove, true);
    window.removeEventListener("pointerup", this.onUp, true);
    window.removeEventListener("pointercancel", this.onCancel, true);
    drag.target.removeEventListener("lostpointercapture", this.onCancel);
    if (drag.target.hasPointerCapture?.(drag.pointerId)) {
      drag.target.releasePointerCapture(drag.pointerId);
    }
    if (_0x3195cb || this.owner !== this.identity() || drag.snapshot !== JSON.stringify(this.context().shot.animation)) {
      return;
    }
    if (JSON.stringify(drag.base) !== JSON.stringify(drag.camera)) {
      this.change({
        camera: drag.camera
      });
    } else {
      this.select(drag.id);
    }
  }
  detach() {
    this.curves.cancel?.();
    this.cancelDrawing?.();
    this.pointerEnd(null, true);
    this.root?.removeEventListener("pointerdown", this.onDown, true);
    this.root?.removeEventListener("wheel", this.onWheel, true);
    if (this.frame != null) {
      this.timeline.window.cancelAnimationFrame(this.frame);
    }
    this.frame = null;
    this.viewport?.disposeMonitor();
    this.layer?.remove();
    this.layer = null;
    this.viewport = null;
  }
  stop() {
    if (!this.active && !this.layer) {
      return;
    }
    this.active = false;
    this.drawing = false;
    this.monitorCamera = null;
    this.detach();
    this.timeline.clearPreview?.();
  }
  destroy() {
    this.stop();
  }
}
