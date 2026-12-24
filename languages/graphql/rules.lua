---Identify GraphQL declarations and their enclosing scopes.

return require("plugins.slp.scanners.language").build {
  interface = {
    extension = "graphql",
    block = { '"""', '"""' },
    ignore = "^[};]+$",
    ---Normalize the captured interface declaration before indexing it.
    ---@param tag slp.tag
    finish = function(tag)
      if tag.kind == "function" then
        tag.typeref, tag.inherits = "directive", nil
      end
    end,
    forms = {
      { "type", "scalar $name" },
      { "function", "directive @$name$args on $base" },
      { "function", "directive @$name on $base" },
      { "type", "type $name {", "}" },
      { "enum", "enum $name {", "}" },
      { "property", "$name$args: $result" },
      { "property", "$name: $result" },
      { "constant", "$name" },
    },
  },
  name = "GraphQL",
  style = "code",
  comment = "#",
  functions = "query mutation subscription fragment",
  blocks = "braces",
}
