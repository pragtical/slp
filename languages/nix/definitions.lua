return {
  ["operators"] = { "." },
  ["version"] = 1,
  ["language"] = "Nix",
  ["files"] = { "%.nix$" },
  ["words"] = {
    ["keyword"] = "else if then",
    ["literal"] = "false null true",
    ["type"] = "assert builtins import in inherit let rec with",
  },
}
