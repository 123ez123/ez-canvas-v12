import { bindDreaminaImageMenu } from "./dreaminaModelMenuHelper.js";
import { bindImageModelMenuSubmenu, resolveApimartImageMenuSelection, resolveGrsaiImageMenuSelection, resolveRunningHubModelImageMenuSelection, resolveRunningHubWorkflowImageMenuSelection, resolveVolcengineImageMenuSelection, setImageModelTriggerIcon } from "./uiModuleModelHelpers.js";
const SELECTION_RESOLVERS = new Map([[".grsai-submenu", resolveGrsaiImageMenuSelection], [".apimart-submenu", resolveApimartImageMenuSelection], [".volcengine-submenu", resolveVolcengineImageMenuSelection], [".runninghubwf-submenu", resolveRunningHubWorkflowImageMenuSelection], [".runninghub-submenu", resolveRunningHubModelImageMenuSelection]]);
export function bindImageModelMenuGroups({
  workflowSelectionPolicy = {},
  afterSelect: _0x3f8e9c,
  ..._0x24bb05
} = {}) {
  const {
    modelMenu: modelMenu,
    modelTrigger: modelTrigger
  } = _0x24bb05;
  const _0x4d9d32 = [];
  for (const _0xaa5214 of modelMenu?.querySelectorAll("[data-node-menu-submenu]") || []) {
    const nodeMenuSubmenu = _0xaa5214.dataset.nodeMenuSubmenu;
    const element_3c7323 = modelMenu.querySelector(nodeMenuSubmenu);
    if (!element_3c7323) {
      continue;
    }
    if (nodeMenuSubmenu === ".dreamina-submenu") {
      _0x4d9d32.push(bindDreaminaImageMenu({
        ..._0x24bb05,
        afterSelect: _0x3f8e9c
      }));
      continue;
    }
    _0x4d9d32.push(bindImageModelMenuSubmenu({
      ..._0x24bb05,
      headerEl: _0xaa5214,
      submenuEl: element_3c7323,
      defaultProvider: _0xaa5214.dataset.customProviderImageGroup || element_3c7323.querySelector("[data-provider]")?.dataset.provider || "",
      resolveSelection: SELECTION_RESOLVERS.get(nodeMenuSubmenu),
      ...(nodeMenuSubmenu === ".runninghubwf-submenu" ? workflowSelectionPolicy : {}),
      afterSelect: _0x57045a => {
        setImageModelTriggerIcon(modelTrigger, _0x57045a.provider, _0x57045a.item);
        _0x3f8e9c?.(_0x57045a);
      }
    }));
  }
  return _0x4d9d32;
}
