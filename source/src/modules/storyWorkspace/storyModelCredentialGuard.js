import { createMissingModelCredentialError } from "../../services/modelGenerationReadiness.js";
import { guardModelGenerationCredentials } from "../modelCredentialUi.js";
function buildStoryModelCredentialOptions(payload = {}) {
  return {
    modelId: payload.model || payload.modelId,
    provider: payload.provider,
    providerProfileId: payload.providerProfileId || payload.rhProviderProfileId,
    adapterType: payload.adapterType,
    payload: payload
  };
}
export async function requireStoryModelCredentials(_0x2dbbcf = {}, {
  guardCredentials = guardModelGenerationCredentials,
  createCredentialError = createMissingModelCredentialError
} = {}) {
  const _0x1ab87d = await guardCredentials({
    ...buildStoryModelCredentialOptions(_0x2dbbcf),
    waitForConfig: true
  });
  if (_0x1ab87d?.ready !== false) {
    return _0x1ab87d;
  }
  const credentialError = createCredentialError(_0x1ab87d);
  credentialError.credentialPromptShown = true;
  throw credentialError;
}
export function guardStoryModelTaskCredentials(_0x36dc69, _0x317427) {
  if (typeof _0x36dc69 !== "function") {
    return _0x36dc69;
  }
  return async (_0x1de6a7 = {}, ..._0x393a23) => {
    await requireStoryModelCredentials(_0x1de6a7, _0x317427);
    return _0x36dc69(_0x1de6a7, ..._0x393a23);
  };
}
