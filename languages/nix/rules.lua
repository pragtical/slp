local Search = require "plugins.slp.importsearch"
local Imports = require "plugins.slp.imports"

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "%f[%w_]import%s+",
      quotes = "",
      bare = "[%w_+./%-]*",
      configure = function(_, partial) return partial:find("^%.%.?/") ~= nil end,
    },
  },
  import_search = Search.new {
    packages = function(project)
      Search.paths(project.getenv("NIX_PATH"), project.platform, function(path)
        local name, root = path:match("^([%w_-]+)=(.+)$")
        if not name then
          project.cache(path)
        else
          project.cache(root, function(spec, files)
            if spec == name then return { "default.nix" } end
            if spec:sub(1, #name + 1) == name .. "/" then
              return { files[1]:sub(#name + 2) }
            end
          end)
        end
      end)
    end,
    literal = Search.members("nix"),
    files = { "?" },
    relative = true,
    names = function(spec)
      if spec:match("%.nix$") then return spec end
      return spec .. "/default.nix"
    end,
  },
  imports = {
    ["import"] = Imports.literal(
      "^%s*import%s+<([^>]+)>",
      "^%s*import%s+%./([%w_./%-]+)"
    ),
  },
  quotes = { { "''", "''" } },
  interpolation = {
    { quotes = { "''" }, escapes = { "''$" }, { "${", "}" } },
    { quotes = { '"' }, escape = "\\", { "${", "}" } },
  },
  name = "Nix",
  style = "code",
  comment = "#",
  block = { "/*", "*/" },
  functions = "function func fn def proc",
}
