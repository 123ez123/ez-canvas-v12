import NodePathDefault from "node:path";
import { homedir } from "node:os";
import { stat } from "node:fs/promises";
export async function findJianyingExecutable({
  platform = process.platform,
  localAppData = process.env.LOCALAPPDATA || NodePathDefault.join(homedir(), "AppData", "Local"),
  inspect = stat
} = {}) {
  if (platform !== "win32" || !NodePathDefault.isAbsolute(localAppData)) {
    return "";
  }
  const _0x344c7f = NodePathDefault.join(localAppData, "JianyingPro", "Apps", "JianyingPro.exe");
  try {
    if ((await inspect(_0x344c7f)).isFile()) {
      return _0x344c7f;
    } else {
      return "";
    }
  } catch {
    return "";
  }
}
export function createOpenJianyingOperation({
  openPath: _0x5d82f1,
  findExecutable = findJianyingExecutable
} = {}) {
  return async () => {
    try {
      const executable = await findExecutable();
      if (!executable) {
        return {
          success: false,
          error: "未找到剪映启动程序，请手动打开剪映。"
        };
      }
      const _0x1bcd3 = await _0x5d82f1(executable);
      if (_0x1bcd3) {
        throw new Error(_0x1bcd3);
      }
      return {
        success: true
      };
    } catch {
      return {
        success: false,
        error: "暂时无法自动打开剪映，请手动打开。"
      };
    }
  };
}
