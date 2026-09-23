import { readFileSync } from "node:fs";
function readJsonFileSyncSafe(_0x518a2b) {
  try {
    return JSON.parse(readFileSync(_0x518a2b, "utf8").replace(/^\uFEFF/, ""));
  } catch {
    return {};
  }
}
export function readUserSettingsFromFilesSync(_0x4b74a7 = []) {
  for (const _0x28920b of _0x4b74a7) {
    const jsonFileSyncSafe = readJsonFileSyncSafe(_0x28920b);
    if (!jsonFileSyncSafe || typeof jsonFileSyncSafe !== "object") {
      continue;
    }
    const fileSavePaths = jsonFileSyncSafe.fileSavePaths;
    const fileSavePathsMeta = jsonFileSyncSafe.fileSavePathsMeta;
    if (fileSavePaths && typeof fileSavePaths === "object" || fileSavePathsMeta && typeof fileSavePathsMeta === "object") {
      return jsonFileSyncSafe;
    }
  }
  return {};
}
