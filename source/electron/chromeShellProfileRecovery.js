import { existsSync, renameSync } from "node:fs";
import NodePathDefault from "node:path";
const CHROME_SHELL_RENDERER_READY_TIMEOUT = "CHROME_SHELL_RENDERER_READY_TIMEOUT";
const DEFAULT_MAX_RECOVERY_ATTEMPTS = 1;
const PROFILE_DIR_PATTERN = /^(chrome|chromium|edge)-shell-profile$/i;
const RENAME_RETRY_DELAYS_MS = [200, 400, 800, 1200, 1400];
const RETRYABLE_RENAME_CODES = new Set(["EPERM", "EACCES", "EBUSY"]);
function createProfileRecoveryError(_0xab19c8, _0x555da3, _0x58f8c8 = null) {
  const error = new Error(_0xab19c8, _0x58f8c8 ? {
    cause: _0x58f8c8
  } : undefined);
  error.code = _0x555da3;
  return error;
}
function formatRecoveryTimestamp(_0x10356c) {
  const _0xeed713 = _0x10356c instanceof Date ? _0x10356c : new Date(_0x10356c);
  if (!Number.isFinite(_0xeed713.getTime())) {
    throw createProfileRecoveryError("Chrome shell profile recovery timestamp is invalid", "CHROME_SHELL_PROFILE_RECOVERY_TIMESTAMP_INVALID");
  }
  return _0xeed713.toISOString().replace(/[-:]/g, "").replace("T", "-").slice(0, 15);
}
function resolveRecoveryPaths({
  sessionDataRoot: _0x5db493,
  profileDir: _0x5594ef
} = {}) {
  const _0x81dc99 = NodePathDefault.resolve(String(_0x5db493 || ""));
  const _0x1ef249 = NodePathDefault.resolve(String(_0x5594ef || ""));
  if (!String(_0x5db493 || "").trim() || !String(_0x5594ef || "").trim() || NodePathDefault.dirname(_0x1ef249) !== _0x81dc99 || !PROFILE_DIR_PATTERN.test(NodePathDefault.basename(_0x1ef249))) {
    throw createProfileRecoveryError("Chrome shell profile recovery path is outside sessionData", "CHROME_SHELL_PROFILE_RECOVERY_PATH_INVALID");
  }
  return {
    profileDir: _0x1ef249,
    sessionDataRoot: _0x81dc99
  };
}
function resolveAvailableBackupDir({
  profileDir: _0x221586,
  exists: _0x1a8ab2,
  now: _0x2fb195
} = {}) {
  const recoveryTimestamp = formatRecoveryTimestamp(_0x2fb195());
  const _0x328ffd = _0x221586 + ".recovery-" + recoveryTimestamp;
  if (!_0x1a8ab2(_0x328ffd)) {
    return _0x328ffd;
  }
  for (let _0x19b9c8 = 1; _0x19b9c8 <= 999; _0x19b9c8 += 1) {
    const _0x4a39af = _0x328ffd + "-" + _0x19b9c8;
    if (!_0x1a8ab2(_0x4a39af)) {
      return _0x4a39af;
    }
  }
  throw createProfileRecoveryError("Chrome shell profile recovery backup name is unavailable", "CHROME_SHELL_PROFILE_RECOVERY_BACKUP_UNAVAILABLE");
}
export function createChromeShellProfileRecovery({
  sessionDataRoot: _0x1644b3,
  profileDir: _0x177a77,
  exists = existsSync,
  rename = renameSync,
  now = () => new Date(),
  delay = _0x53bcfe => new Promise(_0xa453e6 => setTimeout(_0xa453e6, _0x53bcfe))
} = {}) {
  const recoveryPaths = resolveRecoveryPaths({
    sessionDataRoot: _0x1644b3,
    profileDir: _0x177a77
  });
  function _0x4ea552() {
    if (!exists(recoveryPaths.profileDir)) {
      throw createProfileRecoveryError("Chrome shell profile recovery source is missing", "CHROME_SHELL_PROFILE_RECOVERY_SOURCE_MISSING");
    }
    const availableBackupDir = resolveAvailableBackupDir({
      profileDir: recoveryPaths.profileDir,
      exists: exists,
      now: now
    });
    try {
      rename(recoveryPaths.profileDir, availableBackupDir);
    } catch (error_2ff0dd) {
      throw createProfileRecoveryError("Chrome shell profile could not be backed up for recovery", "CHROME_SHELL_PROFILE_RECOVERY_RENAME_FAILED", error_2ff0dd);
    }
    return {
      rotated: true,
      profileDir: recoveryPaths.profileDir,
      backupDir: availableBackupDir
    };
  }
  async function _0x450295() {
    for (let _0x38209b = 0;; _0x38209b += 1) {
      try {
        return {
          ..._0x4ea552(),
          renameAttempts: _0x38209b + 1
        };
      } catch (error_4d722c) {
        error_4d722c.renameAttempts = _0x38209b + 1;
        if (error_4d722c.code !== "CHROME_SHELL_PROFILE_RECOVERY_RENAME_FAILED" || !RETRYABLE_RENAME_CODES.has(error_4d722c.cause?.code) || _0x38209b >= RENAME_RETRY_DELAYS_MS.length) {
          throw error_4d722c;
        }
        await delay(RENAME_RETRY_DELAYS_MS[_0x38209b]);
      }
    }
  }
  return {
    rotate: _0x4ea552,
    rotateWhenReleased: _0x450295
  };
}
function isRendererReadyTimeout(_0x1f52f1) {
  return _0x1f52f1?.code === CHROME_SHELL_RENDERER_READY_TIMEOUT;
}
export async function runChromeShellStartupWithProfileRecovery({
  startAttempt: _0x22702f,
  rotateProfile: _0x33517c,
  maxRecoveryAttempts = DEFAULT_MAX_RECOVERY_ATTEMPTS,
  logEvent = null
} = {}) {
  if (typeof _0x22702f !== "function") {
    throw new TypeError("Chrome shell startup attempt factory is required");
  }
  if (typeof _0x33517c !== "function") {
    throw new TypeError("Chrome shell profile recovery operation is required");
  }
  const _0x58d23a = Math.max(0, Math.min(1, Math.trunc(Number(maxRecoveryAttempts) || 0)));
  let _0x50fab9 = 0;
  let _0x52bf6d = "";
  while (true) {
    try {
      const _0x4dd1eb = await _0x22702f({
        attemptNumber: _0x50fab9 + 1,
        recoveryCount: _0x50fab9
      });
      if (_0x50fab9 > 0) {
        logEvent?.({
          type: "chrome_shell.profile_recovery_succeeded",
          level: "info",
          source: "main",
          message: "Chrome shell started with a recovered browser profile",
          context: {
            recoveryCount: _0x50fab9,
            backupName: NodePathDefault.basename(_0x52bf6d)
          }
        });
      }
      return {
        runtime: _0x4dd1eb,
        profileRecovery: {
          recovered: _0x50fab9 > 0,
          recoveryCount: _0x50fab9,
          backupDir: _0x52bf6d
        }
      };
    } catch (error_897a1a) {
      if (!isRendererReadyTimeout(error_897a1a) || _0x50fab9 >= _0x58d23a) {
        if (_0x50fab9 > 0) {
          logEvent?.({
            type: "chrome_shell.profile_recovery_failed",
            level: "error",
            source: "main",
            message: "Chrome shell still failed after browser profile recovery",
            error: error_897a1a,
            context: {
              recoveryCount: _0x50fab9
            }
          });
        }
        throw error_897a1a;
      }
      logEvent?.({
        type: "chrome_shell.profile_recovery_started",
        level: "warn",
        source: "main",
        message: "Chrome shell renderer timed out; browser profile recovery started",
        error: error_897a1a,
        context: {
          recoveryCount: _0x50fab9
        }
      });
      let _0x38bbc7;
      try {
        _0x38bbc7 = await _0x33517c({
          error: error_897a1a,
          recoveryCount: _0x50fab9
        });
      } catch (error_2232a6) {
        error_897a1a.profileRecoveryError = error_2232a6;
        logEvent?.({
          type: "chrome_shell.profile_recovery_failed",
          level: "error",
          source: "main",
          message: "Chrome shell browser profile could not be backed up",
          error: error_2232a6,
          context: {
            recoveryCount: _0x50fab9,
            renameAttempts: error_2232a6.renameAttempts || 1,
            filesystemCode: error_2232a6.cause?.code || ""
          }
        });
        throw error_897a1a;
      }
      if (_0x38bbc7?.rotated !== true) {
        const profileRecoveryError = createProfileRecoveryError("Chrome shell browser profile recovery did not rotate the profile", "CHROME_SHELL_PROFILE_RECOVERY_NOT_ROTATED");
        error_897a1a.profileRecoveryError = profileRecoveryError;
        throw error_897a1a;
      }
      _0x50fab9 += 1;
      _0x52bf6d = String(_0x38bbc7.backupDir || "");
      logEvent?.({
        type: "chrome_shell.profile_rotated",
        level: "warn",
        source: "main",
        message: "Chrome shell browser profile was backed up before retry",
        context: {
          recoveryCount: _0x50fab9,
          backupName: NodePathDefault.basename(_0x52bf6d),
          renameAttempts: _0x38bbc7.renameAttempts || 1
        }
      });
    }
  }
}
export const __chromeShellProfileRecoveryForTest = {
  CHROME_SHELL_RENDERER_READY_TIMEOUT: CHROME_SHELL_RENDERER_READY_TIMEOUT,
  DEFAULT_MAX_RECOVERY_ATTEMPTS: DEFAULT_MAX_RECOVERY_ATTEMPTS,
  formatRecoveryTimestamp: formatRecoveryTimestamp,
  resolveRecoveryPaths: resolveRecoveryPaths
};
