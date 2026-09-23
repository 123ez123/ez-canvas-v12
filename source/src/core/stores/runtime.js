import LegacyKernelStoreDefault, { createLegacyKernelStore } from "./legacyKernelStore.js";
import { createFacadeStore, createFacadeStoreFromCore } from "./facadeStore.js";
const facadeStore = createFacadeStoreFromCore(LegacyKernelStoreDefault);
const {
  graphStore,
  uiStore,
  workspaceStore
} = facadeStore.getDomainStores();
function createStore() {
  return createFacadeStore();
}
function createDomainStores() {
  const legacyKernelStore = createLegacyKernelStore();
  const facadeStoreFromCore = createFacadeStoreFromCore(legacyKernelStore);
  return facadeStoreFromCore.getDomainStores();
}
export { facadeStore, graphStore, uiStore, workspaceStore, LegacyKernelStoreDefault as legacyKernelStore, createStore, createDomainStores, createLegacyKernelStore };
export default facadeStore;
