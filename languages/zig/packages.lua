---Locate Zig dependency roots and their importable source files.

-- A dependency can be a local path or a hash in the project's zig-pkg
-- directory. Do not run build.zig to interpret custom module wiring.
---@param project slp.package_root
return function(project)
  local manifest = project.read("build.zig.zon")
  if not manifest then return end
  local deps = manifest:match("%.dependencies%s*=%s*%.(%b{})")
  if not deps then return end
  for name, entry in deps:gmatch('%.(@?"?[%w_-]+"?)%s*=%s*%.(%b{})') do
    local module = name:gsub('^@"(.-)"$', "%1")
    local hash = entry:match('%.hash%s*=%s*"([%w_+.-]+)"')
    local path = entry:match('%.path%s*=%s*"([^"]+)"')
    ---Resolve the dependency being imported to candidate source targets.
    ---@param spec table
    local function targets(spec)
      if spec == module then
        return {
          "src/root.zig",
          "src/" .. module .. ".zig",
          "root.zig",
          module .. ".zig",
        }
      end
    end
    if path then
      project.add(path:gsub("^%./", ""), targets)
    elseif hash then
      project.add("zig-pkg/" .. hash, targets)
    end
  end
end
