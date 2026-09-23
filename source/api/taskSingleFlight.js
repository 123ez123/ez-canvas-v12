const _inflightTasks = new Map();
function normalizeKeyPart(_0x370e8d) {
  return String(_0x370e8d || "").trim();
}
export function buildTaskSingleFlightKey({
  provider: _0x2949fe,
  kind: _0x1341a0,
  taskId: _0x2d8f5d,
  submitId: _0x1ad3fd,
  id: _0x376f33
} = {}) {
  const keyPart = normalizeKeyPart(_0x2949fe);
  const keyPart2 = normalizeKeyPart(_0x1341a0);
  const keyPart3 = normalizeKeyPart(_0x2d8f5d || _0x1ad3fd || _0x376f33);
  if (!keyPart || !keyPart2 || !keyPart3) {
    return "";
  }
  return keyPart + ":" + keyPart2 + ":" + keyPart3;
}
export function runTaskSingleFlight(_0x21c049, _0x4ec2f9) {
  if (typeof _0x4ec2f9 !== "function") {
    return Promise.reject(new TypeError("task single-flight factory must be a function"));
  }
  const taskSingleFlightKey = buildTaskSingleFlightKey(_0x21c049);
  if (!taskSingleFlightKey) {
    return Promise.resolve().then(() => _0x4ec2f9());
  }
  const _0x32ba59 = _inflightTasks.get(taskSingleFlightKey);
  if (_0x32ba59) {
    return _0x32ba59;
  }
  const _0x24f3d2 = Promise.resolve().then(_0x4ec2f9);
  _inflightTasks.set(taskSingleFlightKey, _0x24f3d2);
  _0x24f3d2.finally(() => {
    if (_inflightTasks.get(taskSingleFlightKey) === _0x24f3d2) {
      _inflightTasks.delete(taskSingleFlightKey);
    }
  }).catch(() => {});
  return _0x24f3d2;
}
export function __clearTaskSingleFlightForTest() {
  _inflightTasks.clear();
}
