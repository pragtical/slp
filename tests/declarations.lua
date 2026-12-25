---Compare package policies against live declarations and SQLite results.

local test = require "core.test"
local core = require "core"
local Database = require "plugins.slp.index.database"
local Reader = require "plugins.slp.index.reader"
local Construction = require "plugins.slp.analysis.construction"
local Context = require "plugins.slp.analysis.context"
local Index = require "plugins.slp.index.symbols"
local Languages = require "plugins.slp.protocol.languages"
local Scanner = require "plugins.slp.scanners.scanner"

-- Each package must find a real source declaration and its original position.
-- A second fragment exercises typed completion in a different file. Leave
-- the access unfinished, as it would be when the popup opens.
local pointer = {
  "/* Shared state. */\ntypedef struct { int wake; } AppState;",
  "void tick(AppState *app) {\n  app->",
}
local object = {
  "class AppState { public int wake; }",
  "class Worker { void tick(AppState app) {\n  app.",
}
local record =
  { "struct AppState { int wake; };", "void tick(AppState app) {\n  app." }
local lua = {
  "local AppState = {}\nfunction AppState:wake() end\nreturn AppState",
  "---@param app AppState\nlocal function tick(app)\n  app:",
}
local markup = { '<div id="wake"></div>' }
local cases = {
  angelscript = {
    "class AppState { int wake; }",
    "void tick(AppState@ app) {\n  app.",
  },
  assembly_riscv = { "wake:\n  ret" },
  assembly_x86 = { "wake:\n  ret" },
  autohotkey_v1 = { "wake() {\n}" },
  awk = { "function wake() { return 1 }" },
  batch = { ":wake\nexit /b" },
  bend = { "def wake():\n  return 1" },
  bib = { "@book{wake, title={Wake}}" },
  blade = { "def wake() {}" },
  blueprint = { "Gtk.Button wake {}" },
  brainfuck = { "++[>+<-]", nil, "[" },
  buzz = { "fun wake() > void {}" },
  c = pointer,
  c3 = {
    "struct AppState { int wake; }",
    "fn void tick(AppState* app) {\n  app.",
  },
  c7 = { "(= wake (fn () 1))" },
  caddyfile = { "(wake) {\n  respond 200\n}" },
  carbon = { "fn wake() {}" },
  clojure = { "(defn wake [] 1)" },
  cmake = { "function(wake)\nendfunction()" },
  cpp = pointer,
  csharp = { "class AppState { public int wake { get; set; } }", object[2] },
  css = { ".wake { display: block; }" },
  cue = { "wake: 1" },
  d = { "struct AppState { int wake; }", "void tick(AppState app) {\n  app." },
  dart = {
    "class AppState { int wake = 0; }",
    "void tick(AppState app) {\n  app.",
  },
  diff = { "+++ wake" },
  editorconfig = { "[wake]" },
  edp = { "func real wake(real x) { return x; }" },
  eex = markup,
  ejs = markup,
  elixir = { "def wake() do\n  1\nend" },
  elm = { "wake = 1" },
  env = { "wake=1" },
  erb = markup,
  erlang = { "wake() -> ok." },
  fe = { "(= wake (fn () 1))" },
  fennel = { "(fn wake [] 1)" },
  fortran = {
    "type :: AppState\n  integer :: wake\nend type AppState",
    "subroutine tick(app)\n  type(AppState) :: app\n  app%",
  },
  fstab = { "/dev/sda1 /wake ext4 defaults 0 2", nil, "/wake" },
  gabc = { "name: wake;", nil, "name" },
  gdscript = {
    "class_name AppState\nvar wake: int",
    "func tick(app: AppState):\n  app.",
  },
  glsl = record,
  gmi = { "# wake" },
  go = {
    "package demo\ntype AppState struct { wake int }",
    "package demo\nfunc tick(app *AppState) {\n  app.",
  },
  go_mod = { "module wake" },
  go_sum = { "wake v1.0.0 h1:abc=" },
  graphql = { "type AppState { wake: Int! }" },
  gravity = { "func wake() {}" },
  groovy = object,
  hare = {
    "type AppState = struct { wake: int };",
    "fn tick(app: *AppState) void = {\n  app.",
  },
  haxe = {
    "class AppState { public var wake:Int; }",
    "class Worker { function tick(app:AppState) {\n  app.",
  },
  haxe_args = { "-main Wake", nil, "Wake" },
  heex = markup,
  hlsl = record,
  hs = { "wake = 1" },
  htaccess = { "RewriteEngine On", nil, "RewriteEngine" },
  html = markup,
  ignore = { "wake" },
  ini = { "[wake]" },
  iss = { "procedure wake();\nbegin\nend;" },
  java = object,
  javascript = {
    "class AppState { constructor() { this.wake = 1; } }",
    "/** @param {AppState} app */\nfunction tick(app) {\n  app.",
  },
  jiyu = { "func wake() {}" },
  json = { '{"wake": true}' },
  julia = {
    "struct AppState\n  wake::Int\nend",
    "function tick(app::AppState)\n  app.",
  },
  kdl = { "wake 1" },
  kotlin = {
    "class AppState { var wake: Int = 0 }",
    "fun tick(app: AppState) {\n  app.",
  },
  lilypond = { "wake = { c'4 }" },
  liquid = markup,
  lobster = { "def wake():\n    return 1" },
  lox = { "fun wake() {}" },
  lua = lua,
  make = { "wake: main.o" },
  marte = { "+wake = {}" },
  md = { "# wake" },
  meson = { "option('wake', type: 'boolean')" },
  miniscript = { "wake = function()\nend function" },
  moon = { "wake = () -> 1" },
  nelua = lua,
  nginx = { "upstream wake {\n}" },
  nim = {
    "type AppState = object\n  wake: int",
    "proc tick(app: AppState) =\n  app.",
  },
  nix = { "let\n  wake = 1;\nin wake" },
  objc = pointer,
  odin = {
    "AppState :: struct { wake: int, }",
    "tick :: proc(app: ^AppState) {\n  app.",
  },
  openscad = { "module wake() {}" },
  pascal = {
    "type AppState = record\n  wake: Integer;\nend;",
    "procedure tick(app: AppState);\nbegin\n  app.",
  },
  perl = { "sub wake {}" },
  php = {
    "<?php class AppState { public int $wake; }",
    "<?php function tick(AppState $app) {\n  $app->",
  },
  pico8 = lua,
  pkgbuild = { "wake() { :; }" },
  po = { 'msgid "wake"' },
  powershell = { "function wake {}" },
  psql = { "CREATE TABLE wake (id INT);" },
  python = {
    "class AppState:\n    wake: int",
    "def tick(app: AppState):\n    app.",
  },
  r = { "wake <- function() 1" },
  rescript = { "let wake = () => 1" },
  ring = { "func wake()" },
  rivet = { "func wake() {}" },
  ruby = {
    "class AppState\n  def wake()\n  end\nend",
    "app = AppState.new\napp.",
  },
  rust = {
    "struct AppState { wake: i32 }",
    "fn tick(app: &AppState) {\n  app.",
  },
  sass = { ".wake { color: red; }" },
  scala = {
    "class AppState { var wake: Int = 0 }",
    "def tick(app: AppState) = {\n  app.",
  },
  sh = { "wake() { :; }" },
  ssh_config = { "Host wake" },
  st = { "FUNCTION wake : BOOL\nEND_FUNCTION" },
  starlark = { "def wake():\n    return True" },
  swift = {
    "struct AppState { var wake: Int }",
    "func tick(_ app: AppState) {\n  app.",
  },
  tal = { "@wake BRK" },
  tau = { "wake = fn() {}" },
  tcl = { "proc wake {} { return 1 }" },
  teal = lua,
  tex = { "\\label{wake}" },
  toml = { "wake = true" },
  typescript = {
    "class AppState { wake: number = 0; }",
    "function tick(app: AppState) {\n  app.",
  },
  typst = { "#let wake = 1" },
  umka = {
    "type AppState = struct { wake: int }",
    "fn tick(app: ^AppState) {\n  app.",
  },
  v = { "struct AppState {\n  wake int\n}", "fn tick(app &AppState) {\n  app." },
  v_mod = { "name: 'wake'", nil, "name" },
  wren = { "class Wake { construct new() {} }", nil, "Wake" },
  xml = markup,
  yaml = { "wake: 1" },
  zig = {
    "const AppState = struct { wake: i32, };",
    "fn tick(app: *AppState) void {\n  app.",
  },
}

-- Run the same source fixtures through the tokenizer with each language's
-- comment syntax. Keep delimiters independent of the scanner under test.
local comments = {}

---Register a comment delimiter pair for the listed packages.
---@param open string
---@param close? string
---@param packages string
local function comment(open, close, packages)
  for package in packages:gmatch("%S+") do
    comments[package] = comments[package] or {}
    table.insert(comments[package], { open, close })
  end
end

comment(
  "//",
  nil,
  [[angelscript blueprint buzz c c3 carbon cpp csharp cue d dart edp
glsl go go_mod gravity groovy hare haxe hlsl java javascript jiyu kdl kotlin lobster
lox marte miniscript objc odin openscad pascal php rescript rivet rust sass scala
st swift typescript typst umka v v_mod wren zig]]
)
comment(
  "/*",
  "*/",
  [[angelscript blade blueprint c carbon cpp csharp css cue d dart
glsl go groovy haxe hlsl java javascript kotlin nix objc odin openscad php psql
rescript rust sass scala swift typescript typst v wren]]
)
comment(
  "#",
  nil,
  [[assembly_riscv awk bend blade caddyfile cmake editorconfig elixir env fstab
gdscript graphql haxe_args htaccess ignore julia make meson nginx nim nix perl
php pkgbuild po powershell python r ruby sh ssh_config starlark tau tcl toml yaml]]
)
comment(
  ";",
  nil,
  "assembly_x86 autohotkey_v1 c7 clojure editorconfig fe fennel ini iss"
)
comment("%", nil, "erlang gabc lilypond tex")
comment("--", nil, "elm hs lua moon nelua pico8 psql teal")
comment("<!--", "-->", "eex ejs erb heex html liquid md xml")
comment("--[[", "]]", "lua nelua pico8 teal")
comment("{-", "-}", "elm hs")
comment("(*", "*)", "st pascal")
comment("{", "}", "pascal")
comment("(", ")", "tal")
comment("#[[", "]]", "cmake")
comment("<#", "#>", "powershell")
comment("#=", "=#", "julia")
comment("#[", "]#", "nim")
comment("%{", "%}", "lilypond")
comment("!", nil, "fortran")
comment("rem", nil, "batch")

---Check that declarations inside a comment stay out of the index.
---@param language string
---@param case table
---@param pair table
local function check_comment(language, case, pair)
  local source = case[1]:gsub("/%*.-%*/", ""):gsub("^<%?php ", "")
  local start, stop = pair[1], pair[2]
  local body = stop and start .. "\n" .. source .. "\n" .. stop
    or start .. " " .. source:gsub("\n", "\n" .. start .. " ")
  local name = case[3] or "wake"
  local combined = body .. "\n" .. case[1]
  local line = select(2, body:gsub("\n", "")) + 2
  local found = false
  for _, tag in ipairs(Scanner.scan(language, Scanner.lines(combined))) do
    if tag.name == name then
      test.ok(
        tag.line >= line,
        language .. " interpreted a declaration inside " .. start
      )
      found = true
    end
  end
  test.ok(found, language .. " lost a declaration after " .. start)
end

---Scan a source fixture and attach it to the test index.
---@param index slp.index
---@param language string
---@param path string|core.doc
---@param code string
local function add(index, language, path, code)
  local lines = Scanner.lines(code)
  local tags, refs, locals, imports = Scanner.scan(language, lines)
  for _, group in ipairs { tags, locals } do
    for _, tag in ipairs(group) do
      tag.path, tag.language = path, language
    end
  end
  index:replace(path, {
    tags = tags,
    locals = locals,
    imports = imports,
    references = refs,
    buffer = true,
    languages = { [language] = true },
    language = language,
    path = path,
  })
  return { lines = lines, abs_filename = path, slp_language = language }
end

---Replace the source fixture with a reader backed by the test database.
---@param ctx table
---@param index slp.index
---@param language string
local function persist(ctx, index, language)
  local source = index.files.library
  ctx.path = core.temp_filename(".db")
  ctx.writer = assert(Database.open(nil, language, 1, ctx.path))
  local id = ctx.writer:add("library", {
    stamp = "test",
    symbols = source.tags,
    references = source.references,
    imports = source.imports,
    locals = source.locals,
  })
  ctx.writer:commit()
  ctx.writer:close()
  ctx.writer = nil
  ctx.reader = assert(Reader.open(nil, language, ctx.path))
  index:attach(ctx.path, ctx.reader)
  local saved = ctx.reader:file("library", id, #source.tags)
  saved.library = source.library
  index:replace("library", saved)
end

-- Exercise real package and namespace grammars wherever they declare
-- containers. The inner symbol must never leak into its parent's list.
local packages = {
  angelscript = "namespace acme { class LogBook { void RecordError() {} } }",
  carbon = "package acme api;\nclass LogBook { fn RecordError() {} }",
  cpp = "namespace acme { class LogBook { public: static void RecordError() {} }; }",
  csharp = "namespace acme;\nclass LogBook { public static void RecordError() {} }",
  d = "module acme;\nclass LogBook { static void RecordError() {} }",
  go = "package acme\ntype LogBook struct { code int }\nfunc (b LogBook) RecordError() {}",
  groovy = "package acme\nclass LogBook { static void RecordError() {} }",
  haxe = "package acme;\nclass LogBook { public static function RecordError() {} }",
  java = "package acme;\nclass LogBook { public static void RecordError() {} }",
  kotlin = "package acme\nobject LogBook { fun RecordError() {} }",
  odin = "package acme\nLogBook :: struct { RecordError: int, }",
  perl = "package acme::LogBook;\nsub RecordError {}",
  php = "<?php\nNaMeSpAcE acme;\nClass LogBook { PuBlIc STATIC FUNCTION RecordError() {} }",
  scala = "package acme\nobject LogBook { def RecordError() = {} }",
  tcl = "namespace eval acme { namespace eval LogBook { proc RecordError {} {} } }",
  typescript = "namespace acme { export class LogBook { static RecordError() {} } }",
}

---Some packages support qualified lookup without a declaration syntax
---for namespaces. Give the resolver the same three records a catalog can
---supply, and exercise every separator configured by the package.
---@param index slp.index
---@param language string
---@param tags slp.tag[]
---@param library? string
local function catalog(index, language, tags, library)
  for line, tag in ipairs(tags) do
    tag.path, tag.language, tag.line, tag.col = "library", language, line, 1
    if tag.static ~= nil then tag.extra = { static = tag.static } end
  end
  index:replace("library", {
    path = "library",
    language = language,
    languages = { [language] = true },
    tags = tags,
    references = {},
    imports = {},
    locals = {},
    library = library,
  })
end

---Supply library declarations for the namespace being tested.
---@param index slp.index
---@param language string
local function catalog_namespace(index, language)
  local module = language == "Erlang"
  catalog(index, language, {
    { name = "acme", kind = "namespace" },
    {
      name = "LogBook",
      kind = module and "module" or "class",
      scope = "acme",
      scope_kind = "namespace",
    },
    {
      name = "RecordError",
      kind = module and "function" or "method",
      scope = "acme.LogBook",
      scope_kind = module and "module" or "class",
    },
  })
end

---Check qualified lookups with a live or persisted namespace.
---@param ctx table
---@param language string
---@param mode string
---@param spec table
---@param source string
local function check_namespace(ctx, language, mode, spec, source)
  local index = Index.new()
  if source then
    add(index, language, "library", source)
  else
    catalog_namespace(index, language)
  end
  if mode == "SQLite" then persist(ctx, index, language) end
  local separators = spec.namespace_operators or { spec.operators[1] }
  for _, op in ipairs(separators) do
    local member = spec.operators and spec.operators[1] or op
    local prefix = "acme" .. op
    local header, target = "", nil
    if spec.rule == "csharp" and op == "::" then
      header, prefix = "using Project = acme;\n", "Project::"
    elseif spec.rule == "powershell" then
      target, member = "[acme.LogBook]", "::"
    elseif spec.rule == "rust" then
      member = "::"
    elseif spec.rule == "angelscript" then
      header, target = "void run(acme::LogBook@ log) {\n", "log"
    end
    local doc = add(
      index,
      language,
      "client",
      header .. prefix .. "\n" .. (target or prefix .. "LogBook") .. member
    )
    for step, want in ipairs { "LogBook", "RecordError" } do
      local line = step + (header == "" and 0 or 1)
      local col = #doc.lines[line]
      local query = Context.at(index, doc, line, col)
      local receiver = Context.receiver(index, doc, line, col, nil, query)
      test.equal(receiver, step == 1 and "acme" or "LogBook")
      local other = step == 1 and "RecordError" or "LogBook"
      for _, partial in ipairs { "", want:sub(1, 3) } do
        local items = index:complete(partial, "client", receiver, query)
        test.ok(items[want], want .. " after " .. doc.lines[line])
        test.is_nil(items[other])
      end
      test.equal(#index:definitions(other, "client", receiver, query), 0)
      local tag = index:definitions(want, "client", receiver, query)[1]
      test.equal(tag.path, "library")
      test.equal(tag.scope, step == 1 and "acme" or "acme.LogBook")
      if source then
        local text = Scanner.lines(source)[tag.line]
        test.equal(text:sub(tag.col, tag.col + #want - 1), want)
      end
    end
  end
end

-- A project-wide prefix search can find both a namespace declaration and
-- its spelling as the owner of another tag. Neither is a valid shortcut
-- to a child of an unrelated package.
local nested = "namespace alpha { namespace detail { class Sample {} } }"
local nested_package = "package alpha.detail;\nclass Sample {}"
local bare_namespaces = {
  angelscript = { nested, "namespace client {", "namespace alpha {" },
  cpp = {
    "namespace alpha::detail { class Sample {}; }",
    "namespace client {",
    "namespace alpha::inside {",
  },
  csharp = { nested, "namespace client;", "namespace alpha.inside;" },
  hlsl = { nested, "namespace client {", "namespace alpha {" },
  tcl = {
    "namespace eval alpha { namespace eval detail { proc sample {} {} } }",
    "namespace eval client {",
    "namespace eval alpha {",
  },
  typescript = {
    "namespace alpha { export namespace detail { export class Sample {} } }",
    "namespace client {",
    "namespace alpha {",
  },
  d = { "module alpha.detail;\nclass Sample {}", "module client;" },
  java = { nested_package, "package alpha;" },
  groovy = { nested_package, "package alpha" },
  haxe = { nested_package, "package alpha;" },
  kotlin = { "package alpha.detail\nclass Sample", "package alpha" },
  scala = {
    "package alpha.detail\nclass Sample",
    "package client",
    "package alpha",
  },
  perl = { "package alpha::detail;\nsub sample {}", "package alpha;" },
  c3 = {
    "module alpha::detail;\nfn void sample() {}",
    "module client;",
    "module client;\nimport alpha;",
  },
  php = {
    "<?php\nnamespace alpha\\detail;\nclass Sample {}",
    "<?php",
    "<?php\nnamespace alpha;",
  },
}

local imported_packages = {
  buzz = {
    "namespace alpha;\nexport fun sample() > void {}",
    'import "alpha";',
  },
  carbon = { "package alpha api;\nclass Sample {}", "import alpha;" },
  go = { "package alpha\nfunc Sample() {}", 'import "example.org/alpha"' },
  odin = { "package alpha\nSample :: proc() {}", 'import "project:alpha"' },
}

---Test visibility before an accessor, including imported aliases.
---@param ctx table
---@param language string
---@param mode string
---@param example table
---@param imported? boolean
local function check_bare_namespace(ctx, language, mode, example, imported)
  local index = Index.new()
  add(index, language, "library", example[1])
  if mode == "SQLite" then persist(ctx, index, language) end
  ---Check namespace visibility for empty, partial and exact input.
  ---@param header string
  ---@param wanted? string|false
  ---@param forbidden? string|false
  local function check(header, wanted, forbidden)
    local doc = add(index, language, "client", header .. "\n  \n")
    local line = #doc.lines
    local query = Context.at(index, doc, line, 3)
    test.is_nil(Context.receiver(index, doc, line, 3, nil, query))
    for _, name in ipairs { wanted, forbidden } do
      if name then
        for _, prefix in ipairs { "", name:sub(1, 2), name } do
          query.automatic = prefix ~= ""
          local item = index:complete(prefix, "client", nil, query)[name]
          if wanted == name then
            test.ok(item, "missing " .. name .. " in " .. header)
            test.equal(item.tag.kind, "namespace")
          else
            test.is_nil(item, "unexpected " .. name .. " in " .. header)
          end
        end
      end
    end
  end
  if imported then
    check(example[1], false, "alpha")
    check(example[2], "alpha")
  else
    check(example[2], "alpha", "detail")
    if example[3] then check(example[3], "detail") end
  end
end

-- Exercise the same graph with every configured operator. Use a fixed
-- namespace, a type, a typed local and an unrelated global so a fallback
-- to ordinary prefix search cannot make the positive checks pass.
local namespace_only = {
  buzz = { ["\\"] = true },
  c3 = { ["::"] = true },
  csharp = { ["::"] = true },
  erlang = { [":"] = true },
  tcl = { ["::"] = true },
  hare = { ["::"] = true },
  php = { ["\\"] = true },
  r = { ["::"] = true, [":::"] = true },
}
local type_only = {
  clojure = { ["/"] = true, ["/."] = true },
  cpp = { ["::"] = true },
  hlsl = { ["::"] = true },
  powershell = { ["::"] = true },
  rust = { ["::"] = true },
}
local instance_only = {
  angelscript = { ["."] = true },
  c = { ["."] = true, ["->"] = true },
  cpp = { ["."] = true, ["->"] = true },
  csharp = { ["?."] = true, ["->"] = true },
  dart = { ["?."] = true },
  swift = { ["?."] = true },
  groovy = { ["*."] = true },
  objc = { ["->"] = true },
  php = { ["->"] = true, ["?->"] = true },
  powershell = { ["."] = true, ["?."] = true },
  rust = { ["."] = true },
}

---Compare receiver and member choices under different access operators.
---@param ctx table
---@param language string
---@param mode string
---@param spec table
local function check_operators(ctx, language, mode, spec)
  local index = Index.new()
  catalog(index, language, {
    { name = "acme", kind = "namespace" },
    {
      name = "Nested",
      kind = "namespace",
      scope = "acme",
      scope_kind = "namespace",
    },
    {
      name = "Child",
      kind = "class",
      scope = "acme",
      scope_kind = "namespace",
    },
    {
      name = "create",
      kind = "function",
      scope = "acme",
      scope_kind = "namespace",
      signature = "()",
    },
    { name = "Widget", kind = "class" },
    {
      name = "build",
      kind = "method",
      scope = "Widget",
      scope_kind = "class",
      static = true,
      signature = "()",
    },
    {
      name = "draw",
      kind = "method",
      scope = "Widget",
      scope_kind = "class",
      static = false,
      signature = "(self, x)",
    },
    {
      name = "size",
      kind = "field",
      scope = "Widget",
      scope_kind = "class",
      static = false,
    },
    { name = "outside", kind = "function", signature = "()" },
  }, "Built-ins")
  if mode == "SQLite" then persist(ctx, index, language) end

  local package = spec.rule
  ---Check that resolution and completion agree on each side of the operator.
  ---@param text string
  ---@param op string
  ---@param wanted string
  ---@param forbidden string
  local function check(text, op, wanted, forbidden)
    local doc = {
      lines = { text .. "\n" },
      abs_filename = "client",
      slp_language = language,
    }
    local col = #text + 1
    local _, actual = Languages.accessor(language, text)
    test.equal(actual, op)
    local query = Context.at(index, doc, 1, col)
    query.visible.item = {
      name = "item",
      kind = "parameter",
      typeref = "Widget",
      path = "client",
      language = language,
      line = 1,
      col = 1,
    }
    query.imports.Alias = { name = "acme", qualified = "acme", paths = {} }
    local receiver = Context.receiver(index, doc, 1, col, nil, query)
    test.ok(receiver or query.invalid_access and wanted == "", text)
    local items = index:complete("", "client", receiver, query)
    ---@param name string
    local function find(name)
      return Context.definitions(index, query, name, receiver)
    end
    for name in wanted:gmatch("%w+") do
      test.ok(items[name], "expected " .. text .. name)
      test.ok(index:complete(name:sub(1, 2), "client", receiver, query)[name])
      test.equal(find(name)[1].path, "library")
    end
    local excluded = wanted:find("outside") and forbidden
      or forbidden .. " outside"
    for name in excluded:gmatch("%w+") do
      test.not_ok(items[name], "unexpected " .. text .. name)
      test.is_nil(index:complete(name, "client", receiver, query)[name])
      test.equal(#find(name), 0)
    end
    return items
  end

  if package == "php" then
    check(
      "\\",
      "\\",
      "acme Widget outside",
      "Nested Child create build draw size"
    )
  elseif package == "angelscript" or package == "cpp" then
    check(
      "::",
      "::",
      "acme Widget outside",
      "Nested Child create build draw size"
    )
  end
  local ops, namespaces = {}, {}
  for _, op in ipairs(spec.operators or {}) do
    ops[op] = true
  end
  for _, op in ipairs(spec.namespace_operators or {}) do
    namespaces[op], ops[op] = true, true
  end
  for op in pairs(ops) do
    local scope = package == "csharp" and op == "::" and "Alias" or "acme"
    if namespaces[op] then
      check(scope .. op, op, "Nested Child create", "build draw size")
    elseif next(namespaces) then
      local perl = package == "perl" and op == "->"
      check(
        scope .. op,
        op,
        perl and "create" or "",
        perl and "Nested Child" or "Nested Child create"
      )
    end

    local class = package == "powershell" and op == "::" and "[Widget]"
      or "Widget"
    local sigil = Languages.rules(language).sigil_variables and spec.sigils[1]
    local item = (sigil or "") .. "item"
    local forbidden = "Nested Child create"
    local empty = forbidden .. " build draw size"
    if sigil then
      check(sigil .. "Widget" .. op, op, "", empty)
      check("item" .. op, op, "", empty)
    end
    if namespace_only[package] and namespace_only[package][op] then
      check(class .. op, op, "", empty)
      check(item .. op, op, "", empty)
    elseif type_only[package] and type_only[package][op] then
      local instance = op == "/."
      check(
        class .. op,
        op,
        instance and "draw" or "build",
        forbidden .. (instance and " build size" or " size")
      )
      check(item .. op, op, "", empty)
    elseif instance_only[package] and instance_only[package][op] then
      check(class .. op, op, "", empty)
      check(item .. op, op, "draw size", forbidden)
    elseif package == "angelscript" and op == "::" then
      check(class .. op, op, "", empty)
      check(item .. op, op, "", empty)
    elseif package == "php" and op == "::" then
      for _, value in ipairs { class, item } do
        check(value .. op, op, "build", forbidden .. " draw size")
      end
    elseif package == "r" and op == "@" then
      check(item .. op, op, "size", forbidden .. " build draw")
    else
      local items = check(item .. op, op, "draw", forbidden)
      local policy = (Languages.rules(language).accessors or {})[op]
      if policy and policy.callable then test.is_nil(items.size) end
      if policy and policy.members == "receiver" then
        test.is_nil(items.build)
        check(class .. op, op, "build", forbidden .. " draw size")
      end
    end
  end
end

-- Every constructor policy gets both a live lookup and a cold SQL lookup.
-- No call expression means this site allocates a type or copies a prototype.
local constructors = {
  angelscript = { "class Box { Box(int width, int size) {} }", nil, "Box(" },
  autohotkey_v1 = {
    "class Box {\n __New(width, size) {\n }\n}",
    "New ",
    "New Box(",
  },
  blade = { "class Box { Box(width, size) {} }", nil, "Box(" },
  clojure = { "(defrecord Box [width size])", "(new ", "(new Box " },
  cpp = {
    "struct Box { explicit Box(int width, int size); ~Box(); };",
    "new ",
    "new Box(",
  },
  csharp = {
    "public class Box { public Box(int width, int size) {} }",
    "new ",
    "new Box(",
  },
  d = { "class Box { this(int width, int size) {} }", "new ", "new Box(" },
  dart = { "class Box { Box(int width, int size); }", "new ", "Box(" },
  edp = { "struct Box { Box(int width, int size); };", "new ", "new Box(" },
  gdscript = {
    "class Box:\n    func _init(width, size):\n        pass",
    nil,
    "Box.new(",
  },
  go = { "package app\ntype Box struct { width int }", "new(" },
  gravity = { "class Box { func init(width, size) {} }", nil, "Box(" },
  groovy = { "class Box { Box(int width, int size) {} }", "new ", "new Box(" },
  haxe = {
    "class Box { public function new(width:Int, size:Int) {} }",
    "new ",
    "new Box(",
  },
  java = {
    "public class Box { public Box(int width, int size) {} }",
    "new ",
    "new Box(",
  },
  javascript = {
    "class Box { constructor(width, size) {} }",
    "new ",
    "new Box(",
  },
  julia = {
    "struct Box\n function Box(width, size)\n new(width, size)\n end\nend",
    nil,
    "Box(",
  },
  kotlin = { "class Box(val width: Int, val size: Int) {}", nil, "Box(" },
  lox = { "class Box { init(width, size) {} }", nil, "Box(" },
  miniscript = { "Box = {}\nBottom = 123", "new " },
  odin = { "package app\nBox :: struct { width: int, }", "new(" },
  perl = {
    "package Tools::Box;\nsub new($width, $size) {}",
    "new Tools::",
    "new Tools::Box(",
  },
  php = {
    "<?php class Box { function __construct($width, $size) {} }",
    "NEW ",
    "new Box(",
    "<?php\n",
  },
  powershell = {
    "class Box {\n Box([int]$width, [int]$size) {}\n}",
    "New-Object -TypeName ",
    "[Box]::new(",
  },
  python = {
    "class Box:\n    def __init__(self, width, size):\n        pass",
    nil,
    "Box(",
  },
  ring = { "class Box\nfunc Init width, size", "New ", "New Box(" },
  ruby = {
    "class Box\n def initialize(width, size)\n end\nend",
    nil,
    "Box.new(",
  },
  scala = { "class Box(val width: Int, val size: Int) {}", "new ", "new Box(" },
  swift = { "class Box { init(width: Int, size: Int) {} }", nil, "Box(" },
  typescript = {
    "class Box<T> { constructor(width: T, size: T) {} }",
    "new ",
    "new Box<number>(",
  },
}

---Check instantiation candidates and constructor argument help.
---@param ctx table
---@param language string
---@param mode string
---@param example table
local function check_construction(ctx, language, mode, example)
  local index = Index.new()
  local rules = Languages.rules_for(language)
  add(index, language, "library", example[1])
  if mode == "SQLite" then persist(ctx, index, language) end
  ---Create a client document for this expression.
  ---@param text string
  local function client(text)
    local doc = add(index, language, "client", (example[4] or "") .. text)
    ---Place the test caret at the expression boundary.
    function doc:get_selection() return #self.lines, #self.lines[#self.lines] end
    ---Use the default identifier delimiters.
    function doc:get_non_word_chars() return " \t\n()[]{},;:=.\\<>" end
    return doc
  end
  if example[2] then
    for _, partial in ipairs { "", "Bo", "Box" } do
      local doc = client(example[2] .. partial)
      local line, col = doc:get_selection()
      local site = assert(Construction.site(language, rules, doc, line, col))
      test.equal(site.partial, partial)
      local start = col - #partial
      local query = Context.at(index, doc, line, start)
      local receiver =
        Context.receiver(index, doc, line, start, nil, query, site.qualifier)
      query.construction = site.construction
      local items = index:complete(partial, "client", receiver, query)
      test.ok(items.Box, example[2] .. partial)
      test.is_nil(items.Bottom)
      test.is_nil(items.width)
      test.is_nil(items.init)
      test.is_nil(items.constructor)
    end
  end
  if example[3] then
    local doc =
      client(example[3] .. (example[3]:sub(-1) == " " and "1 " or "1, "))
    local name, receiver, argument, query = Context.call(index, doc)
    test.ok(name, example[3])
    test.equal(argument, 2)
    local results = Context.definitions(index, query, name, receiver)
    local calls = Construction.signatures(index, query, name, receiver, results)
      or results
    test.ok(calls[1], example[3])
    test.contains(calls[1].signature, "width")
    test.contains(calls[1].signature, "size")
    test.not_ok(calls[1].signature:find("self"))
  end
end

test.describe("Project declarations", function()
  -- Use the same owner specimens as qualified completion. A field or method
  -- with the same spelling must leave the built-in callable visible.
  local member_examples = {
    moon = "class AppState\n  wake: (value) => value",
    fortran = "type :: AppState\n  integer :: wake\nend type AppState",
  }
  for _, language in ipairs(Languages.list()) do
    local key = Languages.settings(language).rule
    local case = cases[key]
    local source = member_examples[key] or case and case[2] and case[1]
    if source and Languages.rules_for(language).allow_bare then
      test.test(
        language .. " keeps unrelated members out of free calls",
        function()
          local index, library = Index.new(), Index.new()
          add(index, language, "owner", source .. "\n")
          local doc = add(index, language, "client", "wake(\n")
          catalog(library, language, {
            { name = "wake", kind = "function", signature = "(input)" },
            {
              name = "wake",
              kind = "method",
              scope = "Other",
              signature = "()",
            },
          }, "Built-ins")
          local query = Context.at(index, doc, 1, 1, library)
          Context.receiver(index, doc, 1, 1, library, query)
          local matches = Context.definitions(index, query, "wake")
          test.equal(#matches, 1)
          test.equal(matches[1].signature, "(input)")
          test.is_nil(index:complete("wak", "client", nil, query).wake)
          local members = index:definitions("wake", "client", "AppState", query)
          test.ok(members[1])
          query.path = "owner"
          query.line = members[1].line
          query.col = members[1].col + #members[1].name
          test.ok(index:definitions("wake", "owner", nil, query)[1])
        end
      )
    end
  end

  test.test("retains an implicit receiver and inherited members", function()
    local index = Index.new()
    local doc = add(
      index,
      "Java",
      "Worker.java",
      [[class Parent {
  int inspect(int n) { return n; }
}
class Worker extends Parent {
  int run() { return inspect(1); }
}
class Outside {
  int inspect(int other) { return other; }
}
]]
    )
    local query = Context.at(index, doc, 5, 23)
    Context.receiver(index, doc, 5, 23, nil, query)
    local members = index:definitions("inspect", "Worker.java", nil, query)
    test.equal(#members, 1)
    test.equal(members[1].scope, "Parent")
  end)

  test.after_each(function(ctx)
    if ctx.writer then ctx.writer:close() end
    if ctx.reader then ctx.reader:close() end
    if ctx.path then Database.discard_temporary(ctx.path) end
  end)

  for _, mode in ipairs { "a buffer", "SQLite" } do
    for _, case in ipairs {
      { "C++", "::", "bool" },
      { "Java", ".", "boolean" },
      { "C#", ".", "bool" },
    } do
      local language, operator, boolean = table.unpack(case)
      test.test(
        language .. " follows overloaded results in " .. mode,
        function(ctx)
          local index = Index.new()
          local code = [[
class Item { public int item; }
class Group { public int group; }
class Source {
  public static Item load() { return new Item(); }
  public static Group load(int count) { return new Group(); }
  public static Item load(boolean active) { return new Item(); }
}
]]
          code = code:gsub("boolean", boolean)
          if language == "C++" then
            code =
              code:gsub("public ", "public: "):gsub("return new ", "return ")
            code = code:gsub("}\n", "};\n")
          end
          add(index, language, "library", code)
          if mode == "SQLite" then persist(ctx, index, language) end
          for _, example in ipairs {
            { "()", "Item", "item", "group" },
            { "(3)", "Group", "group", "item" },
            { "(true)", "Item", "item", "group" },
            { "(count(1, 2))", "Group", "group", "item" },
          } do
            local text = "Source" .. operator .. "load" .. example[1] .. "."
            local doc = add(index, language, "client", text .. "\n")
            local col = #doc.lines[1]
            local query = Context.at(index, doc, 1, col)
            local receiver = Context.receiver(index, doc, 1, col, nil, query)
            test.equal(receiver, example[2], text)
            local items = index:complete("", "client", receiver, query)
            test.ok(items[example[3]], text)
            test.is_nil(items[example[4]], text)
          end
        end
      )
    end

    test.test(
      "distinguishes a Python function from its result in " .. mode,
      function(ctx)
        local index = Index.new()
        add(
          index,
          "Python",
          "library",
          [[
class Result:
    def unpack(self):
        pass
def fetch() -> Result:
    return Result()
]]
        )
        if mode == "SQLite" then persist(ctx, index, "Python") end
        for _, text in ipairs { "fetch.", "fetch()." } do
          local doc = add(index, "Python", "client", text .. "\n")
          local col = #doc.lines[1]
          local query = Context.at(index, doc, 1, col)
          local receiver = Context.receiver(index, doc, 1, col, nil, query)
          local items = index:complete("", "client", receiver, query)
          if text == "fetch." then
            test.is_nil(items.unpack)
          else
            test.ok(items.unpack)
          end
        end
      end
    )

    test.test(
      "C++ follows direct and forwarded initializers in " .. mode,
      function(ctx)
        local index = Index.new()
        add(
          index,
          "C++",
          "library",
          [[
namespace UI {
  struct Box {
    Box(int width, int height);
    Box(int width);
  };
}
namespace Model { struct Box { Box(float weight); }; }
]]
        )
        if mode == "SQLite" then persist(ctx, index, "C++") end
        local lookup = {
          imports = {},
          preferred = {},
          qualified = "UI.Box",
          language = "C++",
        }
        test.equal(#index:definitions("Box", "client", "Box", lookup), 2)
        lookup.operator = "."
        test.is_nil(index:complete("Box", "client", "Box", lookup).Box)
        for _, text in ipairs {
          "new UI::Box(",
          "UI::Box(",
          "UI::Box{",
          "UI::Box b(",
          "UI::Box b{",
          "std::make_unique<UI::Box>(",
          "std::make_shared<UI::Box>(",
        } do
          local doc = add(index, "C++", "client", text .. "1, ")
          ---Place the test caret at the expression boundary.
          function doc:get_selection() return 1, #self.lines[1] end
          ---Use the default identifier delimiters.
          function doc:get_non_word_chars() return " \t\n()[]{},;:=.\\<>" end
          local name, receiver, argument, query = Context.call(index, doc)
          test.equal(name, "Box", text)
          test.equal(argument, 2)
          local results = Context.definitions(index, query, name, receiver)
          local tags =
            Construction.signatures(index, query, name, receiver, results)
          test.equal(#tags, 2, text)
          test.contains(tags[1].signature, "width")
          test.contains(tags[2].signature, "width")
        end
      end
    )

    test.test(
      "constructor sites preserve nested namespace paths in " .. mode,
      function(ctx)
        local index = Index.new()
        add(
          index,
          "C#",
          "library",
          [[
namespace Site.Widgets.Layout {
  public class Row {}
  public static class RowHelpers {}
  public interface RowLike {}
  public abstract class RowBase {}
  public struct RowState {}
}
]]
        )
        if mode == "SQLite" then persist(ctx, index, "C#") end
        local rules = Languages.rules_for("C#")
        ---@param text string
        local function items(text)
          local doc =
            add(index, "C#", "client", "namespace Site;\nvar x = new " .. text)
          local col = #doc.lines[2]
          local site = assert(Construction.site("C#", rules, doc, 2, col))
          local start = col - #site.partial
          local query = Context.at(index, doc, 2, start)
          local receiver =
            Context.receiver(index, doc, 2, start, nil, query, site.qualifier)
          query.construction = site.construction
          return index:complete(site.partial, "client", receiver, query)
        end
        test.ok(items("Wid").Widgets)
        test.ok(items("Site.Wid").Widgets)
        test.ok(items("Site.Widgets.").Layout)
        local matches = items("Site.Widgets.Layout.R")
        test.ok(matches.Row and matches.RowState)
        test.is_nil(matches.RowBase)
        test.is_nil(matches.RowLike)
        test.is_nil(matches.RowHelpers)
      end
    )
  end

  test.test(
    "limits SQL candidates after filtering unrelated declarations",
    function(ctx)
      local index = Index.new()
      local source = {}
      for i = 1, 620 do
        source[i] = "function A" .. i .. "() {}"
      end
      source[#source + 1] = "class Zone { constructor(value) {} }"
      add(index, "JavaScript", "library", table.concat(source, "\n"))
      persist(ctx, index, "JavaScript")
      local doc = add(index, "JavaScript", "client", "const z = new ")
      local query = Context.at(index, doc, 1, #doc.lines[1])
      query.construction = Languages.rules_for("JavaScript").construction
      local matches = index:complete("", "client", nil, query)
      test.ok(matches.Zone)
      test.is_nil(matches.A1)
      for _, value in ipairs { "renew ", "value.new ", "my_new ", "newThing " } do
        doc.lines = Scanner.lines(value)
        test.is_nil(
          Construction.site(
            "JavaScript",
            Languages.rules_for("JavaScript"),
            doc,
            1,
            #doc.lines[1]
          )
        )
      end
    end
  )

  for _, language in ipairs(Languages.list()) do
    local package = Languages.settings(language).rule
    for _, pair in ipairs(comments[package] or {}) do
      test.test(
        language .. " ignores declarations in " .. pair[1] .. " comments",
        function() check_comment(language, cases[package], pair) end
      )
    end
    for _, mode in ipairs { "a buffer", "SQLite" } do
      local spec = Languages.settings(language)
      if Languages.rules_for(language).construction then
        local example = assert(constructors[spec.rule], language)
        test.test(
          language .. " resolves construction in " .. mode,
          function(ctx) check_construction(ctx, language, mode, example) end
        )
      end
      local source = packages[spec.rule]
      local imported = imported_packages[spec.rule]
      local example = imported or bare_namespaces[spec.rule]
      if example then
        test.test(
          language .. " limits bare namespace names in " .. mode,
          function(ctx)
            check_bare_namespace(ctx, language, mode, example, imported)
          end
        )
      end
      if next(spec.operators or {}) or next(spec.namespace_operators or {}) then
        test.test(
          language .. " checks all scope operators in " .. mode,
          function(ctx) check_operators(ctx, language, mode, spec) end
        )
      end
      if
        source
        or Languages.rules(language).package_keyword
        or spec.namespace_operators and #spec.namespace_operators > 0
      then
        local subject = source and "source" or "catalog"
        test.test(
          language
            .. " separates "
            .. subject
            .. " namespaces and members in "
            .. mode,
          function(ctx) check_namespace(ctx, language, mode, spec, source) end
        )
      end
      test.test(language .. " resolves a declaration in " .. mode, function(ctx)
        local case = assert(cases[Languages.settings(language).rule], language)
        local index, name = Index.new(), case[3] or "wake"
        local source = add(index, language, "library", case[1])
        local doc = add(index, language, "client", case[2] or "")
        if mode == "SQLite" then persist(ctx, index, language) end
        local line = #doc.lines
        local query, receiver
        if line > 0 then
          local col = #doc.lines[line]
          query = Context.at(index, doc, line, col)
          receiver = Context.receiver(index, doc, line, col, nil, query)
          test.equal(receiver, "AppState")
        end
        local items = index:complete(
          receiver and "" or name:sub(1, 2),
          "client",
          receiver,
          query
        )
        test.ok(items[name], name)
        if receiver then test.is_nil(items.AppState) end
        local tag = index:definitions(name, "client", receiver, query)[1]
        test.equal(tag.path, "library")
        test.equal(
          source.lines[tag.line]:sub(tag.col, tag.col + #name - 1),
          name
        )
      end)
    end
  end
end)
