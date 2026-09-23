export async function detectCollaborationMediaContentType(_0x5e76e2) {
  const uint8Array = new Uint8Array(await _0x5e76e2.slice(0, 4096).arrayBuffer());
  const _0xfceafb = new TextDecoder().decode(uint8Array);
  const _0x38d752 = (_0x2cc148, _0x8bfda3) => String.fromCharCode(...uint8Array.slice(_0x2cc148, _0x2cc148 + _0x8bfda3));
  const _0x47448e = _0x53ba40 => _0x53ba40.every((_0x5a1023, _0x2167fd) => uint8Array[_0x2167fd] === _0x5a1023);
  if (_0x47448e([137, 80, 78, 71, 13, 10, 26, 10])) {
    return "image/png";
  }
  if (_0x47448e([255, 216, 255])) {
    return "image/jpeg";
  }
  if (/^GIF8[79]a/.test(_0xfceafb)) {
    return "image/gif";
  }
  if (_0x38d752(0, 2) === "BM" && uint8Array.length >= 14) {
    return "image/bmp";
  }
  if (_0x38d752(0, 4) === "RIFF") {
    const _0x9e90a2 = _0x38d752(8, 4);
    if (_0x9e90a2 === "WEBP") {
      return "image/webp";
    }
    if (_0x9e90a2 === "AVI ") {
      return "video/x-msvideo";
    }
    if (_0x9e90a2 === "WAVE") {
      return "audio/wav";
    }
  }
  if (_0x38d752(4, 4) === "ftyp" && uint8Array.length >= 16) {
    const _0x1f9e86 = _0x38d752(8, 4);
    const _0x10a85c = Math.min(new DataView(uint8Array.buffer).getUint32(0), uint8Array.length);
    const _0x538d99 = [];
    for (let _0x1b22f5 = 16; _0x1b22f5 + 4 <= _0x10a85c; _0x1b22f5 += 4) {
      _0x538d99.push(_0x38d752(_0x1b22f5, 4));
    }
    if ([_0x1f9e86, ..._0x538d99].some(_0x4b98cf => ["avif", "avis"].includes(_0x4b98cf))) {
      return "image/avif";
    }
    if (["M4A ", "M4B "].includes(_0x1f9e86)) {
      return "audio/mp4";
    }
    if (_0x1f9e86 === "qt  ") {
      return "video/quicktime";
    }
    if (/^(?:isom|iso[2-9]|mp4[12]|M4V |avc1|dash)$/.test(_0x1f9e86)) {
      if (_0x5e76e2.type.split(";")[0] === "audio/mp4") {
        return "audio/mp4";
      } else {
        return "video/mp4";
      }
    }
  }
  if (_0x47448e([26, 69, 223, 163])) {
    if (_0xfceafb.includes("webm")) {
      if (_0x5e76e2.type.startsWith("audio/")) {
        return "audio/webm";
      } else {
        return "video/webm";
      }
    }
    if (_0xfceafb.includes("matroska")) {
      return "video/x-matroska";
    }
  }
  if (_0x38d752(0, 4) === "fLaC") {
    return "audio/flac";
  }
  if (_0x38d752(0, 3) === "ID3") {
    return "audio/mpeg";
  }
  if (_0x38d752(0, 4) === "OggS") {
    return "audio/ogg";
  }
  if (uint8Array[0] === 255 && (uint8Array[1] & 246) === 240) {
    return "audio/aac";
  }
  if (uint8Array[0] === 255 && (uint8Array[1] & 224) === 224 && (uint8Array[1] & 6) !== 0) {
    return "audio/mpeg";
  }
  const _0x12ddbf = _0xfceafb.trimStart().replace(/^<\?xml\b[^?]*\?>\s*/i, "").replace(/^(?:<!--[\s\S]*?-->\s*)+/, "");
  if (/^<svg(?:\s|>)/i.test(_0x12ddbf)) {
    return "image/svg+xml";
  }
  if (/^(?:<!doctype\s+html|<html\b|<head\b|<body\b|[\[{])/i.test(_0x12ddbf)) {
    throw Object.assign(new Error("素材地址返回了网页或错误信息，请检查原始素材是否可访问"), {
      code: "ASSET_TYPE"
    });
  }
  return "";
}
