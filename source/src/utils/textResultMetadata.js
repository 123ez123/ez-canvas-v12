export function normalizeTextResultSources(_0x3b4ed4) {
  const map = new Map();
  for (const _0x5474e1 of Array.isArray(_0x3b4ed4) ? _0x3b4ed4 : []) {
    if (typeof _0x5474e1?.url !== "string" || _0x5474e1.url.length > 8192) {
      continue;
    }
    try {
      const uRL = new URL(_0x5474e1.url);
      if (!["http:", "https:"].includes(uRL.protocol) || uRL.username || uRL.password) {
        continue;
      }
      if (!map.has(uRL.href)) {
        map.set(uRL.href, {
          url: uRL.href,
          title: String(_0x5474e1.title || uRL.hostname).trim().slice(0, 500) || uRL.hostname
        });
      }
    } catch {}
    if (map.size >= 100) {
      break;
    }
  }
  return [...map.values()];
}
export function normalizeTextToolUsage(_0x434735) {
  if (!_0x434735 || typeof _0x434735 !== "object" || Array.isArray(_0x434735)) {
    return null;
  }
  return Object.fromEntries(["web_search", "web_extractor", "web_search_image", "image_search"].flatMap(_0x2e64eb => {
    const count = _0x434735[_0x2e64eb]?.count;
    if (Number.isSafeInteger(count) && count >= 0) {
      return [[_0x2e64eb, {
        count: count
      }]];
    } else {
      return [];
    }
  }));
}
