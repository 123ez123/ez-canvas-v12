import { generateId } from "../core/math.js";
import * as Project from "./project.js";
import { getProjects, createProject, deleteProject } from "../../api/legacyProjectsApi.js";
import { getLocale, t } from "../i18n/index.js";
function projectManagerText(_0x56972a, _0x120939 = {}) {
  return t("projectManager." + _0x56972a, _0x120939);
}
const projectGallery = document.getElementById("projectGallery");
const projectGrid = document.getElementById("projectGrid");
const ProjectManager = {
  setProjectOperations(_0x356161) {
    this._projectOperations = _0x356161;
  },
  async getProjects() {
    return await getProjects();
  },
  async createProject(_0x3ef422) {
    if (!_0x3ef422) {
      const date = new Date();
      _0x3ef422 = projectManagerText("defaultProjectName", {
        date: date.toLocaleString(getLocale())
      });
    }
    const id = generateId("proj");
    return await createProject(id, _0x3ef422);
  },
  async loadProject(_0x210100, _0x11d5fe) {
    try {
      if (!this._projectOperations) {
        throw new Error("Canvas project operations are unavailable");
      }
      const _0x3be205 = await this._projectOperations.openProject(_0x210100, _0x11d5fe);
      if (!_0x3be205) {
        return false;
      }
      if (projectGallery) {
        projectGallery.classList.add("hidden");
      }
      document.body.classList.remove("in-gallery");
      localStorage.setItem("tapnow_last_project_v2", _0x210100);
      return true;
    } catch (error_549a65) {
      console.error("Failed to load project:", error_549a65);
      alert(projectManagerText("loadFailed"));
    }
  },
  async saveCurrentProject() {
    if (window.CanvasTabManager) {
      const CanvasTabManager = window.CanvasTabManager;
      const _activeId = CanvasTabManager.getActiveCanvasId?.() || CanvasTabManager._activeId || "";
      const _0x5a25cd = CanvasTabManager.getCanvasProjectContext?.(_activeId) || {
        projectId: window.currentProjectId || "",
        projectName: window.currentProjectId || ""
      };
      if (!_activeId || !_0x5a25cd.projectId) {
        return;
      }
      const multiDataSnapshot = CanvasTabManager.getMultiDataSnapshot({
        sanitizeForPersistence: true
      });
      const _0x3ef7d5 = multiDataSnapshot.canvases?.find(_0x1c488d => _0x1c488d?.id === _activeId);
      if (!_0x3ef7d5) {
        return;
      }
      const _0x49ccb3 = {
        canvases: [_0x3ef7d5],
        activeCanvasId: _activeId
      };
      const _0x128eaf = CanvasTabManager.captureCanvasSaveCheckpoint?.(_activeId);
      const _0x19674b = await Project.saveProject(_0x5a25cd.projectId, _0x49ccb3);
      if (_0x19674b?.success) {
        CanvasTabManager.setCanvasProjectContext?.(_activeId, {
          ..._0x5a25cd,
          projectId: _0x19674b.projectId || String(_0x19674b.filename || _0x5a25cd.projectId).replace(/\.(?:aicanvas|aicproj|json)$/i, ""),
          filename: _0x19674b.filename || _0x5a25cd.filename || "",
          isTemporary: false
        });
        CanvasTabManager.markCanvasClean?.(_activeId, {
          checkpoint: _0x128eaf
        });
      }
    }
  },
  showConfirm(_0x136da9, _0x3fe1dc, _0x11979d) {
    const element = document.createElement("div");
    element.className = "custom-confirm-overlay";
    const element2 = document.createElement("div");
    element2.className = "custom-confirm-box";
    const element3 = document.createElement("div");
    element3.className = "confirm-title";
    element3.textContent = _0x136da9;
    const element4 = document.createElement("div");
    element4.className = "confirm-msg";
    element4.textContent = _0x3fe1dc;
    const element5 = document.createElement("div");
    element5.className = "confirm-btns";
    const element6 = document.createElement("button");
    element6.type = "button";
    element6.className = "confirm-btn confirm-cancel";
    element6.textContent = projectManagerText("confirm.cancel");
    const element7 = document.createElement("button");
    element7.type = "button";
    element7.className = "confirm-btn confirm-ok";
    element7.textContent = projectManagerText("confirm.deleteConfirm");
    element5.appendChild(element6);
    element5.appendChild(element7);
    element2.appendChild(element3);
    element2.appendChild(element4);
    element2.appendChild(element5);
    element.appendChild(element2);
    document.body.appendChild(element);
    const _0x2c7ebe = () => element.remove();
    element6.onclick = _0x2c7ebe;
    element7.onclick = () => {
      _0x11979d();
      _0x2c7ebe();
    };
    element.onclick = _0x1a7244 => {
      if (_0x1a7244.target === element) {
        _0x2c7ebe();
      }
    };
  },
  async deleteProject(_0x377954) {
    this.showConfirm(projectManagerText("deleteConfirm.title"), projectManagerText("deleteConfirm.message"), async () => {
      try {
        await deleteProject(_0x377954);
        if (window.currentProjectId === _0x377954) {
          this.showGallery();
        } else {
          this.renderGallery();
        }
      } catch (error_3ee7bf) {
        console.error("Failed to delete project:", error_3ee7bf);
      }
    });
  },
  showGallery() {
    window.currentProjectId = null;
    if (projectGallery) {
      projectGallery.classList.remove("hidden");
    }
    document.body.classList.add("in-gallery");
    this.renderGallery();
  },
  async renderGallery() {
    if (!projectGrid) {
      return;
    }
    const projects = await this.getProjects();
    projectGrid.replaceChildren();
    const element = document.createElement("div");
    element.className = "project-card new-project-card";
    const _0x14b3be = "http://www.w3.org/2000/svg";
    const element2 = document.createElement("div");
    element2.className = "pc-preview new-project-preview";
    const elementNS = document.createElementNS(_0x14b3be, "svg");
    elementNS.setAttribute("width", "32");
    elementNS.setAttribute("height", "32");
    elementNS.setAttribute("viewBox", "0 0 24 24");
    elementNS.setAttribute("fill", "none");
    elementNS.setAttribute("stroke", "currentColor");
    elementNS.setAttribute("stroke-width", "1.5");
    const elementNS2 = document.createElementNS(_0x14b3be, "line");
    elementNS2.setAttribute("x1", "12");
    elementNS2.setAttribute("y1", "5");
    elementNS2.setAttribute("x2", "12");
    elementNS2.setAttribute("y2", "19");
    const elementNS3 = document.createElementNS(_0x14b3be, "line");
    elementNS3.setAttribute("x1", "5");
    elementNS3.setAttribute("y1", "12");
    elementNS3.setAttribute("x2", "19");
    elementNS3.setAttribute("y2", "12");
    elementNS.appendChild(elementNS2);
    elementNS.appendChild(elementNS3);
    element2.appendChild(elementNS);
    const element3 = document.createElement("div");
    element3.className = "pc-info";
    const element4 = document.createElement("div");
    element4.className = "pc-title";
    element4.textContent = projectManagerText("newProject");
    element3.appendChild(element4);
    element.appendChild(element2);
    element.appendChild(element3);
    window.showGlobalLoading = function (_0x442ede = projectManagerText("loading"), _0x5e8ff6 = {}) {
      let elementById = document.getElementById("v2-global-loading");
      if (!elementById) {
        elementById = document.createElement("div");
        elementById.id = "v2-global-loading";
        elementById.className = "project-global-loading";
        const elementNS4 = document.createElementNS(_0x14b3be, "svg");
        elementNS4.setAttribute("width", "18");
        elementNS4.setAttribute("height", "18");
        elementNS4.setAttribute("viewBox", "0 0 24 24");
        elementNS4.setAttribute("fill", "none");
        elementNS4.setAttribute("stroke", "currentColor");
        elementNS4.setAttribute("stroke-width", "2");
        elementNS4.classList.add("spin");
        const elementNS5 = document.createElementNS(_0x14b3be, "path");
        elementNS5.setAttribute("d", "M21 12a9 9 0 1 1-6.219-8.56");
        elementNS4.appendChild(elementNS5);
        const element5 = document.createElement("div");
        element5.className = "v2-global-loading-body";
        const element6 = document.createElement("span");
        element6.className = "v2-global-loading-label";
        const element7 = document.createElement("progress");
        element7.className = "v2-global-loading-progress";
        element7.max = 1;
        element7.value = 0;
        element7.hidden = true;
        elementById.appendChild(elementNS4);
        element5.appendChild(element6);
        element5.appendChild(element7);
        elementById.appendChild(element5);
        document.body.appendChild(elementById);
      }
      const _0xab2f61 = elementById.querySelector(".v2-global-loading-label");
      const _0x203f3e = elementById.querySelector(".v2-global-loading-progress");
      if (_0xab2f61) {
        _0xab2f61.textContent = _0x442ede;
      }
      const _0x561f94 = Number(_0x5e8ff6?.progress);
      const isFinite = Number.isFinite(_0x561f94) && _0x561f94 >= 0;
      if (_0x203f3e) {
        _0x203f3e.hidden = !isFinite;
        if (isFinite) {
          _0x203f3e.value = Math.max(0, Math.min(1, _0x561f94));
        }
      }
      elementById.offsetWidth;
      elementById.classList.add("is-visible");
    };
    window.updateGlobalLoading = function (_0x478cf1 = {}) {
      const elementById = document.getElementById("v2-global-loading");
      if (!elementById) {
        return;
      }
      const _0x3072f7 = typeof _0x478cf1 === "string" ? {
        text: _0x478cf1
      } : _0x478cf1 || {};
      const _0x50bbc1 = elementById.querySelector(".v2-global-loading-label");
      const _0xcaca20 = elementById.querySelector(".v2-global-loading-progress");
      const _0x409cbd = String(_0x3072f7.text || _0x3072f7.message || "").trim();
      if (_0x409cbd && _0x50bbc1) {
        _0x50bbc1.textContent = _0x409cbd;
      }
      const _0x331547 = Number(_0x3072f7.progress);
      const isFinite = Number.isFinite(_0x331547) && _0x331547 >= 0;
      if (_0xcaca20) {
        _0xcaca20.hidden = !isFinite;
        if (isFinite) {
          _0xcaca20.value = Math.max(0, Math.min(1, _0x331547));
        }
      }
    };
    window.hideGlobalLoading = function () {
      const elementById = document.getElementById("v2-global-loading");
      if (elementById) {
        elementById.classList.remove("is-visible");
        setTimeout(() => elementById.remove(), 250);
      }
    };
    element.onclick = async () => {
      const project = await this.createProject();
      if (project) {
        await this.loadProject(project);
      }
    };
    projectGrid.appendChild(element);
    projects.sort((_0x5f2bbd, _0x564c6a) => _0x564c6a.lastModified - _0x5f2bbd.lastModified).forEach(_0x3bb140 => {
      const element5 = document.createElement("div");
      element5.className = "project-card";
      const _0x38d0bb = new Date(_0x3bb140.lastModified).toLocaleString(getLocale(), {
        month: "numeric",
        day: "numeric",
        hour: "2-digit",
        minute: "2-digit"
      });
      const element6 = document.createElement("div");
      element6.className = "pc-preview";
      if (_0x3bb140.thumbnail && _0x3bb140.thumbnail.type === "image" && _0x3bb140.thumbnail.data) {
        const element7 = document.createElement("img");
        element7.src = _0x3bb140.thumbnail.data;
        element6.appendChild(element7);
      } else if (_0x3bb140.thumbnail && _0x3bb140.thumbnail.type === "text" && _0x3bb140.thumbnail.data) {
        const element7 = document.createElement("div");
        element7.className = "pc-text-snippet";
        element7.textContent = _0x3bb140.thumbnail.data;
        element6.appendChild(element7);
      } else {
        const element7 = document.createElement("div");
        element7.className = "pc-logo";
        element7.textContent = "EZ Canvas";
        element6.appendChild(element7);
      }
      const element7 = document.createElement("div");
      element7.className = "pc-info";
      const element8 = document.createElement("div");
      element8.className = "pc-title";
      element8.textContent = _0x3bb140.name;
      const element9 = document.createElement("div");
      element9.className = "pc-meta";
      const element10 = document.createElement("span");
      element10.className = "pc-time";
      element10.textContent = _0x38d0bb;
      const element11 = document.createElement("span");
      element11.className = "pc-delete";
      element11.dataset.id = _0x3bb140.id;
      element11.textContent = projectManagerText("delete");
      element9.appendChild(element10);
      element9.appendChild(element11);
      element7.appendChild(element8);
      element7.appendChild(element9);
      element5.appendChild(element6);
      element5.appendChild(element7);
      element5.onclick = async event_55296f => {
        const _0x1be357 = event_55296f.target.closest(".pc-delete");
        if (_0x1be357) {
          event_55296f.stopPropagation();
          await this.deleteProject(_0x3bb140.id);
          return;
        }
        await this.loadProject(_0x3bb140.id, _0x3bb140.name);
      };
      projectGrid.appendChild(element5);
    });
  }
};
export default ProjectManager;
export { ProjectManager };
