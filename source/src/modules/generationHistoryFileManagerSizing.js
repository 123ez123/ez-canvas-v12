import { getAutoMediaSizeByShortSide, getNodeDefaultSize } from "../services/fileService.js";
function pickPositiveNumber(..._0x5d4498) {
  for (const _0x548751 of _0x5d4498) {
    const _0x54924e = Number(_0x548751 || 0);
    if (Number.isFinite(_0x54924e) && _0x54924e > 0) {
      return _0x54924e;
    }
  }
  return 0;
}
function getSourceMediaNodeNaturalSize(node, _0x24106a) {
  if (!node || typeof node !== "object") {
    return {
      width: 0,
      height: 0
    };
  }
  if (_0x24106a === "source-video") {
    return {
      width: pickPositiveNumber(node.videoWidth, node.originalWidth, node.imageWidth, node.width, node.w),
      height: pickPositiveNumber(node.videoHeight, node.originalHeight, node.imageHeight, node.height, node.h)
    };
  }
  if (_0x24106a === "source-image") {
    return {
      width: pickPositiveNumber(node.originalWidth, node.imageWidth, node.videoWidth, node.width, node.w),
      height: pickPositiveNumber(node.originalHeight, node.imageHeight, node.videoHeight, node.height, node.h)
    };
  }
  return {
    width: 0,
    height: 0
  };
}
export function normalizeFileManagerSourceNodeForCanvas(_0x2db790 = {}) {
  const _0x30da07 = String(_0x2db790?.type || "").trim();
  if (_0x30da07 !== "source-image" && _0x30da07 !== "source-video") {
    return {
      ..._0x2db790
    };
  }
  const sourceMediaNodeNaturalSize = getSourceMediaNodeNaturalSize(_0x2db790, _0x30da07);
  const _0x53454d = sourceMediaNodeNaturalSize.width > 0 && sourceMediaNodeNaturalSize.height > 0 ? getAutoMediaSizeByShortSide(sourceMediaNodeNaturalSize.width, sourceMediaNodeNaturalSize.height) : getNodeDefaultSize(_0x30da07);
  return {
    ..._0x2db790,
    width: _0x53454d.width,
    height: _0x53454d.height,
    needsAutoResize: false
  };
}
