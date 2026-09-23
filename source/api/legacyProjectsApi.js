import { get, post, del } from "./requester.js";
export async function getProjects() {
  try {
    const _0x375f07 = await get("/api/projects", {
      provider: "local"
    });
    if (Array.isArray(_0x375f07)) {
      return _0x375f07;
    } else {
      return [];
    }
  } catch (error_456085) {
    console.error("Failed to get projects:", error_456085);
    return [];
  }
}
export async function createProject(_0x57ce42, _0x5abe48) {
  try {
    await post("/api/projects", {
      id: _0x57ce42,
      name: _0x5abe48
    }, {
      provider: "local"
    });
    return _0x57ce42;
  } catch (error_1ad13a) {
    console.error("Failed to create project:", error_1ad13a);
    return null;
  }
}
export async function deleteProject(_0x36d5e2) {
  try {
    await del("/api/projects?id=" + _0x36d5e2, {
      provider: "local"
    });
    return true;
  } catch (error_4c2eec) {
    console.error("Failed to delete project:", error_4c2eec);
    return false;
  }
}
