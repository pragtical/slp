return {
  ["operators"] = {},
  ["version"] = 1,
  ["language"] = "Diff",
  ["files"] = { "%.diff$", "%.patch$", "%.rej$" },
  ["headers"] = { "^diff %-" },
  ["words"] = {
    ["keyword"] = "diff index new deleted file mode rename similarity from to binary",
  },
}
