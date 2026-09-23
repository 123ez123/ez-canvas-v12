import { normalizeGenerationParams } from "../src/modules/modelGenerationParamMemory.js";
export function buildAgentModelRequestParams(_0x2c99f0 = {}) {
  const generationParams = normalizeGenerationParams(_0x2c99f0?.generationParams);
  if (Object.keys(generationParams).length) {
    return {
      generationParams: generationParams
    };
  } else {
    return {};
  }
}
