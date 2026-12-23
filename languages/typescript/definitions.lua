return {
  ["operators"] = { ".", "?." },
  ["namespace_operators"] = { "." },
  ["version"] = 1,
  ["language"] = "TypeScript",
  ["files"] = { "%.ts$", "%.tsx$", "%.astro$" },
  ["syntaxes"] = { "TypeScript with JSX" },
  ["words"] = {
    ["keyword"] = "abstract as async await break case catch class const continue debugger declare default delete do else enum export extends finally for function get if implements import in instanceof interface keyof let namespace new private protected public readonly return set static super switch throw try type typeof unknown var void while with yield",
    ["literal"] = "false null true undefined",
    ["type"] = "Infinity NaN arguments this",
  },
  ["extensions"] = { "mts", "cts" },
  ["include"] = { "JavaScript" },
}
