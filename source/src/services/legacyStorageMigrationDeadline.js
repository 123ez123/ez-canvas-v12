export const LEGACY_STORAGE_MIGRATION_TIMEOUT_MS = 20000;
export function createMigrationDeadline(_0x38d40b = LEGACY_STORAGE_MIGRATION_TIMEOUT_MS) {
  const abortController = new AbortController();
  const _0x42e8e3 = Object.assign(new Error("Legacy storage migration timed out"), {
    code: "LEGACY_STORAGE_MIGRATION_TIMEOUT"
  });
  const _0x9a087b = setTimeout(() => abortController.abort(_0x42e8e3), Math.max(1, _0x38d40b));
  const {
    signal: signal
  } = abortController;
  return {
    signal: signal,
    dispose: () => clearTimeout(_0x9a087b),
    wait(_0x528114) {
      signal.throwIfAborted();
      return new Promise((_0x304feb, _0x38f213) => {
        const _0x1b9383 = () => _0x38f213(signal.reason);
        signal.addEventListener("abort", _0x1b9383, {
          once: true
        });
        Promise.resolve().then(() => {
          signal.throwIfAborted();
          return _0x528114();
        }).then(_0x304feb, _0x38f213).finally(() => signal.removeEventListener("abort", _0x1b9383));
      });
    }
  };
}
