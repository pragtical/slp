return {
  ["operators"] = { "." },
  ["namespace_operators"] = { "." },
  ["version"] = 1,
  ["language"] = "Python",
  ["files"] = { "%.py$", "%.pyw$", "%.rpy$", "%.pyi$" },
  ["extensions"] = { "pyi" },
  ["headers"] = { "^#!.*[ /]python" },
  ["words"] = {
    ["keyword"] = "and as assert async await break case class continue def del elif else except finally for from global if import in is lambda match nonlocal not or pass raise return try while with yield",
    ["literal"] = "False None True",
    ["type"] = "bool bytes dict float int list object self set str tuple",
  },
}
