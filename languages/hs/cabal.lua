---Locate Haskell module roots for Cabal packages.

-- Cabal lists source packages in a whitespace or comma separated field.
-- Handle simple local paths and one level of directory globs.
---@param project slp.package_root
return function(project)
  local text = project.read("cabal.project") or ""
  local active
  for line in text:gmatch("[^\r\n]+") do
    local field, value = line:match("^([%w-]+):%s*(.*)$")
    if field then
      active = field == "packages" or field == "optional-packages"
    end
    if active then
      for item in (value or line):gsub("%-%-.*", ""):gmatch("[^%s,]+") do
        local path =
          item:gsub("^%./", ""):gsub("/[^/]*%.cabal$", ""):gsub("/+$", "")
        local folder = path:match("^(.-)/%*$")
        if folder then
          project.add(folder, nil, ".")
        elseif path ~= "." then
          project.add(path)
        end
      end
    end
  end
  project.add(".stack-work/unpacked", nil, ".")
end
