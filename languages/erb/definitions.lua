return {
  ["operators"] = { ".", "&.", "::" },
  ["namespace_operators"] = { "::" },
  ["version"] = 1,
  ["embeds"] = {
    "HTML",
    "CSS",
    "JavaScript",
    "TypeScript",
    "JSON",
    "Sass",
    "Ruby",
  },
  ["language"] = "html-eruby",
  ["files"] = { "%.html?%.erb$", "%.erb$" },
  ["include"] = { "HTML", "Ruby" },
}
