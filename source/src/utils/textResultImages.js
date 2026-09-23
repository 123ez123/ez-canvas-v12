import { normalizeTextResultSources } from "./textResultMetadata.js";
export const TEXT_RESULT_IMAGE_LIMIT = 24;
export function normalizeTextResultImages(_0x5ead1d) {
  const map = new Map();
  for (const _0x3935bd of Array.isArray(_0x5ead1d) ? _0x5ead1d : []) {
    const _0x496925 = normalizeTextResultSources([_0x3935bd])[0];
    if (!_0x496925 || map.has(_0x496925.url)) {
      continue;
    }
    const _0x433793 = normalizeTextResultSources([{
      url: _0x3935bd.pageUrl
    }])[0];
    map.set(_0x496925.url, {
      ..._0x496925,
      pageUrl: _0x433793?.url || ""
    });
    if (map.size >= TEXT_RESULT_IMAGE_LIMIT) {
      break;
    }
  }
  return [...map.values()];
}
function readDestination(_0x1b2dc9, _0x28eaba) {
  if (_0x1b2dc9[_0x28eaba] !== "(") {
    return null;
  }
  let _0x28f9ea = _0x28eaba + 1;
  while (/\s/.test(_0x1b2dc9[_0x28f9ea] || "") && _0x28f9ea < _0x1b2dc9.length) {
    _0x28f9ea++;
  }
  const _0x277fcd = _0x1b2dc9[_0x28f9ea] === "<";
  if (_0x277fcd) {
    _0x28f9ea++;
  }
  const _0x2db2f0 = _0x28f9ea;
  let _0x348fb5 = 0;
  while (_0x28f9ea < _0x1b2dc9.length && _0x28f9ea - _0x28eaba <= 8192) {
    const _0x154729 = _0x1b2dc9[_0x28f9ea];
    if (_0x154729 === "\\") {
      _0x28f9ea += 2;
      continue;
    }
    if (_0x277fcd && _0x154729 === ">") {
      break;
    }
    if (!_0x277fcd) {
      if (_0x154729 === "(") {
        _0x348fb5++;
      }
      if (_0x154729 === ")") {
        if (!_0x348fb5) {
          break;
        }
        _0x348fb5--;
      }
      if (/\s/.test(_0x154729)) {
        break;
      }
    }
    _0x28f9ea++;
  }
  const _0x3b74b1 = _0x1b2dc9.slice(_0x2db2f0, _0x28f9ea).replace(/\\([\\()[\]<>])/g, "$1");
  if (_0x277fcd) {
    if (_0x1b2dc9[_0x28f9ea] !== ">") {
      return null;
    }
    _0x28f9ea++;
  }
  const _0x1d7c98 = _0x1b2dc9.slice(_0x28f9ea).match(/^\s*(?:"[^"\n]*"|'[^'\n]*')?\s*\)/);
  if (_0x1d7c98) {
    return {
      url: _0x3b74b1,
      end: _0x28f9ea + _0x1d7c98[0].length
    };
  } else {
    return null;
  }
}
export function parseTextResultImages(_0x2c98ab) {
  const _0x19d739 = String(_0x2c98ab || "");
  const _0x17a40e = [];
  const _0x464022 = _0x19d739.replace(/(^|\n)[ \t]*(`{3,}|~{3,})[^\n]*\n[\s\S]*?(?:\n[ \t]*\2[^\n]*(?=\n|$)|$)|(`+)[^\n]*?\3/g, _0x34ddb1 => " ".repeat(_0x34ddb1.length));
  const _0x4708fb = /!\[((?:\\.|[^\]\\\n])*)\]\(/g;
  for (const _0x3aaa97 of _0x464022.matchAll(_0x4708fb)) {
    if (_0x17a40e.length >= TEXT_RESULT_IMAGE_LIMIT) {
      break;
    }
    if (_0x3aaa97.index > 0 && _0x464022[_0x3aaa97.index - 1] === "\\") {
      continue;
    }
    const destination = readDestination(_0x19d739, _0x3aaa97.index + _0x3aaa97[0].length - 1);
    if (!destination) {
      continue;
    }
    const _0x266eda = _0x464022[_0x3aaa97.index - 1] === "[" && _0x19d739[destination.end] === "]" ? readDestination(_0x19d739, destination.end + 1) : null;
    const _0x2760c7 = normalizeTextResultImages([{
      url: destination.url,
      title: _0x3aaa97[1].replace(/\\(.)/g, "$1"),
      pageUrl: _0x266eda?.url
    }])[0];
    if (_0x2760c7) {
      _0x17a40e.push({
        ..._0x2760c7,
        start: _0x266eda ? _0x3aaa97.index - 1 : _0x3aaa97.index,
        end: _0x266eda ? _0x266eda.end : destination.end
      });
    }
  }
  return _0x17a40e;
}
export function textResultImagePresentationText(_0x1e80c9, _0x17130e) {
  const set = new Set(normalizeTextResultImages(_0x17130e).map(_0x143628 => _0x143628.url));
  if (!set.size) {
    return _0x1e80c9;
  }
  let _0x15b237 = String(_0x1e80c9 || "");
  for (const _0x4f4d95 of parseTextResultImages(_0x15b237).reverse()) {
    if (set.has(_0x4f4d95.url)) {
      _0x15b237 = _0x15b237.slice(0, _0x4f4d95.start) + _0x15b237.slice(_0x4f4d95.end);
    }
  }
  return _0x15b237;
}
