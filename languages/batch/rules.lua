---Index batch labels and variables and offer command switches.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"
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
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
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
    ---Extract the invoked command from its argument list.
    ---@param args string[]
    command = function(args)
      local name = args[1]:gsub("^@", "")
      if name:lower() ~= "rem" and name:sub(1, 1) ~= ":" then return name end
    end,
    ---Offer switches applicable to this invocation and its existing arguments.
    ---@param tag slp.tag
    ---@param doc core.doc
    ---@param used table
    ---@param offer function
    options = function(tag, doc, used, offer)
      if tag.interface and not tag.user then
        offer("/?", "Display help for this command.", 70)
      end
    end,
  },
  ---Choose the syntax identifier used in Markdown examples.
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
