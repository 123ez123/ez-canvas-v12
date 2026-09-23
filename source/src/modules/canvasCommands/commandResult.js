export function createCanvasCommandSuccess({
  commandId: _0x360dab,
  result = null,
  message = "",
  riskLevel = "safe"
} = {}) {
  return {
    ok: true,
    commandId: String(_0x360dab || ""),
    result: result,
    message: String(message || _0x360dab || "Canvas command executed."),
    riskLevel: String(riskLevel || "safe")
  };
}
export function createCanvasCommandFailure({
  commandId: _0x106965,
  errorCode = "CANVAS_COMMAND_ERROR",
  message = "Canvas command failed.",
  details = undefined
} = {}) {
  const _0x5792e9 = {
    ok: false,
    commandId: String(_0x106965 || ""),
    errorCode: String(errorCode || "CANVAS_COMMAND_ERROR"),
    message: String(message || "Canvas command failed.")
  };
  if (details !== undefined && details !== null) {
    _0x5792e9.details = details;
  }
  return _0x5792e9;
}
export function isCanvasCommandFailure(response_3430fc) {
  return response_3430fc && typeof response_3430fc === "object" && response_3430fc.ok === false;
}