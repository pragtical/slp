---Locate imported stylesheets in installed packages.

local Search = require "plugins.slp.libraries.importsearch"

-- Node packages can expose a stylesheet independently of their JS entry.
---@param project slp.package_root
return function(project)
  project.add("node_modules", function(spec, files)
    local path = spec:gsub("^pkg:", "")
    local name, subpath = path:match("^(@[^/]+/[^/]+)(.*)$")
    if not name then
      name, subpath = path:match("^([^/]+)(.*)$")
    end
    if not name then return end
    local data =
      Search.json(project.read("node_modules/" .. name .. "/package.json"))
    local entry = data.exports
    if type(entry) == "table" then entry = entry["." .. subpath] or entry end
    local fields = type(entry) == "table" and entry or {}
    local paths = {}
    local sass = files[1]:match("%.s[ac]ss$")
    ---Add an eligible stylesheet entry from a dependency.
    ---@param target table|string
    local function add(target)
      if
        type(target) == "string"
        and (target:match("%.css$") or sass and target:match("%.s[ac]ss$"))
      then
        paths[#paths + 1] = name .. "/" .. target:gsub("^%./", "")
      end
    end
    if sass then add(fields.sass) end
    add(fields.style)
    add(fields.default)
    add(entry)
    if subpath == "" then
      if sass then add(data.sass) end
      add(data.style)
    end
    for _, file in ipairs(files) do
      if file:match("%.css$") or sass then paths[#paths + 1] = file end
    end
    return paths
  end)
end
