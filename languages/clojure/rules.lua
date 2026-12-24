---Map Clojure definition forms and calls to symbols and signatures.

local Search = require "plugins.slp.libraries.importsearch"
local Imports = require "plugins.slp.analysis.imports"

return require("plugins.slp.scanners.language").build {
  file_paths = { { "%(%s*load%-file%s+", quotes = '"', trailing = "%)%s*$" } },
  import_search = Search.new {
    packages = require("plugins.slp.languages.java.packages")("clojure"),
    files = { "?.clj", "?.cljc", "?.cljs" },
    relative = true,
    env = { "CLASSPATH" },
    ---Translate the import spelling into source paths relative to each search
    ---root.
    ---@param spec string
    names = function(spec) return Search.dotted((spec:gsub("%-", "_"))) end,
  },
  imports = {
    ["("] = Imports.literal(
      "^%s*%(%s*:?require%s+'?%[?([%w_.%-]+)",
      "^%s*%(ns%s+[%w_.%-]+%s+%(:require%s+%[([%w_.%-]+)"
    ),
  },
  construction = {
    patterns = { "%(%s*new%s+" },
    separators = { ["."] = true },
    kinds = { "class" },
    trigger = "%s$",
    ---Adapt the call signature to prefix notation for display.
    ---@param tag slp.tag
    present = function(tag)
      local parameters = tag.signature:match("^%[(.-)%]$")
      if not parameters then return tag end
      local signature = "(" .. parameters:gsub("[,%s]+", ", ") .. ")"
      return setmetatable({ signature = signature }, { __index = tag })
    end,
    ---Recognize a call and its argument boundary in prefix notation.
    ---@param after string
    ---@param opener integer
    call = function(_, after, opener)
      if opener ~= "(" then return end
      local finish = after:match("^%s*new%s+[%w_%.%-]+()%s")
        or after:match("^%s*[%w_%-]+()%.%s")
      if not finish then return end
      local values = after:sub(finish):gsub("^%.", ""):gsub('".-"', "value")
      for _, group in ipairs { "%b()", "%b[]", "%b{}" } do
        values = values:gsub(group, "value")
      end
      local _, count = values:gsub("[^%s,]+[%s,]+", "")
      return finish, count + 1
    end,
  },
  extra_records = {
    { "class", "^%(%s*defrecord%s+()([%w_%-]+)%s*(%b[])" },
    { "class", "^%(%s*deftype%s+()([%w_%-]+)%s*(%b[])" },
  },
  interface = {
    extension = "clj",
    comment = ";;",
    ignore = "^[};]+$",
    ---Normalize the captured interface declaration before indexing it.
    ---@param tag slp.tag
    ---@param item table
    ---@param stem string
    finish = function(tag, item, stem)
      if tag.kind == "module" or tag.scope then
        local mod = "clojure." .. stem
        tag.extra.requires =
          {
            module = mod,
            statement = "(require '[" .. mod .. " :as " .. stem:match(
              "([^.]+)$"
            ) .. "])",
          }
      end
      if tag.signature then
        tag.documentation = tag.signature:gsub('\\"', '"')
        tag.signature = "("
          .. item.arguments:gsub(" ", ", "):gsub("&, ", "& ")
          .. ")"
      end
    end,
    forms = {
      { "module", "(ns clojure.$name)", "" },
      { "function", '(defn ^$result $name "$signature" [$arguments])' },
    },
  },
  module_namespace = true,
  display = { scope_separator = "." },
  accessors = {
    ["/"] = { members = "type", receiver = "type" },
    ["/."] = { members = "instance", receiver = "type", callable = true },
  },
  name = "Clojure",
  style = "lisp",
  comment = ";",
}
