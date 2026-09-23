import { getPersonReplacementBindingOccurrences, getPersonReplacementCrossRoleSourceCharacterIds } from "./personReplacementProject.js";
import { resolvePersonReplacementImageGenerationState, updatePersonReplacementImageGenerationState } from "./personReplacementImageGeneration.js";
import { resolvePersonReplacementVideoGenerationState, updatePersonReplacementVideoGenerationState } from "./personReplacementVideoGeneration.js";
import { getWorkspaceAssetAppearances } from "../workspaceAssetAppearance.js";
function normalizeText(_0x3ab486) {
  return String(_0x3ab486 ?? "").trim();
}
export function reconcilePersonReplacementShotGenerationState(_0x5c720e, _0x1452c7) {
  if (!_0x1452c7.size) {
    return _0x5c720e;
  }
  let _0x58182d = {
    ..._0x5c720e.workspace
  };
  _0x1452c7.forEach(_0x26b057 => {
    const personReplacementImageGenerationState = resolvePersonReplacementImageGenerationState(_0x58182d, _0x26b057);
    _0x58182d = updatePersonReplacementImageGenerationState(_0x58182d, personReplacementImageGenerationState.status === "running" ? personReplacementImageGenerationState : {
      status: "idle",
      shotId: _0x26b057,
      error: ""
    });
    const personReplacementVideoGenerationState = resolvePersonReplacementVideoGenerationState(_0x58182d, _0x26b057);
    _0x58182d = updatePersonReplacementVideoGenerationState(_0x58182d, personReplacementVideoGenerationState.status === "running" ? personReplacementVideoGenerationState : {
      status: "idle",
      shotId: _0x26b057,
      error: ""
    });
  });
  return {
    ..._0x5c720e,
    workspace: _0x58182d
  };
}
export function applyPersonReplacementShotSceneReference(_0x3ffdaf, {
  shotId = "",
  sceneId = "",
  appearanceId = ""
} = {}, {
  reason = "scene-reference-change"
} = {}) {
  const text = normalizeText(shotId);
  const text2 = normalizeText(sceneId);
  const text3 = normalizeText(appearanceId);
  const _0x2f68d5 = _0x3ffdaf?.shots?.find(_0x3b5f7c => _0x3b5f7c.id === text);
  if (!_0x2f68d5) {
    return null;
  }
  if (text2) {
    const _0x411067 = _0x3ffdaf.scenes.find(_0x5e986a => _0x5e986a.id === text2);
    const _0x505f13 = getWorkspaceAssetAppearances(_0x411067).find(_0x197fe8 => _0x197fe8.id === text3);
    if (!_0x411067 || !_0x505f13?.imageUrl) {
      return null;
    }
  }
  if (normalizeText(_0x2f68d5.sceneReference?.sceneId) === text2 && normalizeText(_0x2f68d5.sceneReference?.appearanceId) === text3) {
    return null;
  }
  const set = new Set([text]);
  const _0x4c0e0b = reconcilePersonReplacementShotGenerationState({
    ..._0x3ffdaf,
    shots: _0x3ffdaf.shots.map(_0x2afaab => _0x2afaab.id === text ? {
      ..._0x2afaab,
      sceneReference: {
        sceneId: text2,
        appearanceId: text3
      }
    } : _0x2afaab)
  }, set);
  return {
    project: _0x4c0e0b,
    reason: reason,
    changedShotIds: set
  };
}
export function clearPersonReplacementShotPersonMappings(_0xe83aae, {
  shotId = "",
  personId = "",
  targetCharacterId = "",
  targetAppearanceId = ""
} = {}, {
  reason = "person-mapping-clear"
} = {}) {
  const text = normalizeText(shotId);
  const text2 = normalizeText(personId);
  const text3 = normalizeText(targetCharacterId);
  const text4 = normalizeText(targetAppearanceId);
  if (!text || !text2 && !text3) {
    return null;
  }
  const _0x1d9a66 = _0xe83aae?.shots?.find(_0x94e680 => _0x94e680.id === text);
  if (!_0x1d9a66) {
    return null;
  }
  const map = new Map(_0xe83aae.mappings.map(_0x379d1e => [normalizeText(_0x379d1e.sourceCharacterId), normalizeText(_0x379d1e.targetCharacterId)]));
  const _0x592e9b = _0x1d9a66.people.filter(_0x278e19 => {
    if (text2) {
      return _0x278e19.id === text2;
    }
    const text5 = normalizeText(_0x278e19.sourceCharacterId);
    const text6 = normalizeText(_0x278e19.targetCharacterId) || map.get(text5) || "";
    return text6 === text3 && normalizeText(_0x278e19.targetAppearanceId) === text4;
  });
  if (!_0x592e9b.length) {
    return null;
  }
  const _0x475e53 = _0x592e9b.flatMap(_0x234f0a => getPersonReplacementBindingOccurrences(_0xe83aae, {
    shotId: text,
    personId: _0x234f0a.id
  }));
  const set = new Set(_0x475e53.map(_0x560fd0 => _0x560fd0.shotId + ":" + _0x560fd0.personId));
  const set2 = new Set(_0x475e53.map(_0xa2416f => normalizeText(_0xa2416f.sourceCharacterId)).filter(Boolean));
  const set3 = new Set();
  const _0xedcfb9 = _0xe83aae.shots.map(_0x132325 => {
    let _0x3269e5 = false;
    const _0x4a0303 = _0x132325.people.map(_0x578dd1 => {
      const text5 = normalizeText(_0x578dd1.sourceCharacterId);
      const _0x416144 = set.has(_0x132325.id + ":" + _0x578dd1.id);
      if (!_0x416144 || !normalizeText(_0x578dd1.targetCharacterId) && !normalizeText(_0x578dd1.targetAppearanceId) && !map.get(text5)) {
        return _0x578dd1;
      }
      _0x3269e5 = true;
      return {
        ..._0x578dd1,
        targetCharacterId: "",
        targetAppearanceId: ""
      };
    });
    if (!_0x3269e5) {
      return _0x132325;
    }
    set3.add(_0x132325.id);
    return {
      ..._0x132325,
      people: _0x4a0303
    };
  });
  const _0x53b8b4 = _0xe83aae.mappings.filter(_0x2f3eeb => !set2.has(normalizeText(_0x2f3eeb.sourceCharacterId)));
  if (!set3.size && _0x53b8b4.length === _0xe83aae.mappings.length) {
    return null;
  }
  const _0x499019 = reconcilePersonReplacementShotGenerationState({
    ..._0xe83aae,
    shots: _0xedcfb9,
    mappings: _0x53b8b4
  }, set3);
  return {
    project: _0x499019,
    reason: reason,
    changedShotIds: set3
  };
}
export function assignPersonReplacementShotPersonMapping(_0x166a4d, {
  shotId = "",
  personId = "",
  targetCharacterId = "",
  targetAppearanceId = "",
  scope = "current"
} = {}) {
  const text = normalizeText(shotId);
  const text2 = normalizeText(personId);
  const text3 = normalizeText(targetCharacterId);
  const text4 = normalizeText(targetAppearanceId);
  if (!text || !text2 || !text3 || !text4) {
    return null;
  }
  const _0x37426b = _0x166a4d?.shots?.find(_0x1e199f => _0x1e199f.id === text);
  const _0x50f7b9 = _0x37426b?.people.find(_0x567c14 => _0x567c14.id === text2);
  if (!_0x50f7b9) {
    return null;
  }
  const _0x5945ca = normalizeText(scope).toLowerCase() !== "current";
  const _0x215f91 = _0x5945ca ? getPersonReplacementBindingOccurrences(_0x166a4d, {
    shotId: text,
    personId: text2
  }) : [{
    shotId: text,
    personId: text2,
    sourceCharacterId: normalizeText(_0x50f7b9.sourceCharacterId)
  }];
  const set = new Set(_0x215f91.map(_0x50c629 => _0x50c629.shotId + ":" + _0x50c629.personId));
  const set2 = new Set(_0x215f91.map(_0x265956 => normalizeText(_0x265956.sourceCharacterId)).filter(Boolean));
  const personReplacementCrossRoleSourceCharacterIds = getPersonReplacementCrossRoleSourceCharacterIds(_0x166a4d);
  const set3 = new Set([...set2].filter(_0x117637 => !personReplacementCrossRoleSourceCharacterIds.has(_0x117637)));
  const map = new Map(_0x166a4d.mappings.map(_0x34f00e => [normalizeText(_0x34f00e.sourceCharacterId), normalizeText(_0x34f00e.targetCharacterId)]));
  const set4 = new Set();
  const _0x31e3e0 = _0x166a4d.shots.map(_0x3eb8b0 => {
    let _0x4f5c8d = false;
    const _0x34b0a6 = _0x3eb8b0.people.map(_0x3e47ca => {
      const _0x47deea = set.has(_0x3eb8b0.id + ":" + _0x3e47ca.id);
      if (_0x47deea) {
        if (normalizeText(_0x3e47ca.targetCharacterId) === text3 && normalizeText(_0x3e47ca.targetAppearanceId) === text4) {
          return _0x3e47ca;
        }
        _0x4f5c8d = true;
        return {
          ..._0x3e47ca,
          targetCharacterId: text3,
          targetAppearanceId: text4
        };
      }
      const text5 = normalizeText(_0x3e47ca.sourceCharacterId);
      const _0x4f6810 = map.get(text5) || "";
      const _0x82bee5 = Boolean(_0x5945ca && set2.has(text5) && personReplacementCrossRoleSourceCharacterIds.has(text5) && _0x4f6810 && normalizeText(_0x3e47ca.targetCharacterId) === _0x4f6810);
      if (!_0x82bee5) {
        return _0x3e47ca;
      }
      _0x4f5c8d = true;
      return {
        ..._0x3e47ca,
        targetCharacterId: "",
        targetAppearanceId: ""
      };
    });
    if (!_0x4f5c8d) {
      return _0x3eb8b0;
    }
    set4.add(_0x3eb8b0.id);
    return {
      ..._0x3eb8b0,
      people: _0x34b0a6
    };
  });
  const _0x271219 = _0x5945ca && set2.size ? [..._0x166a4d.mappings.filter(_0x2659c3 => !set2.has(normalizeText(_0x2659c3.sourceCharacterId))), ...[...set3].map(_0x55b7d2 => ({
    sourceCharacterId: _0x55b7d2,
    targetCharacterId: text3
  }))] : _0x166a4d.mappings;
  const _0x3e83e9 = _0x5945ca && ([...set2].some(_0x32f2eb => map.has(_0x32f2eb) && !set3.has(_0x32f2eb)) || [...set3].some(_0x539bca => map.get(_0x539bca) !== text3));
  if (!set4.size && !_0x3e83e9) {
    return null;
  }
  const _0x557968 = reconcilePersonReplacementShotGenerationState({
    ..._0x166a4d,
    shots: _0x31e3e0,
    mappings: _0x271219
  }, set4);
  return {
    project: _0x557968,
    reason: _0x5945ca ? "person-mapping" : "person-mapping-current-shot",
    changedShotIds: set4
  };
}
