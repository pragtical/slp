---Derive XML element labels from tag names and attributes.

local html = require "plugins.slp.languages.html.rules"

return require("plugins.slp.scanners.language").build {
  name = "XML",
  embeddings = {
    ---Check whether this file should use the embedding rules.
    ---@param path? string
    enabled = function(path) return path and path:lower():match("%.svg$") end,
    scan = html.embeddings.scan,
    elements = html.embeddings.elements,
    cdata = true,
  },
  style = "markup",
  block = { "<!--", "-->" },
  markup = {
    id = "id",
    attributes = { name = true },
    ---Choose an outline label from the element name and its attributes.
    ---@param element string
    ---@param attrs table
    label = function(element, attrs)
      local key = attrs.id and "id" or "name"
      return element .. "[" .. key .. '="' .. attrs[key] .. '"]'
    end,
  },
  opaque = { { "<![CDATA[", "]]>" } },
}
