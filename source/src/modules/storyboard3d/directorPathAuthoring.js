import { normalizeStoryboard3DShotAnimation, upsertStoryboard3DCameraKeyframe, upsertStoryboard3DObjectKeyframe } from "./shotAnimation.js";
import { smoothDirectorKeys } from "./directorCurves.js";
export function authorDirectorPath(_0x2e4c42, {
  points: _0x39b0f5,
  camera: _0x40a779,
  object: _0xff2605,
  start = 0,
  duration = 3,
  smooth = false
} = {}) {
  const _0x2de053 = (_0x39b0f5 || []).filter(_0x22a9ce => Array.isArray(_0x22a9ce) && _0x22a9ce.length === 3 && _0x22a9ce.every(Number.isFinite)).slice(0, 100);
  if (_0x2de053.length < 2) {
    throw new Error("轨迹至少需要两个不同的位置。");
  }
  if (_0xff2605?.locked) {
    throw new Error("请先解锁对象。");
  }
  const _0x558549 = _0x2de053.map((_0x4e26bb, _0x2553a1) => _0x2553a1 ? Math.hypot(..._0x4e26bb.map((_0x303f4d, _0x1148f3) => _0x303f4d - _0x2de053[_0x2553a1 - 1][_0x1148f3])) : 0);
  const _0x239cae = _0x558549.reduce((_0x59aec7, _0x360f99) => _0x59aec7 + _0x360f99, 0);
  if (_0x239cae < 0.001) {
    throw new Error("轨迹过短，请移动指针绘制路线。");
  }
  let storyboard3DShotAnimation = normalizeStoryboard3DShotAnimation(_0x2e4c42);
  const _0x5411da = Math.max(0, Math.min(3599.9, Number(start) || 0));
  const _0x58e8ba = Math.max(0.1, Math.min(3600 - _0x5411da, Number(duration) || 3));
  let _0x1b52b4 = 0;
  if (_0xff2605) {
    const _0x48e5da = storyboard3DShotAnimation.objectTracks.find(_0x57e18a => _0x57e18a.objectId === _0xff2605.id);
    if (_0x48e5da) {
      for (const _0x1c9e88 of ["positionKeyframes", "rotationKeyframes"]) {
        _0x48e5da[_0x1c9e88] = _0x48e5da[_0x1c9e88].filter(_0x2bba57 => _0x2bba57.time < _0x5411da || _0x2bba57.time > _0x5411da + _0x58e8ba);
      }
    }
  } else {
    storyboard3DShotAnimation.cameraKeyframes = storyboard3DShotAnimation.cameraKeyframes.filter(_0x5c6356 => _0x5c6356.time < _0x5411da || _0x5c6356.time > _0x5411da + _0x58e8ba);
  }
  _0x2de053.forEach((_0x1ec834, _0x24632a) => {
    _0x1b52b4 += _0x558549[_0x24632a];
    const _0x556930 = _0x5411da + _0x58e8ba * _0x1b52b4 / _0x239cae;
    if (!_0xff2605) {
      storyboard3DShotAnimation = upsertStoryboard3DCameraKeyframe(storyboard3DShotAnimation, {
        time: _0x556930,
        camera: {
          ..._0x40a779,
          position: _0x1ec834
        },
        easing: "linear"
      });
    } else {
      storyboard3DShotAnimation = upsertStoryboard3DObjectKeyframe(storyboard3DShotAnimation, {
        objectId: _0xff2605.id,
        property: "position",
        time: _0x556930,
        value: _0x1ec834,
        easing: "linear"
      });
      const _0x3ebb9f = _0x24632a === _0x2de053.length - 1 ? _0x2de053[_0x24632a - 1] : _0x1ec834;
      const _0x597040 = _0x24632a === _0x2de053.length - 1 ? _0x1ec834 : _0x2de053[_0x24632a + 1];
      const _0x5324c8 = [..._0xff2605.transform.rotation];
      _0x5324c8[1] = Math.atan2(_0x597040[0] - _0x3ebb9f[0], _0x597040[2] - _0x3ebb9f[2]);
      storyboard3DShotAnimation = upsertStoryboard3DObjectKeyframe(storyboard3DShotAnimation, {
        objectId: _0xff2605.id,
        property: "rotation",
        time: _0x556930,
        value: _0x5324c8,
        easing: "linear"
      });
    }
  });
  const _0x41779f = _0xff2605 ? storyboard3DShotAnimation.objectTracks.find(_0x213460 => _0x213460.objectId === _0xff2605.id).positionKeyframes : storyboard3DShotAnimation.cameraKeyframes;
  const _0x17ba4b = _0x41779f.filter(_0x326f95 => _0x326f95.time >= _0x5411da && _0x326f95.time <= _0x5411da + _0x58e8ba);
  if (smooth) {
    smoothDirectorKeys(_0x17ba4b);
  }
  if (_0xff2605) {
    storyboard3DShotAnimation.objectPaths = {
      ...(storyboard3DShotAnimation.objectPaths || {}),
      [_0xff2605.id]: {
        pointIds: _0x17ba4b.map(_0x3b7f47 => _0x3b7f47.id)
      }
    };
  } else {
    storyboard3DShotAnimation.cameraPath = {
      pointIds: _0x17ba4b.map(_0x44e138 => _0x44e138.id)
    };
  }
  return normalizeStoryboard3DShotAnimation(storyboard3DShotAnimation);
}
