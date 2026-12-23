return {
  ["operators"] = {},
  ["sigils"] = { "$" },
  ["version"] = 1,
  ["language"] = "Shell script",
  ["files"] = {
    "%.sh$",
    "%.bash$",
    "/%.bashrc$",
    "/%.bash_profile$",
    "/%.profile$",
    "%.zsh$",
    "%.fish$",
    "/APKBUILD$",
  },
  ["headers"] = { "^#!.*bin.*sh%s*.*$" },
  ["words"] = {
    ["keyword"] = "alias break case cd continue declare do done echo elif else enable esac eval exec exit export fi for function getopts hash help history if in jobs kill let local mapfile printf pwd read readarray readonly return select set shift source test then time type unalias unset until while",
    ["literal"] = "false true",
  },
}
