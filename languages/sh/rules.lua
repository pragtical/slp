local Search = require "plugins.slp.importsearch"
local Strings = require "plugins.slp.scanners.strings"
local Imports = require "plugins.slp.imports"
local External = require "plugins.slp.languages.sh.completions"

local profiles = {
  fish = {
    usage = "cd [-L | --no-dereference | -P | --dereference] [DIRECTORY]",
    options = {
      ["--no-dereference"] = "Keep symbolic links in the working directory, like `-L`.",
      ["--dereference"] = "Follow symbolic links, like `-P`.",
      ["-h"] = "Show the command help.",
      ["--help"] = "Show the command help.",
    },
  },
  zsh = {
    usage = "cd [-qsLP] [directory]",
    options = {
      ["-q"] = "Skip the directory-change hooks and related output.",
      ["-s"] = "Refuse to change directories through a symbolic link.",
    },
  },
  sh = { usage = "cd [-L|-P] [directory]", options = {} },
}

local function profile(doc)
  if not doc then return end
  local header = doc.lines[1]:match("^#!%s*(.-)%s*$")
  local shell = header and header:match("([^/ ]*sh)%s*")
    or (doc.filename or doc.abs_filename or ""):match("%.([^.]+)$")
  if not header and shell == "sh" then return end
  if shell == "dash" or shell == "ash" then shell = "sh" end
  return profiles[shell]
end

local function command(args)
  local i = 1
  while
    args[i]
    and (
      args[i]:match("^[%a_][%w_]*=")
      or args[i] == "then"
      or args[i] == "do"
      or args[i] == "if"
      or args[i] == "!"
    )
  do
    i = i + 1
  end
  if
    (args[i] == "command" or args[i] == "builtin")
    and args[i + 1]
    and not args[i + 1]:match("^%-")
  then
    i = i + 1
  end
  return args[i], i + 1
end

-- These builtins accept --help as data or a test operand.
local no_help = { echo = true, test = true, ["true"] = true, ["false"] = true }

local commands = {
  kinds = { ["function"] = true },
  observe = true,
  path = true,
  option = "^%-[%w_%.@%-]*$",
  suffix = "^[%w_%.@%-]*()",
  quotes = { ["'"] = true, ['"'] = true },
  escape = "\\",
  literal = "'",
  separators = {
    [";"] = true,
    ["|"] = true,
    ["&"] = true,
    ["("] = true,
    [")"] = true,
  },
  terminator = "--",
  command = command,
  external = External.lookup,
  usage = function(tag, doc)
    if tag.name == "cd" and tag.interface and not tag.user then
      local dialect = profile(doc)
      return dialect and dialect.usage or "cd [-L | -P [-e]] [-@] [directory]"
    end
  end,
  options = function(tag, doc, used, offer)
    if not tag.interface or tag.user or tag.provider then return end
    local dialect = profile(doc)
    if tag.name == "cd" and dialect then
      for flag, description in pairs(dialect.options) do
        offer(flag, description)
      end
      offer("-P", "Follow symbolic links before processing `..`.")
      offer("-L", "Process `..` using the logical path.")
      offer("-", "Return to the previous directory.")
      offer("--", "End option parsing before the directory name.")
      return true
    end
    if not dialect and not no_help[tag.name] then
      offer("--help", "Display Bash help for this builtin.", 70)
    end
  end,
}

local heredoc = [=[<<%-?%s*(["'\\]?)([%w_]+)["']?%s*$]=]
local function terminator(id) return "^\t*" .. id .. "%s*$" end

local rules = require("plugins.slp.scanners.language").build {
  file_paths = {
    { "^%s*source%s+", "^%s*%.%s+", bare = "[%w_+./%-]*", reject = "[$`]" },
  },
  import_search = Search.new {
    packages = function(project)
      local script = Search.members("sh", "bash", "zsh", "ksh")
      Search.paths(project.getenv("PATH"), project.platform, function(path)
        project.cache(path, function(spec, files)
          if not spec:find("/") and script(spec) then return files end
        end)
      end)
    end,
    literal = true,
    files = { "?" },
    relative = true,
  },
  loops = {
    ["for"] = {
      separators = { ["in"] = true },
      when = function(s, head)
        local before = s.lines[head.line]:sub(1, head.col - 1)
        return before:match("^%s*$") or before:match("[;&|]%s*$")
      end,
    },
  },
  commands = commands,
  code_fence = function() return "sh" end,
  embeddings = Strings.heredoc(heredoc, terminator),
  interpolation = {
    {
      unquoted = true,
      quotes = { '"' },
      escape = "\\",
      { "$((", "))" },
      { "$(", ")", commands = true },
      { "`", "`", commands = true },
      { "${", "}", names = true, library = "variable" },
      { "$", names = true, library = "variable" },
    },
  },
  imports = {
    source = Imports.source,
    ["."] = function(text, add)
      Imports.source((text:gsub("^%s*%.%s+", "source ")), add)
    end,
  },
  name = "Shell script",
  style = "shell",
  comment = "#",
}

function rules.string_context(doc, line, col)
  local quote, body = Strings.labelled(doc, line, col, heredoc, terminator)
  if quote == "" then return rules.interpolation[1], body end
  if quote ~= nil then return false end
end

return rules
