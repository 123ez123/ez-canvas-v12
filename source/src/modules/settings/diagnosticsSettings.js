import { canUseDiagnostics, createDiagnosticsPackage, openDiagnosticsLogsFolder, logDiagnosticEvent, logPerformanceSnapshot } from "../../services/diagnosticsService.js";
import { createAiDiagnosticsReport } from "../../services/aiDiagnosticsReport.js";
import { t } from "../../i18n/index.js";
function diagnosticsText(_0x144704, _0x5b5cfa = {}) {
  return t("settings.fileSave.diagnostics." + _0x144704, _0x5b5cfa);
}
function setButtonBusy(_0x15349c, _0x33f40e, _0x18cb64) {
  if (!_0x15349c) {
    return;
  }
  _0x15349c.disabled = Boolean(_0x33f40e);
  if (_0x18cb64) {
    _0x15349c.textContent = _0x18cb64;
  }
}
export function initDiagnosticsSettings({
  graphStore = null
} = {}) {
  const elementById = document.getElementById("diagnosticsSettingsCard");
  const elementById2 = document.getElementById("btnCreateDiagnosticsPackage");
  const elementById3 = document.getElementById("btnOpenDiagnosticsLogs");
  const elementById4 = document.getElementById("diagnosticsStatusText");
  if (!elementById || !elementById2 || !elementById3) {
    return;
  }
  const canUseDiagnostics2 = canUseDiagnostics();
  elementById.hidden = !canUseDiagnostics2;
  if (!canUseDiagnostics2) {
    return;
  }
  elementById2.addEventListener("click", async () => {
    setButtonBusy(elementById2, true, diagnosticsText("creating"));
    if (elementById4) {
      elementById4.textContent = diagnosticsText("collecting");
      elementById4.classList.remove("is-error");
    }
    try {
      const aiDiagnosticsReport = createAiDiagnosticsReport({
        graphStore: graphStore,
        reason: "settings_diagnostics_package"
      });
      await logDiagnosticEvent({
        type: "ai_diagnostics.report",
        level: "info",
        source: "renderer",
        message: "AI-readable diagnostics report captured",
        context: {
          sampledNodes: aiDiagnosticsReport.coverage?.sampledNodes || 0,
          findingCount: aiDiagnosticsReport.aiAnalysis?.findings?.length || 0
        }
      });
      await logPerformanceSnapshot("diagnostics_package");
      const diagnosticsPackage = await createDiagnosticsPackage({
        aiAnalysisReport: aiDiagnosticsReport
      });
      if (diagnosticsPackage?.canceled) {
        if (elementById4) {
          elementById4.textContent = "";
        }
        return;
      }
      if (elementById4) {
        elementById4.textContent = diagnosticsPackage?.filename ? diagnosticsText("createdWithFile", {
          filename: diagnosticsPackage.filename
        }) : diagnosticsText("created");
      }
      window.showToast?.(diagnosticsText("created"), "success");
    } catch (error_a42829) {
      const message = error_a42829?.message || diagnosticsText("createFailed");
      await logDiagnosticEvent({
        type: "diagnostics.ui_create_failed",
        level: "error",
        source: "renderer",
        message: message,
        error: error_a42829
      });
      if (elementById4) {
        elementById4.textContent = message;
        elementById4.classList.add("is-error");
      }
      window.showToast?.(message, "error");
    } finally {
      setButtonBusy(elementById2, false, diagnosticsText("create"));
    }
  });
  elementById3.addEventListener("click", async () => {
    try {
      await openDiagnosticsLogsFolder();
    } catch (error_56c973) {
      await logDiagnosticEvent({
        type: "diagnostics.ui_open_logs_failed",
        level: "error",
        source: "renderer",
        message: error_56c973?.message || diagnosticsText("openLogsFailed"),
        error: error_56c973
      });
      window.showToast?.(error_56c973?.message || diagnosticsText("openLogsFailed"), "error");
    }
  });
}
