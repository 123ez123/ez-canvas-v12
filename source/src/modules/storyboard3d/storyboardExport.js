export const STORYBOARD_EXPORT_ASPECT_RATIOS = Object.freeze({
  "16:9": 16 / 9,
  "9:16": 9 / 16,
  "1:1": 1,
  "2.39:1": 2.39,
  "4:3": 4 / 3,
  "3:4": 3 / 4,
  "3:2": 3 / 2,
  "2:3": 2 / 3,
  "21:9": 21 / 9
});
export const STORYBOARD_EXPORT_RESOLUTIONS = Object.freeze({
  "720p": 720,
  "1080p": 1080,
  "2K": 1440,
  "4K": 2160
});
const DEFAULT_PALETTE = Object.freeze({
  background: "#0b0c10",
  cellBackground: "#171922",
  text: "#f4f6fb",
  mutedText: "#9ba3b4",
  line: "#42485a",
  guide: "rgba(255,255,255,0.38)"
});
function toPositiveInteger(_0x1925c6, _0x28f329, {
  min = 1,
  max = Number.MAX_SAFE_INTEGER
} = {}) {
  const _0x684f37 = Math.round(Number(_0x1925c6));
  if (!Number.isFinite(_0x684f37)) {
    return _0x28f329;
  }
  return Math.min(max, Math.max(min, _0x684f37));
}
function normalizeAspectRatio(_0x7843cb) {
  const _0x26c5b1 = String(_0x7843cb || "16:9");
  if (Object.hasOwn(STORYBOARD_EXPORT_ASPECT_RATIOS, _0x26c5b1)) {
    return {
      key: _0x26c5b1,
      value: STORYBOARD_EXPORT_ASPECT_RATIOS[_0x26c5b1]
    };
  }
  const _0x57b4cd = Number(_0x7843cb);
  if (Number.isFinite(_0x57b4cd) && _0x57b4cd > 0) {
    return {
      key: _0x57b4cd + ":1",
      value: _0x57b4cd
    };
  }
  return {
    key: "16:9",
    value: STORYBOARD_EXPORT_ASPECT_RATIOS["16:9"]
  };
}
export function resolveStoryboardExportDimensions({
  aspectRatio = "16:9",
  resolution = "1080p"
} = {}) {
  const aspectRatio2 = normalizeAspectRatio(aspectRatio);
  const _0xa91053 = STORYBOARD_EXPORT_RESOLUTIONS[resolution] || toPositiveInteger(resolution, STORYBOARD_EXPORT_RESOLUTIONS["1080p"], {
    min: 240,
    max: 4320
  });
  const _0x29e755 = aspectRatio2.value >= 1 ? Math.round(_0xa91053 * aspectRatio2.value) : _0xa91053;
  const _0x2c9bef = aspectRatio2.value >= 1 ? _0xa91053 : Math.round(_0xa91053 / aspectRatio2.value);
  return {
    aspectRatio: aspectRatio2.key,
    ratio: aspectRatio2.value,
    resolution: String(resolution),
    width: _0x29e755,
    height: _0x2c9bef
  };
}
export function calculateStoryboardGridLayout({
  count: _0x2bdf19,
  columns = 3,
  frameWidth: _0x360ce5,
  frameHeight: _0xab10f,
  metadataHeight = 160,
  gap = 24,
  padding = 32,
  maxSide = 16384,
  maxPixels = 120000000
} = {}) {
  const _0x29d60b = toPositiveInteger(_0x2bdf19, 1, {
    max: 1000
  });
  const _0x44c622 = toPositiveInteger(columns, 3, {
    max: _0x29d60b
  });
  const _0x2b8ccb = Math.ceil(_0x29d60b / _0x44c622);
  const _0x18b9ee = toPositiveInteger(_0x360ce5, 1920, {
    min: 64,
    max: 8192
  });
  const _0x295fba = toPositiveInteger(_0xab10f, 1080, {
    min: 64,
    max: 8192
  });
  const _0x283a43 = toPositiveInteger(metadataHeight, 160, {
    min: 0,
    max: 800
  });
  const _0x12e9ac = toPositiveInteger(gap, 24, {
    min: 0,
    max: 256
  });
  const _0x2d13aa = toPositiveInteger(padding, 32, {
    min: 0,
    max: 512
  });
  const _0x1b1c33 = _0x295fba + _0x283a43;
  const _0x1f6c90 = _0x2d13aa * 2 + _0x44c622 * _0x18b9ee + Math.max(0, _0x44c622 - 1) * _0x12e9ac;
  const _0x1c29f5 = _0x2d13aa * 2 + _0x2b8ccb * _0x1b1c33 + Math.max(0, _0x2b8ccb - 1) * _0x12e9ac;
  if (_0x1f6c90 > maxSide || _0x1c29f5 > maxSide || _0x1f6c90 * _0x1c29f5 > maxPixels) {
    throw new RangeError("Storyboard export is too large (" + _0x1f6c90 + "×" + _0x1c29f5 + "). Reduce resolution or grid size.");
  }
  return {
    count: _0x29d60b,
    columns: _0x44c622,
    rows: _0x2b8ccb,
    cellWidth: _0x18b9ee,
    cellHeight: _0x1b1c33,
    frameWidth: _0x18b9ee,
    frameHeight: _0x295fba,
    metadataHeight: _0x283a43,
    gap: _0x12e9ac,
    padding: _0x2d13aa,
    width: _0x1f6c90,
    height: _0x1c29f5,
    getCellRect(_0x71d299) {
      const _0x2976ce = toPositiveInteger(Number(_0x71d299) + 1, 1, {
        max: _0x29d60b
      }) - 1;
      const _0x239e10 = _0x2976ce % _0x44c622;
      const _0x4be85c = Math.floor(_0x2976ce / _0x44c622);
      return {
        x: _0x2d13aa + _0x239e10 * (_0x18b9ee + _0x12e9ac),
        y: _0x2d13aa + _0x4be85c * (_0x1b1c33 + _0x12e9ac),
        width: _0x18b9ee,
        height: _0x1b1c33,
        frameHeight: _0x295fba,
        metadataHeight: _0x283a43
      };
    }
  };
}
function createDefaultCanvas(_0x16e554, _0x324f75, {
  documentObject = globalThis.document
} = {}) {
  const OffscreenCanvas = globalThis.OffscreenCanvas;
  if (typeof OffscreenCanvas === "function") {
    return new OffscreenCanvas(_0x16e554, _0x324f75);
  }
  const _0x27ceb4 = documentObject?.createElement?.("canvas");
  if (!_0x27ceb4) {
    throw new Error("Canvas export is unavailable in this runtime.");
  }
  _0x27ceb4.width = _0x16e554;
  _0x27ceb4.height = _0x324f75;
  return _0x27ceb4;
}
async function canvasToBlob(_0x350aba, {
  mimeType = "image/png",
  quality = 0.92
} = {}) {
  if (typeof _0x350aba?.convertToBlob === "function") {
    return _0x350aba.convertToBlob({
      type: mimeType,
      quality: quality
    });
  }
  if (typeof _0x350aba?.toBlob === "function") {
    return new Promise((_0x182831, _0x14bfbf) => {
      _0x350aba.toBlob(_0x28e351 => _0x28e351 ? _0x182831(_0x28e351) : _0x14bfbf(new Error("Canvas encoding failed.")), mimeType, quality);
    });
  }
  throw new Error("Canvas blob encoding is unavailable in this runtime.");
}
function getFrameSize(node) {
  const image = node?.image || node;
  return {
    source: image,
    width: Number(node?.width || image?.videoWidth || image?.naturalWidth || image?.width || 0),
    height: Number(node?.height || image?.videoHeight || image?.naturalHeight || image?.height || 0)
  };
}
function drawFrameCover(_0x685840, _0x1c8eee, node, _0x3ed3ef) {
  _0x685840.fillStyle = _0x3ed3ef.cellBackground;
  _0x685840.fillRect(node.x, node.y, node.width, node.height);
  const {
    source: source,
    width: width,
    height: height
  } = getFrameSize(_0x1c8eee);
  if (!source || width <= 0 || height <= 0) {
    return;
  }
  const _0x2fe1dd = width / height;
  const _0xcacc28 = node.width / node.height;
  let _0x253a9f = 0;
  let _0xc89bcf = 0;
  let _0x299a77 = width;
  let _0x12d0b1 = height;
  if (_0x2fe1dd > _0xcacc28) {
    _0x299a77 = height * _0xcacc28;
    _0x253a9f = (width - _0x299a77) / 2;
  } else if (_0x2fe1dd < _0xcacc28) {
    _0x12d0b1 = width / _0xcacc28;
    _0xc89bcf = (height - _0x12d0b1) / 2;
  }
  _0x685840.drawImage(source, _0x253a9f, _0xc89bcf, _0x299a77, _0x12d0b1, node.x, node.y, node.width, node.height);
}
function drawThirdsGuide(_0x508961, node, _0x37285a) {
  _0x508961.save();
  _0x508961.strokeStyle = _0x37285a.guide;
  _0x508961.lineWidth = Math.max(1, Math.round(node.width / 960));
  _0x508961.beginPath();
  for (const _0x9a722f of [1 / 3, 2 / 3]) {
    _0x508961.moveTo(node.x + node.width * _0x9a722f, node.y);
    _0x508961.lineTo(node.x + node.width * _0x9a722f, node.y + node.height);
    _0x508961.moveTo(node.x, node.y + node.height * _0x9a722f);
    _0x508961.lineTo(node.x + node.width, node.y + node.height * _0x9a722f);
  }
  _0x508961.stroke();
  _0x508961.restore();
}
function buildShotMetaLines(_0x160e71, _0xbc81, _0x3319c7) {
  const camera = _0x160e71?.camera || {};
  const _0x2fb751 = [];
  if (_0x3319c7.includeShotNumber !== false) {
    _0x2fb751.push("SHOT " + String(_0xbc81 + 1).padStart(2, "0") + " · " + (_0x160e71?.shotSize || "MED"));
  }
  const _0x70c842 = [_0x3319c7.includeShotAngle !== false ? _0x160e71?.shotAngle : "", _0x3319c7.includeFocalLength !== false && camera.focalLength ? camera.focalLength + "mm" : ""].filter(Boolean).join(" · ");
  if (_0x70c842) {
    _0x2fb751.push(_0x70c842);
  }
  if (_0x3319c7.includeDescription !== false && _0x160e71?.description) {
    _0x2fb751.push(String(_0x160e71.description));
  }
  return _0x2fb751;
}
function drawMetadata(_0x3934bf, _0x45999c, _0x1dae44, _0x233f3e, _0x582731, _0x1f5f73) {
  if (_0x233f3e.metadataHeight <= 0) {
    return;
  }
  const _0x33d273 = _0x233f3e.y + _0x233f3e.frameHeight;
  _0x3934bf.fillStyle = _0x1f5f73.cellBackground;
  _0x3934bf.fillRect(_0x233f3e.x, _0x33d273, _0x233f3e.width, _0x233f3e.metadataHeight);
  _0x3934bf.fillStyle = _0x1f5f73.text;
  const _0x40ff6c = Math.max(18, Math.round(_0x233f3e.width / 42));
  const _0x398b0f = Math.round(_0x40ff6c * 1.35);
  _0x3934bf.font = "600 " + _0x40ff6c + "px system-ui, sans-serif";
  _0x3934bf.textBaseline = "top";
  const shotMetaLines = buildShotMetaLines(_0x45999c, _0x1dae44, _0x582731);
  shotMetaLines.slice(0, 3).forEach((_0x336191, _0x143eaf) => {
    if (_0x143eaf > 0) {
      _0x3934bf.fillStyle = _0x1f5f73.mutedText;
      _0x3934bf.font = "400 " + Math.max(16, Math.round(_0x40ff6c * 0.78)) + "px system-ui, sans-serif";
    }
    const _0x3bd754 = Math.max(12, Math.floor(_0x233f3e.width / Math.max(12, _0x40ff6c * 0.55)));
    const _0x14a2bb = String(_0x336191).slice(0, _0x3bd754);
    _0x3934bf.fillText(_0x14a2bb, _0x233f3e.x + _0x40ff6c, _0x33d273 + _0x40ff6c + _0x143eaf * _0x398b0f);
  });
}
export async function renderStoryboardGrid({
  shots = [],
  renderFrame: _0x1abb67,
  aspectRatio = "16:9",
  resolution = "1080p",
  columns = 3,
  metadataHeight: _0x115330,
  gap: _0x474f1c,
  padding: _0x45b2fd,
  includeThirds = false,
  includeShotNumber = true,
  includeShotAngle = true,
  includeFocalLength = true,
  includeDescription = true,
  mimeType = "image/png",
  quality = 0.92,
  palette = DEFAULT_PALETTE,
  canvasFactory = createDefaultCanvas,
  onProgress: _0x2312c5
} = {}) {
  if (!Array.isArray(shots) || shots.length === 0 || !shots.some(Boolean)) {
    throw new Error("At least one shot is required for storyboard export.");
  }
  if (typeof _0x1abb67 !== "function") {
    throw new TypeError("renderFrame must be a function.");
  }
  const storyboardExportDimensions = resolveStoryboardExportDimensions({
    aspectRatio: aspectRatio,
    resolution: resolution
  });
  const storyboardGridLayout = calculateStoryboardGridLayout({
    count: shots.length,
    columns: columns,
    frameWidth: storyboardExportDimensions.width,
    frameHeight: storyboardExportDimensions.height,
    metadataHeight: _0x115330 ?? Math.max(96, Math.round(Math.min(storyboardExportDimensions.width, storyboardExportDimensions.height) * 0.15)),
    gap: _0x474f1c,
    padding: _0x45b2fd
  });
  const _0x47b0f6 = canvasFactory(storyboardGridLayout.width, storyboardGridLayout.height);
  const _0x53b676 = _0x47b0f6?.getContext?.("2d");
  if (!_0x53b676) {
    throw new Error("2D canvas context is unavailable.");
  }
  const _0x4be904 = {
    ...DEFAULT_PALETTE,
    ...(palette || {})
  };
  _0x53b676.fillStyle = _0x4be904.background;
  _0x53b676.fillRect(0, 0, storyboardGridLayout.width, storyboardGridLayout.height);
  for (let _0x930404 = 0; _0x930404 < shots.length; _0x930404 += 1) {
    const _0x319eb8 = shots[_0x930404];
    _0x2312c5?.({
      stage: "rendering",
      current: _0x930404 + 1,
      total: shots.length,
      shotId: _0x319eb8?.id
    });
    const cellRect = storyboardGridLayout.getCellRect(_0x930404);
    const _0x129962 = {
      x: cellRect.x,
      y: cellRect.y,
      width: cellRect.width,
      height: cellRect.frameHeight
    };
    if (!_0x319eb8) {
      _0x53b676.fillStyle = _0x4be904.cellBackground;
      _0x53b676.fillRect(cellRect.x, cellRect.y, cellRect.width, cellRect.height);
      continue;
    }
    const _0x49ee82 = await _0x1abb67(_0x319eb8, {
      width: storyboardExportDimensions.width,
      height: storyboardExportDimensions.height,
      index: _0x930404,
      total: shots.length
    });
    drawFrameCover(_0x53b676, _0x49ee82, _0x129962, _0x4be904);
    if (includeThirds) {
      drawThirdsGuide(_0x53b676, _0x129962, _0x4be904);
    }
    drawMetadata(_0x53b676, _0x319eb8, _0x930404, cellRect, {
      includeShotNumber: includeShotNumber,
      includeShotAngle: includeShotAngle,
      includeFocalLength: includeFocalLength,
      includeDescription: includeDescription
    }, _0x4be904);
    _0x49ee82?.close?.();
    _0x49ee82?.image?.close?.();
  }
  _0x2312c5?.({
    stage: "encoding",
    current: shots.length,
    total: shots.length
  });
  const _0x5d54ad = await canvasToBlob(_0x47b0f6, {
    mimeType: mimeType,
    quality: quality
  });
  _0x2312c5?.({
    stage: "complete",
    current: shots.length,
    total: shots.length
  });
  return {
    blob: _0x5d54ad,
    mimeType: mimeType,
    width: storyboardGridLayout.width,
    height: storyboardGridLayout.height,
    layout: storyboardGridLayout,
    frame: storyboardExportDimensions
  };
}
export async function renderStoryboardSequence({
  shots = [],
  renderFrame: _0x18a254,
  ..._0x4730f7
} = {}) {
  if (!Array.isArray(shots) || shots.length === 0) {
    throw new Error("At least one shot is required for storyboard export.");
  }
  const _0x9509e3 = [];
  for (let _0x24788d = 0; _0x24788d < shots.length; _0x24788d += 1) {
    const _0x49c638 = shots[_0x24788d];
    const _0x45b611 = await renderStoryboardGrid({
      ..._0x4730f7,
      shots: [_0x49c638],
      columns: 1,
      renderFrame: (_0x47f8bf, _0x3a7ac4) => _0x18a254(_0x47f8bf, {
        ..._0x3a7ac4,
        index: _0x24788d,
        total: shots.length
      }),
      onProgress: _0x2afcaa => _0x4730f7.onProgress?.({
        ..._0x2afcaa,
        current: _0x24788d + (_0x2afcaa.stage === "complete" ? 1 : 0),
        total: shots.length,
        shotId: _0x49c638?.id
      })
    });
    _0x9509e3.push({
      ..._0x45b611,
      shotId: _0x49c638?.id || "",
      index: _0x24788d
    });
  }
  return _0x9509e3;
}
