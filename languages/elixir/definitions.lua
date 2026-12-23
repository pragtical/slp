return {
  ["operators"] = { "." },
  ["namespace_operators"] = { "." },
  ["version"] = 1,
  ["language"] = "Elixir",
  ["files"] = { "%.ex$", "%.exs$" },
  ["words"] = {
    ["keyword"] = "after case catch cond def defcallback defdelegate defexception defguard defguardp defimpl defmacro defmacrop defmodule defoverridable defp defprotocol defrecord defrecordp defstruct do else end fn for if quote raise receive rescue super try unless unquote unquote_splicing when with",
    ["literal"] = "false nil true",
    ["operator"] = "and in not or",
    ["type"] = "__CALLER__ __DIR__ __ENV__ __MODULE__ alias import require use",
  },
}
