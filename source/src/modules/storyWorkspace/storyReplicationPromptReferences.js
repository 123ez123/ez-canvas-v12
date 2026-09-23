import { protectStoryPromptPills } from "./storyClipPromptReferences.js";
import { normalizeStoryPromptMode } from "./storyPromptModes.js";
const text = _0x10750b => String(_0x10750b ?? "").trim();
const escapeRegExp = _0x357f27 => _0x357f27.replace(/[.*+?^${}()|[\]\\]/gu, "\\$&");
const ref = _0x46592e => text(_0x46592e?.planningRef || _0x46592e?.ref || _0x46592e?.id);
const matchesRef = (_0x255a66, _0x148cdb) => [text(_0x255a66?.id), ref(_0x255a66)].includes(text(_0x148cdb));
const mention = (_0x5672b7, _0x2542c7) => "@" + text(_0x5672b7.name) + (text(_0x2542c7?.name) ? " · " + text(_0x2542c7.name) : "");
function compactCharacterReferenceHeaders(_0x3bc73c, _0x50f8d6) {
  const map = new Map();
  const _0xe7e058 = "character-reference-header";
  for (const {
    asset: asset,
    appearance: appearance,
    token: token
  } of _0x50f8d6) {
    if (asset.kind !== "character") {
      continue;
    }
    const regExp = new RegExp("(^|\\n|<div>|<p>|<br\\s*/?>)" + escapeRegExp(token) + "：人物外观、发型和服装以该参考图为准。", "gu");
    _0x3bc73c = _0x3bc73c.replace(regExp, (_0x4b6310, _0x4c573c) => {
      const _0x1c7f7c = map.size === 0;
      map.set(asset.id + ":" + appearance.id, token);
      return _0x4c573c + (_0x1c7f7c ? _0xe7e058 : "");
    });
  }
  return _0x3bc73c.replace(_0xe7e058, "人物形象、发型与服装分别参考 " + [...map.values()].join("、") + "。");
}
function compactSeedanceReplicationLines(_0xa31fdb, _0x558c36, _0x5b5f75) {
  const _0x49d293 = _0x3056f9 => {
    for (const _0x587a76 of _0x558c36) {
      _0x3056f9 = _0x3056f9.split(_0x587a76.token).join(mention(_0x587a76.asset, _0x587a76.appearance));
    }
    return _0x3056f9.trim();
  };
  const _0x5e788b = _0xa31fdb.split("\n");
  const index = _0x5e788b.findIndex(_0x126eff => _0x126eff.startsWith("人物站位："));
  const index2 = _0x5e788b.findIndex(_0x46145c => /^分镜1\b/u.test(_0x46145c));
  if (index >= 0 && index2 > index) {
    const _0x1f6dca = _0x5e788b[index].slice("人物站位：".length);
    if (!_0x49d293(_0x5e788b[index2]).includes(_0x49d293(_0x1f6dca))) {
      _0x5e788b[index2] = _0x5e788b[index2].replace("：", "：" + _0x1f6dca + " ");
    }
    _0x5e788b[index] = "";
  }
  let _0x462d6d = -1;
  return _0x5e788b.map(_0x482c44 => {
    const _0x3ea0d0 = _0x482c44.match(/^分镜(\d+)\b/u)?.[1];
    if (_0x3ea0d0) {
      _0x462d6d = Number(_0x3ea0d0) - 1;
    }
    if (_0x5b5f75.shots?.[_0x462d6d]?.dialogue && /^音效：(?:人声对话|激动的人声对话)[。.]?$/u.test(_0x482c44)) {
      return "";
    }
    return _0x482c44.replace(/^发声与口型约束：本分镜仅(.+?)发声并同步口型；(.+?)其他画面角色保持静默，不张嘴、不做说话口型。$/u, (_0xb81924, _0x204902, _0x58fc85) => "发声与口型约束：" + _0x204902 + "说话时口型同步；" + _0x58fc85.replace(/及$/u, "") + "保持沉默。").replace(/^发声与口型约束：本分镜仅(.+?)发声并同步口型；其他画面角色保持静默，不张嘴、不做说话口型。$/u, "发声与口型约束：$1说话时口型同步，其他角色保持沉默。").replace(/^发声与口型约束：本分镜对白按标注顺序轮流发声；每句仅当前标注的说话人发声并同步口型；其余角色保持静默，不张嘴、不做说话口型。$/u, "发声与口型约束：按台词顺序轮流说话，当前说话人口型同步，其他角色保持沉默。");
  }).filter(Boolean).join("\n");
}
export function getStoryReplicationCharacterDisplayLabel(_0x3ffa27, _0x591aec, _0x23c996 = []) {
  if (_0x3ffa27?.kind !== "character" || !_0x3ffa27.replicationSource) {
    return "";
  }
  const _0x47749c = _0x23c996.filter(_0xa0c1bc => _0xa0c1bc.kind === "character");
  const index = _0x47749c.findIndex(_0x3c0dc1 => _0x3c0dc1.id === _0x3ffa27.id);
  if (index < 0) {
    return "";
  }
  const appearances = _0x3ffa27.appearances || [];
  const index2 = appearances.findIndex(_0x5b2678 => _0x5b2678.id === _0x591aec?.id);
  return "角色" + (index + 1) + " · " + (_0x591aec?.sourceOrigin === "library" ? "替换形象" : "参考形象") + (appearances.length > 1 ? index2 + 1 : "");
}
function selectedCharacters(_0x56ea76, _0x2dcc9a) {
  const map = new Map();
  for (const _0x206a44 of _0x56ea76) {
    for (const _0x33e636 of _0x206a44.assetUsages || []) {
      const _0x5abeae = _0x2dcc9a.filter(_0x58e00b => matchesRef(_0x58e00b, _0x33e636.assetRef));
      const _0x4e9887 = _0x5abeae.length === 1 ? _0x5abeae[0] : null;
      if (_0x4e9887?.kind !== "character") {
        continue;
      }
      const appearances = _0x4e9887.appearances || [];
      const _0x28b3f3 = _0x33e636.appearanceRef ? appearances.find(_0x2e5cb5 => matchesRef(_0x2e5cb5, _0x33e636.appearanceRef)) : appearances.find(_0x7611a1 => _0x7611a1.id === _0x4e9887.baseAppearanceId) || appearances[0];
      if (!_0x28b3f3) {
        continue;
      }
      const _0x10e789 = map.get(_0x4e9887.id);
      if (!_0x10e789) {
        map.set(_0x4e9887.id, {
          asset: _0x4e9887,
          appearance: _0x28b3f3
        });
      } else if (_0x10e789.appearance?.id !== _0x28b3f3.id) {
        map.set(_0x4e9887.id, {
          asset: _0x4e9887,
          appearance: null
        });
      }
    }
  }
  return [...map.values()].filter(_0x2a86e0 => _0x2a86e0.appearance);
}
export function syncStoryReplicationPromptReferences(_0x518138, _0x42f9b7 = {}, _0x4adad6 = []) {
  const _0xfb0d39 = normalizeStoryPromptMode(_0x42f9b7.promptMode, {
    allowDeveloperModes: true
  }) === "seedance-2.0";
  const _0x367f52 = protectStoryPromptPills(_0x518138);
  let source = _0x367f52.source;
  const _0x5b79ba = [];
  const _0x2b605f = _0x236bc2 => {
    const _0x5ea269 = "replication-text-" + _0x5b79ba.length + "";
    _0x5b79ba.push({
      token: _0x5ea269,
      content: _0x236bc2
    });
    return _0x5ea269;
  };
  const _0x341f20 = [];
  for (const _0x461a6e of _0x4adad6) {
    for (const _0x3b4fa6 of _0x461a6e.appearances || []) {
      const _0x3601c7 = mention(_0x461a6e, _0x3b4fa6);
      _0x341f20.push({
        asset: _0x461a6e,
        appearance: _0x3b4fa6,
        label: _0x3601c7
      });
    }
  }
  const _0xd71cc5 = [];
  const map = new Map([...source.matchAll(/((?:<|&lt;)Subject \d+(?:>|&gt;)) 是角色 ([^，\n]+)，/gu)].map(_0x2212cc => [_0x2212cc[2], _0x2212cc[1]]));
  source = source.replace(/((?:<|&lt;)Subject \d+(?:>|&gt;)) 是角色 [^，\n]+，/gu, "$1 是人物参考，");
  const map2 = new Map(_0x341f20.map(_0x11b23d => [_0x11b23d.label, _0x11b23d]));
  const _0x62aa49 = [...map2.keys()].sort((_0x2e9588, _0x511f8f) => _0x511f8f.length - _0x2e9588.length);
  if (_0x62aa49.length) {
    source = source.replace(new RegExp(_0x62aa49.map(escapeRegExp).join("|"), "gu"), _0x3062f0 => {
      const _0x460d18 = _0x2b605f(_0x3062f0);
      _0xd71cc5.push({
        ...map2.get(_0x3062f0),
        token: _0x460d18
      });
      return _0x460d18;
    });
  }
  for (const _0xcee90e of _0x367f52.pills) {
    const _0x43faa6 = _0x341f20.find(({
      asset: _0x352907,
      appearance: _0x5b987d
    }) => _0xcee90e.html.includes("data-asset-id=\"story-asset:" + encodeURIComponent(_0x352907.id) + ":" + encodeURIComponent(_0x5b987d.id) + "\""));
    if (_0x43faa6) {
      _0xd71cc5.push({
        ..._0x43faa6,
        token: _0xcee90e.token
      });
    }
  }
  for (const {
    asset: asset,
    token: token
  } of _0xd71cc5) {
    if (asset.kind !== "character") {
      continue;
    }
    const _0x1f5146 = escapeRegExp(token);
    const _0x33e4f3 = "(^|\\n|<div>|<p>|<br\\s*/?>)";
    source = source.replace(new RegExp(_0x33e4f3 + "将(?:<|&lt;)" + _0x1f5146 + "(?:>|&gt;)[^\\n]*?定义为(?:<|&lt;)[^\\n]*?(?:>|&gt;)。(?:人物外观、发型和服装以该参考图为准。)?", "gu"), (_0x1ba0e2, _0x551a6c) => "" + _0x551a6c + token + "：人物外观、发型和服装以该参考图为准。");
    source = source.replace(new RegExp("" + _0x33e4f3 + _0x1f5146 + "：定义为[^。\\n]*。", "gu"), (_0x221fac, _0xa4f952) => "" + _0xa4f952 + token + "：人物外观、发型和服装以该参考图为准。");
  }
  if (_0xfb0d39) {
    source = compactCharacterReferenceHeaders(source, _0xd71cc5);
  }
  source = source.replace(/(?:<d>|&lt;d&gt;)[\s\S]*?(?:<\/d>|&lt;\/d&gt;)/gu, _0x2b605f).replace(/<[^>]+>/gu, _0x2b605f).replace(/“[^”]*”|「[^」]*」|"[^"\n]*"|&quot;[\s\S]*?&quot;/gu, _0x2b605f);
  source = source.replace(/(^|\n)(声音设定（[^\n]*?）：)([^\n]*)/gu, (_0x3fcda0, _0x4275f0, _0xc8fba9, _0x3b4f1a) => _0x4275f0 + _0xc8fba9 + _0x2b605f(_0x3b4f1a));
  source = source.replace(/(^|\n)((?:本片段场景设定在|本片段道具设定|画外音)：[^\n]*)/gu, (_0xb882a9, _0x5dc46e, _0x3fed50) => _0x5dc46e + _0x2b605f(_0x3fed50));
  const _0x3f0009 = _0x4adad6.filter(_0x513391 => _0x513391.kind !== "character").map(_0x5e54da => text(_0x5e54da.name)).filter(Boolean).sort((_0x1ccc85, _0x145056) => _0x145056.length - _0x1ccc85.length);
  if (_0x3f0009.length) {
    source = source.replace(new RegExp(_0x3f0009.map(escapeRegExp).join("|"), "gu"), _0x2b605f);
  }
  const shots = _0x42f9b7.shots || [];
  if (_0xfb0d39) {
    source = compactSeedanceReplicationLines(source, _0xd71cc5, _0x42f9b7);
  }
  const _0x42bfdb = selectedCharacters(shots, _0x4adad6);
  let _0x5d0ede = _0x42bfdb;
  source = source.split("\n").map(_0x21e60d => {
    const _0x208e8b = _0x21e60d.replace(/\uE002replication-text-(\d+)\uE003/gu, (_0x167d43, _0x49520d) => _0x5b79ba[_0x49520d]?.content.startsWith("<") ? "" : _0x167d43);
    const _0x5b1235 = _0x208e8b.match(/^(?:分镜|镜头|\[Shot )(\d+)/u)?.[1];
    if (_0x5b1235) {
      _0x5d0ede = selectedCharacters([shots[Number(_0x5b1235) - 1] || {}], _0x4adad6);
    } else {
      const _0x2fe6c4 = _0x208e8b.match(/^(\d+)-(\d+)秒：/u)?.[1];
      if (_0x2fe6c4 != null) {
        _0x5d0ede = selectedCharacters(shots.filter(_0x7fcb04 => Number(_0x7fcb04.startSec) === Number(_0x2fe6c4)), _0x4adad6);
      }
    }
    const map3 = new Map();
    for (const _0x252c88 of _0x5d0ede) {
      const _0x25a379 = text(_0x252c88.asset.name);
      map3.set(_0x25a379, map3.has(_0x25a379) ? null : _0x252c88);
    }
    const _0x1f8729 = [..._0x5d0ede, ..._0xd71cc5].filter(({
      asset: _0x49c17f,
      appearance: _0x4a8cee
    }) => _0x49c17f.kind === "character" && _0x4a8cee?.sourceOrigin === "library" && _0x4a8cee.imageUrl);
    for (const {
      asset: asset,
      appearance: appearance,
      token: token
    } of _0x1f8729) {
      const _0x9d822e = text(appearance.name);
      const _0x522df5 = token || text(asset.name);
      if (!_0x9d822e || !_0x522df5) {
        continue;
      }
      _0x21e60d = _0x21e60d.replace(new RegExp("(" + escapeRegExp(_0x522df5) + ")[ \\t]*[（(]" + escapeRegExp(_0x9d822e) + "[）)](?![ \\t]*[：:])", "gu"), "$1");
    }
    const _0x2d73af = [...map3.keys()].filter(Boolean).sort((_0x2f0702, _0x4e2f76) => _0x4e2f76.length - _0x2f0702.length);
    if (!_0x2d73af.length) {
      return _0x21e60d;
    }
    return _0x21e60d.replace(new RegExp(_0x2d73af.map(escapeRegExp).join("|"), "gu"), (_0x4fe0df, _0x46e384) => {
      if (_0x21e60d[_0x46e384 - 1] === "@") {
        return _0x4fe0df;
      }
      const _0x39e977 = map3.get(_0x4fe0df);
      if (!_0x39e977) {
        return _0x4fe0df;
      }
      if (map.has(_0x4fe0df)) {
        return map.get(_0x4fe0df);
      }
      const _0x2b949b = _0xd71cc5.find(_0x3c8160 => _0x3c8160.token.startsWith("") && _0x3c8160.asset.id === _0x39e977.asset.id && _0x3c8160.appearance.id === _0x39e977.appearance.id);
      return _0x2b949b?.token || mention(_0x39e977.asset, _0x39e977.appearance);
    });
  }).join("\n");
  for (const {
    token: token,
    content: content
  } of _0x5b79ba.reverse()) {
    source = source.split(token).join(content);
  }
  return _0x367f52.restore(source);
}
