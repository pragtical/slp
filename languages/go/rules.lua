local Search = require "plugins.slp.importsearch"

return require("plugins.slp.scanners.language").build {
  import_search = Search.new {
    packages = require "plugins.slp.languages.go.modules",
    env = { "GOPATH/src", "GOROOT/src", "HOME/go/src", "USERPROFILE/go/src" },
    unix = { "/usr/local/go/src", "/usr/lib/go/src" },
    folders = { "?" },
    member = function(name)
      return name:match("%.go$")
        and not name:match("_test%.go$")
        and name:sub(1, 1) ~= "_"
    end,
    probe = {
      env = { GOTOOLCHAIN = "local", GOWORK = "off" },
      args = { "env", "GOROOT", "GOPATH" },
      parse = function(output, platform)
        local root, workspace = output:match("^([^\r\n]+)[\r\n]+([^\r\n]+)")
        if not root then return nil, "No Go source paths found" end
        local paths = { root .. "/src" }
        Search.paths(
          workspace,
          platform,
          function(path) paths[#paths + 1] = path .. "/src" end
        )
        return paths
      end,
    },
  },
  loops = {
    ["for"] = {
      body = "{",
      separators = { [":"] = true },
      tail = { "=", "range" },
      ignore = { _ = true },
    },
  },
  namespace_completion = { root = false },
  construction = {
    patterns = { "%f[%w_]new%s*%(%s*" },
    separators = { ["."] = true },
    kinds = { "struct", "type", "union", "enum" },
  },
  embeddings = {
    -- A cgo preamble must immediately precede import "C". Ordinary
    -- documentation comments remain Go even when they mention C symbols.
    scan = function(_, text, state, emit, line, path, ahead)
      local start = state and 1 or text:match("^%s*/%*()")
      if start then
        local finish = text:find("*/", start, true)
        if not state then
          local offset = 1
          if not finish then
            while ahead(offset) and not ahead(offset):find("*/", 1, true) do
              offset = offset + 1
            end
            offset = offset + 1
          end
          if not (ahead(offset) or ""):match('^%s*import%s+"C"') then return end
        end
        emit(start, finish or #text + 1, "C")
        return not finish
      end
      local prefix = text:match("^%s*//()")
      if prefix and not text:find("^%s*//%s*#cgo") then
        local offset = 1
        while ahead(offset) and ahead(offset):match("^%s*//") do
          offset = offset + 1
        end
        if (ahead(offset) or ""):match('^%s*import%s+"C"') then
          emit(prefix, #text + 1, "C")
        end
      end
    end,
  },
  interface = {
    extension = "go",
    file_by_import = function(module) return (module:gsub("/", ".")) end,
    comment = "//",
    ignore = "^package builtin$",
    package = true,
    builtin = "package builtin",
    finish = function(tag, item)
      if item.module then
        tag.extra.requires =
          { module = item.module, statement = 'import "' .. item.module .. '"' }
      end
    end,
    forms = {
      { "module", 'package $name // import "$module"', "" },
      { "type", "type $name struct{}", "" },
      { "method", "func (v $owner) $name$args $result" },
      { "method", "func (v $owner) $name$args" },
      { "function", "func $name$args $result" },
      { "function", "func $name$args" },
      { "constant", "const $name $result" },
      { "constant", "const $name" },
      { "variable", "var $name $result" },
      { "variable", "var $name" },
      { "field", "$name $result" },
    },
  },
  accessors = {
    ["."] = {
      classify = true,
      allow = function(tag, query)
        return query.receiver_kind ~= "type" or tag.kind ~= "field"
      end,
      arguments = function(tag, query)
        if tag.implicit and query.receiver_kind == "type" then
          return "insert", tag.receiver .. " " .. tag.scope
        end
      end,
    },
  },
  returns = { keyword = "return", stop = "^(.-)%s*[;}]" },
  import_group = "import",
  imports = { import = true },
  directory_modules = true,
  package_keyword = "package",
  name = "Go",
  style = "code",
  literals = { integer = "int", float = "float64", boolean = "bool" },
  comment = "//",
  block = { "/*", "*/" },
  functions = "func",
  blocks = "braces",
  receiver_list = true,
  trailing_types = true,
  raw_strings = true,
}
