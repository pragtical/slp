local Search = require "plugins.slp.importsearch"
local Imports = require "plugins.slp.imports"
local External = require "plugins.slp.languages.sh.completions"

local parse_import =
  Imports.literal('^%s*@?[Cc][Aa][Ll][Ll]%s+"?([%w_./\\\\%-]+)')

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "^%s*@?call%s+",
      fold = true,
      quotes = '"',
      backslash = true,
      bare = "[%w_+./\\%-]*",
      reject = "[%%!]",
    },
  },
  import_search = Search.new {
    env = { "PATH" },
    literal = true,
    files = { "?" },
    relative = true,
    names = function(spec)
      local name = spec:lower()
      if name:match("%.bat$") or name:match("%.cmd$") then return spec end
    end,
  },
  imports = { ["call"] = parse_import, ["@"] = parse_import },
  commands = {
    kinds = { keyword = true, ["function"] = true },
    fold = true,
    observe = true,
    path = true,
    external = External.lookup,
    option = "^[/%-][%w?%-]*$",
    suffix = "^[%w?%-]*()",
    quotes = { ['"'] = true },
    escape = "^",
    separators = { ["|"] = true, ["&"] = true, ["("] = true, [")"] = true },
    command = function(args)
      local name = args[1]:gsub("^@", "")
      if name:lower() ~= "rem" and name:sub(1, 1) ~= ":" then return name end
    end,
    options = function(tag, doc, used, offer)
      if tag.interface and not tag.user then
        offer("/?", "Display help for this command.", 70)
      end
    end,
  },
  code_fence = function() return "bat" end,
  interpolation = {
    {
      unquoted = true,
      quotes = { '"', "'" },
      escapes = { "%%" },
      { "%", "%", names = true },
      { "!", "!", names = true },
    },
  },
  records = {
    { "label", "^:()([%w_%.%-]+)" },
    { "variable", '^@?set%s+"?()([%w_]+)=' },
  },
  fold = true,
  name = "Batch",
  style = "assembly",
  comment = "rem",
}
