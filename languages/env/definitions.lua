return {
  ["operators"] = {},
  ["version"] = 1,
  ["language"] = "language_env",
  ["files"] = { "%.env$", "[/\\]%.env%.[%w_.%-]+$", "^%.env%.[%w_.%-]+$" },
  ["words"] = { ["keyword"] = "export", ["literal"] = "true false" },
}
