function parseComposeLengthRatio(_0x1b0f7c, _0x3dc62c, _0x47b0d8) {
  const _0x228bc6 = String(_0x1b0f7c || "").trim();
  if (!_0x228bc6) {
    return _0x47b0d8;
  }
  const float = Number.parseFloat(_0x228bc6);
  if (!Number.isFinite(float)) {
    return _0x47b0d8;
  }
  if (_0x228bc6.endsWith("%")) {
    return float / 100;
  }
  if (_0x228bc6.endsWith("px")) {
    const _0x38fa50 = Math.max(1, Number(_0x3dc62c) || 1);
    return float / _0x38fa50;
  }
  return float;
}
export function buildStoryboardComposeRenderedCrop(element_47969b, node, _0x3cfdc4) {
  if (!element_47969b || !node || !_0x3cfdc4) {
    return null;
  }
  if (!element_47969b.classList?.contains?.("storyboard-cell-img--source-crop")) {
    return null;
  }
  const _0x5a0bab = Math.max(1, Math.trunc(Number(node.naturalWidth || node.width) || 0));
  const _0x2215ce = Math.max(1, Math.trunc(Number(node.naturalHeight || node.height) || 0));
  const composeLengthRatio = parseComposeLengthRatio(element_47969b.style?.width, _0x3cfdc4.drawW, 1);
  const composeLengthRatio2 = parseComposeLengthRatio(element_47969b.style?.height, _0x3cfdc4.drawH, 1);
  if (composeLengthRatio <= 0 || composeLengthRatio2 <= 0) {
    return null;
  }
  const composeLengthRatio3 = parseComposeLengthRatio(element_47969b.style?.left, _0x3cfdc4.drawW, 0);
  const composeLengthRatio4 = parseComposeLengthRatio(element_47969b.style?.top, _0x3cfdc4.drawH, 0);
  const _0x108516 = Math.max(0, Math.min(_0x5a0bab - 1, -composeLengthRatio3 / composeLengthRatio * _0x5a0bab));
  const _0x57c6fc = Math.max(0, Math.min(_0x2215ce - 1, -composeLengthRatio4 / composeLengthRatio2 * _0x2215ce));
  const _0x46698e = Math.max(1, Math.min(_0x5a0bab - _0x108516, _0x5a0bab / composeLengthRatio));
  const _0x4cb4cc = Math.max(1, Math.min(_0x2215ce - _0x57c6fc, _0x2215ce / composeLengthRatio2));
  return {
    sx: _0x108516,
    sy: _0x57c6fc,
    sw: _0x46698e,
    sh: _0x4cb4cc
  };
}
export async function drawStoryboardComposeAsset(_0x59083c, {
  cell: _0x373e95,
  finalUrl: _0x1fe87a,
  imageEl: _0x46ce4e,
  target: _0x3e5290,
  loadImage: _0x959005
}) {
  if (!_0x59083c || !_0x1fe87a || typeof _0x959005 !== "function") {
    return false;
  }
  const _0x358c63 = await _0x959005(_0x1fe87a);
  if (!_0x358c63) {
    return false;
  }
  const storyboardComposeRenderedCrop = buildStoryboardComposeRenderedCrop(_0x46ce4e, _0x358c63, _0x3e5290);
  if (storyboardComposeRenderedCrop) {
    _0x59083c.drawImage(_0x358c63, storyboardComposeRenderedCrop.sx, storyboardComposeRenderedCrop.sy, storyboardComposeRenderedCrop.sw, storyboardComposeRenderedCrop.sh, _0x3e5290.x0, _0x3e5290.y0, _0x3e5290.drawW, _0x3e5290.drawH);
    return true;
  }
  const _0x2d311 = String(_0x46ce4e?.style?.objectFit || "").trim();
  const _0x126501 = _0x2d311 === "fill" || !_0x46ce4e && (_0x373e95?.storyboardExtractedCell === true || _0x373e95?.storyboardLockedCell === true || _0x373e95?.storyboardPiece === true);
  if (_0x126501) {
    _0x59083c.drawImage(_0x358c63, 0, 0, _0x358c63.naturalWidth, _0x358c63.naturalHeight, _0x3e5290.x0, _0x3e5290.y0, _0x3e5290.drawW, _0x3e5290.drawH);
    return true;
  }
  const naturalWidth = _0x358c63.naturalWidth;
  const naturalHeight = _0x358c63.naturalHeight;
  const _0x12aa89 = naturalWidth / naturalHeight;
  const _0xf805f3 = _0x3e5290.drawW / _0x3e5290.drawH;
  let _0x2c6b33;
  let _0x167382;
  let _0x12bf72;
  let _0x379d72;
  if (_0x12aa89 > _0xf805f3) {
    _0x167382 = naturalHeight;
    _0x2c6b33 = naturalHeight * _0xf805f3;
    _0x12bf72 = (naturalWidth - _0x2c6b33) / 2;
    _0x379d72 = 0;
  } else {
    _0x2c6b33 = naturalWidth;
    _0x167382 = naturalWidth / _0xf805f3;
    _0x12bf72 = 0;
    _0x379d72 = (naturalHeight - _0x167382) / 2;
  }
  _0x59083c.drawImage(_0x358c63, _0x12bf72, _0x379d72, _0x2c6b33, _0x167382, _0x3e5290.x0, _0x3e5290.y0, _0x3e5290.drawW, _0x3e5290.drawH);
  return true;
}
