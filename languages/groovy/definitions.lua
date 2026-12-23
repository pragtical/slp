return {
  ["operators"] = { ".", "?.", "*." },
  ["namespace_operators"] = { "." },
  ["version"] = 1,
  ["language"] = "Groovy",
  ["files"] = { "%.groovy$", "/Jenkinsfile$" },
  ["words"] = {
    ["keyword"] = "BigDecimal BigInteger Double Float Integer Long String abstract as assert break byte case catch char class const continue def default do double else enum extends final finally float for goto if implements import in instanceof int interface long native new non-sealed package permits private protected public record return sealed short static strictfp super switch synchronized this threadsafe throw throws trait transient try var while yields",
    ["literal"] = "boolean false null true",
  },
}
