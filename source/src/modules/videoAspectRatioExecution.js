import { isAdaptiveRatioLabel, pickClosestRatioForProviderModel } from "../../api/imageRatioPolicy.js";
function getPlainObject(_0x4e4ebe) {
  if (_0x4e4ebe && typeof _0x4e4ebe === "object" && !Array.isArray(_0x4e4ebe)) {
    return _0x4e4ebe;
  } else {
    return {};
  }
}
function isPositiveSize(_0x1cb711, _0x107ba8) {
  return Number(_0x1cb711) > 0 && Number(_0x107ba8) > 0;
}
export function findVideoAspectRatioField(_0x55c3dc) {
  const _0x5094cc = Array.isArray(_0x55c3dc?.uiSchema?.fields) ? _0x55c3dc.uiSchema.fields : [];
  return _0x5094cc.find(_0x327ce6 => String(_0x327ce6?.displayRole || "").trim() === "aspectRatio") || _0x5094cc.find(_0x14fe8d => String(_0x14fe8d?.id || "").trim() === "aspectRatio") || null;
}
export function getConcreteVideoAspectRatioOptions(_0x632421) {
  const videoAspectRatioField = findVideoAspectRatioField(_0x632421);
  const _0x38c53c = Array.isArray(videoAspectRatioField?.options) ? videoAspectRatioField.options : [];
  return _0x38c53c.map(_0x23c883 => String(_0x23c883?.value ?? _0x23c883 ?? "").trim()).filter(_0x11ccd0 => _0x11ccd0 && _0x11ccd0.includes(":") && !isAdaptiveRatioLabel(_0x11ccd0));
}
export function resolveVideoAspectRatioInput({
  nodeData = {},
  payload = {},
  modelManifest = null
} = {}) {
  const plainObject = getPlainObject(nodeData?.generationParams);
  const plainObject2 = getPlainObject(payload?.generationParams);
  const _0x21afa8 = String(findVideoAspectRatioField(modelManifest)?.id || "").trim();
  const _0xa16b44 = [];
  if (_0x21afa8 && _0x21afa8 !== "aspectRatio") {
    _0xa16b44.push([plainObject, _0x21afa8], [plainObject2, _0x21afa8], [payload, _0x21afa8]);
  }
  _0xa16b44.push([plainObject, "aspectRatio"], [nodeData, "aspectRatio"], [plainObject2, "aspectRatio"], [payload, "aspectRatio"]);
  for (const [_0x5dc4b9, _0x5d64f0] of _0xa16b44) {
    if (_0x5d64f0 && Object.prototype.hasOwnProperty.call(_0x5dc4b9 || {}, _0x5d64f0)) {
      return _0x5dc4b9[_0x5d64f0];
    }
  }
  return findVideoAspectRatioField(modelManifest)?.defaultValue ?? "";
}
export function resolveVideoAdaptiveAspectRatio({
  provider = "",
  model = "",
  modelManifest = null,
  displayWidth = 0,
  displayHeight = 0,
  sourceWidth = 0,
  sourceHeight = 0,
  imageSize = ""
} = {}) {
  const concreteVideoAspectRatioOptions = getConcreteVideoAspectRatioOptions(modelManifest);
  if (concreteVideoAspectRatioOptions.length <= 0) {
    return "";
  }
  if (isPositiveSize(displayWidth, displayHeight)) {
    return pickClosestRatioForProviderModel({
      provider: provider,
      model: model,
      width: Number(displayWidth),
      height: Number(displayHeight),
      imageSize: imageSize
    });
  }
  if (isPositiveSize(sourceWidth, sourceHeight)) {
    return pickClosestRatioForProviderModel({
      provider: provider,
      model: model,
      width: Number(sourceWidth),
      height: Number(sourceHeight),
      imageSize: imageSize
    });
  }
  if (concreteVideoAspectRatioOptions.includes("1:1")) {
    return "1:1";
  } else {
    return concreteVideoAspectRatioOptions[0];
  }
}
export function applyVideoAdaptiveAspectRatio(_0x1bf2f4, execution = {}) {
  const modelManifest = execution?.modelManifest || null;
  const videoAspectRatioField = findVideoAspectRatioField(modelManifest);
  if (!videoAspectRatioField) {
    return _0x1bf2f4;
  }
  const videoAspectRatioInput = resolveVideoAspectRatioInput({
    nodeData: execution?.nodeData,
    payload: _0x1bf2f4,
    modelManifest: modelManifest
  });
  if (!isAdaptiveRatioLabel(videoAspectRatioInput)) {
    return _0x1bf2f4;
  }
  const ratioPolicy = modelManifest?.extensions?.ratioPolicy || modelManifest?.ratioPolicy || {};
  if (ratioPolicy?.preserveAdaptiveAtSubmit === true) {
    const _0x53452f = String(videoAspectRatioField?.id || "aspectRatio").trim();
    delete _0x1bf2f4.resolvedRatioLabel;
    _0x1bf2f4.aspectRatio = videoAspectRatioInput;
    _0x1bf2f4.generationParams = {
      ...getPlainObject(_0x1bf2f4.generationParams),
      aspectRatio: videoAspectRatioInput,
      ...(_0x53452f ? {
        [_0x53452f]: videoAspectRatioInput
      } : {})
    };
    if (_0x53452f && _0x53452f !== "aspectRatio") {
      _0x1bf2f4[_0x53452f] = videoAspectRatioInput;
    }
    return _0x1bf2f4;
  }
  const videoAdaptiveAspectRatio = resolveVideoAdaptiveAspectRatio(execution);
  if (!videoAdaptiveAspectRatio || isAdaptiveRatioLabel(videoAdaptiveAspectRatio)) {
    return _0x1bf2f4;
  }
  const _0x33ffa3 = String(videoAspectRatioField?.id || "aspectRatio").trim();
  _0x1bf2f4.resolvedRatioLabel = videoAdaptiveAspectRatio;
  _0x1bf2f4.aspectRatio = videoAdaptiveAspectRatio;
  _0x1bf2f4.generationParams = {
    ...getPlainObject(_0x1bf2f4.generationParams),
    aspectRatio: videoAdaptiveAspectRatio,
    ...(_0x33ffa3 ? {
      [_0x33ffa3]: videoAdaptiveAspectRatio
    } : {})
  };
  if (_0x33ffa3 && _0x33ffa3 !== "aspectRatio") {
    _0x1bf2f4[_0x33ffa3] = videoAdaptiveAspectRatio;
  }
  return _0x1bf2f4;
}
