return {
  ["operators"] = { ".", ":" },
  ["version"] = 1,
  ["language"] = "PICO-8",
  ["files"] = { "%.p8$" },
  ["headers"] = { "^pico-8 cartridge" },
  ["words"] = {
    ["keyword"] = "and break do else elseif end for function goto if in local not or repeat return then until while",
    ["literal"] = "false nil true",
    ["type"] = "self",
  },
  ["include"] = { "Lua" },
}
