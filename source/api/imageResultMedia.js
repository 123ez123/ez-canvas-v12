import { buildCanvasLocalImageFields } from "../src/services/canvasMediaLocalService.js";
import { needsImageDerivatives } from "../src/services/imageDerivativeService.js";
import { createOperationError } from "../src/utils/operationError.js";
async function ensureDerivatives(_0x545162) {
  const {
    ensureLocalImageDerivatives: ensureLocalImageDerivatives
  } = await import("../src/services/projectService.js");
  return ensureLocalImageDerivatives(_0x545162);
}
export async function prepareImageGenerationMedia(_0x13a510, {
  ensure = ensureDerivatives
} = {}) {
  const map = new Map();
  const _0x337732 = async _0x19fc8c => {
    if (!_0x19fc8c || _0x19fc8c.error) {
      return _0x19fc8c;
    }
    let canvasLocalImageFields = buildCanvasLocalImageFields(_0x19fc8c);
    if (!canvasLocalImageFields.localPath) {
      throw new Error("图片结果缺少已落盘的原图路径");
    }
    if (needsImageDerivatives(canvasLocalImageFields)) {
      const originalLocalPath = canvasLocalImageFields.originalLocalPath || canvasLocalImageFields.localPath;
      let _0x2b34c2;
      try {
        if (!map.has(originalLocalPath)) {
          map.set(originalLocalPath, Promise.resolve().then(() => ensure(originalLocalPath)));
        }
        _0x2b34c2 = await map.get(originalLocalPath);
      } catch (error_38a709) {
        if (error_38a709?.name === "AbortError") {
          throw error_38a709;
        }
        throw createOperationError("图片已保存，但显示图和缩略图准备失败", error_38a709, "派生图生成服务未返回原因，请重试");
      }
      if (_0x2b34c2?.success === false) {
        throw createOperationError("图片已保存，但显示图和缩略图准备失败", _0x2b34c2, "派生图生成服务返回失败，请重试");
      }
      canvasLocalImageFields = buildCanvasLocalImageFields({
        ...canvasLocalImageFields,
        ..._0x2b34c2
      });
      if (canvasLocalImageFields.originalLocalPath !== originalLocalPath || needsImageDerivatives(canvasLocalImageFields)) {
        const _0x1e162a = [["显示图", canvasLocalImageFields.displayLocalPath], ["缩略图", canvasLocalImageFields.thumbLocalPath]].filter(([, _0x51b62c]) => !_0x51b62c || _0x51b62c === originalLocalPath).map(([_0x145326]) => _0x145326);
        const _0x543fd0 = canvasLocalImageFields.originalLocalPath !== originalLocalPath ? "返回的原图路径与源图不一致，请重试" : _0x1e162a.join("、") + "缺失或仍指向原图，请重新生成派生图";
        throw createOperationError("图片已保存，但显示图和缩略图准备失败", _0x2b34c2?.error, _0x543fd0);
      }
    }
    return {
      ..._0x19fc8c,
      ...canvasLocalImageFields
    };
  };
  if (Array.isArray(_0x13a510?.images)) {
    return {
      ..._0x13a510,
      images: await Promise.all(_0x13a510.images.map(_0x337732))
    };
  }
  return _0x337732(_0x13a510);
}
