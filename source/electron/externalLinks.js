const ALLOWED_EXTERNAL_PROTOCOLS = new Set(["http:", "https:"]);
export function normalizeExternalUrl(_0x3dd91f) {
  try {
    const uRL = new URL(String(_0x3dd91f || "").trim());
    if (!ALLOWED_EXTERNAL_PROTOCOLS.has(uRL.protocol)) {
      return "";
    }
    uRL.username = "";
    uRL.password = "";
    return uRL.toString();
  } catch {
    return "";
  }
}
export function isExternalUrlAllowed(_0x472f19) {
  return Boolean(normalizeExternalUrl(_0x472f19));
}
export function formatExternalUrlForLog(_0x354114) {
  const externalUrl = normalizeExternalUrl(_0x354114);
  if (!externalUrl) {
    return "";
  }
  try {
    const uRL = new URL(externalUrl);
    return "" + uRL.origin + uRL.pathname;
  } catch {
    return "";
  }
}
