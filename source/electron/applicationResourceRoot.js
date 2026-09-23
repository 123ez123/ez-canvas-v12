import NodePathDefault from "node:path";
export function resolveApplicationResourceRoot(_0x2c97da) {
  if (NodePathDefault.basename(_0x2c97da) === "app.asar") {
    return NodePathDefault.join(NodePathDefault.dirname(_0x2c97da), "webapp");
  } else {
    return _0x2c97da;
  }
}
