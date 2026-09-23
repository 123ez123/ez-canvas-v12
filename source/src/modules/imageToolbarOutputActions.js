import { buildCanvasLocalImageFields } from "../services/canvasMediaLocalService.js";
import { buildImageNodeStorageFields } from "../services/imageDerivativeService.js";
import { saveRemoteImageLocallyDetailed } from "./project.js";
export function buildToolbarImageFields({
  localPath = "",
  resultUrl = "",
  thumbUrl = "",
  includeSrc = false
}) {
  const _0x2a339b = {
    localPath: localPath,
    imageUrl: resultUrl,
    sourceUrl: resultUrl,
    thumbUrl: thumbUrl
  };
  if (includeSrc) {
    _0x2a339b.src = thumbUrl || resultUrl;
  }
  return buildCanvasLocalImageFields(_0x2a339b, {
    includeSrc: includeSrc
  });
}
export async function saveRemoteImageResultLocally(_0x15a1b2, _0x2321c8 = {}) {
  const projectId = _0x2321c8.projectId || "default_v2_project";
  const _0x2dc773 = await saveRemoteImageLocallyDetailed(_0x15a1b2, projectId, _0x2321c8);
  const _0x10281c = {
    ...buildImageNodeStorageFields(_0x2dc773),
    ...buildCanvasLocalImageFields(_0x2dc773, {
      includeSrc: _0x2321c8.includeSrc
    })
  };
  return {
    localPath: _0x10281c.localPath || "",
    thumbUrl: _0x10281c.thumbUrl || _0x10281c.imageUrl || "",
    fields: _0x10281c
  };
}
export async function saveOutputImageResult(_0x3754b0, _0x590f0c = {}) {
  const resumedImage2 = _0x590f0c.resumedImage || null;
  if (resumedImage2) {
    const canvasLocalImageFields = buildCanvasLocalImageFields(resumedImage2, {
      includeSrc: _0x590f0c.includeSrc ?? true
    });
    const _0x289aa7 = String(canvasLocalImageFields.localPath || "").trim();
    const _0x1f2859 = String(canvasLocalImageFields.thumbUrl || canvasLocalImageFields.imageUrl || canvasLocalImageFields.src || "").trim();
    return {
      localPath: _0x289aa7,
      thumbUrl: _0x1f2859,
      fields: canvasLocalImageFields
    };
  }
  const {
    resumedImage: resumedImage,
    includeSrc: includeSrc,
    ..._0x4d513b
  } = _0x590f0c;
  return await saveRemoteImageResultLocally(_0x3754b0, {
    ..._0x4d513b,
    ext: _0x590f0c.ext || "png",
    includeSrc: includeSrc ?? true,
    dedupeKey: _0x590f0c.dedupeKey || (_0x590f0c.taskKey ? _0x590f0c.taskKey + ":" + _0x3754b0 : undefined)
  });
}
