---Locate Elixir module sources in Mix dependencies.

---@param project slp.package_root
return function(project)
  local deps = project.getenv("MIX_DEPS_PATH")
  if deps then
    local cache = project.at(deps)
    if cache then
      cache.add("", nil, ".")
    else
      project.add(deps, nil, ".")
    end
  else
    project.add("deps", nil, ".")
  end
  project.add("apps", nil, ".")
end
