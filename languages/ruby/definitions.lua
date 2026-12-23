return {
  ["operators"] = { ".", "&.", "::" },
  ["namespace_operators"] = { "::" },
  ["version"] = 1,
  ["language"] = "Ruby",
  ["files"] = { "%.rb$", "/%.gemspec$", "/Gemfile$", "/Gemfile%.lock$" },
  ["headers"] = { "^#!.*[ /]ruby" },
  ["words"] = {
    ["keyword"] = "BEGIN END __ENCODING__ __FILE__ __LINE__ alias and begin break case class def defined? do else elsif end ensure extend for if in include module next not or private redo require require_dependency rescue retry return self super then undef unless until when while yield",
    ["literal"] = "false nil true",
  },
}
