---Describe R declarations and the members offered for each accessor.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

local package_import =
  Imports.literal("^%s*%w+%s*%(%s*['\"]?([%w_.]+)['\"]?%s*[),]")

return require("plugins.slp.scanners.language").build {
  file_paths = {
    {
      "%f[%w_.]source%s*%(%s*",
      "%f[%w_.]sys%.source%s*%(%s*",
      trailing = "%)%s*$",
    },
  },
  import_search = Search.new {
    ---Discover dependency sources from the project's local package metadata.
    ---@param project table
    packages = function(project)
      for _, version in ipairs(project.dirs("renv/library")) do
        project.add("renv/library/" .. version, nil, ".")
      end
    end,
    literal = Search.members("R", "r"),
    env = { "R_LIBS", "R_LIBS_USER", "R_LIBS_SITE" },
    files = { "?" },
    relative = true,
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec)
      if spec:match("%.[Rr]$") then return spec end
      if spec:match("^[%w_.]+$") then return spec .. "/R" end
    end,
    folders = { "?" },
    member = Search.members("R", "r"),
  },
  loops = { ["for"] = { open = "(", separators = { ["in"] = true } } },
  module_namespace = true,
  display = { scope_separator = "." },
  accessors = {
    ["@"] = {
      ---Filter members for the active receiver and operator.
      ---@param tag slp.tag
      allow = function(tag)
        return tag.kind == "field" or tag.kind == "property"
      end,
    },
    ["::"] = {
      namespace = true,
      ---Filter members for the active receiver and operator.
      ---@param tag slp.tag
      allow = function(tag) return tag.exported ~= false end,
    },
  },
  interface = {
    extension = "R",
    comment = "#'",
    ignore = "^[};]+$",
    ---Normalize the captured interface declaration before indexing it.
    ---@param tag slp.tag
    finish = function(tag)
      if tag.documentation then
        local result = tag.documentation:match("@returns? ([^\n]+)")
        tag.typeref = result
        tag.documentation = tag.documentation:gsub("\n?@returns? [^\n]+", "")
      end
    end,
    forms = {
      { "module", "`$name` <- new.env()", "" },
      { "function", "$name <- function$signature NULL" },
    },
  },
  imports = {
    source = Imports.source,
    library = package_import,
    require = package_import,
  },
  doc_comments = {
    lines = { "#'" },
    ---Remove the remaining roxygen comment marker after the line leader.
    ---@param text string
    normalize = function(text) return text:gsub("^'%s*", "") end,
    markers = { "@" },
    word = "[%w_.]+",
    tags = {
      param = {
        "Document a named argument.",
        "#' @param text A character vector of input lines.",
        target = "parameter",
        param_pattern = "^([%w_.]+)%s+(.+)",
      },
      returns = {
        "Describe the result, its type and shape.",
        "#' @returns An integer vector of line lengths.",
        summary = "Returns",
      },
      ["return"] = {
        "Document the result.",
        "#' @return The number of lines.",
        summary = "Returns",
      },
      examples = {
        "Show runnable examples.",
        "#' @examples\n#' nchar(c('a', 'ab'))",
      },
      export = { "Expose the function in the package namespace.", "#' @export" },
      inheritParams = {
        "Reuse parameter descriptions from another function.",
        "#' @inheritParams readLines",
      },
      seealso = { "Refer to related functions.", "#' @seealso [readLines()]" },
    },
  },
  name = "R",
  style = "code",
  comment = "#",
  functions = "function",
  ["binding"] = "function",
}
