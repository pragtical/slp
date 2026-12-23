-- GCC and Clang print the effective include search order on stderr.
local function parse(output)
  local paths, active = {}, false
  for line in output:gmatch("[^\r\n]+") do
    if line:find("#include <...> search starts here:", 1, true) then
      active = true
    elseif active then
      if line:find("End of search list.", 1, true) then break end
      local path = line:match("^%s+(.+)$")
      if path and not path:match("%(framework directory%)$") then
        paths[#paths + 1] = path
      end
    end
  end
  if #paths > 0 then return paths end
  return nil, "No compiler include search list found"
end

return function(dialect, variable)
  return {
    literal = true,
    prefer_installed = true,
    packages = function(project)
      local triplet = project.getenv("VCPKG_DEFAULT_TRIPLET")
      local function installed(base, name)
        if triplet then
          base.add(name .. "/" .. triplet .. "/include")
        else
          base.add(name, nil, "^[%w_-]+$", "include")
        end
      end
      installed(project, "vcpkg_installed")
      local cache = project.at(project.getenv("VCPKG_ROOT"))
      if cache then installed(cache, "installed") end
    end,
    children = true,
    relative = true,
    roots = function(add, platform, getenv, variants)
      local windows = platform == "Windows"
      local function list(name)
        local value = getenv(name) or ""
        for path in value:gmatch(windows and "[^;]+" or "[^:]+") do
          add((path:gsub('^"(.*)"$', "%1")))
        end
      end
      list("CPATH")
      list(variable)
      if windows then
        list("INCLUDE")
        local prefix = getenv("MINGW_PREFIX")
        if prefix then add(prefix .. "/include") end
      else
        if dialect == "c++" then
          local sdk = getenv("SDKROOT")
          if sdk then add(sdk .. "/usr/include/c++/v1") end
          add("/Library/Developer/CommandLineTools/usr/include/c++/v1")
          add("/usr/local/include/c++/v1")
          add("/usr/include/c++/v1")
          if variants then variants("/usr/include/c++", "^%d[%d.]*$") end
        end
        if platform == "Mac OS X" then
          local sdk = getenv("SDKROOT")
          if sdk then add(sdk .. "/usr/include") end
          add("/opt/homebrew/include")
          add("/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/include")
        end
        add("/usr/local/include")
        add("/usr/include")
      end
    end,
    probe = { args = { "-E", "-x", dialect, "-", "-v" }, parse = parse },
  }
end
