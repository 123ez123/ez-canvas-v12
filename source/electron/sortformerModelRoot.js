import NodePathDefault from "node:path";
import { inferFileSaveRootDirFromManagedPaths } from "./funasrModelRoot.js";
export const SORTFORMER_MODEL_DIR_NAME = "sortformer";
function normalizePathText(_0x560de8) {
  return String(_0x560de8 || "").trim();
}
export function resolveSortformerModelRootDir(_0x21df1f = {}, {
  fallbackDataDir = ""
} = {}) {
  const pathText = normalizePathText(_0x21df1f?.fileSavePathsMeta?.rootDir);
  const pathText2 = pathText || inferFileSaveRootDirFromManagedPaths(_0x21df1f?.fileSavePaths || {}) || normalizePathText(fallbackDataDir);
  if (pathText2) {
    return NodePathDefault.join(NodePathDefault.resolve(pathText2), SORTFORMER_MODEL_DIR_NAME);
  } else {
    return "";
  }
}
