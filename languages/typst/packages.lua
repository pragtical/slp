---Locate package entry points for Typst imports.

-- Typst separates local packages from downloaded, versioned packages.
---@param project slp.package_root
return function(project)
  ---Register the package cache below this directory.
  ---@param path string
  local function packages(path)
    local root = project.at(path)
    if not root then return end
    root.add("", function(spec, files)
      if spec:sub(1, 1) ~= "@" then return end
      local dir = files[1]:match("^([%w_-]+/[%w_-]+/%d+%.%d+%.%d+[%w.-]*)$")
      if not dir then return end
      local manifest = root.read(dir .. "/typst.toml")
      if not manifest then return end
      local file = ("\n" .. manifest):match(
        '\n%s*entrypoint%s*=%s*"([^"]+%.typ)"'
      )
      if file then return { dir .. "/" .. file:gsub("^%./", "") } end
    end)
  end
  packages(project.getenv("TYPST_PACKAGE_PATH"))
  packages(project.getenv("TYPST_PACKAGE_CACHE_PATH"))
  ---Resolve an environment override or its platform default.
  ---@param variable string
  ---@param fallback string
  local function base(variable, fallback)
    local root = project.getenv(variable)
      or project.home and project.home .. fallback
    if root then packages(root .. "/typst/packages") end
  end
  if project.platform == "Windows" then
    base("APPDATA", "/AppData/Roaming")
    base("LOCALAPPDATA", "/AppData/Local")
  elseif project.platform == "Mac OS X" then
    base("XDG_DATA_HOME", "/Library/Application Support")
    base("XDG_CACHE_HOME", "/Library/Caches")
  else
    base("XDG_DATA_HOME", "/.local/share")
    base("XDG_CACHE_HOME", "/.cache")
  end
end
