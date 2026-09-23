import { generateImageWithCliProvider } from "./cliProviderApi.js";
import { applyCameraAngleToPrompt } from "./cameraPromptApi.js";
import { buildCanvasLocalImageFields } from "../src/services/canvasMediaLocalService.js";
import { localPathToUrl, normalizeLocalPath } from "../src/utils/localMediaPath.js";
import { getModelManifest, sanitizeModelUiSchemaParams } from "../src/manifests/index.js";
function resolveImageParameters(_0x789a01, _0x1eb593) {
  const modelManifest = getModelManifest(_0x789a01?.model);
  if (!modelManifest || modelManifest.executionId !== _0x1eb593?.id) {
    throw new Error("OpenAI CLI 图片模型与执行配置不匹配");
  }
  return sanitizeModelUiSchemaParams(modelManifest.modelId, {
    ..._0x789a01,
    ..._0x789a01.generationParams
  });
}
function buildImagePrompt(_0x46beef, _0x36d0b1, _0x2f4262) {
  const promptFields = _0x2f4262?.extensions?.promptFields;
  if (!Array.isArray(promptFields)) {
    throw new Error("OpenAI CLI 图片执行配置缺少 promptFields");
  }
  const _0x30e397 = promptFields.flatMap(({
    field: _0x406362,
    template: _0x4f0ea4,
    omitValues = []
  }) => {
    const _0x55e53d = _0x36d0b1[_0x406362];
    if (_0x55e53d === undefined) {
      throw new Error("OpenAI CLI 图片参数缺少 " + _0x406362);
    }
    if (omitValues.includes(_0x55e53d)) {
      return [];
    } else {
      return [_0x4f0ea4.replace("{value}", String(_0x55e53d))];
    }
  });
  return [_0x46beef, ..._0x30e397].filter(Boolean).join("\n\n");
}
function resolveCliProvider(_0x916d2 = {}) {
  const _0x31368f = String(_0x916d2?.extensions?.cliProvider || "").trim().toLowerCase();
  if (!_0x31368f) {
    throw new Error("OpenAI CLI 图片执行配置缺少 cliProvider");
  }
  return _0x31368f;
}
function resolveReferenceInputUrls(_0x359057 = {}) {
  const _0x2f63fe = Array.isArray(_0x359057?.inputUrls) ? _0x359057.inputUrls : [];
  const _0x5d96db = Array.from(new Set(_0x2f63fe.map(_0x478b9d => String(_0x478b9d || "").trim()).filter(Boolean)));
  const image = getModelManifest(_0x359057.model)?.inputSlots?.maxByKind?.image;
  if (_0x5d96db.length > image) {
    throw new Error("OpenAI CLI 最多支持 " + image + " 张参考图，当前共 " + _0x5d96db.length + " 张，请减少图片后再生成。");
  }
  return _0x5d96db;
}
export function buildOpenAiCliImageSubmitRequest(payload = {}, _0x21e4f1 = "", _0x108dc9 = {}) {
  const imageParameters = resolveImageParameters(payload, _0x108dc9);
  const referenceInputUrls = resolveReferenceInputUrls(payload);
  return {
    url: "/api/v2/cli-providers/generate-image",
    headers: {
      "Content-Type": "application/json"
    },
    body: {
      provider: resolveCliProvider(_0x108dc9),
      prompt: buildImagePrompt(String(_0x21e4f1 || payload?.prompt || "").trim(), imageParameters, _0x108dc9),
      ...(referenceInputUrls.length > 0 ? {
        inputUrls: referenceInputUrls
      } : {})
    }
  };
}
async function materializeEditingImage(_0x5f3619) {
  if (!_0x5f3619.startsWith("blob:")) {
    return _0x5f3619;
  }
  const response_5359c5 = await fetch(_0x5f3619);
  if (!response_5359c5.ok) {
    throw new Error("OpenAI CLI 编辑参考图读取失败");
  }
  const response_525b12 = await response_5359c5.blob();
  if (response_525b12.type !== "image/png" || response_525b12.size > 20971520) {
    throw new Error("OpenAI CLI 临时编辑参考图仅支持不超过 20 MB 的 PNG");
  }
  const uint8Array = new Uint8Array(await response_525b12.arrayBuffer());
  const _0x5dadd0 = [];
  for (let _0x262c10 = 0; _0x262c10 < uint8Array.length; _0x262c10 += 32768) {
    _0x5dadd0.push(String.fromCharCode(...uint8Array.subarray(_0x262c10, _0x262c10 + 32768)));
  }
  return "data:image/png;base64," + btoa(_0x5dadd0.join(""));
}
export async function runOpenAiCliImageGeneration(payload = {}, _0x2eca2b = {}) {
  const _0x2de318 = applyCameraAngleToPrompt(payload?.prompt, payload?.cameraAngle).trim();
  if (!_0x2de318) {
    throw new Error("OpenAI CLI 图像生成需要提示词");
  }
  const imageParameters = resolveImageParameters(payload, _0x2eca2b);
  const openAiCliImageSubmitRequest = buildOpenAiCliImageSubmitRequest(payload, _0x2de318, _0x2eca2b);
  const _0x45443f = {
    ...openAiCliImageSubmitRequest.body,
    timeoutMs: payload?.timeoutMs
  };
  if (_0x45443f.inputUrls) {
    _0x45443f.inputUrls = await Promise.all(_0x45443f.inputUrls.map(materializeEditingImage));
  }
  const batchSize = imageParameters.batchSize;
  const _0x513f41 = [];
  let _0x2bed3c;
  for (let _0x223e67 = 0; _0x223e67 < batchSize; _0x223e67 += 1) {
    try {
      const imageWithCliProvider = await generateImageWithCliProvider(_0x45443f);
      _0x513f41.push(...normalizeImageResults(imageWithCliProvider));
    } catch (error_8f33b5) {
      if (batchSize === 1) {
        throw error_8f33b5;
      }
      _0x2bed3c ??= error_8f33b5;
      _0x513f41.push({
        error: error_8f33b5.message,
        status: "failed",
        retryable: false
      });
    }
  }
  if (_0x513f41.every(response_cc61b0 => response_cc61b0.status === "failed")) {
    throw _0x2bed3c || new Error("OpenAI CLI 图像生成没有可用输出");
  }
  return _0x513f41;
}
function normalizeImageResults(_0x55c701) {
  const _0x337417 = Array.isArray(_0x55c701?.images) ? _0x55c701.images : [];
  if (!_0x337417.length) {
    throw new Error("OpenAI CLI 图像生成完成，但没有可用输出");
  }
  return _0x337417.map(_0xeda410 => {
    const localPath = normalizeLocalPath(_0xeda410?.localPath || _0xeda410?.imageUrl || _0xeda410?.url);
    const _0x38c59a = localPathToUrl(localPath);
    if (!localPath || !_0x38c59a) {
      throw new Error("OpenAI CLI 返回了不安全的本地图片路径");
    }
    return {
      sourceId: null,
      thumbId: null,
      ...buildCanvasLocalImageFields({
        ..._0xeda410,
        localPath: localPath
      })
    };
  });
}
