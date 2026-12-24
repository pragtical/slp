---Discover optional tag catalogs and turn their entries into download choices.

local http = require "core.http"
local json = require "core.json"

local Languages = require "plugins.slp.protocol.languages"

local Registry = {}

-- Match external catalog names and related APIs to the active language.
local aliases = {
  ["C++"] = "cpp",
  Sh = "bash",
  Make = "gnu_make",
  EmacsLisp = "elisp",
  Java = "openjdk",
  Fortran = "gnu_fortran",
  Cobol = "gnu_cobol",
  GDScript = "godot",
  Tcl = "tcl_tk",
  AnsiblePlaybook = "ansible",
  SQL = "postgresql",
  Tex = "latex",
  CUDA = "cpp",
  ObjectiveC = "c",
  SCSS = "css",
  TeXBeamer = "latex",
  TclOO = "tcl_tk",
  TerraformVariables = "terraform",
  Rake = "ruby",
  RSpec = "ruby",
  GemSpec = "ruby",
  IPythonCell = "python",
  CobolFree = "gnu_cobol",
  CobolVariable = "gnu_cobol",
  LiterateHaskell = "haskell",
}

local related = {
  ["C++"] = { c = true },
  JavaScript = { dom = true, node = true },
  TypeScript = { javascript = true, dom = true, node = true },
  HTML = { dom = true, javascript = true, css = true },
  PHP = { phpunit = true, composer = true },
}

local geany = {
  PHP = "std.php.tags",
  Python = "std.py.tags",
  C = "std99.c.tags",
}

-- Geany publishes this catalog as a wiki table. Only accept tag links on
-- the wiki itself and GitHub raw file hosts. Never follow arbitrary markup.
local extensions = {
  cpp = "C++",
  cs = "C#",
  js = "JavaScript",
  py = "Python",
  rb = "Ruby",
  rs = "Rust",
  latex = "Tex",
  cl = "OpenCL",
}

---Collect source links for one language from a Geany tags listing.
---@param language string
---@param html string
function Registry.geany(language, html)
  local choices, seen = {}, {}
  for link in html:gmatch('href="([^"]+%.tags)"') do
    local url = link:gsub("^/_media/", "https://wiki.geany.org/_media/"):gsub(
      "^https://raw%.github%.com/",
      "https://raw.githubusercontent.com/"
    )
    local file, ext = url:match("/([%w_.+%-]+%.([%w]+)%.tags)$")
    if
      file
      and not seen[file]
      and ((extensions[ext] or ext):lower() == language:lower() or Languages.matches(
        language,
        file:sub(1, -6)
      ))
      and (
        url:match("^https://wiki%.geany%.org/_media/tags/")
        or url:match("^https://raw%.githubusercontent%.com/")
        or url:match("^https://gist%.githubusercontent%.com/")
      )
    then
      choices[#choices + 1] = {
        name = file .. " · Geany",
        id = "wiki-" .. file:sub(1, -6),
        format = "tags",
        url = url,
      }
      seen[file] = true
    end
  end
  return choices
end

---Reject unsafe identifiers before using them in catalog paths.
---@param slug string
local function valid_slug(slug)
  return type(slug) == "string"
    and #slug <= 120
    and slug:match("^[%w][%w_.+~-]*$")
end

---Fetch only after a user request. Keep a bound on in-memory responses even
---for chunked transfers and reject failed requests before parsing any data.
---@param url string
---@param done function
function Registry.fetch(url, done)
  if not url:match("^https://") then
    return done(nil, "Expected an HTTPS URL")
  end
  local chunks, size, limit = {}, 0, 16 * 1024 * 1024
  http.get(url, nil, {
    timeout = 30,
    decode_json = false,
    ---Stop buffering a response once it exceeds the size limit.
    ---@param data string
    on_chunk = function(data)
      size = size + #data
      if size <= limit then chunks[#chunks + 1] = data end
    end,
    ---Cancel the transfer before another chunk is read.
    is_cancelled = function() return size > limit end,
    ---Deliver a complete response or report the download failure.
    ---@param ok boolean
    ---@param err? string
    ---@param info? table
    on_done = function(ok, err, _, info)
      if size > limit then return done(nil, "Library exceeds 16 MiB") end
      if not ok or not info or info.status ~= 200 then
        return done(nil, err or ("HTTP " .. tostring(info and info.status)))
      end
      done(table.concat(chunks))
    end,
  })
end

---Retrieve the catalog asynchronously and deliver it to the supplied callback.
---@param done function
function Registry.catalog(done)
  Registry.fetch("https://devdocs.io/docs.json", function(data, err)
    if not data then return done(nil, err) end
    local docs = json.decode(data)
    if type(docs) ~= "table" or #docs == 0 then
      return done(nil, "Invalid DevDocs catalog")
    end
    done(docs)
  end)
end

---@class slp.source
---@field id string
---@field name string
---@field url string
---@field format "devdocs"|"tags"

---Return choices in catalog order within each group, preserving version order.
---@param language string
---@param docs? table
---@param custom? table
---@return slp.source[]
function Registry.choices(language, docs, custom)
  local choices = {}
  local target = aliases[language] or language:lower()
  local related_ids = related[language] or {}
  local more = {}
  for _, doc in ipairs(docs or {}) do
    if
      type(doc) == "table"
      and valid_slug(doc.slug)
      and type(doc.name) == "string"
    then
      local id = doc.slug:match("^[^~]+")
      -- DevDocs' Falcon refers to an unrelated Python framework.
      local matches = id == target or doc.name:lower() == language:lower()
      local group = matches and language ~= "Falcon" and choices
        or related_ids[id] and more
        or nil
      if group then
        local name = doc.name
          .. (doc.version and " " .. tostring(doc.version) or "")
        group[#group + 1] = {
          name = name .. " · DevDocs",
          id = doc.slug,
          format = "devdocs",
          url = "https://documents.devdocs.io/" .. doc.slug .. "/index.json",
        }
      end
    end
  end
  if geany[language] then
    choices[#choices + 1] = {
      id = "geany-" .. language,
      name = language .. " signatures · Geany",
      format = "tags",
      url = "https://raw.githubusercontent.com/geany/geany/master/data/tags/"
        .. geany[language],
    }
  end
  for _, source in ipairs(custom and custom[language] or {}) do
    if valid_slug(source.id) and type(source.url) == "string" then
      choices[#choices + 1] = {
        id = "custom-" .. source.id,
        name = source.name or source.id,
        url = source.url,
        format = "tags",
      }
    end
  end
  for _, source in ipairs(more) do
    choices[#choices + 1] = source
  end
  return choices
end

return Registry
