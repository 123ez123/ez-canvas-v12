import NodePathDefault from "node:path";
export const FUNASR_MODEL_DIR_NAME = "funasr";
function normalizePathText(_0x2c7fab) {
  return String(_0x2c7fab || "").trim();
}
function pathBasenameEquals(_0x23c6b4, _0x258d24) {
  return NodePathDefault.basename(NodePathDefault.resolve(_0x23c6b4)).toLowerCase() === String(_0x258d24).toLowerCase();
}
function sameResolvedPath(_0x1c4488, _0x4b602b) {
  return NodePathDefault.resolve(_0x1c4488) === NodePathDefault.resolve(_0x4b602b);
}
export function inferFileSaveRootDirFromManagedPaths(_0x406d89 = {}) {
  const _0x5b8165 = [[_0x406d89.canvasDir, "projects"], [_0x406d89.dataDir, "data"], [_0x406d89.outputDir, "output"]].map(([_0x3b46f4, _0x9ed150]) => [normalizePathText(_0x3b46f4), _0x9ed150]).filter(([_0x2efa78]) => !!_0x2efa78);
  const _0x54d46e = _0x5b8165.filter(([_0x4fa672, _0x3c1bc8]) => pathBasenameEquals(_0x4fa672, _0x3c1bc8)).map(([_0x51a1af]) => NodePathDefault.dirname(NodePathDefault.resolve(_0x51a1af)));
  if (_0x54d46e.length >= 2) {
    const _0x17621b = _0x54d46e[0];
    if (_0x54d46e.every(_0x110952 => sameResolvedPath(_0x110952, _0x17621b))) {
      return _0x17621b;
    }
  }
  const pathText = normalizePathText(_0x406d89.dataDir);
  if (pathText && pathBasenameEquals(pathText, "data")) {
    return NodePathDefault.dirname(NodePathDefault.resolve(pathText));
  }
  const pathText2 = normalizePathText(_0x406d89.outputDir);
  if (pathText2 && pathBasenameEquals(pathText2, "output")) {
    return NodePathDefault.dirname(NodePathDefault.resolve(pathText2));
  }
  const pathText3 = normalizePathText(_0x406d89.canvasDir);
  if (pathText3 && pathBasenameEquals(pathText3, "projects")) {
    return NodePathDefault.dirname(NodePathDefault.resolve(pathText3));
  }
  return "";
}
export function resolveFunasrModelRootDir(_0x2ba0b6 = {}, {
  fallbackDataDir = ""
} = {}) {
  const pathText = normalizePathText(_0x2ba0b6?.fileSavePathsMeta?.rootDir);
  const pathText2 = pathText || inferFileSaveRootDirFromManagedPaths(_0x2ba0b6?.fileSavePaths || {}) || normalizePathText(fallbackDataDir);
  if (pathText2) {
    return NodePathDefault.join(NodePathDefault.resolve(pathText2), FUNASR_MODEL_DIR_NAME);
  } else {
    return "";
  }
}
