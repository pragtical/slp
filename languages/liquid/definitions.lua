return {
  ["operators"] = { "." },
  ["version"] = 1,
  ["embeds"] = { "CSS", "JavaScript", "TypeScript", "JSON", "Sass" },
  ["language"] = "Liquid",
  ["files"] = { "%.liquid$" },
  ["include"] = { "HTML" },
  ["words"] = {
    ["keyword"] = "assign capture endcapture if elsif else endif unless endunless case when endcase for endfor in break continue include render comment endcomment raw endraw",
    ["literal"] = "true false nil empty blank",
  },
}
