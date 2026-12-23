local Search = require "plugins.slp.importsearch"
local Imports = require "plugins.slp.imports"

local closers = { ["<"] = ">", ['"'] = '"' }
local contexts = {
  Imports.header(
    '^%s*#%s*[Ii][Nn][Cc][Ll][Uu][Dd][Ee]%s*[<"]()[^>"\n]*()',
    closers
  ),
  Imports.header('^%s*#%s*%+%s*[<"]()[^>"\n]*()', closers),
}

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    env = { "INCLUDE" },
    literal = true,
    files = { "?" },
    relative = true,
  },
  contexts = contexts,
  conditionals = {
    marker = "#",
    pragma = "skip",
    error = "skip",
    warning = "skip",
  },
  header_extensions = { iss = true, inno = true },
  imports = { ["#"] = Imports.from_headers(contexts, true) },
  embeddings = {
    host_library = { Pascal = true },
    scan = function(_, text, in_code, emit)
      local section = text:match("^%s*%[([%w_]+)%]")
      if section then return section:lower() == "code" end
      if in_code then
        -- Preprocessor directives remain in the host, including in [Code].
        if not text:match("^%s*#%s*[%a_]") then emit(1, #text + 1, "Pascal") end
        return true
      end
    end,
  },
  interface = {
    extension = "iss",
    comment = "///",
    forms = {
      { "function", "function $name$args: $result;" },
      { "function", "procedure $name$args;" },
    },
  },
  interpolation = {
    { unquoted = true, quotes = { '"', "'" }, { "{#", "}" } },
  },
  declaration = function(s, t, text)
    if t.text == "#" then
      local col, name = text:match("^%s*#define%s+()([%w_]+)")
      if name then
        s:emit({ line = t.line, col = col, text = name }, "constant")
      end
    end
  end,
  name = "innosetup",
  style = "code",
  comment = ";",
  functions = "procedure function",
  fold = true,
  blocks = "end",
}
