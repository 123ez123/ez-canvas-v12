import { API_CONFIG_CHANGED_EVENT, ensureConfig, isApiConfigLoaded } from "../../api/configApi.js";
import { CLI_PROVIDER_STATUS_CHANGED_EVENT } from "../../api/cliProviderApi.js";
import { DREAMINA_CLI_STATUS_CHANGED_EVENT } from "../../api/dreaminaCliApi.js";
import { ensureModelGenerationReadiness, getModelGenerationReadiness } from "../services/modelGenerationReadiness.js";
import { getModelProviderProfileIds, resolveReadyModelProviderProfileId } from "./modelProviderProfileSelection.js";
import { t } from "../i18n/index.js";
import { showCliLoginMissingToast } from "./cliLoginMissingToast.js";
import { showProviderApiKeyMissingToast } from "./providerApiKeyMissingToast.js";
const CREDENTIAL_BUTTON_CLASS = "is-credential-required";
const CREDENTIAL_BADGE_SELECTOR = "[data-model-credential-badge]";
const CREDENTIAL_MENU_ITEM_SELECTOR = [".node-menu-item[data-value]", ".node-menu-item[data-credential-model]"].join(", ");
const CREDENTIAL_STATUS_EVENTS = Object.freeze([API_CONFIG_CHANGED_EVENT, CLI_PROVIDER_STATUS_CHANGED_EVENT, DREAMINA_CLI_STATUS_CHANGED_EVENT]);
const CREDENTIAL_STATUS_SUBSCRIPTIONS = new WeakMap();
const CREDENTIAL_STATUS_REVISIONS = new WeakMap();
const MODEL_CREDENTIAL_MENU_SYNC_STATES = new WeakMap();
const MODEL_CREDENTIAL_ITEM_SYNC_STATES = new WeakMap();
function getCredentialStatusRevision(element_3a05e7 = globalThis.window) {
  if (!element_3a05e7?.addEventListener) {
    return null;
  }
  let _0x330833 = CREDENTIAL_STATUS_REVISIONS.get(element_3a05e7);
  if (!_0x330833) {
    _0x330833 = {
      revision: 0
    };
    const _0x3ffb28 = () => {
      _0x330833.revision += 1;
    };
    CREDENTIAL_STATUS_EVENTS.forEach(_0x3dd3b2 => {
      element_3a05e7.addEventListener(_0x3dd3b2, _0x3ffb28, true);
    });
    CREDENTIAL_STATUS_REVISIONS.set(element_3a05e7, _0x330833);
  }
  return _0x330833.revision;
}
function bindModelCredentialStatusEvents(_0x2f628b, element_299623 = globalThis.window) {
  if (typeof _0x2f628b !== "function" || !element_299623?.addEventListener) {
    return () => {};
  }
  let _0x15b6f2 = CREDENTIAL_STATUS_SUBSCRIPTIONS.get(element_299623);
  if (!_0x15b6f2) {
    const set = new Set();
    const _0x577899 = _0x19ea33 => {
      [...set].forEach(_0x1e46c7 => _0x1e46c7(_0x19ea33));
    };
    _0x15b6f2 = {
      dispatch: _0x577899,
      listeners: set
    };
    CREDENTIAL_STATUS_SUBSCRIPTIONS.set(element_299623, _0x15b6f2);
    CREDENTIAL_STATUS_EVENTS.forEach(_0x2ba0cc => {
      element_299623.addEventListener(_0x2ba0cc, _0x577899);
    });
  }
  _0x15b6f2.listeners.add(_0x2f628b);
  let _0x3e9043 = true;
  return () => {
    if (!_0x3e9043) {
      return;
    }
    _0x3e9043 = false;
    _0x15b6f2.listeners.delete(_0x2f628b);
    if (_0x15b6f2.listeners.size > 0) {
      return;
    }
    CREDENTIAL_STATUS_EVENTS.forEach(_0x32df73 => {
      element_299623.removeEventListener?.(_0x32df73, _0x15b6f2.dispatch);
    });
    CREDENTIAL_STATUS_SUBSCRIPTIONS.delete(element_299623);
  };
}
function getMenuItemCredentialContext(_0x57f7eb) {
  return {
    modelId: String(_0x57f7eb?.dataset?.credentialModel || _0x57f7eb?.dataset?.value || "").trim(),
    providerId: String(_0x57f7eb?.dataset?.provider || "").trim()
  };
}
function showMissingCredential(response_49c7a7) {
  if (!response_49c7a7 || response_49c7a7.status !== "missing") {
    return false;
  }
  if (response_49c7a7.requirementType === "cliLogin") {
    showCliLoginMissingToast(response_49c7a7.message, {
      providerId: response_49c7a7.cliProviderId,
      fieldIds: response_49c7a7.fieldIds
    });
    return true;
  }
  showProviderApiKeyMissingToast(response_49c7a7.message, {
    providerId: response_49c7a7.configProviderId || response_49c7a7.providerId,
    fieldIds: response_49c7a7.fieldIds,
    keyType: response_49c7a7.keyType,
    adapterType: response_49c7a7.adapterType,
    model: response_49c7a7.modelId
  });
  return true;
}
export function guardModelGenerationCredentials(_0x694e9a = {}) {
  let modelGenerationReadiness = getModelGenerationReadiness(_0x694e9a);
  if (modelGenerationReadiness.status === "loading" && _0x694e9a.waitForConfig === true) {
    return ensureModelGenerationReadiness(_0x694e9a).then(_0x534ce2 => {
      if (_0x534ce2.ready) {
        return _0x534ce2;
      }
      showMissingCredential(_0x534ce2);
      return _0x534ce2;
    });
  }
  if (modelGenerationReadiness.status === "loading") {
    return {
      ...modelGenerationReadiness,
      ready: true,
      status: "deferred",
      reason: "runtime-check-pending"
    };
  }
  if (modelGenerationReadiness.ready) {
    return modelGenerationReadiness;
  }
  showMissingCredential(modelGenerationReadiness);
  return modelGenerationReadiness;
}
export function resetModelCredentialButtonState(element_243b1d) {
  if (!element_243b1d) {
    return;
  }
  const dataset = element_243b1d.dataset || {};
  element_243b1d.classList?.remove(CREDENTIAL_BUTTON_CLASS);
  if (dataset.credentialUiApplied === "true") {
    if (dataset.credentialHadTitle === "true") {
      element_243b1d.setAttribute?.("title", dataset.credentialOriginalTitle || "");
    } else {
      element_243b1d.removeAttribute?.("title");
    }
    if (dataset.credentialHadAriaLabel === "true") {
      element_243b1d.setAttribute?.("aria-label", dataset.credentialOriginalAriaLabel || "");
    } else {
      element_243b1d.removeAttribute?.("aria-label");
    }
    if (element_243b1d.style) {
      element_243b1d.style.cursor = dataset.credentialOriginalCursor || "";
    }
  }
  delete dataset.credentialProvider;
  delete dataset.credentialField;
  delete dataset.credentialUiApplied;
  delete dataset.credentialHadTitle;
  delete dataset.credentialOriginalTitle;
  delete dataset.credentialHadAriaLabel;
  delete dataset.credentialOriginalAriaLabel;
  delete dataset.credentialOriginalCursor;
}
export function applyModelCredentialButtonState(element_531662, _0x543fc5 = {}) {
  if (!element_531662) {
    return null;
  }
  const modelGenerationReadiness = getModelGenerationReadiness(_0x543fc5);
  resetModelCredentialButtonState(element_531662);
  if (modelGenerationReadiness.status !== "missing") {
    return modelGenerationReadiness;
  }
  const dataset = element_531662.dataset || {};
  dataset.credentialUiApplied = "true";
  dataset.credentialHadTitle = String(element_531662.hasAttribute?.("title"));
  dataset.credentialOriginalTitle = element_531662.getAttribute?.("title") || "";
  dataset.credentialHadAriaLabel = String(element_531662.hasAttribute?.("aria-label"));
  dataset.credentialOriginalAriaLabel = element_531662.getAttribute?.("aria-label") || "";
  dataset.credentialOriginalCursor = element_531662.style?.cursor || "";
  element_531662.classList?.add(CREDENTIAL_BUTTON_CLASS);
  dataset.credentialProvider = modelGenerationReadiness.configProviderId || modelGenerationReadiness.providerId;
  dataset.credentialField = modelGenerationReadiness.credentialField;
  element_531662.disabled = false;
  element_531662.title = modelGenerationReadiness.message;
  element_531662.setAttribute?.("aria-label", modelGenerationReadiness.message);
  element_531662.style.cursor = "var(--link-cursor)";
  return modelGenerationReadiness;
}
export function bindModelCredentialButtonState(_0x13201d, _0x5251e8 = {}) {
  if (!_0x13201d) {
    return () => {};
  }
  const _0x39f548 = typeof _0x5251e8.getCredentialOptions === "function" ? _0x5251e8.getCredentialOptions : () => _0x5251e8.credentialOptions || {};
  const _0x1aa878 = () => {
    if (_0x13201d.isConnected === false) {
      return null;
    }
    if (typeof _0x5251e8.onRefresh === "function") {
      return _0x5251e8.onRefresh(_0x13201d);
    }
    const _0x51eb51 = _0x39f548();
    if (!_0x51eb51) {
      resetModelCredentialButtonState(_0x13201d);
      return null;
    }
    return applyModelCredentialButtonState(_0x13201d, _0x51eb51);
  };
  const _0x49223c = bindModelCredentialStatusEvents(_0x1aa878, _0x5251e8.windowObject || globalThis.window);
  if (_0x5251e8.syncOnBind !== false) {
    _0x1aa878();
  }
  return _0x49223c;
}
function clearMenuItemCredentialState(element_949e38) {
  element_949e38.classList?.remove("needs-model-credential");
  element_949e38.classList?.remove("needs-model-api-authorization");
  if (element_949e38.dataset.credentialHadTitle === "true") {
    element_949e38.setAttribute?.("title", element_949e38.dataset.credentialOriginalTitle || "");
  } else if (element_949e38.dataset.credentialStateApplied === "true") {
    element_949e38.removeAttribute?.("title");
  }
  delete element_949e38.dataset.credentialMissing;
  delete element_949e38.dataset.credentialProvider;
  delete element_949e38.dataset.credentialField;
  delete element_949e38.dataset.credentialKeyType;
  delete element_949e38.dataset.credentialFieldIds;
  delete element_949e38.dataset.credentialMessage;
  delete element_949e38.dataset.credentialResolvedProviderProfileId;
  delete element_949e38.dataset.credentialStateApplied;
  delete element_949e38.dataset.credentialHadTitle;
  delete element_949e38.dataset.credentialOriginalTitle;
  element_949e38.querySelector?.(CREDENTIAL_BADGE_SELECTOR)?.remove?.();
}
function markMenuItemCredentialMissing(element_f595b1, _0xfdaa9e, _0x443ee3) {
  element_f595b1.dataset.credentialStateApplied = "true";
  element_f595b1.dataset.credentialHadTitle = String(element_f595b1.hasAttribute?.("title"));
  element_f595b1.dataset.credentialOriginalTitle = element_f595b1.getAttribute?.("title") || "";
  element_f595b1.classList?.add("needs-model-credential");
  const _0x787bc8 = _0xfdaa9e.requirementType !== "cliLogin";
  if (_0x787bc8) {
    element_f595b1.classList?.add("needs-model-api-authorization");
  }
  element_f595b1.dataset.credentialMissing = "true";
  element_f595b1.dataset.credentialProvider = _0xfdaa9e.configProviderId || _0xfdaa9e.providerId;
  element_f595b1.dataset.credentialField = _0xfdaa9e.credentialField;
  element_f595b1.dataset.credentialKeyType = _0xfdaa9e.keyType || "";
  element_f595b1.dataset.credentialFieldIds = JSON.stringify(_0xfdaa9e.fieldIds || []);
  element_f595b1.dataset.credentialMessage = _0xfdaa9e.message;
  element_f595b1.setAttribute?.("title", _0xfdaa9e.message);
  const _0x7b08b5 = _0x443ee3?.createElement?.("span");
  if (!_0x7b08b5) {
    return;
  }
  _0x7b08b5.className = "floating-menu-badge floating-menu-badge-warning model-credential-badge";
  _0x7b08b5.dataset.modelCredentialBadge = "true";
  _0x7b08b5.textContent = t("settings.apiInput.readiness.requiredShort");
  element_f595b1.appendChild?.(_0x7b08b5);
}
function getMenuItemCredentialStateSignature(_0x4e7028, _0x3d7890) {
  return JSON.stringify([_0x3d7890 || "", _0x4e7028?.status || "", _0x4e7028?.reason || "", _0x4e7028?.requirementType || "", _0x4e7028?.configProviderId || _0x4e7028?.providerId || "", _0x4e7028?.credentialField || "", _0x4e7028?.keyType || "", _0x4e7028?.fieldIds || [], _0x4e7028?.message || "", t("settings.apiInput.readiness.requiredShort")]);
}
function hasExpectedMenuItemCredentialState(element_33d49e, _0x2d4be7) {
  const _0x8a9e40 = _0x2d4be7?.status === "missing";
  const _0x36e772 = element_33d49e.classList?.contains?.("needs-model-credential") === true;
  const _0x2f1204 = Boolean(element_33d49e.querySelector?.(CREDENTIAL_BADGE_SELECTOR));
  if (_0x8a9e40) {
    return _0x36e772 && _0x2f1204;
  } else {
    return !_0x36e772 && !_0x2f1204;
  }
}
function applyMenuItemCredentialState(_0x2a405c, _0x30c982, _0x28951f, _0x403f82) {
  const menuItemCredentialStateSignature = getMenuItemCredentialStateSignature(_0x30c982, _0x28951f);
  if (MODEL_CREDENTIAL_ITEM_SYNC_STATES.get(_0x2a405c) === menuItemCredentialStateSignature && hasExpectedMenuItemCredentialState(_0x2a405c, _0x30c982)) {
    return;
  }
  clearMenuItemCredentialState(_0x2a405c);
  if (_0x28951f) {
    _0x2a405c.dataset.credentialResolvedProviderProfileId = _0x28951f;
  }
  if (_0x30c982?.status === "missing") {
    markMenuItemCredentialMissing(_0x2a405c, _0x30c982, _0x403f82);
  }
  MODEL_CREDENTIAL_ITEM_SYNC_STATES.set(_0x2a405c, menuItemCredentialStateSignature);
}
function getMenuItemProviderProfileId(_0x155d80, _0x28764c, _0x2bf5e5, _0x243b18, _0x5d9325) {
  const _0x226beb = _0x5d9325 !== undefined ? _0x5d9325 : _0x28764c.getProviderProfileId?.({
    item: _0x155d80,
    modelId: _0x2bf5e5,
    providerId: _0x243b18
  });
  const providerProfileId = _0x226beb || _0x155d80.dataset?.providerProfileId || "";
  const modelProviderProfileIds = getModelProviderProfileIds(_0x2bf5e5);
  if (modelProviderProfileIds.length === 0) {
    return providerProfileId;
  }
  if (modelProviderProfileIds.length === 1) {
    return modelProviderProfileIds[0];
  }
  return resolveReadyModelProviderProfileId(_0x2bf5e5, providerProfileId, _0x4a7f93 => {
    const modelGenerationReadiness = getModelGenerationReadiness({
      modelId: _0x2bf5e5,
      provider: _0x243b18,
      providerProfileId: _0x4a7f93
    });
    if (modelGenerationReadiness.status === "loading") {
      return null;
    }
    return modelGenerationReadiness.ready;
  });
}
function getMenuCredentialSyncDescriptor(element_2f41fc, _0x10cbb8) {
  const _0x29207d = [...element_2f41fc.querySelectorAll(CREDENTIAL_MENU_ITEM_SELECTOR)];
  const windowObject = _0x10cbb8.windowObject || globalThis.window;
  const credentialStatusRevision = getCredentialStatusRevision(windowObject);
  if (credentialStatusRevision === null) {
    return {
      cacheKey: null,
      items: _0x29207d
    };
  }
  const getProviderProfileId = _0x10cbb8.getProviderProfileId;
  if (typeof getProviderProfileId === "function" && getProviderProfileId.length > 0 && typeof _0x10cbb8.getCredentialSyncKey !== "function") {
    return {
      cacheKey: null,
      items: _0x29207d
    };
  }
  let _0x46755b = "";
  let _0x24dcc0;
  try {
    const _0x4a88c1 = getProviderProfileId?.();
    _0x46755b = String(_0x4a88c1 || "");
    if (typeof getProviderProfileId !== "function" || getProviderProfileId.length === 0) {
      _0x24dcc0 = _0x46755b;
    }
  } catch {
    return {
      cacheKey: null,
      items: _0x29207d
    };
  }
  const _0x51f1a4 = String(_0x10cbb8.getCredentialSyncKey?.() || "");
  const _0x530611 = _0x29207d.map(_0xd8abe0 => [_0xd8abe0.dataset?.credentialModel || "", _0xd8abe0.dataset?.value || "", _0xd8abe0.dataset?.provider || "", _0xd8abe0.dataset?.providerProfileId || ""].join("")).join("");
  const _0x51e812 = t("settings.apiInput.readiness.requiredShort");
  return {
    cacheKey: [credentialStatusRevision, _0x46755b, _0x51f1a4, _0x51e812, _0x530611].join(""),
    items: _0x29207d,
    sharedProviderProfileId: _0x24dcc0
  };
}
function isSameMenuCredentialSync(_0xfe7e20, _0x51b1f7) {
  return Boolean(_0xfe7e20 && _0xfe7e20.cacheKey === _0x51b1f7.cacheKey && _0xfe7e20.items.length === _0x51b1f7.items.length && _0x51b1f7.items.every((_0x290eb7, _0x165654) => _0xfe7e20.items[_0x165654] === _0x290eb7));
}
export function syncModelCredentialMenu(_0x24306f, _0x2f2695 = {}) {
  if (!_0x24306f?.querySelectorAll) {
    return;
  }
  const _0x408bff = () => {
    const documentObject = _0x2f2695.documentObject || globalThis.document;
    const menuCredentialSyncDescriptor = getMenuCredentialSyncDescriptor(_0x24306f, _0x2f2695);
    const _0x37b9e6 = MODEL_CREDENTIAL_MENU_SYNC_STATES.get(_0x24306f);
    if (menuCredentialSyncDescriptor.cacheKey !== null && isSameMenuCredentialSync(_0x37b9e6, menuCredentialSyncDescriptor)) {
      return _0x37b9e6.promise;
    }
    const _0x3cc775 = {
      cacheKey: menuCredentialSyncDescriptor.cacheKey,
      items: menuCredentialSyncDescriptor.items,
      promise: null
    };
    if (menuCredentialSyncDescriptor.cacheKey !== null) {
      MODEL_CREDENTIAL_MENU_SYNC_STATES.set(_0x24306f, _0x3cc775);
    } else {
      MODEL_CREDENTIAL_MENU_SYNC_STATES.delete(_0x24306f);
    }
    const _0x33a441 = () => menuCredentialSyncDescriptor.cacheKey === null || MODEL_CREDENTIAL_MENU_SYNC_STATES.get(_0x24306f) === _0x3cc775;
    _0x3cc775.promise = Promise.resolve().then(() => Promise.all(menuCredentialSyncDescriptor.items.map(async _0x1c30ee => {
      if (!_0x33a441()) {
        return;
      }
      const {
        modelId: modelId,
        providerId: providerId
      } = getMenuItemCredentialContext(_0x1c30ee);
      const _0xdd6f47 = {
        modelId: modelId,
        provider: providerId,
        providerProfileId: getMenuItemProviderProfileId(_0x1c30ee, _0x2f2695, modelId, providerId, menuCredentialSyncDescriptor.sharedProviderProfileId)
      };
      let modelGenerationReadiness = getModelGenerationReadiness(_0xdd6f47);
      if (modelGenerationReadiness.reason === "cli-status-loading") {
        modelGenerationReadiness = await ensureModelGenerationReadiness(_0xdd6f47).catch(() => modelGenerationReadiness);
      }
      if (!_0x33a441()) {
        return;
      }
      applyMenuItemCredentialState(_0x1c30ee, modelGenerationReadiness, _0xdd6f47.providerProfileId, documentObject);
    })));
    return _0x3cc775.promise;
  };
  if (isApiConfigLoaded()) {
    return _0x408bff();
  }
  return ensureConfig().catch(() => {}).then(_0x408bff);
}
export function bindModelCredentialMenu(element_85a61, _0x55d79f = {}) {
  if (!element_85a61?.addEventListener) {
    return () => {};
  }
  const windowObject = _0x55d79f.windowObject || globalThis.window;
  getCredentialStatusRevision(windowObject);
  const _0x4b1e7c = () => {
    syncModelCredentialMenu(element_85a61, _0x55d79f);
  };
  const _0x43afc7 = event => {
    const _0x5bd0b7 = event.target?.closest?.(CREDENTIAL_MENU_ITEM_SELECTOR);
    if (!_0x5bd0b7 || !element_85a61.contains?.(_0x5bd0b7)) {
      return;
    }
    const {
      modelId: modelId,
      providerId: providerId
    } = getMenuItemCredentialContext(_0x5bd0b7);
    const menuItemProviderProfileId = getMenuItemProviderProfileId(_0x5bd0b7, _0x55d79f, modelId, providerId);
    if (menuItemProviderProfileId) {
      _0x5bd0b7.dataset.credentialResolvedProviderProfileId = menuItemProviderProfileId;
    }
    const modelGenerationReadiness = getModelGenerationReadiness({
      modelId: modelId,
      provider: providerId,
      providerProfileId: menuItemProviderProfileId
    });
    if (modelGenerationReadiness.status !== "missing") {
      return;
    }
    event.preventDefault?.();
    event.stopImmediatePropagation?.();
    event.stopPropagation?.();
    showMissingCredential(modelGenerationReadiness);
  };
  element_85a61.addEventListener("click", _0x43afc7, true);
  const _0x3e09f3 = _0x55d79f.listenConfigChanges === false ? () => {} : bindModelCredentialStatusEvents(_0x4b1e7c, windowObject);
  _0x4b1e7c();
  return () => {
    element_85a61.removeEventListener?.("click", _0x43afc7, true);
    _0x3e09f3();
  };
}
