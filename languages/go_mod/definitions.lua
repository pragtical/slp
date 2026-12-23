return {
  ["operators"] = {},
  ["version"] = 1,
  ["language"] = "Go Mod",
  ["files"] = { "/go%.mod$", "^go%.mod$" },
  ["words"] = {
    ["directive"] = "module go toolchain require replace exclude retract tool godebug",
  },
}
