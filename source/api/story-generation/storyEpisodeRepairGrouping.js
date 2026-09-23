import { normalizeStoryPromptMode } from "../../src/domain/storyGeneration/promptModes.js";
const text = _0xd9d58 => String(_0xd9d58 ?? "").trim();
const duration = _0x1a6d6c => (_0x1a6d6c.shots || []).reduce((_0x29694a, _0x4dcc24) => _0x29694a + Number(_0x4dcc24.durationSec || 0), 0);
function sceneIdentity(_0x51ec23, _0x1322ef) {
  const set = new Set();
  for (const _0x10ce94 of _0x51ec23.shots || []) {
    let _0x29514e = false;
    for (const _0x3ef2a8 of _0x10ce94.assetUsages || []) {
      const _0xa3dbfd = _0x1322ef.find(_0x4d207b => [_0x4d207b.ref, _0x4d207b.planningRef, _0x4d207b.id].filter(Boolean).includes(_0x3ef2a8.assetRef));
      if (_0xa3dbfd?.kind !== "scene") {
        continue;
      }
      _0x29514e = true;
      set.add((_0xa3dbfd.id || _0xa3dbfd.ref || _0xa3dbfd.planningRef) + ":" + (_0x3ef2a8.appearanceRef || ""));
    }
    if (!_0x29514e) {
      return "";
    }
  }
  if (set.size === 1) {
    return [...set][0];
  } else {
    return "";
  }
}
export function groupStoryEpisodeRepairClips(_0x5420a5, {
  promptMode = "seedance-2.0",
  maxSeconds = 15,
  assets = [],
  rawClips = []
} = {}) {
  if (normalizeStoryPromptMode(promptMode, {
    allowDeveloperModes: true
  }) !== "seedance-2.0") {
    return _0x5420a5;
  }
  const _0x594713 = Math.min(15, Math.max(1, Number(maxSeconds) || 15));
  const _0x266ac0 = [];
  for (const _0x4fa651 of _0x5420a5) {
    const _0x300369 = _0x266ac0.at(-1);
    const _0x446917 = sceneIdentity(_0x4fa651, assets);
    const _0x187b79 = rawClips.find(_0x180a7e => _0x180a7e.ref === _0x4fa651.ref)?.startsNewNarrativeBeat === true;
    const _0x1a1c37 = _0x300369 ? duration(_0x300369) + duration(_0x4fa651) : 0;
    if (!_0x300369 || _0x187b79 || !_0x446917 || _0x446917 !== sceneIdentity(_0x300369, assets) || _0x1a1c37 > _0x594713 + 1e-9 || _0x300369.shots.length + _0x4fa651.shots.length > 12) {
      _0x266ac0.push(_0x4fa651);
      continue;
    }
    _0x266ac0[_0x266ac0.length - 1] = {
      ..._0x300369,
      script: [_0x300369.script, _0x4fa651.script].map(text).filter(Boolean).join("\n"),
      creativeIntent: [...new Set([_0x300369.creativeIntent, _0x4fa651.creativeIntent].map(text).filter(Boolean))].join("；"),
      transition: [...new Set([_0x300369.transition, _0x4fa651.transition].map(text).filter(Boolean))].join("；"),
      shots: [..._0x300369.shots, ..._0x4fa651.shots],
      durationSec: Number(_0x1a1c37.toFixed(3)),
      assetRefs: [...new Set([...(_0x300369.assetRefs || []), ...(_0x4fa651.assetRefs || [])])]
    };
  }
  return _0x266ac0;
}
