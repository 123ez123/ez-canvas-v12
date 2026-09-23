import { desktopBridge } from "../services/desktopBridge.js";
import { openExternalLink } from "../services/externalLinkService.js";
import { dispatchCompletionClick } from "../services/completionNotificationService.js";
import { getProviderTaskConsoleUrl } from "../config/providerTaskConsole.js";
import { cancelDreaminaVideoQueueTask } from "../../api/dreaminaGenApi.js";
import { ACTIVE_TASK_STATUSES } from "./taskCenterModel.js";
export async function executeTaskCenterAction(_0x3c6020, _0x561e97, response_112cbb, _0x5376af, _0x155bd8) {
  if (_0x561e97 === "locate") {
    if (response_112cbb?.navigation) {
      dispatchCompletionClick(response_112cbb.navigation);
    }
    return;
  }
  if (_0x561e97 === "api-console") {
    const providerTaskConsoleUrl = getProviderTaskConsoleUrl(response_112cbb);
    if (providerTaskConsoleUrl) {
      const _0x5146f5 = await openExternalLink(providerTaskConsoleUrl, {
        label: _0x155bd8("actions.apiConsole")
      });
      if (_0x5146f5?.ok === false || _0x5146f5?.success === false) {
        throw new Error(_0x5146f5.error || _0x155bd8("actionFailed"));
      }
    }
    return;
  }
  if (_0x561e97 === "reveal") {
    if (_0x5376af && desktopBridge.shell.canShowItemInFolder()) {
      await desktopBridge.shell.showItemInFolder({
        localPath: _0x5376af
      });
    }
    return;
  }
  if (_0x561e97 === "copy-error" || _0x561e97 === "copy-task-id") {
    const _0x30c998 = _0x561e97 === "copy-error" ? response_112cbb?.error : response_112cbb?.remoteTaskId;
    if (!_0x30c998) {
      return;
    }
    if (desktopBridge.clipboard.canUseText()) {
      await desktopBridge.clipboard.writeText({
        text: _0x30c998
      });
    } else if (globalThis.navigator?.clipboard?.writeText) {
      await navigator.clipboard.writeText(_0x30c998);
    } else {
      throw new Error(_0x155bd8("copyFailed"));
    }
    globalThis.window?.showToast?.(_0x155bd8(_0x561e97 === "copy-error" ? "copySuccess" : "copyTaskIdSuccess"), "success");
    return;
  }
  if (_0x561e97 !== "cancel" || !response_112cbb?.cancellable || !ACTIVE_TASK_STATUSES.has(response_112cbb.status)) {
    return;
  }
  let _0x9d8026;
  if (response_112cbb.source === "generation" && response_112cbb.kind === "dreaminaVideo") {
    _0x9d8026 = await cancelDreaminaVideoQueueTask(response_112cbb.taskId);
  } else if (response_112cbb.source === "generation") {
    _0x9d8026 = await _0x3c6020.generationCancelTask(response_112cbb.nodeId, {
      store: _0x3c6020.generationStore,
      taskCenterTaskId: response_112cbb.taskId,
      cancellable: true,
      abortLocal: true,
      taskId: response_112cbb.remoteTaskId
    });
  } else {
    _0x9d8026 = await desktopBridge.mediaTask.cancel({
      taskId: response_112cbb.taskId
    });
  }
  if (_0x9d8026?.ok === false || _0x9d8026?.success === false) {
    throw new Error(_0x9d8026.reason || _0x155bd8("cancelFailed"));
  }
  const response_48ce7f = _0x3c6020.tasks.get(response_112cbb.taskId);
  if (response_48ce7f && ACTIVE_TASK_STATUSES.has(response_48ce7f.status)) {
    _0x3c6020.upsertTask({
      ...response_48ce7f,
      status: "cancelled",
      progress: null,
      error: "",
      message: _0x155bd8("cancelledMessage"),
      finishedAt: Date.now()
    });
  }
}
