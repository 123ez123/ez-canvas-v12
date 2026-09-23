export function getRunningHubFieldOptions(_0x33b705) {
  if (String(_0x33b705?.fieldType).toUpperCase() !== "LIST") {
    return [];
  }
  let fieldData = _0x33b705.fieldData;
  try {
    if (typeof fieldData === "string") {
      fieldData = JSON.parse(fieldData);
    }
  } catch {
    return [];
  }
  if (!Array.isArray(fieldData)) {
    return [];
  }
  return fieldData.filter(_0x4bf670 => _0x4bf670 && Object.hasOwn(_0x4bf670, "index") && ["string", "number", "boolean"].includes(typeof _0x4bf670.index)).map(_0x37df97 => ({
    value: String(_0x37df97.index),
    label: String(_0x37df97.name ?? _0x37df97.index)
  }));
}
export function inferRunningHubFieldMetadata(_0x59e8c4 = {}) {
  const _0x370c64 = String(_0x59e8c4.fieldType || "").toUpperCase();
  const _0x3ac09a = {
    IMAGE: "image",
    VIDEO: "video",
    AUDIO: "audio"
  }[_0x370c64];
  if (_0x3ac09a) {
    return {
      componentKind: _0x3ac09a,
      componentKindLocked: true,
      componentKindOptions: [_0x3ac09a],
      controlType: "text",
      controlTypeLocked: true,
      controlTypeOptions: []
    };
  }
  const runningHubFieldOptions = getRunningHubFieldOptions(_0x59e8c4);
  if (runningHubFieldOptions.length) {
    return {
      componentKind: "param",
      componentKindLocked: true,
      componentKindOptions: ["param"],
      controlType: "select",
      controlTypeLocked: true,
      controlTypeOptions: ["select"]
    };
  }
  return null;
}
