---Index Make targets, variable declarations and included files.

local Search = require "plugins.slp.libraries.importsearch"
local Embedding = require "plugins.slp.scanners.embedding"

---Record literal operands of an include directive.
---@param text string
---@param add function
local parse_import = function(text, add)
  local files = text:match("^%s*%-?s?include%s+([^#]+)")
  if files then
    for path in files:gmatch("%S+") do
      if path:match("^[%w_./%-]+$") then add(path) end
    end
  end
end

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "^%s*%-?include%s+",
      "^%s*sinclude%s+",
      quotes = "",
      bare = "[%w_+./%-]*",
    },
  },
  import_search = Search.new {
    unix = { "/usr/local/include", "/usr/gnu/include", "/usr/include" },
    literal = true,
    files = { "?" },
    relative = true,
  },
  imports = {
    ["include"] = parse_import,
    ["sinclude"] = parse_import,
    ["-"] = parse_import,
  },
  embeddings = {
    ---Emit guest regions and carry unfinished delimiters to the next line.
    ---@param spec table
    ---@param text string
    ---@param previous? table
    ---@param emit function
    ---@param line integer
    ---@param path? string
    scan = function(spec, text, previous, emit, line, path)
      ---Project the recipe range as shell code.
      ---@param first integer
      ---@param stop integer
      ---@param language string
      local function shell(first, stop, language)
        local i = first
        while i < stop do
          local start, open = text:match("()%$([({])", i)
          if not start or start >= stop then break end
          local close = open == "(" and ")" or "}"
          i = start + 2
          if text:sub(start - 1, start - 1) ~= "$" then
            emit(first, start, language)
            i = text:match("^%b" .. open .. close .. "()", start + 1)
              or stop + 1
            first = i
          end
        end
        if first <= stop then emit(first, stop, language) end
      end
      return Embedding.markers(spec, text, previous, shell, line, path)
    end,
    { open = "^\t[@+%-]*", close = "\n", language = "Shell script" },
    { open = "%$%(shell%s+", close = "%)", language = "Shell script" },
    { open = "%$[{]shell%s+", close = "}", language = "Shell script" },
  },
  interpolation = {
    {
      unquoted = true,
      quotes = { '"', "'" },
      escapes = { "$$" },
      { "$(", ")", names = true, library = true },
      { "${", "}", names = true, library = true },
    },
  },
  records = {
    { "variable", "^define%s+()([%w_.%-]+)" },
    { "variable", "^export%s+()([%w_.%-]+)%s*[:%?%+]?=" },
    { "variable", "^()([%w_%.%-]+)%s*[:%?%+]?=" },
    { "target", "^()([%w_%%%.%/%-]+)%s*:" },
  },
  name = "Makefile",
  style = "make",
  comment = "#",
}
