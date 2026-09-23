import { ensureVideoResultThumbnail, hasStableVideoResultThumbnail, needsVideoResultThumbnail, resolveVideoResultThumbnailSource } from "../../../api/videoResultThumbnailApi.js";
const THUMBNAIL_FIELD_KEYS = Object.freeze(["posterUrl", "thumbUrl", "posterLocalPath", "thumbLocalPath", "videoThumbSrc", "sourcePosterUrl", "sourceThumbUrl"]);
function collectBackfillGroups(_0x459a49) {
  const map = new Map();
  const set = new Set();
  for (const _0xc98792 of Array.isArray(_0x459a49) ? _0x459a49 : []) {
    for (const _0x14dd97 of Array.isArray(_0xc98792?.episodes) ? _0xc98792.episodes : []) {
      for (const _0x2d569d of Array.isArray(_0x14dd97?.clips) ? _0x14dd97.clips : []) {
        const _0x3416a2 = Array.isArray(_0x2d569d?.video?.results) ? _0x2d569d.video.results : [];
        _0x3416a2.forEach((_0x622d3d, _0x1874a8) => {
          if (!_0x622d3d || typeof _0x622d3d !== "object" || set.has(_0x622d3d) || !needsVideoResultThumbnail(_0x622d3d)) {
            return;
          }
          set.add(_0x622d3d);
          const videoResultThumbnailSource = resolveVideoResultThumbnailSource(_0x622d3d);
          if (!videoResultThumbnailSource) {
            return;
          }
          const _0x584a25 = map.get(videoResultThumbnailSource) || [];
          _0x584a25.push({
            episode: _0x14dd97,
            clip: _0x2d569d,
            results: _0x3416a2,
            index: _0x1874a8,
            result: _0x622d3d
          });
          map.set(videoResultThumbnailSource, _0x584a25);
        });
      }
    }
  }
  return [...map.entries()].map(([_0x282f51, _0x10b38b]) => ({
    source: _0x282f51,
    references: _0x10b38b
  }));
}
function pickThumbnailFields(_0x2a8c4c = {}) {
  return Object.fromEntries(THUMBNAIL_FIELD_KEYS.filter(_0x31264a => _0x2a8c4c[_0x31264a] !== undefined && _0x2a8c4c[_0x31264a] !== null).map(_0x30d24e => [_0x30d24e, _0x2a8c4c[_0x30d24e]]));
}
export async function backfillStoryVideoThumbnails(_0x463dcb, {
  concurrency = 1,
  ensureThumbnail = ensureVideoResultThumbnail
} = {}) {
  const backfillGroups = collectBackfillGroups(_0x463dcb);
  const set = new Set();
  let _0x24b952 = 0;
  let _0x1f6c78 = 0;
  let _0x473842 = 0;
  const _0x367a30 = async () => {
    while (_0x24b952 < backfillGroups.length) {
      const _0x11509f = backfillGroups[_0x24b952];
      _0x24b952 += 1;
      try {
        const thumbnail = await ensureThumbnail(_0x11509f.references[0].result);
        if (!hasStableVideoResultThumbnail(thumbnail)) {
          continue;
        }
        const thumbnailFields = pickThumbnailFields(thumbnail);
        for (const _0x4b91cd of _0x11509f.references) {
          const _0x4ab0e5 = _0x4b91cd.results[_0x4b91cd.index];
          if (!_0x4ab0e5 || typeof _0x4ab0e5 !== "object" || resolveVideoResultThumbnailSource(_0x4ab0e5) !== _0x11509f.source || hasStableVideoResultThumbnail(_0x4ab0e5)) {
            continue;
          }
          _0x4b91cd.results[_0x4b91cd.index] = {
            ..._0x4ab0e5,
            ...thumbnailFields
          };
          set.add(String(_0x4b91cd.episode?.id || "").trim());
          _0x1f6c78 += 1;
        }
      } catch {
        _0x473842 += 1;
      }
    }
  };
  const _0x1fbc4b = Math.max(1, Math.min(backfillGroups.length || 1, Math.trunc(Number(concurrency) || 1)));
  await Promise.all(Array.from({
    length: _0x1fbc4b
  }, () => _0x367a30()));
  return {
    updatedCount: _0x1f6c78,
    sourceCount: backfillGroups.length,
    failedCount: _0x473842,
    changedEpisodeIds: [...set].filter(Boolean)
  };
}
