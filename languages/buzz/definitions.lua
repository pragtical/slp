return {
  ["operators"] = { "." },
  ["namespace_operators"] = { "\\" },
  ["version"] = 1,
  ["language"] = "Buzz",
  ["files"] = { "%.buzz$" },
  ["headers"] = { "^#![^\n]*[/ ]buzz%f[^%w_]" },
  ["words"] = {
    ["keyword"] = "and any as bool break catch continue do double else enum export extern fib final for foreach from fun if import in int is match mut namespace obj object or out pat protocol resolve resume return rg static str test throw try type typeof ud uint until var void while yield zdef",
    ["literal"] = "false null true",
    ["type"] = "io std this",
  },
}
