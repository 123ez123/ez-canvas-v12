import { normalizeStoryboard3DShotAnimation } from "./shotAnimation.js";
import { collectDirectorKeys, directorKeyIdentity, shiftDirectorKeys } from "./directorTimelineOperations.js";
export class TimelineKeyframeDrag {
  constructor(_0x56c592) {
    this.timeline = _0x56c592;
    this.root = null;
    this.session = null;
    this.suppressClick = false;
    this.onDown = _0x405c0b => this.start(_0x405c0b);
  }
  bind() {
    const _0x509c15 = this.timeline.getRoot?.();
    if (_0x509c15 === this.root) {
      return;
    }
    this.root?.removeEventListener("pointerdown", this.onDown);
    this.root = _0x509c15;
    _0x509c15?.addEventListener("pointerdown", this.onDown);
  }
  start(event) {
    const element_569955 = event.target.closest?.("[data-keyframe-id]");
    if (!element_569955 || event.button !== 0) {
      return;
    }
    const {
      shot: shot
    } = this.timeline._context();
    const _0x32f6c7 = element_569955.closest(".storyboard-3d-timeline-lane")?.getBoundingClientRect();
    if (!shot || !_0x32f6c7?.width) {
      return;
    }
    this.cancel();
    this.suppressClick = false;
    this.timeline.stopPlayback({
      render: false
    });
    const defaultView = this.root.ownerDocument.defaultView;
    const abortController = new defaultView.AbortController();
    const storyboard3DShotAnimation = normalizeStoryboard3DShotAnimation(shot.animation);
    const event_2cdfc8 = {
      abort: abortController,
      key: element_569955,
      lane: _0x32f6c7,
      shotId: shot.id,
      pointerId: event.pointerId,
      startX: event.clientX,
      startTime: Number(element_569955.dataset.keyframeTime),
      time: Number(element_569955.dataset.keyframeTime),
      moved: false,
      animation: storyboard3DShotAnimation
    };
    this.session = event_2cdfc8;
    const _0xa45a95 = this.timeline.editing.identity(element_569955);
    event_2cdfc8.selection = this.timeline.editing.selected.has(_0xa45a95) ? new Set(this.timeline.editing.selected) : new Set([_0xa45a95]);
    element_569955.setPointerCapture(event.pointerId);
    const _0x20bce7 = event2 => {
      if (event2.pointerId !== event_2cdfc8.pointerId) {
        return;
      }
      event_2cdfc8.moved ||= Math.abs(event2.clientX - event_2cdfc8.startX) > 3;
      if (!event_2cdfc8.moved) {
        return;
      }
      event2.preventDefault();
      const _0x35b9f2 = event_2cdfc8.startTime + (event2.clientX - event_2cdfc8.startX) / _0x32f6c7.width * storyboard3DShotAnimation.duration;
      const _0x567d68 = collectDirectorKeys(storyboard3DShotAnimation).filter(_0x2ed932 => event_2cdfc8.selection.has(directorKeyIdentity(_0x2ed932))).map(({
        key: _0x177275
      }) => _0x177275.id);
      event_2cdfc8.time = Math.max(0, Math.min(storyboard3DShotAnimation.duration, this.timeline.editing.snapTime(_0x35b9f2, storyboard3DShotAnimation, _0x32f6c7.width, event2.altKey, _0x567d68)));
      element_569955.style.setProperty("--storyboard-3d-keyframe-position", event_2cdfc8.time / storyboard3DShotAnimation.duration * 100 + "%");
      this.timeline._sampleAt(event_2cdfc8.time);
    };
    const _0xb738a3 = event_3614fa => {
      if (event_3614fa.pointerId !== event_2cdfc8.pointerId) {
        return;
      }
      this.cancel();
      if (!event_2cdfc8.moved || this.timeline._context().shot?.id !== event_2cdfc8.shotId) {
        return;
      }
      this.suppressClick = true;
      this.timeline._mutateAnimation("move-keyframe", "拖动关键帧", _0x56e299 => {
        if (event_2cdfc8.selection.size > 1) {
          try {
            return normalizeStoryboard3DShotAnimation(shiftDirectorKeys(_0x56e299, event_2cdfc8.selection, event_2cdfc8.time - event_2cdfc8.startTime));
          } catch (error_36a933) {
            this.timeline.setMessage?.(error_36a933.message);
            return _0x56e299;
          }
        }
        const _0x31077b = element_569955.dataset.keyframeType === "camera" ? _0x56e299.cameraKeyframes : _0x56e299.objectTracks.find(_0x5b00c7 => _0x5b00c7.objectId === element_569955.dataset.objectId)?.[element_569955.dataset.property + "Keyframes"];
        const _0x3df42e = _0x31077b?.find(_0x72d75d => _0x72d75d.id === element_569955.dataset.keyframeId);
        if (!_0x3df42e) {
          return _0x56e299;
        }
        if (_0x31077b.some(_0x429193 => _0x429193.id !== _0x3df42e.id && Math.abs(_0x429193.time - event_2cdfc8.time) < 0.5 / _0x56e299.fps)) {
          this.timeline.setMessage?.("该帧已有关键帧，已保留原位置。");
          return _0x56e299;
        }
        _0x3df42e.time = event_2cdfc8.time;
        return normalizeStoryboard3DShotAnimation(_0x56e299);
      });
      this.timeline.requestRender?.();
    };
    defaultView.addEventListener("pointermove", _0x20bce7, {
      signal: abortController.signal
    });
    defaultView.addEventListener("pointerup", _0xb738a3, {
      signal: abortController.signal
    });
    defaultView.addEventListener("pointercancel", () => this.cancel(), {
      signal: abortController.signal
    });
    element_569955.addEventListener("lostpointercapture", () => this.cancel(), {
      signal: abortController.signal
    });
  }
  cancel() {
    if (!this.session) {
      return;
    }
    const {
      abort: abort,
      key: key,
      startTime: startTime,
      animation: animation,
      pointerId: pointerId
    } = this.session;
    this.session = null;
    abort.abort();
    key.style.setProperty("--storyboard-3d-keyframe-position", startTime / animation.duration * 100 + "%");
    if (key.hasPointerCapture(pointerId)) {
      key.releasePointerCapture(pointerId);
    }
  }
  consumeClick(_0x16d83a) {
    const suppressClick = this.suppressClick;
    this.suppressClick = false;
    return suppressClick && _0x16d83a?.detail !== 0;
  }
  destroy() {
    this.cancel();
    this.root?.removeEventListener("pointerdown", this.onDown);
    this.root = null;
  }
}
