function getPlainObject(_0x27f43d) {
  if (_0x27f43d && typeof _0x27f43d === "object" && !Array.isArray(_0x27f43d)) {
    return _0x27f43d;
  } else {
    return {};
  }
}
function getOwnValue(_0x3623ff, _0x2b174a) {
  const _0x1adfe6 = String(_0x2b174a || "").trim();
  const plainObject = getPlainObject(_0x3623ff);
  if (_0x1adfe6 && Object.prototype.hasOwnProperty.call(plainObject, _0x1adfe6)) {
    return {
      exists: true,
      value: plainObject[_0x1adfe6]
    };
  } else {
    return {
      exists: false,
      value: undefined
    };
  }
}
export function normalizeRandomSeedMode(_0x33bf37, _0x16f4ec = "fixed") {
  const _0x24a661 = String(_0x33bf37 ?? _0x16f4ec).trim().toLowerCase();
  if (_0x24a661 === "random") {
    return "random";
  } else {
    return "fixed";
  }
}
function resolveRandomSeedMode({
  seedValue: _0x1209e0,
  hasSeedValue = false,
  modeValue: _0x140cec,
  hasModeValue = false,
  modeField = "",
  defaultMode = "fixed"
} = {}) {
  if (!String(modeField || "").trim()) {
    return {
      mode: "fixed",
      hasLegacyNumericSeed: false
    };
  }
  const _0x82fd69 = String(_0x1209e0 ?? "").trim();
  const isFinite = !hasModeValue && hasSeedValue && _0x82fd69 !== "" && Number.isFinite(Number(_0x82fd69));
  return {
    mode: hasModeValue ? normalizeRandomSeedMode(_0x140cec, defaultMode) : isFinite ? "fixed" : normalizeRandomSeedMode(defaultMode, defaultMode),
    hasLegacyNumericSeed: isFinite
  };
}
export function resolveRandomSeedModeFromParams(_0x11af3a, {
  seedField = "seed",
  modeField = "",
  defaultMode = "fixed"
} = {}) {
  const ownValue = getOwnValue(_0x11af3a, seedField);
  const ownValue2 = getOwnValue(_0x11af3a, modeField);
  return resolveRandomSeedMode({
    seedValue: ownValue.value,
    hasSeedValue: ownValue.exists,
    modeValue: ownValue2.value,
    hasModeValue: ownValue2.exists,
    modeField: modeField,
    defaultMode: defaultMode
  });
}
export function resolveRandomSeedModeFromNodeData(_0x7ac75b, {
  seedField = "seed",
  modeField = "",
  defaultMode = "fixed"
} = {}) {
  const plainObject = getPlainObject(_0x7ac75b?.generationParams);
  const plainObject2 = getPlainObject(_0x7ac75b);
  const ownValue = getOwnValue(plainObject, seedField);
  const ownValue2 = getOwnValue(plainObject, modeField);
  const ownValue3 = getOwnValue(plainObject2, seedField);
  const ownValue4 = getOwnValue(plainObject2, modeField);
  return resolveRandomSeedMode({
    seedValue: ownValue.exists ? ownValue.value : ownValue3.value,
    hasSeedValue: ownValue.exists || ownValue3.exists,
    modeValue: ownValue2.exists ? ownValue2.value : ownValue4.value,
    hasModeValue: ownValue2.exists || ownValue4.exists,
    modeField: modeField,
    defaultMode: defaultMode
  });
}
