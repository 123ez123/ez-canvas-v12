import { collectDirectorKeys, directorKeyIdentity, copyDirectorKeys, pasteDirectorKeys, deleteDirectorKeys, shiftDirectorKeys, directorSnapTime } from "./directorTimelineOperations.js";
import { normalizeStoryboard3DShotAnimation } from "./shotAnimation.js";
import { DirectorNumericDrag } from "./directorNumericDrag.js";
const selectOptions = (_0x5762c7, _0x1086cd) => _0x5762c7.map(([_0x27d5c5, _0x3b29cc]) => "<option value=\"" + _0x27d5c5 + "\" " + (_0x27d5c5 === _0x1086cd ? "selected" : "") + ">" + _0x3b29cc + "</option>").join("");
export class DirectorTimelineEditing {
  constructor(_0x55e7ce) {
    this.timeline = _0x55e7ce;
    this.selected = new Set();
    this.clipboard = [];
    this.zoom = 1;
    this.unit = "seconds";
    this.snap = true;
    this.numeric = new DirectorNumericDrag(_0x55e7ce);
    this.onDown = _0xe54197 => this.pointerDown(_0xe54197);
    this.onWheel = event => {
      const element_57ca60 = event.target.closest?.(".storyboard-3d-timeline-tracks");
      if (!element_57ca60 || !event.ctrlKey) {
        return;
      }
      event.preventDefault();
      event.stopPropagation();
      const _0x50f1d4 = (event.clientX - element_57ca60.getBoundingClientRect().left + element_57ca60.scrollLeft) / this.zoom;
      this.zoom = Math.max(1, Math.min(32, this.zoom * (event.deltaY > 0 ? 0.8 : 1.25)));
      this.applyZoom();
      element_57ca60.scrollLeft = _0x50f1d4 * this.zoom - (event.clientX - element_57ca60.getBoundingClientRect().left);
    };
  }
  context() {
    return this.timeline._context();
  }
  render() {
    const playbackRate = this.timeline.playbackRate || 1;
    return "<div class=\"storyboard-3d-director-fields storyboard-3d-timeline-editing\" data-timeline-editing>\n      <label>倍速<select data-timeline-rate>" + selectOptions([0.25, 0.5, 1, 1.5, 2, 4].map(_0x11ec88 => [_0x11ec88, _0x11ec88 + "×"]), playbackRate) + "</select></label>\n      <label>单位<select data-timeline-unit>" + selectOptions([["seconds", "秒"], ["frames", "帧"], ["milliseconds", "毫秒"]], this.unit) + "</select></label>\n      <button data-storyboard-3d-action=\"timeline-edit-prev\">−1 帧</button><button data-storyboard-3d-action=\"timeline-edit-next\">＋1 帧</button>\n      <button data-storyboard-3d-action=\"timeline-edit-zoom-out\">缩小</button><button data-storyboard-3d-action=\"timeline-edit-zoom-in\">放大</button><button data-storyboard-3d-action=\"timeline-edit-fit\">适配全部</button>\n      <label><input type=\"checkbox\" data-timeline-snap " + (this.snap ? "checked" : "") + ">端点吸附</label>\n      <button data-storyboard-3d-action=\"timeline-edit-select-all\">全选帧</button><button data-storyboard-3d-action=\"timeline-edit-copy\">复制</button><button data-storyboard-3d-action=\"timeline-edit-paste\" " + (this.clipboard.length ? "" : "disabled") + ">粘贴</button><button data-storyboard-3d-action=\"timeline-edit-delete\">删除选中</button>\n      <label>批量偏移 / 秒<input type=\"number\" step=\"0.1\" value=\"0\" data-timeline-shift></label>\n      <label>批量看向<select data-timeline-batch-target><option value=\"\">选择目标</option>" + (this.context().scene?.objects.filter(_0x1e01ef => _0x1e01ef.type === "character" || _0x1e01ef.type === "prop").map((_0x1c4f1f, _0x58bf08) => "<option value=\"" + _0x58bf08 + "\">" + String(_0x1c4f1f.name).replaceAll("&", "&amp;").replaceAll("<", "&lt;") + "</option>").join("") || "") + "</select></label>\n      <output data-timeline-selected-count>" + this.selected.size + " 项选中</output></div>";
  }
  identity(_0xd75262) {
    return directorKeyIdentity({
      type: _0xd75262.dataset.keyframeType,
      objectId: _0xd75262.dataset.objectId,
      property: _0xd75262.dataset.property,
      keyframeId: _0xd75262.dataset.keyframeId
    });
  }
  mutate(_0x3e3508, _0x906c6) {
    try {
      this.timeline.stopPlayback({
        render: false
      });
      this.timeline._mutateAnimation("timeline-edit", _0x3e3508, _0x445a45 => normalizeStoryboard3DShotAnimation(_0x906c6(_0x445a45)));
      this.timeline.syncPreview();
    } catch (error_23f08f) {
      this.timeline.setMessage?.(error_23f08f.message);
    }
  }
  handleClick(_0x5b51d8, _0x238db1, _0x1ff35e) {
    if (_0x5b51d8 === "timeline-select-keyframe") {
      const _0x912e88 = this.identity(_0x238db1);
      if (_0x1ff35e?.shiftKey || _0x1ff35e?.ctrlKey || _0x1ff35e?.metaKey) {
        if (this.selected.has(_0x912e88)) {
          this.selected.delete(_0x912e88);
        } else {
          this.selected.add(_0x912e88);
        }
        this.sync();
        return true;
      }
      if (!this.selected.has(_0x912e88)) {
        this.selected.clear();
        this.selected.add(_0x912e88);
      }
      return false;
    }
    if (!_0x5b51d8.startsWith("timeline-edit-")) {
      return false;
    }
    const {
      shot: shot
    } = this.context();
    if (!shot) {
      return true;
    }
    const storyboard3DShotAnimation = normalizeStoryboard3DShotAnimation(shot.animation);
    const _0x22e99a = this.timeline._timeForShot(shot);
    switch (_0x5b51d8.slice(14)) {
      case "prev":
        this.timeline._sampleAt(_0x22e99a - 1 / storyboard3DShotAnimation.fps);
        break;
      case "next":
        this.timeline._sampleAt(_0x22e99a + 1 / storyboard3DShotAnimation.fps);
        break;
      case "zoom-in":
        this.zoom = Math.min(32, this.zoom * 1.5);
        break;
      case "zoom-out":
        this.zoom = Math.max(1, this.zoom / 1.5);
        break;
      case "fit":
        this.zoom = 1;
        break;
      case "select-all":
        this.selected = new Set(collectDirectorKeys(storyboard3DShotAnimation).map(directorKeyIdentity));
        break;
      case "copy":
        this.clipboard = copyDirectorKeys(storyboard3DShotAnimation, this.selected);
        break;
      case "paste":
        this.mutate("粘贴关键帧", _0x44d3b5 => pasteDirectorKeys(_0x44d3b5, this.clipboard, _0x22e99a));
        break;
      case "delete":
        this.mutate("删除选中关键帧", _0x4da7bf => deleteDirectorKeys(_0x4da7bf, this.selected));
        break;
    }
    this.timeline.requestRender?.();
    return true;
  }
  handleChange(_0x16d7d8) {
    const target = _0x16d7d8.target;
    if (target.matches?.("[data-director-camera-key], [data-director-camera-key-easing]")) {
      const selectedKeyframe = this.timeline.selectedKeyframe;
      if (selectedKeyframe?.type !== "camera") {
        return true;
      }
      this.mutate("编辑摄像机关键帧", _0x2d7210 => {
        const _0x44abc4 = _0x2d7210.cameraKeyframes.find(_0x1cbdba => _0x1cbdba.id === selectedKeyframe.keyframeId);
        if (!_0x44abc4) {
          return _0x2d7210;
        }
        if (target.matches("[data-director-camera-key-easing]")) {
          _0x44abc4.easing = target.value;
          delete _0x44abc4.easingCurve;
        } else {
          const [_0x216078, _0x2b4c5] = target.dataset.directorCameraKey.split("-");
          const _0x4f6c5f = Number(target.value);
          if (!Number.isFinite(_0x4f6c5f)) {
            return _0x2d7210;
          }
          if (_0x2b4c5 != null) {
            _0x44abc4.camera[_0x216078][Number(_0x2b4c5)] = _0x4f6c5f;
          } else {
            _0x44abc4.camera[_0x216078] = _0x216078 === "roll" ? _0x4f6c5f * Math.PI / 180 : _0x4f6c5f;
          }
          if (_0x216078 === "focalLength") {
            delete _0x44abc4.camera.fov;
          }
        }
        return _0x2d7210;
      });
      return true;
    }
    if (target.matches?.("[data-timeline-rate]")) {
      this.timeline.stopPlayback({
        render: false
      });
      this.timeline.playbackRate = Number(target.value);
      return true;
    }
    if (target.matches?.("[data-timeline-unit]")) {
      this.unit = target.value;
      this.sync();
      return true;
    }
    if (target.matches?.("[data-timeline-snap]")) {
      this.snap = target.checked;
      return true;
    }
    if (target.matches?.("[data-timeline-shift]")) {
      this.mutate("批量移动关键帧", _0x12c13f => shiftDirectorKeys(_0x12c13f, this.selected, Number(target.value)));
      return true;
    }
    if (target.matches?.("[data-timeline-batch-target]") && target.value !== "") {
      const _0x56ec20 = this.context().scene.objects.filter(_0x2f58cf => _0x2f58cf.type === "character" || _0x2f58cf.type === "prop")[Number(target.value)];
      if (_0x56ec20) {
        this.mutate("批量调整看向", _0x1ead6f => {
          collectDirectorKeys(_0x1ead6f).forEach(_0x8aad7a => {
            if (!this.selected.has(directorKeyIdentity(_0x8aad7a))) {
              return;
            }
            if (_0x8aad7a.type === "camera") {
              _0x8aad7a.key.camera.target = _0x56ec20.transform.position.map((_0x5ec3ee, _0x4b8967) => _0x5ec3ee + (_0x4b8967 === 1 ? 1.2 : 0));
            } else if (_0x8aad7a.property === "rotation") {
              const _0x3e5df0 = this.context().scene.objects.find(_0x599fc4 => _0x599fc4.id === _0x8aad7a.objectId);
              if (_0x3e5df0) {
                _0x8aad7a.key.value[1] = Math.atan2(_0x56ec20.transform.position[0] - _0x3e5df0.transform.position[0], _0x56ec20.transform.position[2] - _0x3e5df0.transform.position[2]);
              }
            }
          });
          return _0x1ead6f;
        });
      }
      return true;
    }
    return false;
  }
  handleKey(event) {
    if (event.key === "Escape" && this.numeric.cancel) {
      this.numeric.cancel();
      event.preventDefault();
      event.stopImmediatePropagation();
      return true;
    }
    if (event.key === "Escape" && this.timeline.multiView.layer) {
      if (this.timeline.multiView.cancel) {
        this.timeline.multiView.cancel();
      } else {
        this.timeline.multiView.destroy();
      }
      event.preventDefault();
      event.stopImmediatePropagation();
      return true;
    }
    if (event.key === "Escape" && this.timeline.clips.cancel) {
      this.timeline.clips.cancel();
      event.preventDefault();
      event.stopImmediatePropagation();
      return true;
    }
    if (this.timeline.clips.handleKey(event)) {
      return true;
    }
    if (event.key === "Escape" && this.cancelMarquee) {
      this.cancelMarquee();
      event.preventDefault();
      event.stopImmediatePropagation();
      return true;
    }
    if (!this.timeline.isDrawerOpen() || event.target?.closest?.("input,textarea,select,[contenteditable=true]")) {
      return false;
    }
    const _0x4fe58c = event.key.toLowerCase();
    const ctrlKey = event.ctrlKey || event.metaKey;
    if (ctrlKey && ["a", "c", "v"].includes(_0x4fe58c) && event.target.closest?.("[data-storyboard-3d-shot-timeline]")) {
      this.handleClick("timeline-edit-" + {
        a: "select-all",
        c: "copy",
        v: "paste"
      }[_0x4fe58c]);
    } else if (["arrowleft", "arrowright", "arrowup", "arrowdown", "home", "end"].includes(_0x4fe58c) && event.target.closest?.("[data-storyboard-3d-shot-timeline]")) {
      const {
        shot: shot
      } = this.context();
      if (!shot) {
        return false;
      }
      const storyboard3DShotAnimation = normalizeStoryboard3DShotAnimation(shot.animation);
      const _0x465db3 = this.timeline._timeForShot(shot);
      const _0x309693 = [...new Set([0, storyboard3DShotAnimation.duration, ...collectDirectorKeys(storyboard3DShotAnimation).map(({
        key: _0x27dbe1
      }) => _0x27dbe1.time), ...storyboard3DShotAnimation.actionClips.flatMap(_0x5d134c => [_0x5d134c.start, _0x5d134c.end])])].sort((_0x60af19, _0x33cc5b) => _0x60af19 - _0x33cc5b);
      const _0x5e9378 = _0x4fe58c === "home" ? 0 : _0x4fe58c === "end" ? storyboard3DShotAnimation.duration : _0x4fe58c === "arrowup" ? _0x309693.filter(_0x442ec8 => _0x442ec8 < _0x465db3 - 0.00001).at(-1) ?? 0 : _0x4fe58c === "arrowdown" ? _0x309693.find(_0x467c9a => _0x467c9a > _0x465db3 + 0.00001) ?? storyboard3DShotAnimation.duration : _0x465db3 + (_0x4fe58c === "arrowleft" ? -1 : 1) * (event.shiftKey ? 10 : 1) / storyboard3DShotAnimation.fps;
      this.timeline.stopPlayback({
        render: false
      });
      this.timeline._sampleAt(_0x5e9378);
    } else if ((_0x4fe58c === "delete" || _0x4fe58c === "backspace") && this.selected.size && event.target.closest?.("[data-storyboard-3d-shot-timeline]")) {
      this.handleClick("timeline-edit-delete");
    } else {
      return false;
    }
    event.preventDefault();
    event.stopImmediatePropagation();
    return true;
  }
  snapTime(_0x28e246, _0x47fc94, _0x2ffda4, _0x4c7b37, _0x22c3ba = []) {
    return directorSnapTime(_0x28e246, _0x47fc94, this.snap && !_0x4c7b37 ? _0x47fc94.duration / _0x2ffda4 * 8 : 0, _0x22c3ba);
  }
  applyZoom() {
    const _0x1b7017 = this.timeline.getRoot?.()?.querySelector(".storyboard-3d-timeline-tracks");
    if (_0x1b7017) {
      _0x1b7017.style.setProperty("--director-timeline-zoom", this.zoom);
    }
  }
  sync() {
    const element_2eb5ff = this.timeline.getRoot?.();
    if (!element_2eb5ff) {
      return;
    }
    this.numeric.bind(element_2eb5ff);
    if (element_2eb5ff !== this.root) {
      this.root?.removeEventListener("pointerdown", this.onDown, true);
      this.root?.removeEventListener("wheel", this.onWheel, true);
      this.root = element_2eb5ff;
      element_2eb5ff.addEventListener("pointerdown", this.onDown, true);
      element_2eb5ff.addEventListener("wheel", this.onWheel, {
        capture: true,
        passive: false
      });
    }
    const {
      shot: shot
    } = this.context();
    if (!shot) {
      return;
    }
    const set = new Set(collectDirectorKeys(shot.animation).map(directorKeyIdentity));
    this.selected = new Set([...this.selected].filter(_0x1bbe2a => set.has(_0x1bbe2a)));
    element_2eb5ff.querySelectorAll("[data-keyframe-id]").forEach(element_177a4e => element_177a4e.classList.toggle("is-selected", this.selected.has(this.identity(element_177a4e)) || element_177a4e.dataset.keyframeId === this.timeline.selectedKeyframe?.keyframeId));
    const _0x32e184 = element_2eb5ff.querySelector("[data-timeline-selected-count]");
    if (_0x32e184) {
      _0x32e184.textContent = this.selected.size + " 项选中";
    }
    this.applyZoom();
    element_2eb5ff.querySelectorAll(".storyboard-3d-timeline-ruler > span").forEach(element_2c5abe => {
      const _0x3f1f19 = parseFloat(element_2c5abe.style.getPropertyValue("--storyboard-3d-tick-position")) / 100 * shot.animation.duration;
      element_2c5abe.querySelector("strong").textContent = this.unit === "frames" ? Math.round(_0x3f1f19 * shot.animation.fps) + "f" : this.unit === "milliseconds" ? Math.round(_0x3f1f19 * 1000) + "ms" : Number(_0x3f1f19.toFixed(2)) + "s";
    });
  }
  pointerDown(event) {
    const _0x2d86dd = event.target.closest?.(".storyboard-3d-timeline-lane");
    if (!_0x2d86dd || event.target.closest("button,.storyboard-3d-motion-clip") || event.button !== 0) {
      return;
    }
    event.preventDefault();
    event.stopImmediatePropagation();
    const root = this.root;
    const defaultView = root.ownerDocument.defaultView;
    const boundingClientRect = root.getBoundingClientRect();
    const element = root.ownerDocument.createElement("div");
    element.className = "storyboard-3d-timeline-marquee";
    root.append(element);
    const _0x5e3be8 = {
      x: event.clientX,
      y: event.clientY
    };
    const set = new Set(this.selected);
    const set2 = new Set(event.shiftKey ? this.selected : []);
    const abortController = new defaultView.AbortController();
    this.cancelMarquee?.();
    const _0x8c0a8 = () => {
      abortController.abort();
      element.remove();
      this.cancelMarquee = null;
    };
    this.cancelMarquee = () => {
      this.selected = set;
      _0x8c0a8();
      this.sync();
    };
    const _0x49a5a2 = event2 => {
      const _0x1b9dd0 = Math.min(_0x5e3be8.x, event2.clientX);
      const _0x3a6caa = Math.min(_0x5e3be8.y, event2.clientY);
      const _0x58462c = Math.max(_0x5e3be8.x, event2.clientX);
      const _0x55ae6c = Math.max(_0x5e3be8.y, event2.clientY);
      Object.entries({
        left: _0x1b9dd0 - boundingClientRect.left,
        top: _0x3a6caa - boundingClientRect.top,
        width: _0x58462c - _0x1b9dd0,
        height: _0x55ae6c - _0x3a6caa
      }).forEach(([_0x107f24, _0x16e118]) => {
        element.style[_0x107f24] = _0x16e118 + "px";
      });
      this.selected = new Set(set2);
      root.querySelectorAll("[data-keyframe-id]").forEach(element_233b9a => {
        const boundingClientRect2 = element_233b9a.getBoundingClientRect();
        if (boundingClientRect2.right >= _0x1b9dd0 && boundingClientRect2.left <= _0x58462c && boundingClientRect2.bottom >= _0x3a6caa && boundingClientRect2.top <= _0x55ae6c) {
          this.selected.add(this.identity(element_233b9a));
        }
      });
      this.sync();
    };
    defaultView.addEventListener("pointermove", _0x49a5a2, {
      signal: abortController.signal
    });
    defaultView.addEventListener("pointerup", _0x8c0a8, {
      once: true,
      signal: abortController.signal
    });
    defaultView.addEventListener("pointercancel", () => this.cancelMarquee?.(), {
      once: true,
      signal: abortController.signal
    });
  }
  destroy() {
    this.cancelMarquee?.();
    this.numeric.destroy();
    this.root?.removeEventListener("pointerdown", this.onDown, true);
    this.root?.removeEventListener("wheel", this.onWheel, true);
    this.root = null;
  }
}
