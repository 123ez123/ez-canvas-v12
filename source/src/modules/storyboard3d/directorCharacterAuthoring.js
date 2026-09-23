import { computeGridPlacement } from "../../core/panoramaSceneMath.js";
import { normalizeStoryboard3DBoneOverrides, setStoryboard3DBoneOverride, quaternionToStoryboard3DEuler } from "./characterRig.js";
export const DIRECTOR_CHARACTER_COLORS = ["blue", "red", "green", "yellow", "purple", "cyan", "white", "black"];
export const DIRECTOR_POSE_CHANNELS = [["抬头低头", "Head", "x", -60, 60], ["转头", "Head", "y", -80, 80], ["弯腰", "spine_02", "x", -45, 90], ["转身", "spine_02", "y", -60, 60], ["左臂抬举", "upperarm_l", "z", -120, 120], ["右臂抬举", "upperarm_r", "z", -120, 120], ["左肘弯曲", "lowerarm_l", "x", -140, 15], ["右肘弯曲", "lowerarm_r", "x", -140, 15], ["左腿抬起", "thigh_l", "x", -100, 60], ["右腿抬起", "thigh_r", "x", -100, 60], ["左膝弯曲", "calf_l", "x", 0, 140], ["右膝弯曲", "calf_r", "x", 0, 140]];
export function normalizeDirectorPoseLibrary(_0xbc6f83) {
  return (Array.isArray(_0xbc6f83) ? _0xbc6f83 : []).slice(0, 200).filter(_0x2c4419 => typeof _0x2c4419?.id === "string").map(_0x1e15bf => ({
    id: _0x1e15bf.id.slice(0, 120),
    name: String(_0x1e15bf.name || "自定义姿势").slice(0, 120),
    actionId: String(_0x1e15bf.actionId || "standing"),
    actionTime: Math.max(0, Number(_0x1e15bf.actionTime) || 0),
    leftHandPoseId: String(_0x1e15bf.leftHandPoseId || "relaxed"),
    rightHandPoseId: String(_0x1e15bf.rightHandPoseId || "relaxed"),
    boneOverrides: normalizeStoryboard3DBoneOverrides(_0x1e15bf.boneOverrides)
  }));
}
export function applyDirectorPoseChannel(_0x105e2f, _0x317943, _0x2090f6) {
  const _0x23d779 = DIRECTOR_POSE_CHANNELS[_0x317943];
  if (!_0x23d779 || !Number.isFinite(_0x2090f6)) {
    return _0x105e2f;
  }
  const [, _0x490dfd, _0x2990e4, _0x4d84bc, _0x495e22] = _0x23d779;
  const _0x3fb815 = quaternionToStoryboard3DEuler(_0x105e2f.boneOverrides?.[_0x490dfd]);
  _0x3fb815[_0x2990e4] = Math.max(_0x4d84bc, Math.min(_0x495e22, _0x2090f6)) * Math.PI / 180;
  return {
    ..._0x105e2f,
    actionPlaying: false,
    boneOverrides: setStoryboard3DBoneOverride(_0x105e2f.boneOverrides, _0x490dfd, _0x3fb815)
  };
}
export function createDirectorCrowd(_0x44a554, _0x1f5e9e, {
  rows = 2,
  cols = 3,
  spacing = 1.8,
  yaw = 0
} = {}) {
  if (_0x1f5e9e.type !== "character" || _0x1f5e9e.locked) {
    throw new Error("请选择一个已解锁角色作为群众模板。");
  }
  const _0x568c53 = Number(rows) * Number(cols);
  if (!Number.isInteger(rows) || !Number.isInteger(cols) || rows < 1 || cols < 1 || _0x568c53 > 100) {
    throw new Error("群众阵列为 1–100 人，请调整行列数。");
  }
  const [_0x314846, _0xdff27, _0x2c7fb7] = _0x1f5e9e.transform.position;
  const gridPlacement = computeGridPlacement({
    rows: rows,
    cols: cols,
    spacingX: spacing,
    spacingZ: spacing,
    origin: {
      x: _0x314846,
      y: _0xdff27,
      z: _0x2c7fb7
    },
    yaw: yaw * Math.PI / 180
  });
  const _0x2efcc8 = gridPlacement.map((_0x56a515, _0xa4219f) => ({
    ...structuredClone(_0x1f5e9e),
    id: "crowd-" + globalThis.crypto.randomUUID(),
    name: _0x1f5e9e.name + " 群众 " + (_0xa4219f + 1),
    transform: {
      ...structuredClone(_0x1f5e9e.transform),
      position: [_0x56a515.x, _0x56a515.y, _0x56a515.z],
      rotation: [0, yaw * Math.PI / 180, 0]
    }
  }));
  return {
    ..._0x44a554,
    objects: [..._0x44a554.objects, ..._0x2efcc8]
  };
}
