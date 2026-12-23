return {
  ["operators"] = { "$", "@" },
  ["namespace_operators"] = { "::", ":::" },
  ["version"] = 1,
  ["language"] = "R",
  ["files"] = { "%.r$", "%.rds$", "%.rda$", "%.rdata$", "%.R$" },
  ["words"] = {
    ["keyword"] = "NA_character NA_complex NA_integer NA_real break else for function if in next repeat while",
    ["literal"] = "FALSE Inf NA NULL TRUE",
  },
}
