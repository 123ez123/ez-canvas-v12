export async function encodeTextMediaInputs(_0x3721dc, _0x5ed506, _0x48747e) {
  const _0xa8600b = [];
  for (const _0x3b3a72 of _0x3721dc) {
    if (new RegExp("^data:" + _0x5ed506 + "/[^;]+;base64,", "i").test(_0x3b3a72)) {
      _0xa8600b.push(_0x3b3a72);
      continue;
    }
    const response_3405b5 = await _0x48747e(_0x3b3a72);
    let _0x32359a = String(response_3405b5.type || "").split(";", 1)[0].toLowerCase();
    if (!_0x32359a || _0x32359a === "application/octet-stream") {
      const _0x5da421 = String(_0x3b3a72).split(/[?#]/, 1)[0].split(".").pop().toLowerCase();
      _0x32359a = {
        png: "image/png",
        jpg: "image/jpeg",
        jpeg: "image/jpeg",
        webp: "image/webp",
        gif: "image/gif",
        bmp: "image/bmp",
        heic: "image/heic",
        heif: "image/heif",
        mp4: "video/mp4",
        webm: "video/webm",
        mov: "video/quicktime",
        mpeg: "video/mpeg",
        mpg: "video/mpeg",
        avi: "video/avi",
        "3gp": "video/3gpp"
      }[_0x5da421] || "";
    }
    if (!response_3405b5.size || !_0x32359a.startsWith(_0x5ed506 + "/")) {
      throw new Error("Invalid " + _0x5ed506 + " input: missing media content or MIME type");
    }
    const uint8Array = new Uint8Array(await response_3405b5.arrayBuffer());
    const _0x49143b = [];
    for (let _0x3187e3 = 0; _0x3187e3 < uint8Array.length; _0x3187e3 += 32768) {
      _0x49143b.push(String.fromCharCode(...uint8Array.subarray(_0x3187e3, _0x3187e3 + 32768)));
    }
    _0xa8600b.push("data:" + _0x32359a + ";base64," + btoa(_0x49143b.join("")));
  }
  return _0xa8600b;
}
