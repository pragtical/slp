local html = require "plugins.slp.languages.html.rules"

return require("plugins.slp.scanners.language").build {
  name = "XML",
  embeddings = {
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
    label = function(element, attrs)
      local key = attrs.id and "id" or "name"
      return element .. "[" .. key .. '="' .. attrs[key] .. '"]'
    end,
  },
  opaque = { { "<![CDATA[", "]]>" } },
}
