import { translateManifestText } from "../i18n/manifestText.js";
import { isModelManifestPubliclyListed } from "../manifests/modelCatalogVisibility.js";
import { getModelManifest, getModelsByKind } from "../manifests/modelRegistry.js";
const PROVIDER_LABELS = Object.freeze({
  agnes: "Agnes",
  apimart: "APIMart",
  dreamina: "即梦",
  grsai: "GRSAI",
  ppio: "PPIO",
  runninghub: "RunningHub",
  runninghubwf: "RunningHub 工作流",
  volcengine: "火山方舟",
  "volcengine-speech": "火山语音"
});
function normalizeText(_0x1dfa88) {
  return String(_0x1dfa88 || "").trim();
}
function resolveModelIcon(_0x500567 = {}) {
  const text = normalizeText(_0x500567.icon);
  if (/^(?:images\/|assets\/|https?:\/\/|data:)/i.test(text)) {
    return text;
  }
  if (_0x500567.provider === "runninghub" || _0x500567.provider === "runninghubwf") {
    return "images/RH.png";
  }
  if (_0x500567.provider === "volcengine") {
    return "images/volcengine.svg";
  }
  if (_0x500567.provider === "ppio") {
    return "images/ppio.png";
  }
  if (_0x500567.provider === "grsai") {
    return "images/grsai.png";
  }
  return "";
}
function resolveManifest(_0x37408f) {
  if (typeof _0x37408f === "string") {
    return getModelManifest(_0x37408f);
  } else {
    return _0x37408f;
  }
}
export function getModelCatalogProviderLabel(_0x4ef61a) {
  const text = normalizeText(_0x4ef61a);
  return PROVIDER_LABELS[text] || text;
}
export function isPublicModelCatalogEntry(_0x364bb4, _0x50f62c) {
  const text = normalizeText(_0x364bb4);
  const manifest = resolveManifest(_0x50f62c);
  return Boolean(text && manifest?.kind === text && isModelManifestPubliclyListed(manifest));
}
export function projectPublicModelCatalog(_0xef9baa, {
  isEligible = () => true
} = {}) {
  const text = normalizeText(_0xef9baa);
  const _0x13eeff = typeof isEligible === "function" ? isEligible : () => true;
  if (!text) {
    return [];
  }
  return getModelsByKind(text).filter(_0x4d7521 => isPublicModelCatalogEntry(text, _0x4d7521) && _0x13eeff(_0x4d7521)).map(_0x5b14a8 => ({
    modelId: _0x5b14a8.modelId,
    kind: _0x5b14a8.kind,
    provider: _0x5b14a8.provider,
    providerLabel: getModelCatalogProviderLabel(_0x5b14a8.provider),
    label: translateManifestText(_0x5b14a8.displayName || _0x5b14a8.modelId),
    description: translateManifestText(_0x5b14a8.description || ""),
    icon: resolveModelIcon(_0x5b14a8),
    vip: _0x5b14a8.vip === true
  })).sort((_0x5d03ae, _0x18ffa7) => {
    const _0x208f3 = _0x5d03ae.providerLabel.localeCompare(_0x18ffa7.providerLabel, "zh-CN");
    return _0x208f3 || _0x5d03ae.label.localeCompare(_0x18ffa7.label, "zh-CN");
  });
}
export function findProjectedModelOption(_0x140076, _0x181f7b) {
  const text = normalizeText(_0x181f7b);
  return (Array.isArray(_0x140076) ? _0x140076 : []).find(_0x50da70 => _0x50da70?.modelId === text) || null;
}
