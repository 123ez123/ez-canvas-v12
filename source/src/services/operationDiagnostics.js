import { logDiagnosticEvent } from "./diagnosticsService.js";
import { createDiagnosticOperation } from "../utils/diagnosticOperationRecorder.js";
const activeOperations = new Map();
export function diagnosticReference(_0x314bc6) {
  let _0x37bbe8 = 2166136261;
  for (const _0x15e235 of String(_0x314bc6 || "")) {
    _0x37bbe8 = Math.imul(_0x37bbe8 ^ _0x15e235.charCodeAt(0), 16777619);
  }
  return (_0x37bbe8 >>> 0).toString(36);
}
export function getDiagnosticOperationsSnapshot() {
  const _0x2c1560 = Date.now();
  return {
    activeCount: activeOperations.size,
    sampledCount: Math.min(20, activeOperations.size),
    active: [...activeOperations.values()].slice(0, 20).map(_0x5eca15 => ({
      ..._0x5eca15,
      elapsedMs: Math.max(0, _0x2c1560 - _0x5eca15.startedAt)
    }))
  };
}
export async function runDiagnosticOperation(_0x26f06f, _0x180176, _0x568f8d) {
  const diagnosticOperation = createDiagnosticOperation({
    type: _0x26f06f,
    context: _0x180176,
    logEvent: logDiagnosticEvent
  });
  const {
    metadata: metadata
  } = diagnosticOperation;
  const {
    operationId: operationId
  } = metadata;
  if (activeOperations.size < 200) {
    activeOperations.set(operationId, {
      type: _0x26f06f,
      ...metadata
    });
  }
  try {
    return await diagnosticOperation.run(_0x568f8d);
  } finally {
    activeOperations.delete(operationId);
  }
}
