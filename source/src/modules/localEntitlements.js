// This controls application-owned permissions only. Provider and model checks remain separate.
export const LOCAL_UNRESTRICTED_MODE = true;
export const LOCAL_UNRESTRICTED_MODE_ID = "local_unrestricted";

export function isLocalUnrestricted(state = {}) {
  return LOCAL_UNRESTRICTED_MODE && state?.mode === LOCAL_UNRESTRICTED_MODE_ID;
}

export function canUseFeature(_featureId, state = {}) {
  return isLocalUnrestricted(state);
}

export function isFeatureLocked(featureId, state = {}) {
  return !canUseFeature(featureId, state);
}

export function requiresUpgrade(featureId, state = {}) {
  return isFeatureLocked(featureId, state);
}
