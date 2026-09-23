import { STORYBOARD_3D_ACTIONS } from "./characterRig.js";
const ACTION_IDS = new Set(STORYBOARD_3D_ACTIONS.map(_0x1aecc4 => _0x1aecc4.id));
const finite = (_0xb5b7f0, _0x213cf7 = 0) => Number.isFinite(Number(_0xb5b7f0)) ? Number(_0xb5b7f0) : _0x213cf7;
const vector = (_0x3584c6, _0x1bb55d = [0, 0, 0]) => _0x1bb55d.map((_0x255ef8, _0x36463c) => finite(_0x3584c6?.[_0x36463c], _0x255ef8));
const bounded = (_0x4b56bd, _0x15d4db, _0x361976, _0x1ce74a) => Math.max(_0x15d4db, Math.min(_0x361976, finite(_0x4b56bd, _0x1ce74a)));
function normalizeConstraint(_0x5a1b1c, _0x11d0b7) {
  return {
    mode: ["relative", "path", "fixed"].includes(_0x5a1b1c.mode) ? _0x5a1b1c.mode : "relative",
    followOffset: vector(_0x5a1b1c.followOffset),
    followObjectId: _0x11d0b7(_0x5a1b1c.followObjectId) ? _0x5a1b1c.followObjectId : "",
    lookAtObjectId: _0x11d0b7(_0x5a1b1c.lookAtObjectId) ? _0x5a1b1c.lookAtObjectId : "",
    followHeading: _0x5a1b1c.followHeading === true,
    lookAtOffset: vector(_0x5a1b1c.lookAtOffset, [0, 1.2, 0])
  };
}
export function normalizeDirectorMotion(_0x49e5f6 = {}, _0x583491 = null) {
  const _0x15e66f = _0x5d53d2 => typeof _0x5d53d2 === "string" && _0x5d53d2 && (!_0x583491 || _0x583491.has(_0x5d53d2));
  const cameraConstraint = _0x49e5f6.cameraConstraint || {};
  const constraint = normalizeConstraint(cameraConstraint, _0x15e66f);
  const _0x5ae20c = (Array.isArray(_0x49e5f6.cameraConstraintClips) ? _0x49e5f6.cameraConstraintClips : []).slice(0, 300).map((_0x26f8dc, _0x23b261) => {
    const _0x38d974 = bounded(_0x26f8dc.start, 0, 3599.9, 0);
    return {
      id: String(_0x26f8dc.id || "follow-" + _0x23b261),
      start: _0x38d974,
      end: bounded(_0x26f8dc.end, _0x38d974 + 0.1, 3600, _0x38d974 + 1),
      ...normalizeConstraint(_0x26f8dc, _0x15e66f)
    };
  }).sort((_0x15bbe5, _0x14b7d0) => _0x15bbe5.start - _0x14b7d0.start || _0x15bbe5.id.localeCompare(_0x14b7d0.id));
  const _0x2c2489 = (Array.isArray(_0x49e5f6.actionClips) ? _0x49e5f6.actionClips : []).filter(_0x179363 => _0x15e66f(_0x179363.objectId) && ACTION_IDS.has(_0x179363.actionId)).map((_0x2c1354, _0x12ce77) => {
    const _0x2c31ce = bounded(_0x2c1354.start, 0, 3599.9, 0);
    return {
      id: String(_0x2c1354.id || "action-clip-" + (_0x12ce77 + 1)),
      objectId: _0x2c1354.objectId,
      actionId: _0x2c1354.actionId,
      start: _0x2c31ce,
      end: bounded(_0x2c1354.end, _0x2c31ce + 0.1, 3600, _0x2c31ce + 1),
      speed: bounded(_0x2c1354.speed, 0.1, 4, 1),
      offset: bounded(_0x2c1354.offset, 0, 3600, 0)
    };
  }).sort((_0x5693b0, _0xd820d5) => _0x5693b0.start - _0xd820d5.start || _0x5693b0.id.localeCompare(_0xd820d5.id));
  return {
    cameraConstraint: constraint,
    cameraConstraintClips: _0x5ae20c,
    actionClips: _0x2c2489
  };
}
export function directorConstraintAt(_0x3c528b, _0x2fb1ad) {
  return _0x3c528b.cameraConstraintClips.filter(_0x5bda89 => _0x2fb1ad >= _0x5bda89.start && _0x2fb1ad < _0x5bda89.end).at(-1) || _0x3c528b.cameraConstraint;
}
export function applyDirectorCameraConstraint(_0x1e266d, _0x16d297, _0x73a9d5, _0x5b7f32) {
  if (!_0x1e266d) {
    return _0x1e266d;
  }
  const _0x361bd8 = {
    ..._0x1e266d,
    position: [..._0x1e266d.position],
    target: [..._0x1e266d.target]
  };
  const _0x42b693 = _0x5b7f32[_0x16d297.followObjectId];
  const _0x3a375b = _0x73a9d5[_0x16d297.followObjectId] || _0x42b693;
  if (_0x42b693 && _0x3a375b && _0x16d297.mode !== "path") {
    const _0x38029f = _0x16d297.followHeading ? (_0x3a375b.rotation?.[1] || 0) - (_0x42b693.rotation?.[1] || 0) : 0;
    const _0x40924f = Math.cos(_0x38029f);
    const _0x262045 = Math.sin(_0x38029f);
    for (const _0x5476a3 of ["position", "target"]) {
      const _0x209667 = _0x16d297.mode === "fixed" && _0x5476a3 === "position" ? [...(_0x16d297.followOffset || [0, 2, 5])] : _0x361bd8[_0x5476a3].map((_0xdf968, _0x15e4a8) => _0xdf968 - _0x42b693.position[_0x15e4a8] + (_0x5476a3 === "position" ? _0x16d297.followOffset?.[_0x15e4a8] || 0 : 0));
      _0x361bd8[_0x5476a3] = [_0x3a375b.position[0] + _0x209667[0] * _0x40924f + _0x209667[2] * _0x262045, _0x3a375b.position[1] + _0x209667[1], _0x3a375b.position[2] - _0x209667[0] * _0x262045 + _0x209667[2] * _0x40924f];
    }
  }
  const lookAtObjectId = _0x16d297.lookAtObjectId || (_0x16d297.mode === "path" || _0x16d297.mode === "fixed" ? _0x16d297.followObjectId : "");
  const _0x4d5210 = _0x73a9d5[lookAtObjectId] || _0x5b7f32[lookAtObjectId];
  if (_0x4d5210) {
    _0x361bd8.target = _0x4d5210.position.map((_0x478ffe, _0x253488) => _0x478ffe + _0x16d297.lookAtOffset[_0x253488]);
  }
  return _0x361bd8;
}
export function sampleDirectorActions(_0x31fe95, _0x2b6677, _0x2bdd40 = []) {
  return Object.fromEntries(_0x2bdd40.filter(_0x248a1d => _0x248a1d.type === "character").map(_0x479dc8 => {
    const _0x34283c = _0x31fe95.filter(_0x3e79dd => _0x3e79dd.objectId === _0x479dc8.id && _0x2b6677 >= _0x3e79dd.start && _0x2b6677 < _0x3e79dd.end).at(-1);
    return [_0x479dc8.id, _0x34283c ? {
      actionId: _0x34283c.actionId,
      actionTime: _0x34283c.offset + (_0x2b6677 - _0x34283c.start) * _0x34283c.speed
    } : {
      actionId: _0x479dc8.actionId,
      actionTime: finite(_0x479dc8.actionTime) + (_0x479dc8.actionPlaying ? _0x2b6677 : 0)
    }];
  }));
}
