import { findMannequinPosePreset } from "../panoramaSceneNode/poseCatalog.js";
export function sampleCharacterActionPose(_0x1a1974, _0x350cab = 0) {
  if (!/^(walking|running)-(left|right)$/.test(_0x1a1974.id)) {
    return findMannequinPosePreset(_0x1a1974.poseId);
  }
  const _0x9c8ecf = _0x1a1974.id.startsWith("running") ? "run" : "walk";
  const bones = findMannequinPosePreset(_0x9c8ecf + "-left").bones;
  const bones2 = findMannequinPosePreset(_0x9c8ecf + "-right").bones;
  const _0x403936 = (Number(_0x350cab) || 0) / _0x1a1974.duration * Math.PI * 2 + (_0x1a1974.id.endsWith("right") ? Math.PI : 0);
  const _0x34a104 = (1 - Math.cos(_0x403936)) / 2;
  const set = new Set([...Object.keys(bones), ...Object.keys(bones2)]);
  return {
    bones: Object.fromEntries([...set].map(_0x5935f9 => [_0x5935f9, Object.fromEntries(["x", "y", "z"].map(_0x3909e9 => {
      const _0x2550cf = bones[_0x5935f9]?.[_0x3909e9] || 0;
      const _0xf0f2ca = bones2[_0x5935f9]?.[_0x3909e9] || 0;
      return [_0x3909e9, _0x2550cf + (_0xf0f2ca - _0x2550cf) * _0x34a104];
    }))]))
  };
}
