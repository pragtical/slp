return {
  ["operators"] = { "::", "->", "?->" },
  ["namespace_operators"] = { "\\" },
  ["sigils"] = { "$" },
  ["version"] = 1,
  ["embeds"] = { "HTML", "CSS", "JavaScript", "TypeScript", "JSON", "Sass" },
  ["language"] = "PHP",
  ["files"] = { "%.phps$", "%.php$", "%.phtml" },
  ["headers"] = { "^<%?php" },
  ["syntaxes"] = { "PHP Source" },
  ["words"] = {
    ["keyword"] = "__halt_compiler abstract and array as break case catch class clone const continue declare default die do echo else elseif empty enddeclare endfor endforeach endif endswitch endwhile enum eval exit extends final finally fn for foreach function global goto if implements include include_once instanceof insteadof interface isset list match namespace new or print private protected public readonly require require_once return static switch throw trait try unset use var while xor yield",
    ["literal"] = "$this bool boolean callable double false float int integer iterable mixed never null object parent real self string true void",
  },
  ["extensions"] = { "php3", "php4", "php5", "php7", "php8", "phpstub" },
}
