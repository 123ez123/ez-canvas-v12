import { resolveModelExecution } from "../manifests/index.js";
function normalizeText(_0x26072b) {
  return String(_0x26072b || "").trim();
}
function hasOwn(_0x4bc78b, _0x15ccbd) {
  return !!_0x4bc78b && Object.prototype.hasOwnProperty.call(_0x4bc78b, _0x15ccbd);
}
function resolveModelApiVideoExecution(_0x3f868a, _0x671a65 = "") {
  const modelExecution = resolveModelExecution(_0x3f868a, {
    providerHint: _0x671a65
  }) || resolveModelExecution(_0x3f868a);
  if (modelExecution?.modelManifest?.kind !== "video" || modelExecution?.modelManifest?.adapterType !== "modelApi" || modelExecution?.executionManifest?.adapterType !== "modelApi") {
    return null;
  }
  return modelExecution;
}
export function getModelApiVideoBodyResolverName(_0x39eb83, _0x5b5845 = "") {
  const modelApiVideoExecution = resolveModelApiVideoExecution(_0x39eb83, _0x5b5845);
  return normalizeText(modelApiVideoExecution?.executionManifest?.extensions?.bodyResolver);
}
export function getModelApiVideoExtension(_0x57fbc1, _0x396614 = "", _0x4dd63f = "") {
  const text = normalizeText(_0x4dd63f);
  if (!text) {
    return undefined;
  }
  const modelApiVideoExecution = resolveModelApiVideoExecution(_0x57fbc1, _0x396614);
  const extensions = modelApiVideoExecution?.modelManifest?.extensions;
  if (hasOwn(extensions, text)) {
    return extensions[text];
  }
  const extensions2 = modelApiVideoExecution?.executionManifest?.extensions;
  if (hasOwn(extensions2, text)) {
    return extensions2[text];
  }
  return undefined;
}
export function getModelApiVideoFamily(_0x3a1b5a, _0x5bc51f = "") {
  return normalizeText(getModelApiVideoExtension(_0x3a1b5a, _0x5bc51f, "videoFamily"));
}
export function getModelApiVideoFamilyOptions(_0x423ad7, _0x57e2ae = "", _0x394415 = "") {
  const text = normalizeText(_0x394415);
  if (!text || getModelApiVideoFamily(_0x423ad7, _0x57e2ae) !== text) {
    return Object.freeze({});
  }
  const modelApiVideoExtension = getModelApiVideoExtension(_0x423ad7, _0x57e2ae, text);
  if (modelApiVideoExtension && typeof modelApiVideoExtension === "object" && !Array.isArray(modelApiVideoExtension)) {
    return modelApiVideoExtension;
  } else {
    return Object.freeze({});
  }
}
export function isModelApiVideoFamily(_0x276784, _0x354804 = "", _0x506fd1 = "") {
  const text = normalizeText(_0x506fd1);
  return !!text && getModelApiVideoFamily(_0x276784, _0x354804) === text;
}
export function getModelApiVideoMaxInputVideoSeconds(_0x1f3289, _0x1d4a49 = "", _0x5bf05d = null) {
  const _0x4fd086 = Number(getModelApiVideoExtension(_0x1f3289, _0x1d4a49, "maxInputVideoSeconds"));
  if (Number.isFinite(_0x4fd086) && _0x4fd086 > 0) {
    return Math.trunc(_0x4fd086);
  } else {
    return _0x5bf05d;
  }
}
export function isHappyHorseModelApiVideo(_0x1f2c42, _0x5cb32c = "") {
  return isModelApiVideoFamily(_0x1f2c42, _0x5cb32c, "happyHorse");
}
export function getHappyHorseModelApiVideoOptions(_0x2cd883, _0x29cdcf = "") {
  return getModelApiVideoFamilyOptions(_0x2cd883, _0x29cdcf, "happyHorse");
}
export function supportsHappyHorseModelApiVideoEdit(_0x202174, _0x1a961f = "") {
  return getHappyHorseModelApiVideoOptions(_0x202174, _0x1a961f)?.supportsEdit !== false;
}
export function isSeedance2ModelApiVideo(_0x499f2c, _0x1be868 = "") {
  return isModelApiVideoFamily(_0x499f2c, _0x1be868, "seedance2");
}
export function isWan27ModelApiVideo(_0x387d2e, _0x4653d0 = "") {
  return isModelApiVideoFamily(_0x387d2e, _0x4653d0, "wan27");
}
