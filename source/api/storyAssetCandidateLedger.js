const STORY_ASSET_CANDIDATE_KINDS = Object.freeze(["character", "scene", "prop"]);
const STORY_ASSET_CANDIDATE_KIND_SET = new Set(STORY_ASSET_CANDIDATE_KINDS);
function normalizeText(_0x2e1b38) {
  if (typeof _0x2e1b38 === "string") {
    return _0x2e1b38.trim();
  } else {
    return "";
  }
}
function normalizeName(_0x2710bf) {
  return normalizeText(_0x2710bf).normalize("NFKC").replace(/^[\s，。！？；：、,.!?;:'"“”‘’（）()\[\]【】《》]+/u, "").replace(/[\s，。！？；：、,.!?;:'"“”‘’（）()\[\]【】《》]+$/u, "").replace(/\s+/gu, " ");
}
function normalizeNameKey(_0xa9a00e) {
  return normalizeName(_0xa9a00e).toLocaleLowerCase();
}
function normalizeStringArray(_0x1ad4c1) {
  return [...new Set((Array.isArray(_0x1ad4c1) ? _0x1ad4c1 : []).map(normalizeText).filter(Boolean))];
}
function normalizeSourceSceneRefs(_0x2e15f4) {
  return normalizeStringArray(_0x2e15f4);
}
function sourceSceneRefsOverlap(_0x2d4ede = [], _0x26cb33 = []) {
  const sourceSceneRefs = normalizeSourceSceneRefs(_0x2d4ede);
  const sourceSceneRefs2 = normalizeSourceSceneRefs(_0x26cb33);
  if (!sourceSceneRefs.length || !sourceSceneRefs2.length) {
    return true;
  }
  const set = new Set(sourceSceneRefs2);
  return sourceSceneRefs.some(_0xc0a94c => set.has(_0xc0a94c));
}
function normalizeProbability(_0x428713) {
  const _0x586b49 = Number(_0x428713);
  if (!Number.isFinite(_0x586b49)) {
    return null;
  }
  return Math.max(0, Math.min(1, _0x586b49));
}
function normalizeEvidence(_0x1aa455 = {}) {
  const text = normalizeText(_0x1aa455?.kind);
  const name = normalizeName(_0x1aa455?.name);
  const text2 = normalizeText(_0x1aa455?.origin);
  if (!STORY_ASSET_CANDIDATE_KIND_SET.has(text) || !name || !text2) {
    return null;
  }
  return {
    kind: text,
    name: name,
    nameKey: normalizeNameKey(name),
    origin: text2,
    sourceSceneRefs: normalizeSourceSceneRefs(_0x1aa455?.sourceSceneRefs),
    probability: normalizeProbability(_0x1aa455?.probability),
    authoritative: Boolean(_0x1aa455?.authoritative),
    explicitAsset: Boolean(_0x1aa455?.explicitAsset),
    assetRef: normalizeText(_0x1aa455?.assetRef)
  };
}
function createEvidenceCollector() {
  const _0x446623 = [];
  const set = new Set();
  return {
    add(_0xe42ec4) {
      const evidence = normalizeEvidence(_0xe42ec4);
      if (!evidence) {
        return;
      }
      const _0x4d336a = JSON.stringify([evidence.kind, evidence.nameKey, evidence.origin, evidence.sourceSceneRefs, evidence.probability, evidence.authoritative, evidence.explicitAsset, evidence.assetRef]);
      if (set.has(_0x4d336a)) {
        return;
      }
      set.add(_0x4d336a);
      _0x446623.push(evidence);
    },
    values() {
      return _0x446623;
    }
  };
}
function createLocalEvidence(_0x3a3c67, _0x296a3b) {
  _0x3a3c67.forEach(_0x593001 => {
    const text = normalizeText(_0x593001?.ref);
    const _0x51d46c = Array.isArray(_0x593001?.localEntityEvidence) ? _0x593001.localEntityEvidence : [];
    if (_0x51d46c.length) {
      _0x51d46c.forEach(_0x52a626 => {
        _0x296a3b.add({
          kind: _0x52a626?.kind,
          name: _0x52a626?.text || _0x52a626?.name,
          origin: "local-extractor",
          sourceSceneRefs: [text],
          probability: _0x52a626?.probability
        });
      });
      return;
    }
    STORY_ASSET_CANDIDATE_KINDS.forEach(_0x977e7c => {
      normalizeStringArray(_0x593001?.localEntityCandidates?.[_0x977e7c]).forEach(_0x2b4ebd => {
        _0x296a3b.add({
          kind: _0x977e7c,
          name: _0x2b4ebd,
          origin: "local-extractor",
          sourceSceneRefs: [text]
        });
      });
    });
  });
}
function createAuditEvidence(_0xf1cecc, _0x3f3529) {
  (Array.isArray(_0xf1cecc) ? _0xf1cecc : []).forEach(_0x2bdd62 => {
    const _0x5ba10a = [normalizeText(_0x2bdd62?.sourceSceneRef)];
    normalizeStringArray(_0x2bdd62?.characterNames).forEach(_0x2541ad => {
      _0x3f3529.add({
        kind: "character",
        name: _0x2541ad,
        origin: "inventory-audit",
        sourceSceneRefs: _0x5ba10a
      });
    });
    normalizeStringArray(_0x2bdd62?.keyPropNames).forEach(_0xa6a740 => {
      _0x3f3529.add({
        kind: "prop",
        name: _0xa6a740,
        origin: "inventory-audit",
        sourceSceneRefs: _0x5ba10a
      });
    });
  });
}
function normalizeSceneSearchText(_0x2eb4bb) {
  return normalizeName(_0x2eb4bb).toLocaleLowerCase().replace(/[\s_\-—·•:：/\\|（）()\[\]【】]+/gu, "");
}
function sceneHeadingSupportsCandidate(_0x44388c, _0x5ee5d5) {
  if (normalizeText(_0x44388c?.source) === "upload-fallback") {
    return false;
  }
  const sceneSearchText = normalizeSceneSearchText(_0x44388c?.assetHeading || _0x44388c?.heading);
  const sceneSearchText2 = normalizeSceneSearchText(_0x5ee5d5);
  if (!sceneSearchText || !sceneSearchText2) {
    return false;
  }
  if (sceneSearchText.includes(sceneSearchText2) || sceneSearchText2.includes(sceneSearchText)) {
    return true;
  }
  return normalizeName(_0x5ee5d5).split(/[\s_\-—·•:：/\\|（）()\[\]【】]+/u).map(normalizeSceneSearchText).some(_0x418b85 => [..._0x418b85].length >= 2 && sceneSearchText.includes(_0x418b85));
}
function sceneBodySupportsCandidate(_0x227cb3, _0x46b055) {
  const _0x59532c = normalizeText(_0x227cb3?.body).normalize("NFKC").toLocaleLowerCase();
  const _0x188fe6 = normalizeName(_0x46b055).toLocaleLowerCase();
  return Boolean(_0x59532c && _0x188fe6 && _0x59532c.includes(_0x188fe6));
}
function collectMatchingEvidence(_0x43af9c, {
  name: _0x4a9148,
  sourceSceneRefs: _0x2a2117
} = {}) {
  const nameKey = normalizeNameKey(_0x4a9148);
  return _0x43af9c.filter(_0x1b84a0 => _0x1b84a0.nameKey === nameKey && sourceSceneRefsOverlap(_0x1b84a0.sourceSceneRefs, _0x2a2117));
}
function getSupportedInventoryKinds({
  evidence: _0x4888e9,
  sourceSceneByRef: _0x4314b1,
  name: _0x300134,
  sourceSceneRefs: _0x37f4a7
}) {
  const matchingEvidence = collectMatchingEvidence(_0x4888e9, {
    name: _0x300134,
    sourceSceneRefs: _0x37f4a7
  });
  const set = new Set(matchingEvidence.filter(_0x554088 => _0x554088.origin === "inventory-asset" && _0x554088.explicitAsset).map(_0x350269 => _0x350269.kind));
  return new Set([...set].filter(_0x1a544d => {
    if (matchingEvidence.some(_0x14f31c => _0x14f31c.kind === _0x1a544d && (_0x14f31c.authoritative || _0x14f31c.origin === "local-extractor"))) {
      return true;
    }
    if (_0x1a544d === "prop") {
      return true;
    }
    const _0x4aa048 = normalizeSourceSceneRefs(_0x37f4a7).map(_0x1e9fe8 => _0x4314b1.get(_0x1e9fe8)).filter(Boolean);
    if (_0x1a544d === "scene") {
      return _0x4aa048.some(_0x2f15c0 => sceneHeadingSupportsCandidate(_0x2f15c0, _0x300134)) || _0x4aa048.some(_0x26b0cd => sceneBodySupportsCandidate(_0x26b0cd, _0x300134));
    }
    return false;
  }));
}
function createDecision({
  kind: _0x1011d5,
  name: _0x37cab6,
  sourceSceneRefs: _0x40b35f,
  origin: _0x5a4a2a,
  status: _0x235383,
  reasonCode: _0x5ed432,
  conflictingKinds = [],
  evidence = []
}) {
  return {
    kind: _0x1011d5,
    name: normalizeName(_0x37cab6),
    sourceSceneRefs: normalizeSourceSceneRefs(_0x40b35f),
    origin: _0x5a4a2a,
    status: _0x235383,
    reasonCode: _0x5ed432,
    conflictingKinds: normalizeStringArray(conflictingKinds),
    evidenceOrigins: normalizeStringArray(evidence.map(_0x4f2e62 => _0x4f2e62.origin))
  };
}
function summarizeDecisions(_0x18b002 = []) {
  const map = new Map();
  _0x18b002.forEach(_0x5b1ec8 => {
    const _0x2c4525 = JSON.stringify([_0x5b1ec8.kind, normalizeNameKey(_0x5b1ec8.name), _0x5b1ec8.sourceSceneRefs, _0x5b1ec8.origin]);
    if (!map.has(_0x2c4525)) {
      map.set(_0x2c4525, _0x5b1ec8);
    }
  });
  const _0x30d54 = [...map.values()];
  const map2 = new Map();
  _0x30d54.forEach(_0x553141 => {
    const _0x30cd09 = JSON.stringify([_0x553141.kind, normalizeNameKey(_0x553141.name)]);
    const _0xfb872f = map2.get(_0x30cd09) || [];
    _0xfb872f.push(_0x553141);
    map2.set(_0x30cd09, _0xfb872f);
  });
  const _0x3f2840 = [...map2.values()].map(_0x4d3012 => _0x4d3012.find(response_2ad5ac => response_2ad5ac.status === "promoted") || _0x4d3012.find(response_3dc820 => response_3dc820.status === "absorbed") || _0x4d3012[0]);
  const _0x2c105c = {};
  _0x3f2840.forEach(_0x46b255 => {
    _0x2c105c[_0x46b255.reasonCode] = (_0x2c105c[_0x46b255.reasonCode] || 0) + 1;
  });
  return {
    schemaVersion: 1,
    summary: {
      candidateCount: _0x3f2840.length,
      promotedCount: _0x3f2840.filter(response_3c531a => response_3c531a.status === "promoted").length,
      absorbedCount: _0x3f2840.filter(response_a132cf => response_a132cf.status === "absorbed").length,
      quarantinedCount: _0x3f2840.filter(response_46d5dc => response_46d5dc.status === "quarantined").length,
      byReason: _0x2c105c
    },
    decisions: _0x30d54
  };
}
export function createStoryAssetCandidateLedger({
  sourceScenes = [],
  authoritativeAssets = [],
  inventoryAssets = [],
  sceneAudits = []
} = {}) {
  const _0x11c081 = Array.isArray(sourceScenes) ? sourceScenes : [];
  const map = new Map(_0x11c081.map(_0x1f6b5a => [normalizeText(_0x1f6b5a?.ref), _0x1f6b5a]));
  const evidenceCollector = createEvidenceCollector();
  (Array.isArray(authoritativeAssets) ? authoritativeAssets : []).forEach(_0x174773 => {
    evidenceCollector.add({
      kind: _0x174773?.kind,
      name: _0x174773?.name,
      origin: "structured-source",
      sourceSceneRefs: _0x174773?.sourceSceneRefs,
      authoritative: true,
      explicitAsset: true,
      assetRef: _0x174773?.ref
    });
  });
  createLocalEvidence(_0x11c081, evidenceCollector);
  (Array.isArray(inventoryAssets) ? inventoryAssets : []).forEach(_0x34f521 => {
    evidenceCollector.add({
      kind: _0x34f521?.kind,
      name: _0x34f521?.name,
      origin: "inventory-asset",
      sourceSceneRefs: _0x34f521?.sourceSceneRefs,
      explicitAsset: true,
      assetRef: _0x34f521?.ref
    });
  });
  createAuditEvidence(sceneAudits, evidenceCollector);
  const _0x18c5e2 = evidenceCollector.values();
  const _0x51abef = [];
  const _0x393a60 = (_0x56f52d, {
    origin = "inventory-asset"
  } = {}) => {
    const text = normalizeText(_0x56f52d?.kind);
    const name = normalizeName(_0x56f52d?.name);
    const sourceSceneRefs = normalizeSourceSceneRefs(_0x56f52d?.sourceSceneRefs);
    const matchingEvidence = collectMatchingEvidence(_0x18c5e2, {
      name: name,
      sourceSceneRefs: origin === "inventory-audit" ? [] : sourceSceneRefs
    });
    const set = new Set(matchingEvidence.filter(_0x2e75a1 => _0x2e75a1.authoritative).map(_0x5a9a06 => _0x5a9a06.kind));
    let _0x51ad6d;
    if (!STORY_ASSET_CANDIDATE_KIND_SET.has(text) || !name) {
      _0x51ad6d = createDecision({
        kind: text,
        name: name,
        sourceSceneRefs: sourceSceneRefs,
        origin: origin,
        status: "quarantined",
        reasonCode: "invalid-candidate",
        evidence: matchingEvidence
      });
    } else if (set.size > 1) {
      _0x51ad6d = createDecision({
        kind: text,
        name: name,
        sourceSceneRefs: sourceSceneRefs,
        origin: origin,
        status: "quarantined",
        reasonCode: "authoritative-kind-conflict",
        conflictingKinds: [...set],
        evidence: matchingEvidence
      });
    } else if (set.size === 1) {
      const _0x529b5a = [...set][0];
      const _0x3c9335 = origin === "structured-source" || origin === "inventory-asset";
      _0x51ad6d = createDecision({
        kind: text,
        name: name,
        sourceSceneRefs: sourceSceneRefs,
        origin: origin,
        status: _0x529b5a === text ? _0x3c9335 ? "promoted" : "absorbed" : "quarantined",
        reasonCode: _0x529b5a === text ? _0x3c9335 ? "authoritative-source" : origin + "-matches-authoritative" : "authoritative-kind-mismatch",
        conflictingKinds: _0x529b5a === text ? [] : [_0x529b5a],
        evidence: matchingEvidence
      });
    } else if (origin === "structured-source") {
      _0x51ad6d = createDecision({
        kind: text,
        name: name,
        sourceSceneRefs: sourceSceneRefs,
        origin: origin,
        status: "promoted",
        reasonCode: "authoritative-source",
        evidence: matchingEvidence
      });
    } else {
      const supportedInventoryKinds = getSupportedInventoryKinds({
        evidence: _0x18c5e2,
        sourceSceneByRef: map,
        name: name,
        sourceSceneRefs: origin === "inventory-audit" ? [] : sourceSceneRefs
      });
      if (supportedInventoryKinds.size > 1) {
        _0x51ad6d = createDecision({
          kind: text,
          name: name,
          sourceSceneRefs: sourceSceneRefs,
          origin: origin,
          status: "quarantined",
          reasonCode: "inventory-kind-conflict",
          conflictingKinds: [...supportedInventoryKinds],
          evidence: matchingEvidence
        });
      } else if (origin === "inventory-asset" && supportedInventoryKinds.size === 1 && supportedInventoryKinds.has(text)) {
        const _0x3dd478 = matchingEvidence.some(_0x353060 => _0x353060.kind === text && _0x353060.origin === "local-extractor");
        _0x51ad6d = createDecision({
          kind: text,
          name: name,
          sourceSceneRefs: sourceSceneRefs,
          origin: origin,
          status: "promoted",
          reasonCode: _0x3dd478 ? "inventory-confirmed-local-proposal" : "inventory-confirmed-source-evidence",
          evidence: matchingEvidence
        });
      } else if (origin !== "inventory-asset" && supportedInventoryKinds.size === 1 && supportedInventoryKinds.has(text)) {
        _0x51ad6d = createDecision({
          kind: text,
          name: name,
          sourceSceneRefs: sourceSceneRefs,
          origin: origin,
          status: "absorbed",
          reasonCode: origin === "inventory-audit" ? "audit-matches-promoted-asset" : "proposal-matches-promoted-asset",
          evidence: matchingEvidence
        });
      } else if (origin === "inventory-audit" && supportedInventoryKinds.size === 0) {
        const matchingEvidence2 = collectMatchingEvidence(_0x18c5e2, {
          name: name,
          sourceSceneRefs: sourceSceneRefs
        });
        const _0x5c9b7d = matchingEvidence2.some(_0x3fe017 => _0x3fe017.kind === text && _0x3fe017.origin === "local-extractor");
        const set2 = new Set(matchingEvidence2.filter(_0x2de424 => _0x2de424.origin === "inventory-asset" && _0x2de424.explicitAsset && _0x2de424.kind !== text).map(_0x28b6bb => _0x28b6bb.kind));
        const set3 = new Set(matchingEvidence2.filter(_0x298887 => _0x298887.origin === "inventory-audit" && _0x298887.kind !== text && matchingEvidence2.some(_0x5bb436 => _0x5bb436.origin === "local-extractor" && _0x5bb436.kind === _0x298887.kind)).map(_0x54cae9 => _0x54cae9.kind));
        const _0x50f0f2 = matchingEvidence2.filter(_0x2302a9 => _0x2302a9.origin === "local-extractor" && _0x2302a9.kind === text && _0x2302a9.probability != null).map(_0x1594ea => _0x1594ea.probability);
        const _0x4b4ffe = _0x50f0f2.length ? Math.max(..._0x50f0f2) : null;
        const set4 = new Set(matchingEvidence2.filter(_0x4ef130 => _0x4ef130.origin === "local-extractor" && _0x4ef130.kind !== text).map(_0xda1115 => _0xda1115.kind).filter(_0x2352c5 => {
          const _0x16484f = matchingEvidence2.filter(_0x366652 => _0x366652.origin === "local-extractor" && _0x366652.kind === _0x2352c5 && _0x366652.probability != null).map(_0x262fd7 => _0x262fd7.probability);
          const _0xe144a6 = _0x16484f.length ? Math.max(..._0x16484f) : null;
          return _0x4b4ffe == null || _0xe144a6 == null || _0x4b4ffe - _0xe144a6 < 0.15;
        }));
        const set5 = new Set([...set2, ...set3, ...set4]);
        _0x51ad6d = createDecision({
          kind: text,
          name: name,
          sourceSceneRefs: sourceSceneRefs,
          origin: origin,
          status: _0x5c9b7d && !set5.size ? "promoted" : "quarantined",
          reasonCode: _0x5c9b7d && !set5.size ? "audit-confirmed-local-proposal" : "audit-cannot-promote",
          conflictingKinds: [...set5],
          evidence: matchingEvidence2
        });
      } else {
        _0x51ad6d = createDecision({
          kind: text,
          name: name,
          sourceSceneRefs: sourceSceneRefs,
          origin: origin,
          status: "quarantined",
          reasonCode: origin === "inventory-asset" ? "unsupported-inventory-candidate" : origin === "inventory-audit" ? "audit-cannot-promote" : "proposal-cannot-promote",
          conflictingKinds: [...supportedInventoryKinds],
          evidence: matchingEvidence
        });
      }
    }
    _0x51abef.push(_0x51ad6d);
    return _0x51ad6d;
  };
  (Array.isArray(authoritativeAssets) ? authoritativeAssets : []).forEach(_0x1e4aca => _0x393a60(_0x1e4aca, {
    origin: "structured-source"
  }));
  (Array.isArray(inventoryAssets) ? inventoryAssets : []).forEach(_0x3143de => _0x393a60(_0x3143de, {
    origin: "inventory-asset"
  }));
  _0x18c5e2.filter(_0xa2f88 => _0xa2f88.origin === "local-extractor" || _0xa2f88.origin === "inventory-audit").forEach(_0x3d05f2 => {
    _0x393a60({
      kind: _0x3d05f2.kind,
      name: _0x3d05f2.name,
      sourceSceneRefs: _0x3d05f2.sourceSceneRefs
    }, {
      origin: _0x3d05f2.origin
    });
  });
  return {
    reviewAsset: _0x393a60,
    snapshot() {
      return summarizeDecisions(_0x51abef);
    }
  };
}
