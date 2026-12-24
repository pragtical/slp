local Search = require "plugins.slp.importsearch"
local Imports = require "plugins.slp.imports"
local Languages = require "plugins.slp.languages"
local Scanner = require "plugins.slp.scanner"

-- The first argument is a target, project or package name for most calls.
-- Only offer keywords where they can replace the current argument.
local leading_keyword = { message = true, cmake_policy = true, install = true }

local function value_context(doc, line, col, values)
  local prefix = Scanner.prefix(Languages.rules("CMake"), doc, line, col)
  local command, arguments
  if prefix then
    command, arguments = prefix:match("([%w_]+)%s*%(([^()]*)$")
  end
  if not command or arguments:find("%$[%w_]*{[^}]*$") then return end
  command = command:lower()
  local options = values[command]
  if not options then return end
  local typed = arguments:match("([%w_]*)$")
  if command == "option" then
    local input =
      Scanner.prefix(Languages.rules("CMake"), doc, line, col, false, true)
    if not input or not input:match('%(%s*%S+%s+"[^"]*"%s+[%w_]*$') then
      return
    end
  elseif not leading_keyword[command] and not arguments:match("^%s*%S+%s+") then
    return
  end
  for _, value in ipairs(options) do
    if value:sub(1, #typed) == typed:upper() then return command, arguments end
  end
end

local function value_signature(command, args, partial, values)
  local prefix = command .. "(" .. args:sub(1, #args - #partial)
  return {
    rows = {},
    choices = values,
    format = function(value) return prefix .. value .. ")" end,
  }
end

-- The first argument is always the variable. Extra names are only
-- declarations immediately before IN ZIP_LISTS.
local function foreach_targets(s, _, bind)
  if s:peek().text ~= "(" or s:peek(2).role ~= "name" then return end
  bind(s:peek(2))
  for i = 3, 128 do
    local part = s:peek(i)
    if part.role ~= "name" then break end
    if part.word == "in" then
      if s:peek(i + 1).word == "zip_lists" then
        for j = 3, i - 1 do
          bind(s:peek(j))
        end
      end
      break
    end
  end
  return 3
end

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "%f[%w_]include%s*%(%s*",
      quotes = '"',
      bare = "[%w_+./%-]*",
      fold = true,
      reject = "%$",
      trailing = "%)%s*$",
    },
    {
      "%f[%w_]add_subdirectory%s*%(%s*",
      quotes = '"',
      bare = "[%w_+./%-]*",
      fold = true,
      directories = true,
      reject = "%$",
      trailing = "%)%s*$",
    },
  },
  import_search = Search.new {
    packages = function(project)
      project.add("cmake")
      project.add("cmake/Modules")
    end,
    literal = Search.members("cmake"),
    files = { "?" },
    relative = true,
    env = { "CMAKE_MODULE_PATH", "CMAKE_ROOT/Modules" },
    roots = function(_, platform, _, variants)
      if variants and platform ~= "Windows" then
        variants("/usr/local/share", "^cmake%-%d+%.%d+$", "/Modules")
        variants("/usr/share", "^cmake%-%d+%.%d+$", "/Modules")
      end
    end,
    names = function(spec)
      if spec:match("%.cmake$") then return spec end
      return spec .. ".cmake"
    end,
  },
  imports = { ["include"] = Imports.literal('^%s*%w+%s*%(%s*"?([%w_./%-]+)') },
  loops = { foreach = { targets = foreach_targets, finish = "endforeach" } },
  value_context = value_context,
  value_signature = value_signature,
  interpolation = {
    {
      unquoted = true,
      quotes = { '"' },
      escape = "\\",
      { "$ENV{", "}", names = true, library = true },
      { "$CACHE{", "}", names = true, library = true },
      { "${", "}", names = true, library = true },
    },
  },
  records = {
    { "project", "^project%s*%(%s*[\"']?()([%w_.%-]+)" },
    { "function", "^function%s*%(%s*()([%w_%-]+)" },
    { "macro", "^macro%s*%(%s*()([%w_%-]+)" },
    { "variable", "^set%s*%(%s*()([%w_%-]+)" },
    { "variable", "^option%s*%(%s*()([%w_%-]+)" },
    { "target", "^add_library%s*%(%s*()([%w_%.:+%-]+)" },
    { "target", "^add_executable%s*%(%s*()([%w_%.:+%-]+)" },
    { "target", "^add_custom_target%s*%(%s*()([%w_%.:+%-]+)" },
    { "test", "^add_test%s*%(%s*name%s+()([%w_%.:+%-]+)" },
  },
  fold = true,
  name = "CMake",
  style = "make",
  comment = "#",
  block = { "#[[", "]]" },
}
