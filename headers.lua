local core = require "core"
local PathIndex = require "plugins.slp.pathindex"
local Languages = require "plugins.slp.languages"

local Headers = {}

function Headers.replace(index, path, file)
  if type(path) ~= "string" then return end
  local extensions = file
    and (not file.library or file.interface and not file.annotated)
    and Languages.rules_for(file.language).header_extensions
  local ext = extensions and path:match("%.([^./\\]+)$")
  local header = ext and extensions[ext:lower()] or nil
  PathIndex.replace(index.headers, path, file, header)
end

local function collect(items, index, path, partial, key, rank)
  PathIndex.collect(
    items,
    index.headers,
    path,
    partial,
    key,
    rank,
    index.files[path],
    "header"
  )
end

function Headers.complete(index, db, path, partial)
  local items = {}
  local backslash = partial:find("\\", 1, true)
  if backslash then partial = partial:gsub("\\", "/") end
  local project = type(path) == "string" and core.current_project(path)
  if project then collect(items, index, path, partial, project.path, 150) end
  if db then
    collect(items, db.index, path, partial, nil, 120)
    for name, item in pairs(db.headers) do
      if
        name:sub(1, #partial) == partial
        and (not items[name] or items[name].rank < 100)
      then
        items[name] = { tag = item.tag, desc = item.desc }
      end
    end
    for name in pairs(db.index.interface_modules) do
      if not items[name] and name:sub(1, #partial) == partial then
        items[name] = { tag = { kind = "header" }, desc = name }
      end
    end
  end
  if not backslash then return items end
  local windows = {}
  for name, item in pairs(items) do
    windows[name:gsub("/", "\\")] = item
  end
  return windows
end

return Headers
