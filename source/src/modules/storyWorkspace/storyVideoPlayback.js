import { createWorkspaceVideoPlayback, createWorkspaceVideoProgressLoop } from "../workspaceVideoPlayback.js";
import { bindWorkspaceVideoVolumeControls } from "../workspaceVideoPlaybackControls.js";
export const createStoryVideoProgressLoop = createWorkspaceVideoProgressLoop;
const STORY_VIDEO_PLAYBACK_ACQUIRE_OPTIONS = Object.freeze({
  maxBytes: 67108864,
  timeout: 5000
});
let storyVideoPlaybackLeaseSequence = 0;
function createStoryVideoPlaybackLeaseOwnerId(_0x5994ed) {
  const _0x37d56e = String(_0x5994ed || "").trim();
  if (!_0x37d56e) {
    return "";
  }
  storyVideoPlaybackLeaseSequence += 1;
  return _0x37d56e + ":lease:" + storyVideoPlaybackLeaseSequence;
}
export function createStoryVideoPlayback(_0x48ac5d = {}) {
  const _0x548bd4 = String(_0x48ac5d?.ownerId || "").trim();
  const _0x269a5b = String(_0x48ac5d?.diagnosticsLabel || "").trim() || "story-video:" + _0x548bd4;
  return createWorkspaceVideoPlayback({
    acquirePlaybackOptions: STORY_VIDEO_PLAYBACK_ACQUIRE_OPTIONS,
    ..._0x48ac5d,
    diagnosticsLabel: _0x269a5b,
    ownerId: createStoryVideoPlaybackLeaseOwnerId(_0x548bd4)
  });
}
export function formatStoryVideoPlaybackTime(_0x283465) {
  const _0x34bbf7 = Math.max(0, Number(_0x283465) || 0);
  const _0x474c6f = Math.floor(_0x34bbf7 / 60);
  const _0x504ba4 = Math.floor(_0x34bbf7 % 60);
  return _0x474c6f + ":" + String(_0x504ba4).padStart(2, "0");
}
export function bindStoryVideoPreviewPlayer(_0x1aea9f, {
  projectId = "project",
  episodeId = "episode",
  clipId = "clip"
} = {}) {
  const element_22832c = _0x1aea9f?.querySelector?.("[data-story-video-player]");
  const element_5c237e = _0x1aea9f?.querySelector?.("[data-story-video-controls]");
  if (!element_22832c || !element_5c237e) {
    return null;
  }
  const _0x49c3cd = element_5c237e.querySelector("[data-story-video-play]");
  const _0x4a930e = element_5c237e.querySelector("[data-story-video-volume]");
  const _0x3cff37 = element_5c237e.querySelector("[data-story-video-volume-toggle]");
  const _0x3ca839 = element_5c237e.querySelector("[data-story-video-progress]");
  const _0x508ab1 = element_5c237e.querySelector("[data-story-video-progress-fill]");
  const _0x4420d0 = element_5c237e.querySelector("[data-story-video-time-current]");
  const _0x5af13e = element_5c237e.querySelector("[data-story-video-time-total]");
  let _0x4b6833 = false;
  let _0x47f7ad = false;
  let _0x342f94 = null;
  const _0x2795b0 = Math.max(0, Math.trunc(Number(element_22832c.closest?.("[data-story-video-result-index]")?.dataset?.storyVideoResultIndex) || 0));
  const storyVideoPlayback = createStoryVideoPlayback({
    videoEl: element_22832c,
    sourceUrl: element_22832c.dataset.storyVideoUrl,
    ownerId: ["story-workspace", String(projectId || "").trim() || "project", String(episodeId || "").trim() || "episode", String(clipId || "").trim() || "clip", _0x2795b0].join(":")
  });
  const _0x45d126 = () => {
    const _0x373039 = Number(element_22832c.duration);
    const _0x21179a = Number(element_22832c.currentTime);
    const _0x444879 = Number.isFinite(_0x373039) && _0x373039 > 0 ? _0x373039 : 0;
    const _0x36f0c4 = Number.isFinite(_0x21179a) && _0x21179a > 0 ? Math.min(_0x21179a, _0x444879 || _0x21179a) : 0;
    return {
      duration: _0x444879,
      currentTime: _0x36f0c4,
      ratio: _0x444879 > 0 ? Math.max(0, Math.min(1, _0x36f0c4 / _0x444879)) : 0
    };
  };
  const _0x4e2111 = ({
    duration: _0x282aac,
    currentTime: _0x78f202,
    ratio: _0x2f4dae
  }) => {
    if (_0x4420d0) {
      _0x4420d0.textContent = formatStoryVideoPlaybackTime(_0x78f202);
    }
    if (_0x5af13e) {
      _0x5af13e.textContent = formatStoryVideoPlaybackTime(_0x282aac);
    }
    if (_0x508ab1) {
      _0x508ab1.style.width = _0x2f4dae * 100 + "%";
    }
    _0x3ca839?.setAttribute("aria-valuenow", String(Math.round(_0x2f4dae * 100)));
    _0x3ca839?.setAttribute("aria-valuetext", formatStoryVideoPlaybackTime(_0x78f202) + " / " + formatStoryVideoPlaybackTime(_0x282aac));
  };
  const _0x30af2a = () => {
    if (_0x4b6833 || _0x342f94 != null) {
      return;
    }
    _0x4e2111(_0x45d126());
  };
  const _0x3c7c42 = bindWorkspaceVideoVolumeControls({
    volumeSlider: _0x4a930e,
    volumeToggle: _0x3cff37,
    getMediaElements: () => [element_22832c],
    getToggleLabel: _0x14d3b1 => _0x14d3b1 ? "恢复视频" : "静音视频"
  });
  const _0x4559f8 = () => {
    if (_0x4b6833) {
      return;
    }
    const _0x152fc6 = element_22832c.paused === false && element_22832c.ended !== true;
    _0x49c3cd?.classList.toggle("is-playing", _0x152fc6);
    _0x49c3cd?.setAttribute("aria-label", _0x152fc6 ? "暂停视频" : "播放视频");
    _0x49c3cd?.setAttribute("title", _0x152fc6 ? "暂停视频" : "播放视频");
    _0x3c7c42.sync();
    _0x30af2a();
  };
  const storyVideoProgressLoop = createStoryVideoProgressLoop({
    videoEl: element_22832c,
    onFrame: _0x30af2a
  });
  const _0x5bfb38 = async _0x19cf95 => {
    _0x19cf95?.preventDefault?.();
    _0x19cf95?.stopPropagation?.();
    if (element_22832c.paused === false) {
      element_22832c.pause?.();
      return;
    }
    if (element_22832c.ended) {
      element_22832c.currentTime = 0;
    }
    await storyVideoPlayback.play();
    _0x4559f8();
  };
  const _0xc0ba13 = _0x537485 => {
    const _0x1312e1 = Number(element_22832c.duration);
    const _0x9213b0 = _0x3ca839?.getBoundingClientRect?.();
    if (!(_0x1312e1 > 0) || !_0x9213b0?.width) {
      return false;
    }
    const _0x393ee6 = Math.max(0, Math.min(1, (Number(_0x537485) - _0x9213b0.left) / _0x9213b0.width));
    element_22832c.currentTime = _0x393ee6 * _0x1312e1;
    _0x4e2111({
      duration: _0x1312e1,
      currentTime: _0x393ee6 * _0x1312e1,
      ratio: _0x393ee6
    });
    return true;
  };
  const _0x3eb0b1 = () => {
    const _0x246d4a = _0x342f94;
    _0x342f94 = null;
    if (_0x3ca839) {
      _0x3ca839.dataset.dragging = "false";
    }
    if (_0x246d4a == null) {
      return;
    }
    try {
      _0x3ca839?.releasePointerCapture?.(_0x246d4a);
    } catch {}
  };
  const _0x321a24 = event => {
    event.preventDefault();
    event.stopPropagation();
    if (!_0xc0ba13(event.clientX)) {
      return;
    }
    _0x342f94 = event.pointerId;
    if (_0x3ca839) {
      _0x3ca839.dataset.dragging = "true";
    }
    try {
      _0x3ca839?.setPointerCapture?.(event.pointerId);
    } catch {}
  };
  const _0x5e7aeb = event => {
    if (event.pointerId !== _0x342f94) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    _0xc0ba13(event.clientX);
  };
  const _0x542655 = event => {
    if (event.pointerId !== _0x342f94) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    _0xc0ba13(event.clientX);
    _0x3eb0b1();
    _0x4559f8();
  };
  const _0x561600 = event_e7cabb => {
    if (event_e7cabb.pointerId !== _0x342f94) {
      return;
    }
    event_e7cabb.preventDefault();
    event_e7cabb.stopPropagation();
    _0x3eb0b1();
    _0x4559f8();
  };
  const _0x9d4c8c = event => {
    if (!["ArrowLeft", "ArrowRight", "Home", "End"].includes(event.key)) {
      return;
    }
    const _0x507da8 = Number(element_22832c.duration);
    if (!(_0x507da8 > 0)) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    if (event.key === "Home") {
      element_22832c.currentTime = 0;
    } else if (event.key === "End") {
      element_22832c.currentTime = _0x507da8;
    } else {
      const _0x187a5c = event.key === "ArrowLeft" ? -5 : 5;
      element_22832c.currentTime = Math.max(0, Math.min(_0x507da8, element_22832c.currentTime + _0x187a5c));
    }
    _0x4559f8();
  };
  const _0x346629 = event_3dec26 => event_3dec26.stopPropagation();
  const _0x56b310 = event_39fbf6 => {
    event_39fbf6.preventDefault();
    event_39fbf6.stopPropagation();
    _0x47f7ad = true;
    _0x5bfb38();
  };
  const _0x4acb9a = event_19dfed => {
    event_19dfed.preventDefault();
    event_19dfed.stopPropagation();
    if (_0x47f7ad) {
      _0x47f7ad = false;
      return;
    }
    _0x5bfb38();
  };
  const _0x881199 = ["play", "pause", "timeupdate", "loadedmetadata", "durationchange", "volumechange", "ended"];
  _0x49c3cd?.addEventListener("pointerdown", _0x56b310);
  _0x49c3cd?.addEventListener("click", _0x4acb9a);
  element_22832c.addEventListener("click", _0x5bfb38);
  _0x3ca839?.addEventListener("pointerdown", _0x321a24);
  _0x3ca839?.addEventListener("pointermove", _0x5e7aeb);
  _0x3ca839?.addEventListener("pointerup", _0x542655);
  _0x3ca839?.addEventListener("pointercancel", _0x561600);
  _0x3ca839?.addEventListener("keydown", _0x9d4c8c);
  element_5c237e.addEventListener("pointerdown", _0x346629);
  const _0x31bb6f = _0x509d6d => {
    _0x4559f8();
    if (_0x509d6d.type === "play") {
      storyVideoProgressLoop.start();
    } else if (_0x509d6d.type === "pause" || _0x509d6d.type === "ended") {
      storyVideoProgressLoop.stop();
    }
  };
  _0x881199.forEach(_0x32c65b => element_22832c.addEventListener(_0x32c65b, _0x31bb6f));
  storyVideoPlayback.warm().then(() => {
    _0x4559f8();
    storyVideoProgressLoop.start();
  }, _0x4559f8);
  _0x4559f8();
  return {
    destroy() {
      _0x4b6833 = true;
      storyVideoProgressLoop.destroy();
      storyVideoPlayback.destroy();
      _0x49c3cd?.removeEventListener("pointerdown", _0x56b310);
      _0x49c3cd?.removeEventListener("click", _0x4acb9a);
      element_22832c.removeEventListener("click", _0x5bfb38);
      _0x3c7c42.dispose();
      _0x3eb0b1();
      _0x3ca839?.removeEventListener("pointerdown", _0x321a24);
      _0x3ca839?.removeEventListener("pointermove", _0x5e7aeb);
      _0x3ca839?.removeEventListener("pointerup", _0x542655);
      _0x3ca839?.removeEventListener("pointercancel", _0x561600);
      _0x3ca839?.removeEventListener("keydown", _0x9d4c8c);
      element_5c237e.removeEventListener("pointerdown", _0x346629);
      _0x881199.forEach(_0x2da9fa => element_22832c.removeEventListener(_0x2da9fa, _0x31bb6f));
    }
  };
}
