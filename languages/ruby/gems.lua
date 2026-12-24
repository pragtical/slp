---Discover Ruby load paths from installed gem directories.

local Search = require "plugins.slp.libraries.importsearch"

-- A gem can export an unrelated require path. Restrict the search to
-- installed specs in the bundle when there is a lockfile.
---@param project slp.package_root
return function(project)
  local lock = project.read("Gemfile.lock")
  local allowed = {}
  for line in (lock or ""):gmatch("[^\r\n]+") do
    local name, version = line:match("^    ([%w_.-]+) %(([%w_.-]+)%)")
    if name then allowed[name .. "-" .. version] = true end
  end
  ---Register a local gem source directory.
  ---@param base slp.location
  ---@param path string
  local function gems(base, path)
    for _, gem in ipairs(base.dirs(path)) do
      if not lock or allowed[gem] then
        base.add(path .. "/" .. gem .. "/lib")
      end
    end
  end
  ---Locate gems in the configured bundle tree.
  ---@param base slp.location
  ---@param path string
  local function bundle(base, path)
    for _, version in ipairs(base.dirs(path)) do
      gems(base, path .. "/" .. version .. "/gems")
    end
  end
  bundle(project, "vendor/bundle/ruby")
  gems(project, "vendor/bundle/gems")
  local path = project.getenv("BUNDLE_PATH")
  if path then
    local root = project.at(path)
    if root then
      bundle(root, "ruby")
    else
      bundle(project, path .. "/ruby")
    end
  end
  ---List installed versions from a gem directory.
  ---@param dir string
  local function installed(dir)
    local base = project.at(dir)
    if base then gems(base, "gems") end
  end
  Search.paths(project.getenv("GEM_HOME"), project.platform, installed)
  Search.paths(project.getenv("GEM_PATH"), project.platform, installed)
  if project.home then
    local user = project.at(project.home .. "/.gem")
    if user then bundle(user, "ruby") end
  end
  if project.platform ~= "Windows" then
    for _, dir in ipairs {
      "/usr/lib/ruby/gems",
      "/var/lib/gems",
      "/usr/local/lib/ruby/gems",
    } do
      local root = project.at(dir)
      if root then
        for _, version in ipairs(root.dirs()) do
          gems(root, version .. "/gems")
        end
      end
    end
  end
end
