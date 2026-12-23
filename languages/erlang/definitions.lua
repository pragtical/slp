return {
  ["operators"] = {},
  ["namespace_operators"] = { ":" },
  ["version"] = 1,
  ["language"] = "Erlang",
  ["files"] = { "%.erl$", "%.hrl$", "%.escript$", "^escript$", "/escript$" },
  ["headers"] = { "^#![^\n]*[/ ]escript%f[^%w_]" },
  ["words"] = {
    ["keyword"] = "after begin case catch cond else end fun if let maybe of receive try when",
    ["literal"] = "false true",
    ["operator"] = "and andalso band bnot bor bsl bsr bxor div not or orelse rem xor",
  },
}
