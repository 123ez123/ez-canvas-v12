import { createDirectorClip, duplicateDirectorClip, editDirectorClip, copyDirectorClip, pasteDirectorClip } from "./directorClips.js";
import { collectDirectorKeys, directorKeyIdentity } from "./directorTimelineOperations.js";
const escape = _0x3e1edf => String(_0x3e1edf).replaceAll("&", "&amp;").replaceAll("\"", "&quot;").replaceAll("<", "&lt;");
export class DirectorClipTimeline {
  constructor(_0x36a457) {
    this.timeline = _0x36a457;
    this.selected = null;
    this.clipboard = null;
    this.onDown = _0x5ac8fc => this.drag(_0x5ac8fc);
  }
  render(_0x55b4ba) {
    const _0xdcb119 = [...(_0x55b4ba.motionClips || []).map(_0x24566a => ({
      ..._0x24566a,
      kind: "motion",
      label: _0x24566a.name
    })), ..._0x55b4ba.actionClips.map(_0x5f0a15 => ({
      ..._0x5f0a15,
      kind: "action",
      label: "动作 · " + _0x5f0a15.actionId
    }))];
    return "<div class=\"storyboard-3d-director-fields\"><button data-storyboard-3d-action=\"timeline-clip-create\">选中关键帧组成片段</button><button data-storyboard-3d-action=\"timeline-clip-copy\">复制片段</button><button data-storyboard-3d-action=\"timeline-clip-paste\">粘贴片段到播放头</button><button data-storyboard-3d-action=\"timeline-clip-duplicate\">紧后复制片段</button><button data-storyboard-3d-action=\"timeline-clip-delete\">删除片段</button></div>\n    " + _0xdcb119.map(_0x19ef9a => "<div class=\"storyboard-3d-timeline-row\"><div class=\"storyboard-3d-timeline-track-label\">" + escape(_0x19ef9a.label) + "</div><div class=\"storyboard-3d-timeline-lane\"><div role=\"button\" tabindex=\"0\" class=\"storyboard-3d-motion-clip " + (this.selected?.id === _0x19ef9a.id ? "is-selected" : "") + "\" data-storyboard-3d-action=\"timeline-clip-select\" data-clip-kind=\"" + _0x19ef9a.kind + "\" data-clip-id=\"" + escape(_0x19ef9a.id) + "\" style=\"--clip-start:" + _0x19ef9a.start / _0x55b4ba.duration * 100 + "%;--clip-width:" + (_0x19ef9a.end - _0x19ef9a.start) / _0x55b4ba.duration * 100 + "%\"><span data-clip-edge=\"start\" aria-label=\"裁剪片段开始\"></span><b>" + _0x19ef9a.start.toFixed(2) + "–" + _0x19ef9a.end.toFixed(2) + "s</b><span data-clip-edge=\"end\" aria-label=\"裁剪片段结束\"></span></div></div></div>").join("");
  }
  bind() {
    const _0x4f2222 = this.timeline.getRoot?.();
    if (_0x4f2222 === this.root) {
      return;
    }
    this.root?.removeEventListener("pointerdown", this.onDown, true);
    this.root = _0x4f2222;
    _0x4f2222?.addEventListener("pointerdown", this.onDown, true);
  }
  handleClick(_0x2b4231, _0x44f6c9) {
    if (!_0x2b4231.startsWith("timeline-clip-")) {
      return false;
    }
    const animation = this.timeline._context().shot?.animation;
    if (!animation) {
      return true;
    }
    const selected = this.selected;
    const _0x286a64 = selected && (selected.kind === "action" ? animation.actionClips : animation.motionClips)?.find(_0x42d999 => _0x42d999.id === selected.id);
    switch (_0x2b4231) {
      case "timeline-clip-select":
        this.selected = {
          id: _0x44f6c9.dataset.clipId,
          kind: _0x44f6c9.dataset.clipKind
        };
        break;
      case "timeline-clip-create":
        this.timeline.editing.mutate("创建运动片段", _0x33a71f => createDirectorClip(_0x33a71f, collectDirectorKeys(_0x33a71f).filter(_0x148df9 => this.timeline.editing.selected.has(directorKeyIdentity(_0x148df9))).map(({
          key: _0x483fd9
        }) => _0x483fd9.id)));
        break;
      case "timeline-clip-copy":
        if (_0x286a64) {
          this.clipboard = {
            projectId: this.timeline._context().project.id,
            shotId: this.timeline._context().shot.id,
            value: copyDirectorClip(animation, selected.kind, selected.id)
          };
        }
        break;
      case "timeline-clip-paste":
        if (this.clipboard?.projectId === this.timeline._context().project.id && this.clipboard.shotId === this.timeline._context().shot.id) {
          this.timeline.editing.mutate("粘贴片段", _0x1d65e9 => pasteDirectorClip(_0x1d65e9, this.clipboard.value, this.timeline._timeForShot(this.timeline._context().shot)));
        }
        break;
      case "timeline-clip-duplicate":
        if (_0x286a64) {
          this.timeline.editing.mutate("紧后复制片段", _0x4d5b65 => duplicateDirectorClip(_0x4d5b65, selected.kind, selected.id, _0x286a64.end));
        }
        break;
      case "timeline-clip-delete":
        if (_0x286a64) {
          this.timeline.editing.mutate("删除片段", _0x3bc1e5 => {
            if (selected.kind === "action") {
              _0x3bc1e5.actionClips = _0x3bc1e5.actionClips.filter(_0x5585ea => _0x5585ea.id !== _0x286a64.id);
            } else {
              const set = new Set(_0x286a64.keyframeIds);
              _0x3bc1e5.motionClips = _0x3bc1e5.motionClips.filter(_0x58c61c => _0x58c61c.id !== _0x286a64.id);
              _0x3bc1e5.cameraKeyframes = _0x3bc1e5.cameraKeyframes.filter(_0x49de5f => !set.has(_0x49de5f.id));
              _0x3bc1e5.objectTracks.forEach(_0x459c10 => {
                for (const _0xcd2350 of ["positionKeyframes", "rotationKeyframes", "scaleKeyframes"]) {
                  _0x459c10[_0xcd2350] = _0x459c10[_0xcd2350].filter(_0x42f6f7 => !set.has(_0x42f6f7.id));
                }
              });
            }
            return _0x3bc1e5;
          });
        }
        break;
    }
    this.timeline.requestRender?.();
    return true;
  }
  drag(event) {
    const _0x70d70 = event.target.closest?.(".storyboard-3d-motion-clip");
    if (!_0x70d70 || event.button !== 0) {
      return;
    }
    event.preventDefault();
    event.stopImmediatePropagation();
    this.selected = {
      id: _0x70d70.dataset.clipId,
      kind: _0x70d70.dataset.clipKind
    };
    const {
      shot: shot,
      project: project
    } = this.timeline._context();
    const animation = shot.animation;
    const _0xb93ce3 = (this.selected.kind === "action" ? animation.actionClips : animation.motionClips).find(_0x395257 => _0x395257.id === this.selected.id);
    const _0x549018 = {
      ...this.selected
    };
    const clipEdge = event.target.dataset.clipEdge;
    const boundingClientRect = _0x70d70.parentElement.getBoundingClientRect();
    const clientX = event.clientX;
    const abortController = new this.timeline.window.AbortController();
    this.cancel?.();
    const _0x24b63e = JSON.stringify(animation);
    let start = _0xb93ce3.start;
    let end = _0xb93ce3.end;
    this.cancel = () => {
      abortController.abort();
      _0x70d70.style.setProperty("--clip-start", _0xb93ce3.start / animation.duration * 100 + "%");
      _0x70d70.style.setProperty("--clip-width", (_0xb93ce3.end - _0xb93ce3.start) / animation.duration * 100 + "%");
      this.cancel = null;
    };
    this.timeline.window.addEventListener("pointermove", event_28735c => {
      if (event_28735c.pointerId !== event.pointerId) {
        return;
      }
      let _0x38d49a = Math.round((event_28735c.clientX - clientX) / boundingClientRect.width * animation.duration * animation.fps) / animation.fps;
      const _0x53000e = clipEdge === "end" ? _0xb93ce3.end : _0xb93ce3.start;
      const _0x1a9c92 = {
        ...animation,
        actionClips: animation.actionClips.filter(_0x2dc8e3 => _0x2dc8e3.id !== _0xb93ce3.id),
        motionClips: (animation.motionClips || []).filter(_0x148d55 => _0x148d55.id !== _0xb93ce3.id)
      };
      _0x38d49a = this.timeline.editing.snapTime(_0x53000e + _0x38d49a, _0x1a9c92, boundingClientRect.width, event_28735c.altKey, _0xb93ce3.keyframeIds || []) - _0x53000e;
      start = clipEdge === "end" ? _0xb93ce3.start : _0xb93ce3.start + _0x38d49a;
      end = clipEdge === "start" ? _0xb93ce3.end : _0xb93ce3.end + _0x38d49a;
      _0x70d70.style.setProperty("--clip-start", start / animation.duration * 100 + "%");
      _0x70d70.style.setProperty("--clip-width", Math.max(0, end - start) / animation.duration * 100 + "%");
    }, {
      signal: abortController.signal
    });
    this.timeline.window.addEventListener("pointercancel", () => this.cancel?.(), {
      signal: abortController.signal
    });
    this.timeline.window.addEventListener("keydown", event2 => {
      if (event2.key === "Escape") {
        event2.preventDefault();
        event2.stopImmediatePropagation();
        this.cancel?.();
      }
    }, {
      capture: true,
      signal: abortController.signal
    });
    this.timeline.window.addEventListener("pointerup", event_5ce44a => {
      if (event_5ce44a.pointerId !== event.pointerId) {
        return;
      }
      this.cancel?.();
      const _0x6d0e17 = this.timeline._context();
      if (_0x6d0e17.project.id !== project.id || _0x6d0e17.shot.id !== shot.id || _0x24b63e !== JSON.stringify(_0x6d0e17.shot.animation)) {
        return;
      }
      this.timeline.editing.mutate("移动或裁剪片段", _0x2be694 => editDirectorClip(_0x2be694, {
        ..._0x549018,
        start: start,
        end: end,
        move: !clipEdge
      }));
    }, {
      once: true,
      signal: abortController.signal
    });
  }
  handleKey(event) {
    const _0x141a7f = event.target.closest?.(".storyboard-3d-motion-clip");
    if (!_0x141a7f) {
      return false;
    }
    this.selected = {
      kind: _0x141a7f.dataset.clipKind,
      id: _0x141a7f.dataset.clipId
    };
    const _0x21a7c2 = event.key.toLowerCase();
    const ctrlKey = event.ctrlKey || event.metaKey;
    const _0x56d3cc = ctrlKey && _0x21a7c2 === "c" ? "copy" : ctrlKey && _0x21a7c2 === "v" ? "paste" : ["delete", "backspace"].includes(_0x21a7c2) ? "delete" : ["enter", " "].includes(_0x21a7c2) ? "select" : null;
    if (!_0x56d3cc) {
      return false;
    }
    event.preventDefault();
    event.stopImmediatePropagation();
    this.handleClick("timeline-clip-" + _0x56d3cc, _0x141a7f);
    return true;
  }
  destroy() {
    this.cancel?.();
    this.root?.removeEventListener("pointerdown", this.onDown, true);
    this.root = null;
  }
}
