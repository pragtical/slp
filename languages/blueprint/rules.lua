return require("plugins.slp.scanners.language").build {
  value_pattern = "([%w_%-]+)%s*:%s*[%w_%-]*$",
  name = "Blueprint",
  style = "code",
  comment = "//",
  block = { "/*", "*/" },
  types = "template",
  declaration = function(s, token, text)
    local widget, col, name =
      text:match("^%s*([%w_]+%.[%w_]+)%s+()([%w_%-]+)%s*{")
    if name then
      local field =
        s:emit({ text = name, line = token.line, col = col }, "field")
      field.typeref = widget
    end
  end,
  blocks = "braces",
}
