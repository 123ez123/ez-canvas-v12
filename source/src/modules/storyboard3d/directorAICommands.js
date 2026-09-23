import { authorDirectorPath } from "./directorPathAuthoring.js";
import { applyDirectorCameraMotion, DIRECTOR_CAMERA_MOTIONS } from "./directorAuthoring.js";
import { STORYBOARD_3D_ACTIONS } from "./characterRig.js";
import { normalizeStoryboard3DShotAnimation } from "./shotAnimation.js";
export const DIRECTOR_AI_TOOLS = ["setCameraPath", "setObjectPath", "setCameraMotion", "setCameraFollow", "addActionClip"];
export function normalizeDirectorAIArgs(_0x2caf9c, _0x4516c0, {
  requiredId: _0x509171,
  vector3: _0x2ea910,
  finiteNumber: _0x4a5488
}) {
  if (!DIRECTOR_AI_TOOLS.includes(_0x2caf9c)) {
    return null;
  }
  const _0x1b03fd = {
    shotId: _0x509171(_0x4516c0.shotId, "args.shotId"),
    start: _0x4a5488(_0x4516c0.start ?? 0, "args.start", {
      min: 0,
      max: 3599.9
    }),
    duration: _0x4a5488(_0x4516c0.duration ?? 3, "args.duration", {
      min: 0.1,
      max: 3600
    })
  };
  if (_0x1b03fd.start + _0x1b03fd.duration > 3600) {
    throw new Error("导演命令结束时间超过 3600 秒。");
  }
  if (_0x2caf9c === "setObjectPath" || _0x2caf9c === "addActionClip") {
    _0x1b03fd.objectId = _0x509171(_0x4516c0.objectId, "args.objectId");
  }
  if (_0x2caf9c === "setCameraPath" || _0x2caf9c === "setObjectPath") {
    if (!Array.isArray(_0x4516c0.points) || _0x4516c0.points.length < 2 || _0x4516c0.points.length > 100) {
      throw new Error("轨迹需要 2–100 个三维控制点。");
    }
    _0x1b03fd.points = _0x4516c0.points.map((_0x13361f, _0x36c253) => _0x2ea910(_0x13361f, "args.points[" + _0x36c253 + "]", [0, 0, 0]));
    _0x1b03fd.smooth = _0x4516c0.smooth === true;
  }
  if (_0x2caf9c === "setCameraMotion") {
    if (!DIRECTOR_CAMERA_MOTIONS.some(([_0x2903af]) => _0x2903af === _0x4516c0.preset)) {
      throw new Error("运镜预设不存在。");
    }
    _0x1b03fd.preset = _0x4516c0.preset;
    _0x1b03fd.amount = _0x4a5488(_0x4516c0.amount ?? 3, "args.amount", {
      min: 0.1,
      max: 100
    });
  }
  if (_0x2caf9c === "setCameraFollow") {
    if (!["relative", "path", "fixed"].includes(_0x4516c0.mode)) {
      throw new Error("跟拍模式必须为 relative、path 或 fixed。");
    }
    Object.assign(_0x1b03fd, {
      mode: _0x4516c0.mode,
      followObjectId: _0x4516c0.followObjectId ? _0x509171(_0x4516c0.followObjectId, "args.followObjectId") : "",
      lookAtObjectId: _0x4516c0.lookAtObjectId ? _0x509171(_0x4516c0.lookAtObjectId, "args.lookAtObjectId") : "",
      followOffset: _0x2ea910(_0x4516c0.followOffset, "args.followOffset", [0, 2, 5]),
      lookAtOffset: _0x2ea910(_0x4516c0.lookAtOffset, "args.lookAtOffset", [0, 1.2, 0]),
      followHeading: _0x4516c0.followHeading === true
    });
  }
  if (_0x2caf9c === "addActionClip") {
    if (!STORYBOARD_3D_ACTIONS.some(_0x16f98c => _0x16f98c.id === _0x4516c0.actionId)) {
      throw new Error("动作不存在。");
    }
    _0x1b03fd.actionId = _0x4516c0.actionId;
    _0x1b03fd.speed = _0x4a5488(_0x4516c0.speed ?? 1, "args.speed", {
      min: 0.1,
      max: 4
    });
  }
  return _0x1b03fd;
}
export function executeDirectorAICommand(_0x51014c, _0x434ad8, _0x4c3e7e) {
  if (!DIRECTOR_AI_TOOLS.includes(_0x434ad8)) {
    return null;
  }
  const _0x32d307 = _0x51014c.shots.find(_0x35079d => _0x35079d.id === _0x4c3e7e.shotId);
  if (!_0x32d307) {
    throw new Error("导演命令镜头不存在。");
  }
  const objectId = _0x4c3e7e.objectId && _0x51014c.objects.find(_0x4dfc88 => _0x4dfc88.id === _0x4c3e7e.objectId);
  if (_0x4c3e7e.objectId && (!objectId || objectId.locked)) {
    throw new Error("导演命令对象不存在或已锁定。");
  }
  let storyboard3DShotAnimation = normalizeStoryboard3DShotAnimation(_0x32d307.animation);
  if (_0x434ad8 === "setCameraPath" || _0x434ad8 === "setObjectPath") {
    storyboard3DShotAnimation = authorDirectorPath(storyboard3DShotAnimation, {
      ..._0x4c3e7e,
      camera: _0x32d307.camera,
      object: objectId || undefined
    });
  }
  if (_0x434ad8 === "setCameraMotion") {
    storyboard3DShotAnimation = applyDirectorCameraMotion(storyboard3DShotAnimation, {
      ..._0x4c3e7e,
      camera: _0x32d307.camera
    });
  }
  if (_0x434ad8 === "setCameraFollow") {
    for (const _0x246b9c of [_0x4c3e7e.followObjectId, _0x4c3e7e.lookAtObjectId].filter(Boolean)) {
      if (!_0x51014c.objects.some(_0x6fa7f9 => _0x6fa7f9.id === _0x246b9c)) {
        throw new Error("跟拍目标不存在。");
      }
    }
    storyboard3DShotAnimation.cameraConstraintClips.push({
      ..._0x4c3e7e,
      id: "follow-" + globalThis.crypto.randomUUID(),
      end: _0x4c3e7e.start + _0x4c3e7e.duration
    });
  }
  if (_0x434ad8 === "addActionClip") {
    if (objectId.type !== "character") {
      throw new Error("动作片段只能用于角色。");
    }
    storyboard3DShotAnimation.actionClips.push({
      ..._0x4c3e7e,
      id: "action-" + globalThis.crypto.randomUUID(),
      end: _0x4c3e7e.start + _0x4c3e7e.duration,
      offset: 0
    });
  }
  _0x32d307.animation = normalizeStoryboard3DShotAnimation(storyboard3DShotAnimation);
  return {
    changed: true,
    result: {
      shotId: _0x32d307.id,
      keyframes: _0x32d307.animation.cameraKeyframes.length,
      actionClips: _0x32d307.animation.actionClips.length
    }
  };
}
