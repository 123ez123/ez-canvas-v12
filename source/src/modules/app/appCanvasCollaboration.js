import { createCollaborationApplication } from "../collaboration/collaborationApplication.js";
import { createCollaborationPanel } from "../collaboration/collaborationPanel.js";
import { createCollaborationPresence } from "../collaboration/collaborationPresence.js";
import { isSubscriptionActive } from "../subscriptionAccess.js";
import { createCollaborationConnectionIndicator } from "../collaboration/collaborationConnectionIndicator.js";
import { onlineCollaborationActors } from "../collaboration/collaborationMembers.js";
import { collaborationMemberColor } from "../collaboration/collaborationMemberColor.js";
import { createSharedProjectIcon } from "../../components/sharedProjectIcon.js";
import { showToast } from "../../services/toastService.js";
import { bindCollaborationEditors } from "../collaboration/collaborationEditorBindings.js";
import { createCollaborationComments } from "../collaboration/collaborationComments.js";
import { drawCollaborationCommentMarkers } from "../collaboration/collaborationCommentMarkers.js";
import { createCollaborationCommentNotifications } from "../collaboration/collaborationCommentNotifications.js";
export function initCanvasCollaboration({
  store: _0x1a09ff,
  canvasTabs: _0x1795df,
  ensureInstallId: _0x3948db,
  ensureDeviceId: _0x18478b,
  resetHistory: _0x489a7e,
  focusNode: _0x83b6ed,
  windowObject = window
}) {
  const element_33a5f2 = document.querySelector(".header-right");
  if (!element_33a5f2) {
    return null;
  }
  let _0x203e05 = false;
  const element = document.createElement("div");
  element.className = "collaboration-controls";
  const collaborationConnectionIndicator = createCollaborationConnectionIndicator();
  const element2 = document.createElement("span");
  element2.className = "collaboration-status";
  element2.setAttribute("role", "status");
  const element3 = document.createElement("button");
  element3.className = "collaboration-button collaboration-people";
  element3.type = "button";
  const element4 = document.createElement("button");
  element4.className = "collaboration-button collaboration-entry";
  element4.type = "button";
  element4.setAttribute("aria-haspopup", "dialog");
  element4.setAttribute("aria-expanded", "false");
  const element5 = document.createElement("span");
  element4.append(createSharedProjectIcon(), element5);
  element.append(element2, element3, collaborationConnectionIndicator.element, element4);
  element_33a5f2.insertBefore(element, element_33a5f2.querySelector("#canvasVersionBadge"));
  let _0x4c7a2e = "";
  function _0x1a46f9(_0x13d5c4) {
    const _0xdcb0ea = onlineCollaborationActors(_0x13d5c4, collaborationApplication.getState().actorId);
    const _0x43b93d = (_0x13d5c4?.members || []).filter(_0x1e4ff4 => _0xdcb0ea.has(_0x1e4ff4.id));
    const _0x5b5a6a = JSON.stringify(_0x43b93d.map(_0xd4552b => [_0xd4552b.id, _0xd4552b.name, _0xd4552b.colorIndex]));
    element3.hidden = !_0x13d5c4;
    element3.setAttribute("aria-label", "查看协作成员，" + _0x43b93d.length + " 人在线");
    if (_0x5b5a6a === _0x4c7a2e) {
      return;
    }
    _0x4c7a2e = _0x5b5a6a;
    element3.replaceChildren();
    for (const _0x5b9b0a of _0x43b93d.slice(0, 3)) {
      const element6 = document.createElement("span");
      element6.className = "collaboration-avatar";
      element6.textContent = _0x5b9b0a.name.slice(0, 1);
      element6.style.setProperty("--member-color", collaborationMemberColor(_0x5b9b0a));
      element6.title = _0x5b9b0a.name;
      element3.append(element6);
    }
    if (_0x43b93d.length > 3 || !_0x43b93d.length) {
      const element6 = document.createElement("span");
      element6.textContent = _0x43b93d.length ? "+" + (_0x43b93d.length - 3) : "成员";
      element3.append(element6);
    }
  }
  const collaborationApplication = createCollaborationApplication({
    store: _0x1a09ff,
    canvasTabs: _0x1795df,
    ensureInstallId: _0x3948db,
    ensureDeviceId: _0x18478b,
    resetHistory: _0x489a7e,
    saveProject: () => windowObject._v2SaveProjectFromShortcut?.({
      waitForDialog: true
    }),
    onNotice: _0x33fbc8 => showToast(_0x33fbc8),
    onComment: _0x44f109 => collaborationCommentNotifications(_0x44f109),
    onChange(_0x11e7c5) {
      _0x573343();
      if (["blocked", "offline"].includes(_0x11e7c5.session?.status)) {
        collaborationPanel.feedback(_0x11e7c5.session.message);
      }
    },
    onPresence(_0x38c7fb) {
      if (!_0x203e05) {
        collaborationConnectionIndicator.update(_0x38c7fb);
        _0x1a46f9(_0x38c7fb);
        collaborationPanel.renderPresence();
        collaborationPresence.redraw();
      }
    }
  });
  const collaborationComments = createCollaborationComments({
    store: _0x1a09ff,
    getSession: collaborationApplication.getSession
  });
  function _0x25069e(_0x45b655, _0x42becc) {
    if (!_0x1a09ff.getStateRaw().nodes[_0x45b655]) {
      return;
    }
    collaborationApplication.getSession()?.follow("");
    _0x83b6ed?.(_0x45b655, 96, 500);
    if (_0x42becc) {
      collaborationComments.open(_0x45b655);
    }
  }
  const collaborationCommentNotifications = createCollaborationCommentNotifications({
    getSession: collaborationApplication.getSession,
    hasNode: _0x5f0587 => !!_0x1a09ff.getStateRaw().nodes[_0x5f0587],
    openNode: _0x25069e
  });
  const collaborationPresence = createCollaborationPresence({
    store: _0x1a09ff,
    getSession: collaborationApplication.getSession,
    drawComments: _0x2740ce => drawCollaborationCommentMarkers({
      ..._0x2740ce,
      comments: collaborationComments
    })
  });
  const _0x2aeffb = bindCollaborationEditors({
    store: _0x1a09ff,
    windowObject: windowObject
  });
  function _0x573343() {
    if (_0x203e05) {
      return;
    }
    const session = collaborationApplication.getState().session;
    collaborationConnectionIndicator.update(session);
    element5.textContent = session ? "协作中 · " + (session.hosting ? "房主" : "成员") : isSubscriptionActive(_0x1a09ff.getStateRaw().subscription || {}) ? "开启协作" : "协作 · 需激活";
    element4.classList.toggle("is-active", !!session);
    const _0x315980 = session?.status === "connecting";
    element4.setAttribute("aria-busy", String(!!_0x315980));
    element2.textContent = session ? session.status === "online" ? "" : session.status === "offline" ? "连接中断" : session.status === "blocked" ? "协作已暂停" : "连接中" : "";
    element2.title = session?.status === "online" ? "" : session?.message || "";
    element2.hidden = !session || session.status === "online";
    _0x1a46f9(session);
    collaborationPanel.render();
    collaborationPresence.redraw();
    collaborationComments.update();
  }
  const collaborationPanel = createCollaborationPanel({
    actions: {
      ...collaborationApplication.actions,
      activate: () => windowObject.openSubscriptionDialog?.(),
      copy: _0x28f9a4 => navigator.clipboard.writeText(_0x28f9a4),
      refreshReview: () => collaborationApplication.getSession()?.review.refresh(undefined, true),
      hasReviewNode: _0x39f3ee => !!_0x1a09ff.getStateRaw().nodes[_0x39f3ee],
      openReviewNode: _0x25069e
    },
    getState: collaborationApplication.getState,
    anchor: element4,
    keepOpenOnOutside: element_48a9bb => !!element_48a9bb.closest?.("#fabBtn, .agent-sidebar")
  });
  function _0x1e8a53() {
    collaborationPanel.show();
    collaborationApplication.ensureAuthenticated().catch(() => {});
  }
  element4.addEventListener("click", () => {
    collaborationPanel.toggle();
    collaborationApplication.ensureAuthenticated().catch(() => {});
  });
  element3.addEventListener("click", _0x1e8a53);
  const element6 = document.createElement("button");
  element6.type = "button";
  element6.className = "cpd-new-btn";
  element6.textContent = "协作画布";
  element6.addEventListener("click", _0x1e8a53);
  document.querySelector(".cpd-footer")?.append(element6);
  const _0x3980e1 = _0x1a09ff.subscribeSelector(_0x16dfa8 => _0x16dfa8.subscription, _0x573343);
  windowObject.addEventListener("aicanvas:active-canvas-changed", collaborationApplication.refreshCanvas);
  const _0x534de6 = event_28e602 => {
    const session = collaborationApplication.getSession();
    if (session && !session.canDetach()) {
      event_28e602.preventDefault();
      event_28e602.returnValue = "";
    }
  };
  windowObject.addEventListener("beforeunload", _0x534de6);
  _0x573343();
  return {
    show: _0x1e8a53,
    getSession: collaborationApplication.getSession,
    destroy() {
      _0x203e05 = true;
      _0x2aeffb();
      const _0x97e5c6 = collaborationApplication.destroy();
      _0x3980e1();
      collaborationPanel.destroy();
      collaborationPresence.destroy();
      collaborationComments.destroy();
      element.remove();
      element6.remove();
      windowObject.removeEventListener("beforeunload", _0x534de6);
      windowObject.removeEventListener("aicanvas:active-canvas-changed", collaborationApplication.refreshCanvas);
      return _0x97e5c6;
    }
  };
}
