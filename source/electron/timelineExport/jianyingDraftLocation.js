import NodePathDefault from "node:path";
import { homedir } from "node:os";
import { constants } from "node:fs";
import { access, readFile, stat } from "node:fs/promises";
export function readJianyingDraftPathSetting(_0x2cec4d) {
  let _0x8f4e48 = "";
  for (const _0x481f04 of _0x2cec4d.split(/\r?\n/)) {
    const _0x55b01d = _0x481f04.trim();
    if (_0x55b01d.startsWith("[")) {
      _0x8f4e48 = _0x55b01d;
    }
    if (_0x8f4e48 !== "[General]") {
      continue;
    }
    const _0x548ef8 = /^currentCustomDraftPath\s*=(.*)$/.exec(_0x55b01d);
    if (!_0x548ef8) {
      continue;
    }
    return _0x548ef8[1].trim().replace(/^"(.*)"$/, "$1").replace(/\\(\\|x[0-9a-fA-F]{1,4})/g, (_0xa0c6c3, _0x196ec8) => _0x196ec8 === "\\" ? "\\" : String.fromCharCode(parseInt(_0x196ec8.slice(1), 16)));
  }
  return "";
}
export async function findJianyingDraftDirectory({
  platform = process.platform,
  localAppData = process.env.LOCALAPPDATA || NodePathDefault.join(homedir(), "AppData", "Local"),
  read = readFile,
  inspect = stat,
  checkAccess = access
} = {}) {
  if (platform !== "win32" || !NodePathDefault.isAbsolute(localAppData)) {
    return "";
  }
  const _0x2f3f08 = NodePathDefault.join(localAppData, "JianyingPro", "User Data");
  const _0x1f14b0 = NodePathDefault.join(_0x2f3f08, "Config", "globalSetting");
  let _0x47a649 = "";
  try {
    if ((await inspect(_0x1f14b0)).size > 1048576) {
      return "";
    }
    _0x47a649 = readJianyingDraftPathSetting(await read(_0x1f14b0, "utf8"));
  } catch (error_1bb02d) {
    if (error_1bb02d.code !== "ENOENT") {
      return "";
    }
  }
  const _0x417c39 = _0x47a649 || NodePathDefault.join(_0x2f3f08, "Projects", "com.lveditor.draft");
  if (!NodePathDefault.isAbsolute(_0x417c39)) {
    return "";
  }
  try {
    if (!(await inspect(_0x417c39)).isDirectory()) {
      return "";
    }
    await checkAccess(_0x417c39, constants.W_OK);
    return NodePathDefault.resolve(_0x417c39);
  } catch {
    return "";
  }
}
