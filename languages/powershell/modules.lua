---Search installed PowerShell module directories for source files.

local Search = require "plugins.slp.libraries.importsearch"

---@param project slp.package_root
return function(project)
  ---Search a PowerShell module root for installed packages.
  ---@param root string
  local function modules(root)
    local base = project.at(root)
    if not base then return end
    base.add("", function(spec, files)
      if not spec:match("^[%w_.-]+$") or spec:match("%.psm?1$") then return end
      local versions = {}
      for _, dir in ipairs(base.dirs(spec)) do
        if dir:match("^%d+%.[%d.]+$") then versions[#versions + 1] = dir end
      end
      table.sort(versions, function(a, b)
        ---Normalize case for a module lookup.
        ---@param value string
        local function key(value)
          return (
            value:gsub(
              "%d+",
              function(part)
                return string.format("%08d", tonumber(part:sub(1, 8)))
              end
            )
          )
        end
        return key(a) > key(b)
      end)
      local paths = {}
      for _, version in ipairs(versions) do
        paths[#paths + 1] = spec .. "/" .. version .. "/" .. spec .. ".psm1"
      end
      for _, file in ipairs(files) do
        paths[#paths + 1] = file
      end
      return paths
    end)
  end
  Search.paths(project.getenv("PSModulePath"), project.platform, modules)
end
