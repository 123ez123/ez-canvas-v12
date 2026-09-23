function normalizeGeminiPart(_0xe4436e) {
  if (!_0xe4436e || typeof _0xe4436e !== "object") {
    return null;
  }
  if (typeof _0xe4436e.text === "string") {
    return {
      text: _0xe4436e.text
    };
  }
  const inline_data = _0xe4436e.inline_data || _0xe4436e.inlineData;
  if (inline_data && typeof inline_data === "object" && inline_data.data && (inline_data.mime_type || inline_data.mimeType)) {
    return {
      inline_data: {
        mime_type: inline_data.mime_type || inline_data.mimeType,
        data: inline_data.data
      }
    };
  }
  const file_data = _0xe4436e.file_data || _0xe4436e.fileData;
  if (file_data && typeof file_data === "object" && file_data.file_uri && file_data.mime_type) {
    return {
      file_data: {
        file_uri: file_data.file_uri,
        mime_type: file_data.mime_type
      }
    };
  }
  return null;
}
export function buildGenerateContentBody(_0x2a1b28, _0x2da483) {
  const _0x24ee0e = Array.isArray(_0x2a1b28) ? _0x2a1b28.map(normalizeGeminiPart).filter(Boolean) : [{
    text: String(_0x2a1b28 || "")
  }];
  const _0x3227ec = {
    contents: [{
      role: "user",
      parts: _0x24ee0e.length > 0 ? _0x24ee0e : [{
        text: ""
      }]
    }]
  };
  const _0x3eb6a9 = _0x2da483 || "You are a helpful assistant.";
  if (_0x3eb6a9) {
    _0x3227ec.system_instruction = {
      parts: [{
        text: _0x3eb6a9
      }]
    };
  }
  return _0x3227ec;
}
