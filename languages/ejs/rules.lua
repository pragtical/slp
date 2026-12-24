---Project JavaScript expressions from EJS templates.

local js = require "plugins.slp.languages.javascript.rules"

return require("plugins.slp.scanners.language").build {
  accessors = js.accessors,
  receiver_kinds = js.receiver_kinds,
  receiver_identifier = js.receiver_identifier,
  receiver_union = js.receiver_union,
  library_static = js.library_static,
  static_modifiers = js.static_modifiers,
  embeddings = {
    base = "HTML",
    { open = "<%%%%", close = "%%>" },
    { open = "<%%#", close = "%%>" },
    { open = "<%%[=_%-]?", close = "[_%-]?%%>", language = "JavaScript" },
  },
  interpolation = {
    {
      unquoted = true,
      quotes = { '"', "'" },
      escapes = { "<%%", "<%#" },
      { "<%=", "%>" },
      { "<%-", "%>" },
      { "<%", "%>" },
    },
  },
  name = "EJS",
  style = "markup",
  block = { "<!--", "-->" },
  markup = require("plugins.slp.languages.html.rules").markup,
}
