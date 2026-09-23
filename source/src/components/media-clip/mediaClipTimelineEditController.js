import AppStoreDefault from "../../core/stores/appStore.js";
import { commit } from "../../modules/history.js";
import { t } from "../../i18n/index.js";
import { clampMediaClipRange, moveMediaClipAudioClipOnTimeline, moveMediaClipClipOnTimeline, normalizeMediaClipAudioLaneIndex, patchMediaClipAudioClipRange, patchMediaClipClipRange, patchMediaClipTrackRange, rollMediaClipVisualLeftTrim, shiftMediaClipTrackRange } from "./mediaClipState.js";
import { getMediaClipTimelineDeltaSecFromPx, getMediaClipTimelineDisplayDuration, getMediaClipTimelineRangeRect } from "./mediaClipTimelineModel.js";
import { normalizeText, readLayoutWidthPx, stopPointer, toNumber } from "./mediaClipUtils.js";
function mediaClipText(_0x576662, _0x2b08d7 = {}) {
  return t("mediaClip." + _0x576662, _0x2b08d7);
}
function timelineEditClipIndex(_0x2b7251 = null) {
  return Math.max(0, Math.trunc(toNumber(_0x2b7251?.clipIndex, 0)));
}
function timelineEditClips(_0x2b6e71 = null) {
  if (Array.isArray(_0x2b6e71?.startClips)) {
    return _0x2b6e71.startClips;
  } else {
    return [];
  }
}
function timelineEditBaseState(_0x3bc7ea = {}, _0x180863 = "video", _0x34ab9b = null) {
  const _0x3779c0 = timelineEditClips(_0x34ab9b);
  return {
    ..._0x3bc7ea,
    ...(_0x180863 === "audio" ? {
      audioClips: _0x3779c0
    } : {
      clips: _0x3779c0
    }),
    tracks: {
      ...(_0x3bc7ea.tracks || {}),
      [_0x180863]: _0x34ab9b?.startTrack
    }
  };
}
function findCommittedClipIndex(_0x406ec7 = {}, _0x29a80f = "video", _0x3ecf3e = null, _0x324457 = -1) {
  const _0x57ea47 = timelineEditClipIndex(_0x3ecf3e);
  const _0x5c8f44 = timelineEditClips(_0x3ecf3e);
  const text = normalizeText(_0x5c8f44[_0x57ea47]?.id);
  if (!text) {
    return _0x324457;
  }
  const _0x3d1e26 = _0x29a80f === "audio" ? _0x406ec7.audioClips : _0x406ec7.clips;
  return _0x3d1e26?.findIndex(_0x13ab31 => normalizeText(_0x13ab31?.id) === text) ?? _0x324457;
}
function buildFirstVideoLeftTrimPreviewState(_0x219454 = {}, _0xe9f59 = {}, _0x42d2bb = {}) {
  const _0x2731c3 = timelineEditClips(_0xe9f59);
  const _0x4e67fe = timelineEditClipIndex(_0xe9f59);
  const _0x581273 = _0x2731c3[_0x4e67fe] || {};
  const _0x3a19db = Math.max(0, toNumber(_0x42d2bb.endSec, _0x581273.endSec) - toNumber(_0x42d2bb.startSec, _0x581273.startSec));
  const _0xc4e677 = Math.max(0, toNumber(_0x581273.timelineEndSec, toNumber(_0x581273.timelineStartSec, 0) + Math.max(0, toNumber(_0x581273.endSec, 0) - toNumber(_0x581273.startSec, 0))));
  const _0x41a2a8 = _0xc4e677 - _0x3a19db;
  const _0x146517 = _0x41a2a8 + _0x3a19db;
  const _0x455796 = _0x2731c3.map((_0x5f5a94, _0x9569ae) => _0x9569ae === _0x4e67fe ? {
    ..._0x5f5a94,
    startSec: _0x42d2bb.startSec,
    endSec: _0x42d2bb.endSec,
    timelineStartSec: Math.round(_0x41a2a8 * 1000) / 1000,
    timelineEndSec: Math.round(_0x146517 * 1000) / 1000
  } : {
    ..._0x5f5a94
  });
  return {
    ..._0x219454,
    clips: _0x455796,
    tracks: {
      ...(_0x219454.tracks || {}),
      video: {
        ...(_0xe9f59.startTrack || {}),
        startSec: _0x42d2bb.startSec,
        endSec: _0x42d2bb.endSec
      }
    }
  };
}
export function isMediaClipVideoLeftTrimDrag(_0x290303 = null) {
  const _0x2e900b = timelineEditClipIndex(_0x290303);
  return _0x290303?.kind === "video" && _0x290303?.side === "left" && !!timelineEditClips(_0x290303)[_0x2e900b];
}
export function isMediaClipRollingVideoLeftTrimDrag(_0x97de0e = null) {
  return isMediaClipVideoLeftTrimDrag(_0x97de0e) && timelineEditClipIndex(_0x97de0e) > 0;
}
export function resolveMediaClipTimelineTrimPreview({
  mediaClip = {},
  kind = "video",
  drag = null,
  deltaSec = 0,
  durationSec = 0
} = {}) {
  const _0x225c26 = timelineEditClipIndex(drag);
  const _0xebe410 = timelineEditClips(drag);
  const _0x34334c = _0xebe410[_0x225c26];
  if (!_0x34334c) {
    return null;
  }
  const _0x4158a1 = drag?.side === "left" ? {
    startSec: _0x34334c.startSec + deltaSec
  } : {
    endSec: _0x34334c.endSec + deltaSec
  };
  const _0x3982ce = clampMediaClipRange({
    ..._0x34334c,
    ..._0x4158a1
  }, _0x34334c.durationSec);
  const _0x12f972 = {
    startSec: _0x3982ce.startSec,
    endSec: _0x3982ce.endSec
  };
  const _0x473eb4 = timelineEditBaseState(mediaClip, kind, drag);
  let _0x483579;
  let _0x406f0f = null;
  if (kind === "audio") {
    _0x483579 = patchMediaClipAudioClipRange(_0x473eb4, _0x225c26, _0x12f972);
  } else if (isMediaClipRollingVideoLeftTrimDrag(drag)) {
    _0x406f0f = {
      ..._0x12f972
    };
    _0x483579 = rollMediaClipVisualLeftTrim(_0x473eb4, _0x225c26, _0x12f972);
  } else if (isMediaClipVideoLeftTrimDrag(drag)) {
    _0x483579 = buildFirstVideoLeftTrimPreviewState(_0x473eb4, drag, _0x3982ce);
  } else {
    _0x483579 = patchMediaClipClipRange(_0x473eb4, _0x225c26, _0x12f972);
  }
  const _0x19c8c9 = (kind === "audio" ? _0x483579.audioClips : _0x483579.clips) || _0xebe410;
  const _0x371092 = _0x19c8c9[_0x225c26] || _0x34334c;
  const _0xd25ce5 = toNumber(_0x371092.timelineStartSec, 0);
  const _0x133d6a = Math.max(_0xd25ce5, toNumber(_0x371092.timelineEndSec, _0xd25ce5));
  const _0x1046d9 = {
    startSec: toNumber(_0x371092.startSec, _0x3982ce.startSec),
    endSec: toNumber(_0x371092.endSec, _0x3982ce.endSec)
  };
  return {
    kind: kind,
    clipIndex: _0x225c26,
    previewState: _0x483579,
    previewClips: _0x19c8c9,
    previewClip: _0x371092,
    pendingRange: _0x1046d9,
    pendingRollRange: _0x406f0f,
    pendingPlayheadSec: drag?.side === "left" ? _0xd25ce5 : _0x133d6a,
    displayDurationSec: getMediaClipTimelineDisplayDuration(durationSec),
    timelineStartSec: _0xd25ce5,
    timelineEndSec: _0x133d6a,
    clipDurationSec: Math.max(0, _0x133d6a - _0xd25ce5),
    sourcePreviewSec: drag?.side === "left" ? _0x1046d9.startSec : _0x1046d9.endSec
  };
}
export function resolveMediaClipTimelineMovePreview({
  kind = "video",
  drag = null,
  deltaSec = 0,
  durationSec = 0,
  laneIndex = null
} = {}) {
  const _0x1837ed = timelineEditClipIndex(drag);
  const _0x24ad29 = timelineEditClips(drag)[_0x1837ed];
  if (!_0x24ad29) {
    return null;
  }
  const mediaClipTimelineDisplayDuration = getMediaClipTimelineDisplayDuration(durationSec);
  const _0x2c7451 = toNumber(_0x24ad29.timelineStartSec, 0);
  const _0x1416de = Math.max(_0x2c7451, toNumber(_0x24ad29.timelineEndSec, _0x2c7451));
  const _0x3ae5f3 = Math.max(0.1, _0x1416de - _0x2c7451);
  const _0x4ed5b4 = kind === "video" ? Math.max(0, Math.min(Math.max(0, mediaClipTimelineDisplayDuration - _0x3ae5f3), _0x2c7451 + deltaSec)) : Math.max(0, _0x2c7451 + deltaSec);
  const _0x458c88 = _0x4ed5b4 - _0x2c7451;
  const _0x3e6923 = kind === "audio" ? normalizeMediaClipAudioLaneIndex(laneIndex ?? drag?.startLaneIndex) : 0;
  return {
    kind: kind,
    clipIndex: _0x1837ed,
    clip: _0x24ad29,
    displayDurationSec: mediaClipTimelineDisplayDuration,
    timelineStartSec: _0x4ed5b4,
    timelineEndSec: _0x4ed5b4 + _0x3ae5f3,
    clipDurationSec: _0x3ae5f3,
    pendingDeltaSec: _0x458c88,
    pendingLaneIndex: _0x3e6923,
    pendingPlayheadSec: Math.max(_0x4ed5b4, Math.min(_0x4ed5b4 + _0x3ae5f3, toNumber(drag?.startPlayheadSec, 0) + _0x458c88))
  };
}
export function commitMediaClipTimelineEditTransaction({
  mediaClip = {},
  kind = "video",
  mode = "trim",
  drag = null
} = {}) {
  const _0x1a6197 = timelineEditClipIndex(drag);
  const _0x5939a9 = timelineEditClips(drag);
  if (!_0x5939a9[_0x1a6197]) {
    return null;
  }
  const _0x40a663 = timelineEditBaseState(mediaClip, kind, drag);
  let _0x4f6ba7 = _0x40a663;
  if (mode === "trim" && kind === "video") {
    _0x4f6ba7 = isMediaClipRollingVideoLeftTrimDrag(drag) ? rollMediaClipVisualLeftTrim(_0x40a663, _0x1a6197, drag?.pendingRollRange || drag?.pendingRange, {
      rebaseNegativeTimeline: true,
      rebaseTimelineStart: true
    }) : patchMediaClipClipRange(_0x40a663, _0x1a6197, drag?.pendingRange);
  } else if (mode === "trim" && kind === "audio") {
    _0x4f6ba7 = patchMediaClipAudioClipRange(_0x40a663, _0x1a6197, drag?.pendingRange);
  } else if (mode === "move" && kind === "video") {
    _0x4f6ba7 = moveMediaClipClipOnTimeline(_0x40a663, _0x1a6197, drag?.pendingDeltaSec);
  } else if (mode === "move" && kind === "audio") {
    _0x4f6ba7 = moveMediaClipAudioClipOnTimeline(_0x40a663, _0x1a6197, drag?.pendingDeltaSec, {
      laneIndex: drag?.pendingLaneIndex
    });
  } else {
    return null;
  }
  const _0x3ff85c = mode === "move" && kind === "video" ? -1 : _0x1a6197;
  return {
    kind: kind,
    mode: mode,
    mediaClip: _0x4f6ba7,
    activeClipIndex: findCommittedClipIndex(_0x4f6ba7, kind, drag, _0x3ff85c)
  };
}
export function previewMediaClipTimelineTrimDrag(_0x9a808a, _0x3b2bfe, _0x5120de, _0x42259e = 0, _0x2e032e = 0, _0x18af7e = null) {
  const segmentEl = _0x5120de?.segmentEl;
  if (!segmentEl) {
    return;
  }
  const mediaClipTimelineTrimPreview = resolveMediaClipTimelineTrimPreview({
    mediaClip: _0x9a808a._mediaClip,
    kind: _0x3b2bfe,
    drag: _0x5120de,
    deltaSec: _0x42259e,
    durationSec: _0x2e032e
  });
  if (!mediaClipTimelineTrimPreview) {
    return;
  }
  _0x5120de.pendingRange = mediaClipTimelineTrimPreview.pendingRange;
  if (_0x3b2bfe === "video") {
    _0x5120de.pendingRollRange = mediaClipTimelineTrimPreview.pendingRollRange;
  }
  _0x5120de.previewDurationSec = mediaClipTimelineTrimPreview.displayDurationSec;
  _0x5120de.pendingPlayheadSec = mediaClipTimelineTrimPreview.pendingPlayheadSec;
  _0x5120de.hasMoved = true;
  const rowEl = _0x18af7e || _0x5120de.rowEl;
  if (_0x3b2bfe === "video") {
    if (!_0x9a808a._applyVideoTimelinePreview(rowEl, mediaClipTimelineTrimPreview.previewClips, mediaClipTimelineTrimPreview.displayDurationSec)) {
      _0x9a808a._applyTimelineSegmentRect(segmentEl, _0x9a808a._timelinePreviewRangeRect({
        startSec: mediaClipTimelineTrimPreview.timelineStartSec,
        endSec: mediaClipTimelineTrimPreview.timelineEndSec,
        durationSec: mediaClipTimelineTrimPreview.displayDurationSec
      }));
      _0x9a808a._updateTimelineSegmentLabel(segmentEl, mediaClipTimelineTrimPreview.clipDurationSec);
    }
    const _0x12a7ba = _0x9a808a._videoTimelineMaterialEnd(mediaClipTimelineTrimPreview.previewState.tracks?.video, mediaClipTimelineTrimPreview.previewClips);
    _0x9a808a._syncTimelineAddSlotForRow(rowEl, {
      displayDurationSec: mediaClipTimelineTrimPreview.displayDurationSec,
      materialEndSec: _0x12a7ba
    });
    _0x9a808a._updateTrackPlayheadVisual(rowEl, mediaClipTimelineTrimPreview.displayDurationSec, {
      playheadSec: _0x5120de.startPlayheadSec
    });
    const _0x3a9a36 = toNumber(_0x5120de.startPlayheadSec, _0x9a808a._playheadSec);
    _0x9a808a._syncVideoPreviewSourceForTimelineSec(_0x3a9a36, {
      clips: mediaClipTimelineTrimPreview.previewClips
    });
    _0x9a808a._syncPreviewTime("video", _0x9a808a._videoSourceSecForTimelineSec(_0x3a9a36, mediaClipTimelineTrimPreview.previewClips));
    return;
  }
  if (!_0x9a808a._applyAudioTimelinePreview(rowEl, mediaClipTimelineTrimPreview.previewClips, mediaClipTimelineTrimPreview.displayDurationSec)) {
    _0x9a808a._applyAudioTimelineSegmentRect(segmentEl, getMediaClipTimelineRangeRect({
      startSec: mediaClipTimelineTrimPreview.timelineStartSec,
      endSec: mediaClipTimelineTrimPreview.timelineEndSec,
      durationSec: mediaClipTimelineTrimPreview.displayDurationSec
    }));
    _0x9a808a._updateTimelineSegmentLabel(segmentEl, mediaClipTimelineTrimPreview.clipDurationSec);
    _0x9a808a._syncAudioSegmentWaveformViewport(segmentEl, mediaClipTimelineTrimPreview.previewClip);
  }
  _0x9a808a._updateTrackPlayheadVisual(rowEl, mediaClipTimelineTrimPreview.displayDurationSec, {
    playheadSec: _0x5120de.startPlayheadSec
  });
  _0x9a808a._syncPreviewTime("audio", mediaClipTimelineTrimPreview.sourcePreviewSec);
}
export function previewMediaClipTimelineMoveDrag(_0x15c939, _0x3b0727, _0x2b55da, _0x2360f6 = 0, _0x134d5a = 0) {
  const segmentEl = _0x2b55da?.segmentEl;
  if (!segmentEl) {
    return;
  }
  const _0x42b538 = _0x3b0727 === "audio" ? _0x15c939._audioLaneIndexFromDrag(_0x2b55da) : 0;
  const mediaClipTimelineMovePreview = resolveMediaClipTimelineMovePreview({
    kind: _0x3b0727,
    drag: _0x2b55da,
    deltaSec: _0x2360f6,
    durationSec: _0x134d5a,
    laneIndex: _0x42b538
  });
  if (!mediaClipTimelineMovePreview) {
    return;
  }
  if (_0x3b0727 === "video") {
    _0x15c939._applyTimelineSegmentRect(segmentEl, getMediaClipTimelineRangeRect({
      startSec: mediaClipTimelineMovePreview.timelineStartSec,
      endSec: mediaClipTimelineMovePreview.timelineEndSec,
      durationSec: mediaClipTimelineMovePreview.displayDurationSec
    }));
  } else {
    const _0xfe241f = _0x15c939._audioLaneCount(_0x2b55da.startClips, {
      previewLaneIndex: mediaClipTimelineMovePreview.pendingLaneIndex
    });
    _0x15c939._setAudioSegmentLaneVisual(segmentEl, mediaClipTimelineMovePreview.pendingLaneIndex);
    segmentEl.classList?.toggle?.("is-lane-preview", mediaClipTimelineMovePreview.pendingLaneIndex !== normalizeMediaClipAudioLaneIndex(_0x2b55da.startLaneIndex));
    _0x15c939._setAudioLaneCountStyle(_0x2b55da.rowEl, _0xfe241f);
    _0x15c939._setAudioLaneCountStyle(_0x2b55da.rowEl?.parentElement, _0xfe241f);
    _0x15c939._setAudioLaneCountStyle(_0x2b55da.laneEl, _0xfe241f);
    _0x15c939._setAudioLaneCountStyle(_0x2b55da.timelineEl, _0xfe241f);
    _0x15c939._setAudioLaneCountStyle(_0x2b55da.laneEl?.querySelector?.(".media-clip-audio-lane-controls"), _0xfe241f);
    _0x15c939._applyAudioTimelineSegmentRect(segmentEl, getMediaClipTimelineRangeRect({
      startSec: mediaClipTimelineMovePreview.timelineStartSec,
      endSec: mediaClipTimelineMovePreview.timelineEndSec,
      durationSec: mediaClipTimelineMovePreview.displayDurationSec
    }));
  }
  _0x15c939._updateTimelineSegmentLabel(segmentEl, mediaClipTimelineMovePreview.clipDurationSec);
  _0x2b55da.previewDurationSec = mediaClipTimelineMovePreview.displayDurationSec;
  _0x2b55da.pendingDeltaSec = mediaClipTimelineMovePreview.pendingDeltaSec;
  if (_0x3b0727 === "audio") {
    _0x2b55da.pendingLaneIndex = mediaClipTimelineMovePreview.pendingLaneIndex;
    _0x2b55da.pendingPlayheadSec = mediaClipTimelineMovePreview.pendingPlayheadSec;
  }
}
export function commitMediaClipTimelineEdit(_0x35e258, _0x210d8f, _0x3223e1, _0x1acdf8, _0x1ed6f9 = {}) {
  const _0x1decf3 = commitMediaClipTimelineEditTransaction({
    mediaClip: _0x35e258._mediaClip,
    kind: _0x210d8f,
    mode: _0x3223e1,
    drag: _0x1acdf8
  });
  if (!_0x1decf3) {
    return;
  }
  _0x35e258._mediaClip = _0x1decf3.mediaClip;
  const activeClipIndex = _0x1decf3.activeClipIndex;
  if (activeClipIndex >= 0 && _0x210d8f === "video") {
    _0x35e258._setActiveClipIndex(activeClipIndex);
    _0x35e258._selectClipIndex(activeClipIndex);
  } else if (activeClipIndex >= 0 && _0x210d8f === "audio") {
    _0x35e258._setActiveAudioClipIndex(activeClipIndex);
    _0x35e258._selectAudioClipIndex(activeClipIndex);
  }
  if (_0x3223e1 === "trim" && _0x210d8f === "video") {
    const _0xe482eb = _0x35e258._mediaClip.clips?.[activeClipIndex >= 0 ? activeClipIndex : timelineEditClipIndex(_0x1acdf8)];
    if (_0xe482eb) {
      const _0x584b05 = _0x35e258._videoTimelineDuration(_0x35e258._mediaClip.tracks?.video);
      const mediaClipTimelineDisplayDuration = getMediaClipTimelineDisplayDuration(toNumber(_0x1acdf8?.durationSec, toNumber(_0x1acdf8?.previewDurationSec, _0x584b05)));
      _0x35e258._playheadSec = Math.max(0, Math.min(mediaClipTimelineDisplayDuration, toNumber(_0x1acdf8?.startPlayheadSec, _0x35e258._playheadSec)));
      _0x35e258._syncTimelineAddSlotForRow(_0x1acdf8?.rowEl, {
        displayDurationSec: mediaClipTimelineDisplayDuration,
        materialEndSec: _0x35e258._videoTimelineMaterialEnd(_0x35e258._mediaClip.tracks?.video)
      });
      _0x35e258._syncVideoPreviewSourceForTimelineSec(_0x35e258._playheadSec);
      _0x35e258._syncPreviewTime("video", _0x35e258._videoSourceSecForPlayhead(_0x35e258._playheadSec));
    }
  } else if (_0x3223e1 === "trim" && _0x210d8f === "audio") {
    const _0x41a55c = _0x35e258._timelineDurationForKind("audio");
    const mediaClipTimelineDisplayDuration = getMediaClipTimelineDisplayDuration(toNumber(_0x1acdf8?.durationSec, toNumber(_0x1acdf8?.previewDurationSec, _0x41a55c)));
    _0x35e258._playheadSec = Math.max(0, Math.min(mediaClipTimelineDisplayDuration, toNumber(_0x1acdf8?.startPlayheadSec, _0x35e258._playheadSec)));
    _0x35e258._syncTimelineAddSlotForRow(_0x1acdf8?.rowEl, {
      displayDurationSec: mediaClipTimelineDisplayDuration,
      materialEndSec: _0x35e258._timelineMaterialEndSec()
    });
    _0x35e258._syncAudioPreviewSourceForTimelineSec(_0x35e258._playheadSec);
    _0x35e258._syncPreviewTime("audio", _0x35e258._audioSourceSecForPlayhead(_0x35e258._playheadSec));
  } else if (_0x3223e1 === "move" && _0x210d8f === "video") {
    const _0x440840 = _0x35e258._videoTimelineDuration(_0x35e258._mediaClip.tracks?.video);
    _0x35e258._playheadSec = Math.max(0, Math.min(_0x440840, toNumber(_0x1acdf8?.startPlayheadSec, _0x35e258._playheadSec)));
  } else if (_0x3223e1 === "move" && _0x210d8f === "audio") {
    const _0x1c246f = _0x35e258._timelineDurationForKind("audio");
    _0x35e258._playheadSec = Math.max(0, Math.min(_0x1c246f, _0x35e258._playheadSec));
    _0x35e258._syncTimelineAddSlotForRow(_0x1acdf8?.rowEl, {
      displayDurationSec: _0x1acdf8?.previewDurationSec,
      materialEndSec: _0x35e258._timelineMaterialEndSec()
    });
    _0x35e258._syncAudioPreviewSourceForTimelineSec(_0x35e258._playheadSec);
    _0x35e258._syncPreviewTime("audio", _0x35e258._audioSourceSecForPlayhead(_0x35e258._playheadSec));
  }
  _0x35e258.nodeData = {
    ...(_0x35e258.nodeData || {}),
    mediaClip: _0x35e258._mediaClip
  };
  if (_0x1ed6f9.persist !== false) {
    AppStoreDefault.updateNodeData(_0x35e258.id, {
      mediaClip: _0x35e258._mediaClip
    });
  }
}
export function renderMediaClipTimelineTrimHandle(_0x1728f0, _0x3af8e2, _0x54d0e3, _0x4d3c5c = {}) {
  const element = document.createElement("button");
  element.type = "button";
  element.className = "media-clip-trim media-clip-trim-" + _0x54d0e3;
  element.dataset.clipIndex = String(Math.max(0, Math.trunc(toNumber(_0x4d3c5c.clipIndex, 0))));
  element.setAttribute("aria-label", mediaClipText(_0x54d0e3 === "left" ? "trim.left" : "trim.right"));
  const element2 = document.createElement("span");
  element2.className = "media-clip-trim-visual";
  element2.setAttribute("aria-hidden", "true");
  element.appendChild(element2);
  element.addEventListener("pointerenter", () => {
    const _0x344a16 = element.closest(".media-clip-segment");
    const _0x1c9560 = _0x344a16?.closest(".media-clip-track") || null;
    _0x344a16?.querySelectorAll?.(".media-clip-trim.is-hovered")?.forEach(element_8379ce => {
      if (element_8379ce !== element) {
        element_8379ce.classList.remove("is-hovered");
      }
    });
    element.classList.add("is-hovered");
    if (_0x344a16) {
      _0x1728f0._setTimelineHoverSegment(_0x1c9560, _0x344a16, _0x3af8e2, _0x4d3c5c.clipIndex);
    }
  });
  element.addEventListener("pointerleave", () => {
    if (!_0x1728f0._timelineDrag()) {
      element.classList.remove("is-hovered");
    }
  });
  element.addEventListener("pointerdown", event_24a6fd => {
    stopPointer(event_24a6fd);
    _0x1728f0._cancelTimelineSettle();
    _0x1728f0._stopTimelineDragAutoScroll();
    _0x1728f0._deferredTimelineDragNodeData = null;
    element.classList.add("is-hovered");
    try {
      element.setPointerCapture?.(event_24a6fd.pointerId);
    } catch {}
    const _0x4003b2 = _0x1728f0._mediaClip.tracks?.[_0x3af8e2];
    const _0x1dc458 = Math.max(0, Math.trunc(toNumber(_0x4d3c5c.clipIndex, 0)));
    if (_0x3af8e2 === "video") {
      _0x1728f0._setActiveClipIndex(_0x1dc458);
      _0x1728f0._selectClipIndex(_0x1dc458);
    } else if (_0x3af8e2 === "audio") {
      _0x1728f0._setActiveAudioClipIndex(_0x1dc458);
      _0x1728f0._selectAudioClipIndex(_0x1dc458);
    }
    const _0xa8ab01 = element.closest(".media-clip-segment");
    const _0xd30a5c = _0xa8ab01?.closest(".media-clip-track") || null;
    const _0x4eac52 = _0xa8ab01?.closest(".media-clip-timeline-lane") || null;
    const _0x5e2173 = _0xa8ab01?.closest(".media-clip-timeline-scroll") || null;
    const _0x1884a8 = _0x3af8e2 === "audio" ? _0x1728f0._audioTimelineClips(_0x4003b2).map(_0x123a83 => ({
      ..._0x123a83
    })) : _0x1728f0._videoTimelineClips(_0x4003b2).map(_0x308110 => ({
      ..._0x308110
    }));
    const _0x43ce2c = _0x1728f0._resolveTimelineDragDuration(_0x3af8e2, _0x4003b2, _0x1884a8, _0xa8ab01, _0x1dc458);
    if (_0xa8ab01) {
      _0x1728f0._setTimelineHoverSegment(_0xd30a5c, _0xa8ab01, _0x3af8e2, _0x1dc458);
    }
    _0xa8ab01?.classList.add("is-trimming");
    _0xd30a5c?.classList.add("is-trimming");
    _0x4eac52?.classList.add("is-trimming");
    _0x5e2173?.classList.add("is-trimming");
    const _0x4a332a = _0x1728f0._nextTimelineDragSessionId();
    _0x1728f0._setTimelineDrag({
      sessionId: _0x4a332a,
      kind: _0x3af8e2,
      mode: "trim",
      side: _0x54d0e3,
      clipIndex: _0x1dc458,
      startX: event_24a6fd.clientX,
      startTrack: {
        ...(_0x4003b2 || {})
      },
      startClips: _0x1884a8,
      startMediaClip: _0x1728f0._mediaClip,
      durationSec: _0x43ce2c,
      startScrollLeft: toNumber(_0x5e2173?.scrollLeft, 0),
      latestClientX: event_24a6fd.clientX,
      segmentEl: _0xa8ab01,
      rowEl: _0xd30a5c,
      laneEl: _0x4eac52,
      scrollEl: _0x5e2173,
      pendingRange: null,
      pendingPlayheadSec: _0x1728f0._playheadSec,
      startPlayheadSec: _0x1728f0._playheadSec,
      hasMoved: false
    });
    const _0x28b5b9 = _0x7bca81 => handleMediaClipTimelineDrag(_0x1728f0, _0x7bca81, _0x4a332a);
    const _0x3b3c02 = _0x5e0551 => {
      stopPointer(_0x5e0551);
      if (!_0x1728f0._isTimelineDragSession(_0x4a332a)) {
        return;
      }
      const _0x57be33 = _0x1728f0._timelineDrag();
      _0x1728f0._persistTimelineDragScroll(_0x57be33);
      if (_0x57be33?.kind === "video" && _0x57be33.pendingRange) {
        const isMediaClipVideoLeftTrimDrag2 = isMediaClipVideoLeftTrimDrag(_0x57be33);
        commitMediaClipTimelineEdit(_0x1728f0, "video", "trim", _0x57be33, {
          persist: false
        });
        const _0x121047 = _0x1728f0._videoTimelineDuration(_0x1728f0._mediaClip.tracks?.video);
        const mediaClipTimelineDisplayDuration = getMediaClipTimelineDisplayDuration(toNumber(_0x57be33.durationSec, toNumber(_0x57be33.previewDurationSec, _0x121047)));
        const _0x9fbe87 = _0x57be33;
        detachMediaClipTimelineEditDrag(_0x1728f0);
        if (isMediaClipVideoLeftTrimDrag2) {
          _0x1728f0._animateTrackVisualsToCurrentState(_0x57be33.rowEl, "video", {
            durationSec: mediaClipTimelineDisplayDuration,
            persist: true,
            commitHistory: true,
            syncTimelineWidthAfterSettle: false
          });
        } else {
          _0x1728f0._updateTrackVisuals("video", {
            durationSec: _0x57be33.previewDurationSec,
            syncTimelineWidth: false
          });
          _0x1728f0._persistTimelineMediaClip({
            commitHistory: true
          });
        }
        _0x1728f0._applyDeferredTimelineDragUpdate(_0x9fbe87);
        return;
      }
      if (_0x57be33?.kind === "audio" && _0x57be33.pendingRange) {
        commitMediaClipTimelineEdit(_0x1728f0, "audio", "trim", _0x57be33, {
          persist: false
        });
        const _0x335828 = _0x57be33;
        detachMediaClipTimelineEditDrag(_0x1728f0);
        _0x1728f0._updateTrackVisuals("audio", {
          durationSec: _0x57be33.previewDurationSec,
          syncTimelineWidth: false
        });
        _0x1728f0._persistTimelineMediaClip({
          commitHistory: true
        });
        _0x1728f0._applyDeferredTimelineDragUpdate(_0x335828);
        return;
      }
      AppStoreDefault.updateNodeData(_0x1728f0.id, {
        mediaClip: _0x1728f0._mediaClip
      });
      _0x1728f0.nodeData = {
        ...(_0x1728f0.nodeData || {}),
        mediaClip: _0x1728f0._mediaClip
      };
      const _0x3d606b = _0x57be33;
      detachMediaClipTimelineEditDrag(_0x1728f0);
      _0x1728f0._render();
      commit();
      _0x1728f0._applyDeferredTimelineDragUpdate(_0x3d606b);
    };
    _0x1728f0._dragMove = _0x28b5b9;
    _0x1728f0._dragUp = _0x3b3c02;
    window.addEventListener("pointermove", _0x28b5b9, true);
    window.addEventListener("pointerup", _0x3b3c02, {
      once: true,
      capture: true
    });
  });
  return element;
}
export function detachMediaClipTimelineEditDrag(_0x58e3e2) {
  if (_0x58e3e2._dragMove) {
    window.removeEventListener("pointermove", _0x58e3e2._dragMove, true);
  }
  if (_0x58e3e2._dragUp) {
    window.removeEventListener("pointerup", _0x58e3e2._dragUp, true);
  }
  _0x58e3e2._stopTimelineDragAutoScroll();
  const _0x1f1fc1 = _0x58e3e2._timelineDrag();
  _0x1f1fc1?.segmentEl?.classList.remove("is-dragging");
  _0x1f1fc1?.segmentEl?.classList.remove("is-trimming");
  _0x1f1fc1?.segmentEl?.classList.remove("is-lane-preview");
  _0x1f1fc1?.segmentEl?.querySelectorAll?.(".media-clip-trim.is-hovered")?.forEach(element_148058 => {
    element_148058.classList.remove("is-hovered");
  });
  _0x1f1fc1?.rowEl?.classList.remove("is-trimming");
  _0x1f1fc1?.rowEl?.classList.remove("is-preview-dragging");
  _0x1f1fc1?.laneEl?.classList.remove("is-trimming");
  _0x1f1fc1?.laneEl?.classList.remove("is-moving");
  _0x1f1fc1?.timelineEl?.classList.remove("is-moving-material");
  _0x1f1fc1?.scrollEl?.classList.remove("is-trimming");
  _0x58e3e2._dragMove = null;
  _0x58e3e2._dragUp = null;
  _0x58e3e2._setTimelineDrag(null);
}
export function startMediaClipTimelineSegmentDrag(_0x3b8f29, _0x4e8e7c, event, _0x52b7b2 = {}) {
  if (_0x52b7b2.compact === true || event.button !== 0) {
    return;
  }
  stopPointer(event);
  _0x3b8f29._cancelTimelineSettle();
  _0x3b8f29._stopTimelineDragAutoScroll();
  _0x3b8f29._deferredTimelineDragNodeData = null;
  const _0xb32d26 = _0x3b8f29._mediaClip.tracks?.[_0x4e8e7c];
  if (!_0xb32d26) {
    return;
  }
  const _0x45f7da = event.currentTarget?.closest(".media-clip-track") || null;
  const _0x4e8604 = _0x45f7da?.closest?.(".media-clip-timeline-scroll") || null;
  const _0x44c99b = _0x45f7da?.closest?.(".media-clip-timeline-lane") || null;
  const _0x4ffe3f = _0x45f7da?.closest?.(".media-clip-compact-timeline") || null;
  const _0x1cfc8b = _0x4e8e7c === "audio" ? _0x3b8f29._audioTimelineClips(_0xb32d26).map(_0x471cd5 => ({
    ..._0x471cd5
  })) : _0x3b8f29._videoTimelineClips(_0xb32d26).map(_0x1cbaa4 => ({
    ..._0x1cbaa4
  }));
  const _0x3173b3 = Math.max(0, Math.trunc(toNumber(_0x52b7b2.clipIndex, 0)));
  const _0x565566 = _0x3b8f29._resolveTimelineDragDuration(_0x4e8e7c, _0xb32d26, _0x1cfc8b, event.currentTarget, _0x3173b3);
  if (_0x4e8e7c === "video") {
    _0x3b8f29._setActiveClipIndex(_0x3173b3);
    _0x3b8f29._selectClipIndex(_0x3173b3);
    _0x3b8f29._syncTrackActiveClipChrome(event.currentTarget?.closest(".media-clip-track"), _0x4e8e7c);
  } else if (_0x4e8e7c === "audio") {
    _0x3b8f29._setActiveAudioClipIndex(_0x3173b3);
    _0x3b8f29._selectAudioClipIndex(_0x3173b3);
    _0x3b8f29._syncTrackActiveClipChrome(event.currentTarget?.closest(".media-clip-track"), _0x4e8e7c);
  }
  try {
    event.currentTarget?.setPointerCapture?.(event.pointerId);
  } catch {}
  event.currentTarget?.classList.add("is-dragging");
  _0x45f7da?.classList.add("is-preview-dragging");
  const _0x1a2172 = _0x3b8f29._nextTimelineDragSessionId();
  _0x3b8f29._setTimelineDrag({
    sessionId: _0x1a2172,
    kind: _0x4e8e7c,
    mode: "move",
    clipIndex: _0x3173b3,
    startX: event.clientX,
    startY: event.clientY,
    startLaneIndex: _0x4e8e7c === "audio" ? _0x3b8f29._audioClipLaneIndex(_0x1cfc8b[_0x3173b3]) : 0,
    startPlayheadSec: _0x3b8f29._playheadSec,
    startTrack: {
      ..._0xb32d26
    },
    startClips: _0x1cfc8b,
    startMediaClip: _0x3b8f29._mediaClip,
    durationSec: _0x565566,
    startScrollLeft: toNumber(_0x4e8604?.scrollLeft, 0),
    latestClientX: event.clientX,
    latestClientY: event.clientY,
    segmentEl: event.currentTarget,
    rowEl: _0x45f7da,
    laneEl: _0x44c99b,
    timelineEl: _0x4ffe3f,
    scrollEl: _0x4e8604,
    pendingDeltaSec: 0,
    pendingLaneIndex: _0x4e8e7c === "audio" ? _0x3b8f29._audioClipLaneIndex(_0x1cfc8b[_0x3173b3]) : 0,
    hasMoved: false
  });
  const _0x26d669 = _0x19487e => handleMediaClipTimelineDrag(_0x3b8f29, _0x19487e, _0x1a2172);
  const _0x653e1b = _0x5a1098 => {
    stopPointer(_0x5a1098);
    if (!_0x3b8f29._isTimelineDragSession(_0x1a2172)) {
      return;
    }
    const _0x4d7c44 = _0x3b8f29._timelineDrag();
    _0x3b8f29._persistTimelineDragScroll(_0x4d7c44);
    if (_0x4d7c44?.hasMoved && _0x4d7c44.kind === "video" && _0x4d7c44.startClips?.[_0x4d7c44.clipIndex]) {
      commitMediaClipTimelineEdit(_0x3b8f29, "video", "move", _0x4d7c44, {
        persist: false
      });
      const _0x1afb3a = _0x4d7c44;
      detachMediaClipTimelineEditDrag(_0x3b8f29);
      _0x3b8f29._animateTrackVisualsToCurrentState(_0x4d7c44.rowEl, "video", {
        durationSec: _0x4d7c44.previewDurationSec,
        persist: true,
        commitHistory: true,
        syncTimelineWidthAfterSettle: false
      });
      _0x3b8f29._applyDeferredTimelineDragUpdate(_0x1afb3a);
      return;
    }
    if (_0x4d7c44?.hasMoved && _0x4d7c44.kind === "audio" && _0x4d7c44.startClips?.[_0x4d7c44.clipIndex]) {
      commitMediaClipTimelineEdit(_0x3b8f29, "audio", "move", _0x4d7c44, {
        persist: false
      });
      const _0x14be67 = _0x4d7c44;
      detachMediaClipTimelineEditDrag(_0x3b8f29);
      _0x3b8f29._animateTrackVisualsToCurrentState(_0x4d7c44.rowEl, "audio", {
        durationSec: _0x4d7c44.previewDurationSec,
        persist: true,
        commitHistory: true,
        syncTimelineWidthAfterSettle: false
      });
      _0x3b8f29._applyDeferredTimelineDragUpdate(_0x14be67);
      return;
    } else if (_0x4d7c44?.hasMoved) {
      AppStoreDefault.updateNodeData(_0x3b8f29.id, {
        mediaClip: _0x3b8f29._mediaClip
      });
      _0x3b8f29.nodeData = {
        ...(_0x3b8f29.nodeData || {}),
        mediaClip: _0x3b8f29._mediaClip
      };
      commit();
    }
    if (!_0x4d7c44?.hasMoved) {
      _0x3b8f29._suppressTrackClick = true;
      _0x3b8f29._setTimelinePlayheadFromPointer(_0x4d7c44?.rowEl, _0x4d7c44?.kind, _0x5a1098, _0x4d7c44?.durationSec, {
        clipIndex: _0x4d7c44?.clipIndex
      });
    }
    const _0x24d4f8 = _0x4d7c44;
    detachMediaClipTimelineEditDrag(_0x3b8f29);
    if (_0x4d7c44?.hasMoved) {
      _0x3b8f29._render();
    }
    _0x3b8f29._applyDeferredTimelineDragUpdate(_0x24d4f8);
  };
  _0x3b8f29._dragMove = _0x26d669;
  _0x3b8f29._dragUp = _0x653e1b;
  window.addEventListener("pointermove", _0x26d669, true);
  window.addEventListener("pointerup", _0x653e1b, {
    once: true,
    capture: true
  });
}
export function handleMediaClipTimelineDrag(_0x2d62df, event, _0x49222d = null) {
  const _0x57ad17 = _0x2d62df._timelineDrag();
  if (!_0x57ad17) {
    return;
  }
  if (_0x49222d != null && _0x57ad17.sessionId !== _0x49222d) {
    return;
  }
  stopPointer(event);
  _0x57ad17.latestClientX = toNumber(event?.clientX, _0x57ad17.latestClientX ?? _0x57ad17.startX);
  _0x57ad17.latestClientY = toNumber(event?.clientY, _0x57ad17.latestClientY ?? _0x57ad17.startY);
  applyMediaClipTimelineDragPreviewFromPointer(_0x2d62df, _0x57ad17, event);
  _0x2d62df._scheduleTimelineDragAutoScroll(_0x57ad17);
}
export function applyMediaClipTimelineDragPreviewFromPointer(_0x3ac491, _0xbde93c = _0x3ac491._timelineDrag(), _0x324428 = {}) {
  if (!_0xbde93c) {
    return;
  }
  const _0x40c6fb = _0x3ac491._timelineRowForDrag(_0xbde93c);
  const durationSec = _0xbde93c.durationSec ?? _0x3ac491._resolveTimelineDragDuration(_0xbde93c.kind, _0xbde93c.startTrack, _0xbde93c.startClips, _0xbde93c.segmentEl, _0xbde93c.clipIndex);
  if (_0xbde93c.mode === "move") {
    _0x3ac491._syncTimelineHoverPlayheadFromPointer(_0x40c6fb, _0x324428, durationSec);
    handleMediaClipTimelineSegmentDrag(_0x3ac491, _0x324428);
    return;
  }
  if (_0xbde93c.mode === "trim") {
    _0x3ac491._hideTimelineHoverPlayhead(_0x40c6fb);
  }
  const _0x30ef75 = _0x40c6fb?.getBoundingClientRect();
  const _0x207f15 = Math.max(1, toNumber(_0x30ef75?.width, readLayoutWidthPx(_0x40c6fb, 1)));
  const mediaClipTimelineDeltaSecFromPx = getMediaClipTimelineDeltaSecFromPx(_0x3ac491._timelineDragDeltaPx(_0xbde93c, _0x324428), {
    durationSec: durationSec,
    trackWidthPx: _0x207f15
  });
  if (_0xbde93c.kind === "video" && _0xbde93c.startClips?.[_0xbde93c.clipIndex]) {
    previewMediaClipTimelineTrimDrag(_0x3ac491, "video", _0xbde93c, mediaClipTimelineDeltaSecFromPx, durationSec, _0x40c6fb);
    return;
  } else if (_0xbde93c.kind === "audio" && _0xbde93c.startClips?.[_0xbde93c.clipIndex]) {
    previewMediaClipTimelineTrimDrag(_0x3ac491, "audio", _0xbde93c, mediaClipTimelineDeltaSecFromPx, durationSec, _0x40c6fb);
    return;
  } else {
    const _0x32a272 = _0xbde93c.side === "left" ? {
      startSec: _0xbde93c.startTrack.startSec + mediaClipTimelineDeltaSecFromPx
    } : {
      endSec: _0xbde93c.startTrack.endSec + mediaClipTimelineDeltaSecFromPx
    };
    _0x3ac491._mediaClip = patchMediaClipTrackRange(_0x3ac491._mediaClip, _0xbde93c.kind, _0x32a272);
    const _0x151c52 = _0x3ac491._mediaClip.tracks?.[_0xbde93c.kind];
    if (_0x151c52) {
      _0x3ac491._playheadSec = _0xbde93c.side === "left" ? _0x151c52.startSec : _0x151c52.endSec;
    }
  }
  if ((_0xbde93c.kind !== "audio" || !_0xbde93c.startClips?.[_0xbde93c.clipIndex]) && _0xbde93c.kind !== "video") {
    _0x3ac491._updateTrackVisuals(_0xbde93c.kind);
  }
  _0x3ac491._syncPreviewTime(_0xbde93c.kind, _0x3ac491._previewSourceSecForTimelineSec(_0xbde93c.kind, _0x3ac491._playheadSec));
}
export function handleMediaClipTimelineSegmentDrag(_0x561f2e, _0x418ec0) {
  const _0xe2f3bb = _0x561f2e._timelineDrag();
  if (!_0xe2f3bb) {
    return;
  }
  const _0x2f65a5 = _0x561f2e._timelineRowForDrag(_0xe2f3bb);
  const _0x2f0ab6 = _0x2f65a5?.getBoundingClientRect();
  const _0x4e3544 = Math.max(1, toNumber(_0x2f0ab6?.width, readLayoutWidthPx(_0x2f65a5, 1)));
  const durationSec = _0xe2f3bb.durationSec ?? _0x561f2e._resolveTimelineDragDuration(_0xe2f3bb.kind, _0xe2f3bb.startTrack, _0xe2f3bb.startClips, _0xe2f3bb.segmentEl, _0xe2f3bb.clipIndex);
  const _0x201d82 = _0x561f2e._timelineDragDeltaPx(_0xe2f3bb, _0x418ec0);
  const _0x27a000 = _0xe2f3bb.kind === "audio" && _0xe2f3bb.mode === "move" ? toNumber(_0xe2f3bb.latestClientY, toNumber(_0x418ec0?.clientY, _0xe2f3bb.startY)) - toNumber(_0xe2f3bb.startY, 0) : 0;
  const _0x2c2c9f = _0xe2f3bb.kind === "audio" && _0xe2f3bb.mode === "move" ? Math.max(Math.abs(_0x201d82), Math.abs(_0x27a000)) : Math.abs(_0x201d82);
  if (!_0xe2f3bb.hasMoved && _0x2c2c9f <= 3) {
    return;
  }
  _0xe2f3bb.hasMoved = true;
  _0xe2f3bb.laneEl?.classList.add("is-moving");
  _0xe2f3bb.timelineEl?.classList.add("is-moving-material");
  _0x561f2e._suppressTrackClick = true;
  const mediaClipTimelineDeltaSecFromPx = getMediaClipTimelineDeltaSecFromPx(_0x201d82, {
    durationSec: durationSec,
    trackWidthPx: _0x4e3544
  });
  if (_0xe2f3bb.kind === "video" && _0xe2f3bb.startClips?.[_0xe2f3bb.clipIndex]) {
    previewMediaClipTimelineMoveDrag(_0x561f2e, "video", _0xe2f3bb, mediaClipTimelineDeltaSecFromPx, durationSec);
  } else if (_0xe2f3bb.kind === "audio" && _0xe2f3bb.startClips?.[_0xe2f3bb.clipIndex]) {
    previewMediaClipTimelineMoveDrag(_0x561f2e, "audio", _0xe2f3bb, mediaClipTimelineDeltaSecFromPx, durationSec);
  } else {
    const _0x906d1b = {
      ..._0x561f2e._mediaClip,
      tracks: {
        ...(_0x561f2e._mediaClip.tracks || {}),
        [_0xe2f3bb.kind]: _0xe2f3bb.startTrack
      }
    };
    _0x561f2e._mediaClip = shiftMediaClipTrackRange(_0x906d1b, _0xe2f3bb.kind, mediaClipTimelineDeltaSecFromPx);
    const _0x2bc76d = _0x561f2e._mediaClip.tracks?.[_0xe2f3bb.kind];
    if (_0x2bc76d) {
      const _0x130d4f = _0x2bc76d.startSec - _0xe2f3bb.startTrack.startSec;
      _0x561f2e._playheadSec = Math.max(_0x2bc76d.startSec, Math.min(_0x2bc76d.endSec, _0xe2f3bb.startPlayheadSec + _0x130d4f));
    }
  }
  if ((_0xe2f3bb.kind !== "audio" || !_0xe2f3bb.startClips?.[_0xe2f3bb.clipIndex]) && _0xe2f3bb.kind !== "video") {
    _0x561f2e._updateTrackVisuals(_0xe2f3bb.kind);
  }
  _0x561f2e._syncPreviewTime(_0xe2f3bb.kind, _0x561f2e._previewSourceSecForTimelineSec(_0xe2f3bb.kind, _0x561f2e._playheadSec));
}
