---Build offline reference cards from pinned local ISA inventories.
---See docs/catalogs.md for the input versions and preparation commands.

local dir = debug.getinfo(1, "S").source:match("^@(.+[/\\])") or "./"
local gen = dofile(dir .. "generator.lua")
local Interfaces = require "plugins.slp.libraries.interfaces"
local Scanner = require "plugins.slp.scanners.scanner"
local common = require "core.common"

---Render the instruction inventory as grouped interface files.
---@param name string
---@param item table
local function render(name, item)
  local syntax = name .. (item.args ~= "" and " " .. item.args or "")
  local text = assert(item.doc, name)
  assert(
    not text:find("\r") and #text > 4 and not text:find("No synopsis"),
    name
  )
  local parts = {
    "--- " .. text:gsub("\n", "\n--- "):gsub(" \n", "\n"),
    "---@instruction " .. name,
    "---@syntax " .. syntax,
    "---@provider " .. item.provider,
    "---@example " .. assert(item.example, name),
  }
  return table.concat(parts, "\n") .. "\n"
end

---Compare the generated instruction records with the checked-in catalog.
---@param language string
---@param files table
---@param inventory table
local function verify(language, files, inventory)
  local seen = {}
  for file, text in pairs(files) do
    if file:match("%.api$") then
      local tags =
        Interfaces.scan(language, file, Scanner.lines(text), nil, "bundled")
      for _, tag in ipairs(tags) do
        local name = tag.name
        assert(not seen[name], "Duplicate instruction " .. name)
        assert(
          tag.kind == "instruction"
            and tag.documentation
            and tag.declaration
            and tag.extra.examples
            and tag.extra.provider,
          "Incomplete instruction " .. name
        )
        seen[name] = true
      end
    end
  end
  local count = 0
  for name in pairs(inventory) do
    assert(seen[name], "Missing upstream instruction " .. name)
    count = count + 1
  end
  assert(count > 0, "Empty architecture inventory")
  print(
    ("%s: %d upstream mnemonics covered, %d documented names"):format(
      language,
      count,
      #gen.keys(seen)
    )
  )
end

gen.main(function(args)
  local arch = args[1]
  assert(
    arch == "x86" or arch == "riscv",
    "Expected x86 or riscv and source paths"
  )
  local check = args[#args] == "check"
  if check then table.remove(args) end
  local folder = gen.languages .. "/assembly_" .. arch .. "/libraries/stdlib/"
  local language = arch == "x86" and "x86 Assembly" or "RISC-V Assembly"
  local generate = dofile(dir .. "assembly_" .. arch .. ".lua")
  local records, inventory, license = generate(gen, args[2], args[3], args[4])
  local groups, files = {}, { LICENSE = license }
  for _, name in ipairs(gen.keys(records)) do
    local item = records[name]
    local file = item.group .. ".api"
    assert(file:match("^[%w_-]+%.api$"), file)
    groups[file] = groups[file] or {}
    table.insert(groups[file], render(name, item))
  end
  for file, blocks in pairs(groups) do
    files[file] = table.concat(blocks, "\n")
  end
  verify(language, files, inventory)
  if not check and not system.get_file_info(folder) then
    assert(common.mkdirp(folder))
  end
  for _, file in ipairs(system.list_dir(folder) or {}) do
    if file:match("%.api$") then
      assert(files[file], "Review stale file " .. folder .. file)
    end
  end
  for _, file in ipairs(gen.keys(files)) do
    if check then
      assert(gen.read(folder .. file) == files[file], "Out of date: " .. file)
    else
      gen.write(folder .. file, files[file])
    end
  end
end)
