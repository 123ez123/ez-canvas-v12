import { createLegacyKernelStore } from "./legacyKernelStore.js";
import { createGraphStore } from "./graphStore.js";
import { createUiStore } from "./uiStore.js";
import { createWorkspaceStore } from "./workspaceStore.js";
import { withGraphMutationBoundary } from "./graphMutationBoundary.js";
function createFacadeStoreFromCore(_0x234ff4) {
  if (!_0x234ff4 || typeof _0x234ff4 !== "object") {
    throw new TypeError("[facadeStore] createFacadeStoreFromCore() 需要传入有效的 coreStore");
  }
  _0x234ff4 = withGraphMutationBoundary(_0x234ff4);
  const graphStore = createGraphStore(_0x234ff4);
  const uiStore = createUiStore(_0x234ff4);
  const workspaceStore = createWorkspaceStore(_0x234ff4);
  return {
    ..._0x234ff4,
    graphStore: graphStore,
    uiStore: uiStore,
    workspaceStore: workspaceStore,
    getDomainStores() {
      return {
        graphStore: graphStore,
        uiStore: uiStore,
        workspaceStore: workspaceStore
      };
    }
  };
}
function createFacadeStore() {
  const legacyKernelStore = createLegacyKernelStore();
  return createFacadeStoreFromCore(legacyKernelStore);
}
export { createFacadeStore, createFacadeStoreFromCore };
