---Define the preprocessing directives that change conditional state.

-- Each alternative starts in the lexical scope preceding the conditional.
return {
  marker = "#",
  continuation = "\\",
  reference_kinds = { macro = true },
  ["if"] = "open",
  ifdef = "open",
  ifndef = "open",
  ["else"] = "branch",
  elif = "branch",
  elifdef = "branch",
  elifndef = "branch",
  endif = "close",
  pragma = "skip",
  error = "skip",
  warning = "skip",
  line = "skip",
  undef = "skip",
}
