# V12 原前端启动修复

2026-09-23 在 Windows 本机打开原前端时，初始加载层提示“画布未能完成加载”。浏览器控制台显示两个 `ReferenceError`：

1. `canvasProjectOperations.js` 的解构默认值 `commit = commit` 读取了正在初始化的同名局部绑定。将导入的历史提交函数命名为 `commitHistory`，保留外部可注入的 `commit` 参数。
2. `projectLifecycle.js` 在同一启动函数内重复声明 `elementById3`，项目标题元素遮蔽了外层画布元素，导致声明前访问异常，且加载层的 `canvasEl` 指向错误元素。将两处项目标题变量改为 `projectNameElement`。

验证：Node 回归测试 1/1 PASS；两个修改文件的语法检查通过；浏览器打开 `http://localhost:8778/` 后，初始加载层消失，默认画布、工具栏和节点创建入口可见。`127.0.0.1:8778` 的已有浏览器缓存仍保留旧脚本，本机验证页已切换至 `localhost`。

V12 启动专项 4/4 PASS；完整回归 4/7 PASS。未通过的前端集成和工作流回放仍因本机已安装版服务占用 8777、真实 ComfyUI 占用 8188；继承对照仍因缺少同级 V11 目录而无法通过。修复过程中未修改 `runtime/`、`forensics/` 或其他前端模块。
