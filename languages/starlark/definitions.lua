return {
  ["operators"] = { "." },
  ["namespace_operators"] = { "." },
  ["version"] = 1,
  ["language"] = "Starlark",
  ["files"] = {
    "%.bazel$",
    "%.bzl$",
    "%.star$",
    "[/\\]BUILD$",
    "^BUILD$",
    "[/\\]WORKSPACE$",
    "^WORKSPACE$",
  },
  ["words"] = {
    ["keyword"] = "False True break continue elif else for if pass return",
    ["literal"] = "all any bool dict dir enumerate getattr hasattr hash int len list load max min repr reversed sorted str tuple type zip",
    ["keyword_reserved"] = "as assert class del except finally from global import in is lambda nonlocal raise try while with yield",
  },
}
