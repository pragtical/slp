return {
  ["operators"] = { ".", ":" },
  ["version"] = 1,
  ["embeds"] = { "Lua" },
  ["language"] = "Nelua",
  ["files"] = { "%.nelua$" },
  ["headers"] = { "^#!.*[ /]nelua" },
  ["words"] = {
    ["keyword"] = "and break case continue defer do else elseif end for function global goto if in local nilptr not or repeat return switch then until while",
    ["literal"] = "false nil true",
    ["type"] = "self",
  },
  ["include"] = { "Lua" },
}
