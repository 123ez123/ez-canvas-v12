const number = (_0xa996df, _0x42231d, _0x55f352, _0xce699e) => Number.isFinite(Number(_0xa996df)) ? Math.max(_0x55f352, Math.min(_0xce699e, Number(_0xa996df))) : _0x42231d;
export function normalizeDirectorSceneSettings(_0x1b427b = {}) {
  const panorama = _0x1b427b.panorama || {};
  return {
    screenshots: (Array.isArray(_0x1b427b.screenshots) ? _0x1b427b.screenshots : []).slice(-100).filter(_0x456cda => typeof _0x456cda?.assetId === "string").map(node => ({
      assetId: node.assetId,
      name: String(node.name || "镜头截图").slice(0, 120),
      shotId: String(node.shotId || ""),
      time: number(node.time, 0, 0, 3600),
      width: number(node.width, 1920, 1, 16384),
      height: number(node.height, 1080, 1, 16384)
    })),
    displayMode: ["solid", "transparent", "clay"].includes(_0x1b427b.displayMode) ? _0x1b427b.displayMode : "solid",
    labels: _0x1b427b.labels === true,
    groundVisible: _0x1b427b.groundVisible !== false,
    groundHeight: number(_0x1b427b.groundHeight, 0, -1000, 1000),
    groundOpacity: number(_0x1b427b.groundOpacity, 1, 0, 1),
    panorama: {
      enabled: panorama.enabled === true,
      assetId: String(panorama.assetId || ""),
      radius: number(panorama.radius, 100, 5, 2000),
      rotation: [0, 1, 2].map(_0x10a56e => number(panorama.rotation?.[_0x10a56e], 0, -Math.PI * 2, Math.PI * 2)),
      history: (Array.isArray(panorama.history) ? panorama.history : []).slice(-50).filter(_0x265c5d => typeof _0x265c5d?.assetId === "string").map(_0x4e4164 => ({
        assetId: _0x4e4164.assetId,
        name: String(_0x4e4164.name || "全景图").slice(0, 120)
      }))
    }
  };
}
