let operationSequence = 0;
export function createDiagnosticOperation({
  type: _0x41df9f,
  context = {},
  source = "renderer",
  logEvent: _0x238be6
}) {
  const _0x1cb83a = Date.now();
  const _0x6fe79e = {
    ...context,
    operationId: _0x1cb83a.toString(36) + "-" + ++operationSequence,
    startedAt: _0x1cb83a
  };
  const _0x2c8662 = (_0x20780a, error) => {
    try {
      Promise.resolve(_0x238be6?.({
        type: _0x41df9f + "." + _0x20780a,
        level: _0x20780a === "failed" ? "error" : "info",
        source: source,
        message: _0x41df9f + " " + _0x20780a,
        error: error,
        context: {
          ..._0x6fe79e,
          elapsedMs: Math.max(0, Date.now() - _0x1cb83a),
          ...(error ? {
            failure: {
              name: String(error.name || "Error"),
              message: String(error.message || error),
              code: typeof error.code === "string" || typeof error.code === "number" ? error.code : ""
            }
          } : {})
        }
      })).catch(() => {});
    } catch {}
  };
  return {
    metadata: _0x6fe79e,
    async run(_0x4f23ac) {
      _0x2c8662("started");
      try {
        const _0x21b358 = await _0x4f23ac();
        if (_0x21b358?.canceled === true || _0x21b358?.cancelled === true) {
          _0x2c8662("canceled");
        } else if (_0x21b358?.success === false || _0x21b358?.ok === false || _0x21b358?.error) {
          _0x2c8662("failed", new Error(String(_0x21b358.error || _0x21b358.message || "Operation failed")));
        } else {
          _0x2c8662("succeeded");
        }
        return _0x21b358;
      } catch (error_4e4548) {
        _0x2c8662("failed", error_4e4548);
        throw error_4e4548;
      }
    }
  };
}
