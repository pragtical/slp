---Configure Ring declarations and expressions embedded in strings.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

---Check whether the string supports formatted expressions.
---@param before string
local function formatted(before)
  local call = before:lower():match("([%w_]+)%s*%(%s*$")
  return call == "print" or call == "puts" or call == "qputs"
end

local each = { separators = { ["in"] = true } }

return require("plugins.slp.scanners.language").build {
  file_paths = { { "^%s*load%s+", fold = true, quotes = '"' } },
  import_search = Search.new {
    ---Discover dependency sources from the project's local package metadata.
    ---@param project table
    packages = function(project)
      project.add("bin")
      project.add("bin/load")
      project.add("libraries", nil, ".")
      Search.paths(project.getenv("PATH"), project.platform, function(dir)
        if dir:gsub("\\", "/"):lower():match("/ring/bin/?$") then
          project.cache(dir)
          project.cache(dir .. "/load")
        end
      end)
    end,
    literal = true,
    files = { "?" },
    relative = true,
  },
  imports = { ["load"] = Imports.literal('^%s*%w+%s+"([^"]+)"') },
  loops = { ["for"] = each, foreach = each },
  construction = {
    patterns = { "%f[%w_]new%s+" },
    separators = { ["."] = true },
    kinds = { "class" },
    method = "init",
  },
  signature_pattern = "^%s+([%w_,%s]+)",
  interface = {
    extension = "ring",
    comment = "#",
    forms = {
      { "import", 'load "$module"' },
      { "class", "class $name from $base", "" },
      { "class", "class $name", "" },
      { "function", "func $name $arguments" },
      { "function", "func $name" },
    },
    ---Classify functions declared inside an owner as methods.
    ---@param tag slp.tag
    ---@param item table
    finish = function(tag, item)
      if tag.kind == "function" then
        if tag.scope then tag.kind = "method" end
        tag.signature = "(" .. (item.arguments or "") .. ")"
      end
    end,
  },
  quotes = { { "`", "`" } },
  interpolation = {
    {
      interface = {
        extension = "ring",
        comment = "#",
        forms = {
          { "import", 'load "$module"' },
          { "class", "class $name from $base", "" },
          { "class", "class $name", "" },
          { "function", "func $name $arguments" },
          { "function", "func $name" },
        },
        ---Classify functions declared inside an owner as methods.
        ---@param tag slp.tag
        ---@param item table
        finish = function(tag, item)
          if tag.kind == "function" then
            if tag.scope then tag.kind = "method" end
            tag.signature = "(" .. (item.arguments or "") .. ")"
          end
        end,
      },
      quotes = { '"', "'", "`" },
      prefix = "[%w_]+%s*%(%s*$",
      select = formatted,
      escape = "\\",
      { "#{", "}" },
    },
  },
  bases = { extends = true, is = true },
  name = "Ring",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  functions = "func def",
  fold = true,
  blocks = "end",
}
