---Recognize Pascal declarations and units named by uses clauses.

local Access = require "plugins.slp.analysis.access"
local Search = require "plugins.slp.libraries.importsearch"
local assembly = require("plugins.slp.languages.assembly_x86.rules").inline

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    ---Discover dependency sources from the project's local package metadata.
    ---@param project table
    packages = function(project)
      ---Register source directories for the Pascal unit search.
      ---@param base slp.location
      ---@param prefix string
      local function sources(base, prefix)
        base.add(prefix .. "rtl/objpas")
        base.add(prefix .. "rtl/inc")
        base.add(prefix .. "packages", nil, ".", "src")
      end
      local fpc = project.at(project.getenv("FPCDIR"))
      if fpc then sources(fpc, "") end
      if project.platform ~= "Windows" then
        local source = project.at("/usr/share/fpcsrc")
        if source then
          for _, version in ipairs(source.dirs()) do
            if version:match("^%d+%.%d+") then
              sources(source, version .. "/")
            end
          end
        end
      end
    end,
    files = { "?.pas", "?.pp" },
    relative = true,
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec) return { spec, spec:lower() } end,
  },
  imports = {
    ---Record the module or file named by this import form.
    ---@param text string
    ---@param add function
    ["uses"] = function(text, add)
      local units = text:match("^%s*%w+%s+([^;]+)")
      for part in (units or ""):gmatch("[^,]+") do
        local name = part:match("^%s*([%w_%.]+)")
        if name then add(name) end
      end
    end,
  },
  embeddings = {
    { open = "{", close = "}" },
    { open = "%(%*", close = "%*%)" },
    { open = "'", close = "'" },
    {
      open = "%f[%w_][Aa][Ss][Mm]%f[^%w_]",
      close = "%f[%w_][Ee][Nn][Dd]%f[^%w_]",
      resolve = assembly,
    },
    { open = '"', close = '"', escape = "\\" },
  },
  interface = {
    extension = "pas",
    comment = "///",
    header = true,
    ignore = "^[};]+$",
    forms = {
      { "import", "uses $module;" },
      { "function", "function $name$args: $result;" },
      { "function", "procedure $name$args;" },
    },
  },
  allow_bare = Access.explicit_members,
  name = "Pascal",
  style = "code",
  comment = "//",
  block = { "(*", "*)" },
  opaque = { { "{", "}" } },
  functions = "procedure function constructor destructor",
  fold = true,
  blocks = "end",
}
