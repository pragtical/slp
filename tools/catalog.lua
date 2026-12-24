---Print the language table using the same non-executing readers as the worker.

local dir = debug.getinfo(1, "S").source:match("^@(.+[/\\])") or "./"
local gen = dofile(dir .. "generator.lua")
local Definitions = require "plugins.slp.protocol.definitions"
local Documentation = require "plugins.slp.protocol.documentation"
local Languages = require "plugins.slp.protocol.languages"
local Interfaces = require "plugins.slp.libraries.interfaces"
local Scanner = require "plugins.slp.scanners.scanner"

---Visit the interface files under a library root.
---@param root string
---@param language string
---@param read function
local function visit(root, language, read)
  for _, file in ipairs(assert(system.list_dir(root))) do
    local path = root .. "/" .. file
    local info = assert(system.get_file_info(path))
    if info.symlink then
      -- Match the project walker.
    elseif info.type == "dir" then
      visit(path, language, read)
    elseif
      Languages.matches(language, path)
      or Interfaces.annotated(path, language, "bundled")
    then
      local lines = Scanner.lines(gen.read(path))
      local ok, tags =
        pcall(Interfaces.scan, language, path, lines, nil, "bundled")
      if not ok then error(path .. ": " .. tags) end
      for _, tag in ipairs(tags) do
        read(tag, path)
      end
    end
  end
end

---Compute the language catalog row and optional documentation diagnostics.
---@param entry table
---@param check? boolean
local function row(entry, check)
  local spec = entry.spec
  local folder = entry.rule
  local root = gen.languages .. "/" .. folder
  local rules = gen.read(root .. "/rules.lua")
  local style = rules:match('%["style"%]%s*=%s*"(%w+)"')
    or rules:match('style%s*=%s*"(%w+)"')
    or "specialized"
  local names, signatures, documented, declarations = 0, 0, 0, 0
  Definitions.words(spec, function() names = names + 1 end)
  visit(root .. "/libraries", spec.language, function(tag, path)
    declarations = declarations + 1
    names = names + 1
    if tag.signature then signatures = signatures + 1 end
    if Documentation.has_summary(tag.documentation) then
      documented = documented + 1
    elseif check then
      local label = (tag.scope and tag.scope .. "." or "")
        .. tag.name
        .. (tag.signature or "")
      print(("%s:%d  %s"):format(path:sub(#gen.languages + 2), tag.line, label))
    end
  end)
  ---Build a repository link relative to the documentation directory.
  ---@param title string|integer
  ---@param path string
  local function link(title, path)
    return ("[%s](../languages/%s/%s)"):format(title, folder, path)
  end
  local includes = table.concat(spec.include or {}, ", ")
  local scanner = style == "sql" and "SQL" or style:gsub("^%l", string.upper)
  return ("| %s | %s | %d | %s | %d/%d | %s |"):format(
    link(spec.language, "definitions.lua"),
    link(scanner, "rules.lua"),
    names,
    link(signatures, "libraries/"),
    documented,
    declarations,
    includes ~= "" and includes or "—"
  ),
    declarations - documented
end

---Compare indexed declarations with an independent list of expected names.
---@param entry table
---@param path string
local function check_inventory(entry, path)
  local include, result = gen.inventory(gen.read(path))
  local expected = result()
  visit(
    gen.languages .. "/" .. entry.rule .. "/libraries",
    entry.spec.language,
    include
  )
  local missing, gaps = result()
  if missing == 0 then
    print(
      ("All reference declarations found in %s (%d)"):format(
        entry.rule,
        expected
      )
    )
  else
    for _, name in ipairs(gen.keys(gaps)) do
      print(("%s: %dx %s"):format(entry.rule, gaps[name], name))
    end
  end
  return missing, expected
end

gen.main(function(args)
  local catalog = assert(Definitions.load())
  Languages.configure(catalog)
  table.sort(
    catalog.entries,
    function(a, b) return a.spec.language:lower() < b.spec.language:lower() end
  )
  if args[1] == "check-inventory" then
    assert(
      args[2] and args[3],
      "Expected a package and a reference inventory file"
    )
    for _, entry in ipairs(catalog.entries) do
      if args[2] == entry.rule then
        local missing = check_inventory(entry, args[3])
        assert(
          missing == 0,
          missing .. " expected declarations missing from " .. entry.rule
        )
        return
      end
    end
    error("Unknown language package")
  end
  if args[1] == "check-inventories" then
    local directory =
      assert(args[2], "Expected a reference inventory directory")
    local missing, expected = 0, 0
    for _, entry in ipairs(catalog.entries) do
      local path = directory .. PATHSEP .. entry.rule .. ".names"
      local gaps, count = check_inventory(entry, path)
      missing = missing + gaps
      expected = expected + count
    end
    assert(missing == 0, missing .. " expected declarations missing")
    print(
      ("Matched %d entries across %d packages"):format(
        expected,
        #catalog.entries
      )
    )
    return
  end
  local check = args[1] == "check-docs"
  local missing, found = 0, 0
  for _, entry in ipairs(catalog.entries) do
    if not check or not args[2] or args[2] == entry.rule then
      local summary, gaps = row(entry, check)
      if not check then print(summary) end
      missing = missing + gaps
      found = found + 1
    end
  end
  assert(found > 0, "Unknown language package")
  if check then
    assert(missing == 0, missing .. " declarations need documentation")
    print(("All declarations documented in %d package(s)"):format(found))
  end
end)
