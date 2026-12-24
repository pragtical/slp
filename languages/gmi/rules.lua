---Organize Gemtext sections by heading level.

return require("plugins.slp.scanners.language").build {
  embeddings = {
    labels = true,
    scan = require("plugins.slp.scanners.fences").scan,
    nested = { HTML = true, HEEx = true },
    fences = { "^%s*(```+)%s*([%w_+#%-]*)" },
    exact = true,
  },
  prose = true,
  levels = {
    ---Use the number of leading heading markers as the outline depth.
    ---@param text string
    heading = function(text) return #text:match("^#+") end,
  },
  records = {
    { "heading", "^#+%s+()([^%c]+)" },
    { "link", "^=>%s*()([^%s]+)" },
  },
  name = "Gemtext",
  style = "sections",
}
