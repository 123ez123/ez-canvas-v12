import { PROVIDERS_META } from "../modules/providers.js";
export function getProviderTaskConsoleUrl(_0x15579b = {}) {
  const providerProfileId = _0x15579b.providerProfileId || _0x15579b.provider;
  return PROVIDERS_META[providerProfileId]?.taskHistoryUrls?.[_0x15579b.adapterType] || "";
}
