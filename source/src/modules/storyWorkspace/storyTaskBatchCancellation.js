function normalizeBatchId(_0x2f8418) {
  return String(_0x2f8418 || "").trim();
}
export function createStoryTaskBatchCancellationRegistry() {
  const set = new Set();
  return {
    request(_0x1b5d7d) {
      const batchId = normalizeBatchId(_0x1b5d7d);
      if (!batchId) {
        return false;
      }
      set.add(batchId);
      return true;
    },
    isRequested(_0x59fb24) {
      const batchId = normalizeBatchId(_0x59fb24);
      return Boolean(batchId && set.has(batchId));
    },
    clear(_0x2570a5) {
      const batchId = normalizeBatchId(_0x2570a5);
      return Boolean(batchId && set.delete(batchId));
    }
  };
}
