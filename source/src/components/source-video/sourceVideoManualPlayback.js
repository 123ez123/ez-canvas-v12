export function setSourceVideoManualLoopPlayback(_0x4f961f, _0x8e5506) {
  _0x4f961f._isManualLoopPlayback = _0x8e5506 === true;
  if (!_0x4f961f._video) {
    return;
  }
  if (!_0x4f961f._isManualLoopPlayback) {
    _0x4f961f._video.loop = false;
    return;
  }
  const _0x57a2b8 = _0x4f961f._getClipRange(_0x4f961f._getBaseDuration());
  _0x4f961f._video.loop = !_0x57a2b8.active;
}
export function toggleSourceVideoManualPlayback(_0xa0d257, {
  loop = false,
  forcePlay = false
} = {}) {
  if (!_0xa0d257._currentSrc) {
    return;
  }
  const _0xc9d3d8 = _0xa0d257._ensureVideoElement();
  if (!_0xc9d3d8) {
    return;
  }
  _0xa0d257._isManualControl = true;
  _0xa0d257._syncPlaybackChromeVisibility();
  _0xa0d257._syncRendererPlaybackPin();
  _0xa0d257._autoPlayToken++;
  if (_0xc9d3d8.paused || forcePlay === true) {
    _0xa0d257._hoverManualPause = false;
    _0xa0d257._setManualLoopPlayback(loop === true);
    const _0x16a46e = _0xa0d257._getBaseDuration();
    const _0x718a6b = _0xa0d257._getClipRange(_0x16a46e);
    if (_0x718a6b.active) {
      const currentTime = _0xc9d3d8.currentTime || 0;
      if (currentTime < _0x718a6b.start || currentTime > _0x718a6b.end) {
        _0xc9d3d8.currentTime = _0x718a6b.start;
      }
    } else if (_0xc9d3d8.ended === true) {
      _0xc9d3d8.currentTime = 0;
    }
    _0xa0d257._playVideoWithRecovery("manual", () => _0xa0d257._isManualControl).then(_0x218a62 => {
      if (_0x218a62) {
        _0xa0d257._flashCenterIndicator("play");
      } else {
        _0xa0d257._setManualLoopPlayback(false);
        _0xa0d257._syncPlaybackChromeVisibility();
        _0xa0d257._syncRendererPlaybackPin();
      }
    });
    return;
  }
  _0xa0d257._hoverManualPause = true;
  _0xa0d257._setManualLoopPlayback(false);
  _0xc9d3d8.pause();
  _0xa0d257._flashCenterIndicator("pause");
  _0xa0d257._syncRendererPlaybackPin();
}
