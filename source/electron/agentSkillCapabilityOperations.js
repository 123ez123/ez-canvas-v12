import NodePathDefault from "node:path";
import { randomUUID } from "node:crypto";
import { lstat, mkdir, readFile, readdir, rename, rm, writeFile } from "node:fs/promises";
import { MANAGED_AGENT_SKILL_OWNER, parseAgentSkillMarkdown, serializeManagedAgentSkillDefinition } from "../src/modules/agent/agentSkillPackage.js";
const MAX_SKILL_PACKAGES = 100;
const MAX_SKILL_MD_BYTES = 131072;
const MAX_RESOURCE_NAMES = 24;
const MAX_RESOURCE_BYTES = 16384;
const MAX_RESOURCE_TOTAL_BYTES = 49152;
function isInsideRoot(_0x17cc3a, _0x5efeb3) {
  const _0xa54f97 = NodePathDefault.relative(_0x17cc3a, _0x5efeb3);
  return _0xa54f97 === "" || !_0xa54f97.startsWith("..") && !NodePathDefault.isAbsolute(_0xa54f97);
}
async function isPlainDirectory(_0x4fcf81) {
  try {
    const _0x10e8d7 = await lstat(_0x4fcf81);
    return _0x10e8d7.isDirectory() && !_0x10e8d7.isSymbolicLink();
  } catch {
    return false;
  }
}
async function readResourceSnapshot(_0x232891) {
  const _0x27226f = NodePathDefault.join(_0x232891, "references");
  if (!(await isPlainDirectory(_0x27226f))) {
    return {
      resourceNames: [],
      resources: []
    };
  }
  const _0x35f8f8 = await readdir(_0x27226f, {
    withFileTypes: true
  });
  const _0x3e231f = _0x35f8f8.filter(_0x4a0ee9 => _0x4a0ee9.isFile() && !_0x4a0ee9.isSymbolicLink()).map(_0x3b1279 => _0x3b1279.name).filter(_0x3adf93 => /\.(?:md|txt|json)$/i.test(_0x3adf93)).sort((_0x472e54, _0x26e88b) => _0x472e54.localeCompare(_0x26e88b)).slice(0, MAX_RESOURCE_NAMES);
  const _0x289b9b = [];
  let _0x14c400 = 0;
  for (const _0x1471d9 of _0x3e231f) {
    const _0x3ac54b = NodePathDefault.join(_0x27226f, _0x1471d9);
    try {
      const _0x564a80 = await lstat(_0x3ac54b);
      if (!_0x564a80.isFile() || _0x564a80.isSymbolicLink()) {
        continue;
      }
      if (_0x564a80.size > MAX_RESOURCE_BYTES || _0x14c400 + _0x564a80.size > MAX_RESOURCE_TOTAL_BYTES) {
        continue;
      }
      const file = await readFile(_0x3ac54b, "utf8");
      _0x14c400 += _0x564a80.size;
      _0x289b9b.push({
        name: "references/" + _0x1471d9,
        content: file
      });
    } catch {}
  }
  return {
    resourceNames: _0x3e231f.map(_0x2c1d18 => "references/" + _0x2c1d18),
    resources: _0x289b9b
  };
}
function operationFailure(_0x41d9f5, _0x291432) {
  return {
    success: false,
    canceled: false,
    errorCode: _0x41d9f5,
    message: String(_0x291432 || _0x41d9f5).slice(0, 300)
  };
}
async function pathExists(_0x1d76ea) {
  try {
    await lstat(_0x1d76ea);
    return true;
  } catch (error_e8bf4c) {
    if (error_e8bf4c?.code === "ENOENT") {
      return false;
    }
    throw error_e8bf4c;
  }
}
export function createAgentSkillCapabilityOperations({
  getUserDataRoot: _0x5d32d3,
  showOpenDialog: _0x3d9197,
  openFolder: _0x1c5bdd
} = {}) {
  function _0x4699cd() {
    const _0x50d30c = String(_0x5d32d3?.() || "").trim();
    if (!_0x50d30c) {
      throw new Error("User data directory is unavailable.");
    }
    const _0xf8532f = NodePathDefault.resolve(_0x50d30c);
    return {
      userDataRoot: _0xf8532f,
      skillsRoot: NodePathDefault.join(_0xf8532f, "skills")
    };
  }
  return {
    async list() {
      const {
        skillsRoot: skillsRoot
      } = _0x4699cd();
      await mkdir(skillsRoot, {
        recursive: true
      });
      const _0x57d89a = (await readdir(skillsRoot, {
        withFileTypes: true
      })).filter(_0x372058 => _0x372058.isDirectory() && !_0x372058.isSymbolicLink()).sort((_0x2e9a0d, _0x43f479) => _0x2e9a0d.name.localeCompare(_0x43f479.name)).slice(0, MAX_SKILL_PACKAGES);
      const _0x34c67b = [];
      const _0x2882e1 = [];
      for (const _0x28d5c8 of _0x57d89a) {
        const _0x111dd7 = NodePathDefault.resolve(skillsRoot, _0x28d5c8.name);
        if (!isInsideRoot(skillsRoot, _0x111dd7) || !(await isPlainDirectory(_0x111dd7))) {
          continue;
        }
        const _0x3d5900 = NodePathDefault.join(_0x111dd7, "SKILL.md");
        try {
          const _0x516eb6 = await lstat(_0x3d5900);
          if (!_0x516eb6.isFile() || _0x516eb6.isSymbolicLink()) {
            throw new Error("SKILL.md is not a plain file");
          }
          if (_0x516eb6.size > MAX_SKILL_MD_BYTES) {
            _0x2882e1.push({
              packageId: _0x28d5c8.name,
              errorCode: "SKILL_MD_TOO_LARGE",
              message: "SKILL.md exceeds the supported size limit."
            });
            continue;
          }
          const file = await readFile(_0x3d5900, "utf8");
          const resourceSnapshot = await readResourceSnapshot(_0x111dd7);
          _0x34c67b.push({
            packageId: _0x28d5c8.name,
            markdown: file,
            ...resourceSnapshot,
            hasScripts: await isPlainDirectory(NodePathDefault.join(_0x111dd7, "scripts"))
          });
        } catch (error_44cfb1) {
          _0x2882e1.push({
            packageId: _0x28d5c8.name,
            errorCode: error_44cfb1?.code === "ENOENT" ? "SKILL_MD_NOT_FOUND" : "SKILL_MD_READ_FAILED",
            message: String(error_44cfb1?.message || error_44cfb1 || "Unable to read SKILL.md").slice(0, 300)
          });
        }
      }
      return {
        rootPath: skillsRoot,
        packages: _0x34c67b,
        diagnostics: _0x2882e1
      };
    },
    async openRoot() {
      if (typeof _0x1c5bdd !== "function") {
        return operationFailure("SKILL_FOLDER_OPEN_UNAVAILABLE", "Skill folder opening is unavailable.");
      }
      const {
        skillsRoot: skillsRoot
      } = _0x4699cd();
      await mkdir(skillsRoot, {
        recursive: true
      });
      await _0x1c5bdd(skillsRoot);
      return {
        success: true,
        canceled: false,
        rootPath: skillsRoot
      };
    },
    async installFromFolder() {
      if (typeof _0x3d9197 !== "function") {
        return operationFailure("SKILL_IMPORT_UNAVAILABLE", "Skill folder import is unavailable.");
      }
      const {
        userDataRoot: userDataRoot,
        skillsRoot: skillsRoot
      } = _0x4699cd();
      await mkdir(skillsRoot, {
        recursive: true
      });
      const _0x1ab8d8 = await _0x3d9197({
        title: "导入 Agent Skill 文件夹",
        defaultPath: userDataRoot,
        properties: ["openDirectory"]
      });
      if (_0x1ab8d8?.canceled || !_0x1ab8d8?.filePaths?.[0]) {
        return {
          success: false,
          canceled: true
        };
      }
      const _0xacb0ae = NodePathDefault.resolve(String(_0x1ab8d8.filePaths[0] || ""));
      if (!(await isPlainDirectory(_0xacb0ae))) {
        return operationFailure("SKILL_SOURCE_INVALID", "Selected Skill source is not a plain folder.");
      }
      const _0x573062 = NodePathDefault.join(_0xacb0ae, "SKILL.md");
      let _0x2d8939 = "";
      try {
        const _0x1428f5 = await lstat(_0x573062);
        if (!_0x1428f5.isFile() || _0x1428f5.isSymbolicLink()) {
          return operationFailure("SKILL_MD_READ_FAILED", "SKILL.md is not a plain file.");
        }
        if (_0x1428f5.size > MAX_SKILL_MD_BYTES) {
          return operationFailure("SKILL_MD_TOO_LARGE", "SKILL.md exceeds the supported size limit.");
        }
        _0x2d8939 = await readFile(_0x573062, "utf8");
      } catch (error_594aa4) {
        return operationFailure(error_594aa4?.code === "ENOENT" ? "SKILL_MD_NOT_FOUND" : "SKILL_MD_READ_FAILED", error_594aa4?.message || "Unable to read SKILL.md.");
      }
      const agentSkillMarkdown = parseAgentSkillMarkdown(_0x2d8939, {
        packageId: NodePathDefault.basename(_0xacb0ae),
        source: "installed"
      });
      if (!agentSkillMarkdown.ok) {
        return operationFailure(agentSkillMarkdown.errorCode, agentSkillMarkdown.message);
      }
      const id = agentSkillMarkdown.skill.id;
      const _0x1b0926 = NodePathDefault.resolve(skillsRoot, id);
      if (!isInsideRoot(skillsRoot, _0x1b0926) || NodePathDefault.dirname(_0x1b0926) !== skillsRoot) {
        return operationFailure("SKILL_DESTINATION_INVALID", "Skill destination is invalid.");
      }
      if (await pathExists(_0x1b0926)) {
        return operationFailure("SKILL_ALREADY_INSTALLED", "Skill " + id + " is already installed.");
      }
      const _0xe30d89 = NodePathDefault.join(userDataRoot, "skill-install-staging");
      const _0x1565f7 = NodePathDefault.join(_0xe30d89, id + "-" + randomUUID());
      const resourceSnapshot = await readResourceSnapshot(_0xacb0ae);
      const isPlainDirectory2 = await isPlainDirectory(NodePathDefault.join(_0xacb0ae, "scripts"));
      try {
        await mkdir(_0x1565f7, {
          recursive: true
        });
        await writeFile(NodePathDefault.join(_0x1565f7, "SKILL.md"), _0x2d8939, "utf8");
        if (resourceSnapshot.resources.length > 0) {
          const _0x363d1b = NodePathDefault.join(_0x1565f7, "references");
          await mkdir(_0x363d1b, {
            recursive: true
          });
          for (const _0x534b17 of resourceSnapshot.resources) {
            await writeFile(NodePathDefault.join(_0x363d1b, NodePathDefault.basename(_0x534b17.name)), _0x534b17.content, "utf8");
          }
        }
        await rename(_0x1565f7, _0x1b0926);
      } catch (error_504129) {
        if (error_504129?.code === "EEXIST") {
          return operationFailure("SKILL_ALREADY_INSTALLED", "Skill " + id + " is already installed.");
        }
        return operationFailure("SKILL_INSTALL_FAILED", error_504129?.message || "Skill installation failed.");
      } finally {
        if (isInsideRoot(_0xe30d89, _0x1565f7)) {
          await rm(_0x1565f7, {
            recursive: true,
            force: true
          }).catch(() => {});
        }
      }
      return {
        success: true,
        canceled: false,
        skillId: id,
        rootPath: _0x1b0926,
        importedResources: resourceSnapshot.resources.length,
        skippedResources: Math.max(0, resourceSnapshot.resourceNames.length - resourceSnapshot.resources.length),
        scriptsSkipped: isPlainDirectory2
      };
    },
    async saveManagedDefinition(_0x11a42a = {}) {
      const _0x4f2798 = _0x11a42a?.mode === "update" ? "update" : "create";
      const response_2e3dc4 = serializeManagedAgentSkillDefinition(_0x11a42a);
      if (!response_2e3dc4.ok) {
        return operationFailure(response_2e3dc4.errorCode, response_2e3dc4.message);
      }
      const {
        userDataRoot: userDataRoot,
        skillsRoot: skillsRoot
      } = _0x4699cd();
      await mkdir(skillsRoot, {
        recursive: true
      });
      const id = response_2e3dc4.definition.id;
      const _0x590d0c = NodePathDefault.resolve(skillsRoot, id);
      if (!isInsideRoot(skillsRoot, _0x590d0c) || NodePathDefault.dirname(_0x590d0c) !== skillsRoot) {
        return operationFailure("SKILL_DESTINATION_INVALID", "Skill destination is invalid.");
      }
      if (_0x4f2798 === "create") {
        if (await pathExists(_0x590d0c)) {
          return operationFailure("SKILL_ALREADY_INSTALLED", "Skill " + id + " is already installed.");
        }
        const _0x4d1077 = NodePathDefault.join(userDataRoot, "skill-install-staging");
        const _0x243374 = NodePathDefault.join(_0x4d1077, id + "-" + randomUUID());
        try {
          await mkdir(_0x243374, {
            recursive: true
          });
          await writeFile(NodePathDefault.join(_0x243374, "SKILL.md"), response_2e3dc4.markdown, "utf8");
          await rename(_0x243374, _0x590d0c);
        } catch (error_32094) {
          if (error_32094?.code === "EEXIST") {
            return operationFailure("SKILL_ALREADY_INSTALLED", "Skill " + id + " is already installed.");
          }
          return operationFailure("SKILL_SAVE_FAILED", error_32094?.message || "Skill save failed.");
        } finally {
          if (isInsideRoot(_0x4d1077, _0x243374)) {
            await rm(_0x243374, {
              recursive: true,
              force: true
            }).catch(() => {});
          }
        }
        return {
          success: true,
          canceled: false,
          skillId: id,
          mode: _0x4f2798
        };
      }
      if (!(await isPlainDirectory(_0x590d0c))) {
        return operationFailure("SKILL_NOT_FOUND", "Skill " + id + " was not found.");
      }
      const _0x427beb = NodePathDefault.join(_0x590d0c, "SKILL.md");
      try {
        const _0x15aa39 = await lstat(_0x427beb);
        if (!_0x15aa39.isFile() || _0x15aa39.isSymbolicLink() || _0x15aa39.size > MAX_SKILL_MD_BYTES) {
          return operationFailure("SKILL_NOT_EDITABLE", "Skill is not editable in the app.");
        }
        const file = await readFile(_0x427beb, "utf8");
        const agentSkillMarkdown = parseAgentSkillMarkdown(file, {
          packageId: id,
          source: "installed"
        });
        if (!agentSkillMarkdown.ok || agentSkillMarkdown.skill.id !== id || agentSkillMarkdown.skill.managedBy !== MANAGED_AGENT_SKILL_OWNER) {
          return operationFailure("SKILL_NOT_EDITABLE", "Skill is not editable in the app.");
        }
      } catch (error_2f5fd7) {
        return operationFailure(error_2f5fd7?.code === "ENOENT" ? "SKILL_NOT_FOUND" : "SKILL_SAVE_FAILED", error_2f5fd7?.message || "Skill save failed.");
      }
      const _0x17a586 = NodePathDefault.join(_0x590d0c, ".SKILL.md." + randomUUID() + ".tmp");
      try {
        await writeFile(_0x17a586, response_2e3dc4.markdown, "utf8");
        await rename(_0x17a586, _0x427beb);
      } catch (error_508571) {
        return operationFailure("SKILL_SAVE_FAILED", error_508571?.message || "Skill save failed.");
      } finally {
        await rm(_0x17a586, {
          force: true
        }).catch(() => {});
      }
      return {
        success: true,
        canceled: false,
        skillId: id,
        mode: _0x4f2798
      };
    },
    async deleteInstalled(_0x4eb006 = {}) {
      const _0x403d34 = String(_0x4eb006?.id || "").trim().toLowerCase();
      if (!/^[a-z0-9][a-z0-9-]{0,63}$/.test(_0x403d34)) {
        return operationFailure("INVALID_SKILL_ID", "Skill id is invalid.");
      }
      if (_0x4eb006?.confirmed !== true) {
        return operationFailure("SKILL_DELETE_CONFIRMATION_REQUIRED", "Deleting a Skill requires explicit confirmation.");
      }
      const {
        skillsRoot: skillsRoot
      } = _0x4699cd();
      await mkdir(skillsRoot, {
        recursive: true
      });
      const _0x1e95fe = NodePathDefault.resolve(skillsRoot, _0x403d34);
      if (!isInsideRoot(skillsRoot, _0x1e95fe) || NodePathDefault.dirname(_0x1e95fe) !== skillsRoot) {
        return operationFailure("SKILL_DESTINATION_INVALID", "Skill destination is invalid.");
      }
      if (!(await isPlainDirectory(_0x1e95fe))) {
        return operationFailure("SKILL_NOT_FOUND", "Skill " + _0x403d34 + " was not found.");
      }
      const _0xffd939 = NodePathDefault.join(_0x1e95fe, "SKILL.md");
      try {
        const _0x253f1a = await lstat(_0xffd939);
        if (!_0x253f1a.isFile() || _0x253f1a.isSymbolicLink()) {
          return operationFailure("SKILL_DELETE_FAILED", "Skill package is not a plain package.");
        }
        const agentSkillMarkdown = parseAgentSkillMarkdown(await readFile(_0xffd939, "utf8"), {
          packageId: _0x403d34,
          source: "installed"
        });
        if (!agentSkillMarkdown.ok || agentSkillMarkdown.skill.id !== _0x403d34) {
          return operationFailure("SKILL_DELETE_FAILED", "Skill package identity is invalid.");
        }
        await rm(_0x1e95fe, {
          recursive: true,
          force: false
        });
      } catch (error_51f3e6) {
        return operationFailure(error_51f3e6?.code === "ENOENT" ? "SKILL_NOT_FOUND" : "SKILL_DELETE_FAILED", error_51f3e6?.message || "Skill deletion failed.");
      }
      return {
        success: true,
        canceled: false,
        skillId: _0x403d34
      };
    }
  };
}
export const agentSkillCapabilityInternals = Object.freeze({
  isInsideRoot: isInsideRoot,
  pathExists: pathExists
});
