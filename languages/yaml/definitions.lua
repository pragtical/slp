return {
  ["operators"] = {},
  ["version"] = 1,
  ["language"] = "YAML",
  ["files"] = { "%.yml$", "%.yaml$" },
  ["words"] = {
    ["literal"] = "true false null",
    ["type"] = "!!str !!int !!bool !!float !!seq !!map !!timestamp !!binary",
  },
}
