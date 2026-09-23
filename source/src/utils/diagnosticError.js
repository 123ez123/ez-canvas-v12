const MAX_ERROR_CHAIN_LENGTH = 4;
const MAX_ERROR_MESSAGE_LENGTH = 2000;
const MAX_ERROR_STACK_LENGTH = 10000;
const ERROR_METADATA_KEYS = ["type", "provider", "code", "status", "retryable"];
function boundedText(_0x150138, _0x5be576) {
  const _0x4e9339 = typeof _0x150138 === "string" ? _0x150138 : "";
  if (_0x4e9339.length > _0x5be576) {
    return _0x4e9339.slice(0, _0x5be576) + "... [truncated]";
  } else {
    return _0x4e9339;
  }
}
function serializeError(error, _0x4d5d78, _0xe9e4f3) {
  if (_0x4d5d78 >= MAX_ERROR_CHAIN_LENGTH) {
    return "[MaxDepth]";
  }
  const _0x4d5ffa = error !== null && typeof error === "object";
  if (_0x4d5ffa && _0xe9e4f3.has(error)) {
    return "[Circular]";
  }
  if (_0x4d5ffa) {
    _0xe9e4f3.add(error);
  }
  const _0x358cd5 = {
    name: boundedText(error?.name, 160) || "Error",
    message: boundedText(_0x4d5ffa ? error.message : String(error ?? ""), MAX_ERROR_MESSAGE_LENGTH),
    stack: boundedText(error?.stack, MAX_ERROR_STACK_LENGTH)
  };
  for (const _0x19637c of ERROR_METADATA_KEYS) {
    const _0x4b12ee = error?.[_0x19637c];
    if (typeof _0x4b12ee === "string") {
      _0x358cd5[_0x19637c] = boundedText(_0x4b12ee, MAX_ERROR_MESSAGE_LENGTH);
    } else if (typeof _0x4b12ee === "number" || typeof _0x4b12ee === "boolean") {
      _0x358cd5[_0x19637c] = _0x4b12ee;
    }
  }
  if (error?.cause !== undefined && error.cause !== null) {
    _0x358cd5.cause = serializeError(error.cause, _0x4d5d78 + 1, _0xe9e4f3);
  }
  if (_0x4d5ffa) {
    _0xe9e4f3.delete(error);
  }
  return _0x358cd5;
}
export function serializeDiagnosticError(_0x20acd9) {
  return serializeError(_0x20acd9, 0, new Set());
}
