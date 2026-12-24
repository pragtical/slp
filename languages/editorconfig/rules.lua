local Language = require "plugins.slp.scanners.language"

-- A glob can itself contain bracket expressions such as [!ab].
local section = "^%s*%[()(.+)%]%s*$"
local rules = Language.build {
  name = "EditorConfig",
  style = "data",
  fold = true,
  prose = true,
  levels = { section = 1 },
  records = {
    { "section", section },
    { "directive", "^()(root)%s*=" },
    { "property", "^()([%w_.%-]+)%s*=" },
  },
}

-- Both comment markers are literal inside globs and values.
table.insert(rules.patterns, 1, { pattern = "^%s*[#;].*", type = "comment" })

-- Only the first section boundary matters. Read the live lines so editing
-- that header changes the choices before the next indexing pass.
local function in_section(doc, line)
  for i = 1, line - 1 do
    if doc.lines[i]:find(section) then return true end
  end
  return false
end

local keys = { library = true, exclusive = true }

local function escape(name) return (name:gsub("([%[%]{}*?\\])", "\\%1")) end

-- The first slash anchors a glob at this configuration file, even on
-- Windows. Only literal directories can supply filesystem suggestions.
local function directory(prefix)
  local path = prefix:gsub("^/", "")
  if path:find("^/") or path:find("//") then return end
  for part in path:gmatch("[^/]+") do
    if
      part == "."
      or part == ".."
      or escape(part:gsub("\\(.)", "%1")) ~= part
    then
      return
    end
  end
  return (path:gsub("\\(.)", "%1"))
end

local function section_paths(prefix)
  local base, count = prefix:gsub("%*%*/$", "")
  local folder = directory(base)
  if not folder then return {} end
  local recursive = count > 0
  local nested = prefix == "" or recursive

  local function patterns(entries, offer)
    local function glob(leaf, help, rank)
      offer(leaf, "section", "`[" .. prefix .. leaf .. "]`\n\n" .. help, rank)
    end
    glob(
      "*",
      nested and "Match every file at any depth."
        or "Match files directly in this directory.",
      300
    )
    if not recursive then
      glob("**", "Match files here and in all subdirectories.", 290)
    end
    local seen = {}
    for _, entry in ipairs(entries) do
      local ext = entry:match("^.+(%.[%w_%-]+)$")
      if ext and not seen[ext] then
        seen[ext] = true
        glob(
          "*" .. ext,
          nested and "Match this extension at any depth."
            or "Match this extension directly in this directory.",
          220
        )
        if not nested then
          glob(
            "**/*" .. ext,
            "Match this extension here and in subdirectories.",
            210
          )
        end
      end
    end
  end

  local function format(entry, is_directory)
    if recursive or entry == ".editorconfig" then return end
    if is_directory then return escape(entry) end
    return escape(entry),
      prefix == "" and "Match this filename at any depth."
        or "Match this file relative to the configuration file."
  end

  return {
    directory = folder,
    prefix = prefix,
    patterns = patterns,
    format = format,
  }
end

local function section_context(text, first, col, doc, line)
  local closing = text:match("()%]%s*$")
  local last = closing or text:match("()[\r\n]*$")
  if col < first or col > last then return end
  local prefix = text:sub(first, col - 1):match("^.*/") or ""
  -- An automatically paired closing bracket makes even a partial name a
  -- declaration. Keep it from outranking the directory being typed.
  local function project(tag)
    if tag.name:sub(-1) == "/" then return false end
    if tag.path ~= doc.abs_filename then return true end
    if tag.line == line then return false end
    -- A previous completion can have changed this header since the last
    -- symbol scan. An obsolete exact match would win over a longer path.
    local _, current = (doc.lines[tag.line] or ""):match(section)
    return current == tag.name
  end
  local function insert(name, tag)
    local more = tag.kind == "directory"
    return closing and name or name .. "]", #name + (more and 0 or 1), more
  end
  local options =
    { project = project, paths = section_paths(prefix), insert = insert }
  return first, last, "section", options
end

function rules.word_range(text, col, doc, line)
  local start = text:match("^[ \t]*%[()")
  if start then return section_context(text, start, col, doc, line) end
  local first, last = text:match("^[ \t]*()[%w_.%-]*()")
  if col < first or col > last or text:find("^%s*[#;]") then return end
  local kind = in_section(doc, line) and "property" or "directive"
  return first, last, kind, keys
end

function rules.value_context(doc, line, col)
  local text = doc.lines[line]
  local key, first, last = text:match("^%s*([%w_.%-]+)%s*=[ \t]*()[%w_%-]*()")
  if not key or col < first or col > last then return end
  key = key:lower()
  if in_section(doc, line) then
    if key == "root" then return end
  elseif key ~= "root" then
    return
  end
  return key, text:sub(first, col - 1), first, last
end

function rules.value_signature(key)
  return {
    rows = {},
    exclusive = true,
    format = function(value) return key .. " = " .. value end,
  }
end

-- Other positions, including unknown properties' values, have no catalog
-- choices. Avoid suggesting unrelated keys or words from other files.
function rules.completion_site() return { items = {} } end

return rules
