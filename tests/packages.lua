---Check discovery, vocabulary and bundled library documentation by package.

local test = require "core.test"
local common = require "core.common"
local Project = require "plugins.slp.index.project"
local Workspace = require "plugins.slp.index.workspace"
local Definitions = require "plugins.slp.protocol.definitions"
local Documentation = require "plugins.slp.protocol.documentation"
local Languages = require "plugins.slp.protocol.languages"
local Scanner = require "plugins.slp.scanners.scanner"
local Libraries = require "plugins.slp.libraries.catalog"
local Index = require "plugins.slp.index.symbols"
local Access = require "plugins.slp.analysis.access"
local Context = require "plugins.slp.analysis.context"

---Exercise the shared default as well as packages with custom policies.
---A known global must not appear after an unknown receiver even when its
---spelling exactly matches the text being completed or navigated.
---@param language string
---@param operator string
local function check_receiver(language, operator)
  local index = Index.new()
  local path = "source"
  local tag = {
    name = "globalCall",
    kind = "function",
    path = path,
    line = 1,
    language = language,
  }
  index:replace(path, {
    language = language,
    languages = { [language] = true },
    path = path,
    tags = { tag },
    locals = {},
    imports = {},
    references = {},
  })
  local text = "unknownValue" .. operator
  local doc = { lines = { text .. "\n" }, abs_filename = path }
  local query = Context.at(index, doc, 1, #text + 1)
  test.ok(index:complete("globalCall", path, nil, query).globalCall)
  local receiver = Context.receiver(index, doc, 1, #text + 1, nil, query)
  test.ok(receiver)
  test.is_nil(index:complete("globalCall", path, receiver, query).globalCall)
  test.equal(#Context.definitions(index, query, "globalCall", receiver), 0)
end

-- Vary the keywords independently of the identifier at the marker.
local folded = {
  assembly_x86 = { "%macro @ 0", "macro" },
  autohotkey_v1 = { "class @ {}", "class" },
  batch = { "set @=1", "variable" },
  cmake = { "function(@)\nendfunction()", "function" },
  editorconfig = { "@ = true", "property" },
  fortran = { "type :: @\nend type", "type" },
  iss = { "procedure @();\nbegin\nend;", "function" },
  pascal = { "procedure @();\nbegin\nend;", "function" },
  php = { "<?php\nclass @ {}", "class" },
  powershell = { "function @ {}", "function" },
  psql = { 'create table "@" (n int)', "table" },
  ring = { "func @()", "function" },
  ssh_config = { "host @", "section" },
  st = { "function @ : bool\nend_function", "function" },
}

-- Check the text and receiver that actually survive interface scanning
-- and SQLite serialization, including non-callable symbols and overloads.
local instructions = { assembly_riscv = 1513, assembly_x86 = 2780, tal = 256 }

local summaries = {
  assembly_riscv = {
    { "vadd.vv", nil, "vector register groups" },
    { "amoadd.d.aqrl", nil, "acquire-release" },
    { "li", nil, "integer constant" },
    { "vmnot.m", nil, "Invert each active bit" },
    { "jump", nil, "scratch register" },
  },
  assembly_x86 = {
    { "mov", nil, "source into the destination" },
    { "cmovne", nil, "not equal" },
    { "vaddps", nil, "single-precision" },
    { "rdpru", nil, "ECX" },
    { "vaddnps", nil, "Negate the sum" },
    { "tdcall", nil, "trust domain" },
  },
  autohotkey_v1 = {
    { "FileOpen", nil, "Check for zero", nil, "File" },
    { "A_ScriptDir", nil, "%A_ScriptDir%" },
    { "SetTimer", nil, "negative period" },
    { "RawRead", "File", "short reads" },
    { "#SingleInstance", nil, "another copy" },
    { "#LTrim", nil, "continuation sections" },
  },
  awk = {
    { "match", nil, "RSTART", "(s, regexp)", "number" },
    { "gensub", nil, "substituted copy" },
    {
      "intdiv0",
      nil,
      "quotient",
      "(numerator, denominator, result)",
      "number",
    },
    { "mkbool", nil, "GNU awk 5.2", "(expression)", "boolean" },
  },
  batch = {
    { "pushd", nil, "popd" },
    { "ERRORLEVEL", nil, "Exit status" },
    { "choice", nil, "one-based position" },
  },
  bend = { { "map", "List", "every element", nil, "List<B>" } },
  bib = {
    { "inproceedings", nil, "booktitle" },
    { "crossref", nil, "parent entry" },
  },
  blade = {
    { "sqrt", "math", "math.sqrt(100)", "(n)", "number" },
    { "BRKINT", "TTY", "SIGINTR", nil, "int" },
  },
  blueprint = {
    { "layout", nil, "column" },
    { "C_", nil, "context", "(context, message)", "string" },
  },
  buzz = { { "abs", "math", "absolute value", "(n: double)", "double" } },
  c7 = {
    { "peek", nil, "palette byte", "(address)" },
    { "peek", nil, "glyph", "(address, length)" },
  },
  caddyfile = {
    { "forward_auth", nil, "authorization" },
    { "copy_response", nil, "upstream" },
  },
  carbon = {
    { "HasValue", "Optional", "Get()", "(self)", "bool" },
    { "CppCompat.VoidBase", nil, "C++" },
  },
  cmake = {
    { "CMAKE_CURRENT_LIST_DIR", nil, "listfile" },
    { "target_link_libraries", nil, "link" },
  },
  c = {
    {
      "signal",
      nil,
      "previous handler",
      "(int sig, void (*handler)(int))",
      "void (*)(int)",
    },
    { "wcslen", nil, "length of a wide string" },
    { "EACCES", nil, "Permission denied" },
    { "DBL_EPSILON", nil, "next representable" },
  },
  cpp = {
    {
      "atomic_signal_fence",
      "std",
      "memory synchronization",
      "(std::memory_order order)",
    },
    { "push_back", "std.vector", "Appends", "(T&& value)", "void" },
    { "adjacent_find", "std", "consecutive" },
  },
  cue = { { "Marshal", "json", "JSON encoding", "(v: _)", "string" } },
  dart = {
    {
      "substring",
      "String",
      "exclusive",
      "(int start, [ int? end ])",
      "String",
    },
    { "unmodifiableOf", "List", "3.13", "(Iterable<E> elements)", "List" },
  },
  c3 = {
    { "dot", "float[<*>]", "sum()", "(float[<*>] y)", "float" },
    { "INVALID_UTF8", "std.core.string", "optional result" },
    { "is_even", "char", "least significant bit" },
    { "next_bytes", "Lcg16Random", "byte slice" },
  },
  clojure = {
    { "doseq", nil, 'provided by "for"' },
    { "start", "java.process", "external command" },
  },
  d = {
    { "spawnProcess", nil, "exit status" },
    { "maxDay", nil, "leap years", "(int year, int month)" },
    { "cos", nil, "radians", "(float x)" },
  },
  elixir = {
    { "to_char_list", "Atom", "to_charlist" },
    { "Integer", nil, "working with integers" },
    { "ceil_div", "Integer", "1.20" },
  },
  erlang = { { "map", "lists", "transformation" } },
  elm = {
    { "pi", "Basics", "approximation" },
    { "empty", "Set", "empty" },
  },
  v_mod = {
    { "require_vprod", nil, "compiler" },
    { "workspaces", nil, "paths" },
  },
  fennel = {
    { "macro", nil, "Define a single macro" },
    { "macros", nil, "Define all functions" },
    { ":", nil, "Call the named method" },
    { "<=", nil, "at most" },
  },
  fortran = { { "ABS", nil, "absolute value" } },
  glsl = { { "normalize", nil, "same direction" } },
  graphql = { { "oneOf", nil, "non-null field" } },
  groovy = { { "getAt", "Node", "QName" } },
  haxe = {
    { "alloc", "Bytes", "not initialized", "(length:Int)", "Bytes" },
    { "Some", "Option", "Wrap a value", "(v:T)", "Option" },
    { "None", "Option", "absent value", nil, "Option" },
    {
      "map",
      "Lambda",
      "order of elements",
      "<A, B>(it:Iterable<A>, f:(item:A) -> B)",
      "Array<B>",
    },
  },
  hlsl = { { "Gather", "VkSampledTexture2D", "four neighboring texels" } },
  hs = {
    { "map", "Data.List.NonEmpty", "NonEmpty stream" },
    { "bracket", "Control.Exception", "exception handler" },
    { "versionBranch", "Data.Version", "numeric branch", "(Version)", "[Int]" },
  },
  htaccess = { { "RewriteRule", nil, "mod_rewrite" } },
  julia = {
    { "sin", nil, "radians" },
    { "readdir", nil, "current working directory", nil, "Vector{String}" },
  },
  kotlin = {
    { "trim", "String", "whitespace" },
    { "MAX_VALUE", "Int", "maximum value", nil, "Int" },
    { "clear", "AbstractMutableCollection", "Removes", "()", "Unit" },
  },
  lua = {
    { "extract", "bit32", "field", nil, "integer" },
    { "loaders", "package", "Lua 5.1" },
    { "_VERSION", nil, "LuaJIT" },
    { "newproxy", nil, "userdata" },
  },
  meson = { { "extracted_obj", nil, "extracted object files" } },
  typescript = {
    { "NonNullable", nil, "null and undefined", nil, "T & {}" },
    { "Parameters", nil, "parameters of a function" },
  },
  lobster = { { "read_file", "steam", "steam cloud" } },
  make = { { "origin", nil, "variable was defined" } },
  miniscript = { { "shuffle", "map", "reorder" } },
  nelua = { { "sub", "string", "substring" } },
  nginx = { { "worker_processes", nil, "number of worker processes" } },
  nix = {
    { "all", "builtins", "function pred" },
    { "foldl'", "builtins", "left to right", "(op, nul, list)" },
  },
  perl = { { "chdir", nil, "working directory" } },
  psql = {
    { "lower", nil, "lower case" },
    {
      "jsonb_array_length",
      nil,
      "top-level JSON array",
      "( jsonb )",
      "integer",
    },
    { "character_length", nil, "number of characters", "( text )", "integer" },
  },
  r = {
    { "cbind", nil, "data-frame" },
    { "deparse", nil, "unevaluated expressions" },
    { "printCoefmat", "stats", "higher-level print" },
  },
  rust = { { "dedup", "Vec", "consecutive" } },
  sh = { { "cd", nil, "working directory" }, { "cp", nil, "Copy a file" } },
  tau = { { "Contains", "strings", "substring" } },
  umka = {
    { "sqrt", nil, "Square root", "(x: real)", "real" },
    { "msg", "Err", "Diagnostic message", nil, "str" },
    { "make", nil, "empty map", "(map[K]T)" },
  },
  diff = { { "rename from", nil, "original path" } },
  editorconfig = {
    { "root", nil, "parent" },
    { "indent_size", nil, "columns" },
    { "spelling_language", nil, "spell-checking" },
  },
  ejs = { { "include", nil, "partial" } },
  eex = {
    { "<%!--", nil, "template comment" },
    { "<%%", nil, "without evaluating" },
  },
  env = { { "'", nil, "single-quoted" } },
  erb = {
    { "<%#", nil, "template comment" },
    { "%%>", nil, "closing delimiter" },
    { "<%-", nil, "remove indentation" },
  },
  fstab = {
    { "noatime", nil, "access-time" },
    { "diratime", nil, "directory" },
  },
  go_mod = { { "godebug", nil, "Go 1.23" } },
  gravity = {
    { "reduce", "List", "accumulator", "(initial, combine)" },
    { "join", "List", "separator", "(separator)", "String" },
  },
  heex = {
    { "--%>", nil, "template comment" },
    { "<%%", nil, "without evaluating" },
  },
  ignore = { { "[abc]", nil, "range" } },
  ini = { { ";", nil, "comment" } },
  kdl = { { "/-", nil, "child block" } },
  md = { { "~~~", nil, "fenced code" } },
  rivet = {
    { "len", "string", "bytes", nil, "uint" },
    { "writeln", "console", "newline" },
    { "concat", "string", "combined string", nil, "string" },
  },
  openscad = {
    { "has_key", nil, "field", nil, "bool" },
    { "sin", nil, "degrees" },
    { "rotate_extrude", nil, "Revolve" },
  },
  pkgbuild = { { "checkdepends", nil, "tests" } },
  po = {
    { "msgstr[0]", nil, "plural form" },
    { "#|", nil, "previous" },
  },
  ssh_config = { { "AddressFamily", nil, "address family" } },
  tal = { { "JCN2kr", nil, "return stack" } },
  toml = { { "0b", nil, "binary" } },
  xml = {
    { "<![CDATA[", nil, "literal markup" },
    { "&amp;", nil, "query parameters" },
    { "&apos;", nil, "single-quoted" },
  },
  yaml = { { "!!str", nil, "leading zeros" } },
  typst = { { "map", "array", "transformed", "(mapper)", "array" } },
  hare = {
    {
      "println",
      "fmt",
      "line feed",
      "(args: formattable...)",
      "(size | io::error)",
    },
  },
  haxe_args = { { "--cpp", nil, "target directory" } },
  iss = { { "ParamCount", nil, "number of command-line", "()", "Integer" } },
  jiyu = {
    { "array_reset", nil, "release" },
    { "to_c_string", nil, "terminator" },
    { "compiler_load_file", nil, "compiler" },
  },
  lilypond = {
    { "absolute", nil, "Make" },
    { "graphvizWriteGraph", nil, "output port" },
    { "pgrace", nil, "bagpipe" },
  },
  liquid = { { "slice", nil, "substring" } },
  pascal = {
    { "IntToStr", nil, "decimal string" },
    { "FillByte", nil, "byte length" },
  },
  pico8 = { { "circ", nil, "radius" } },
  powershell = { { "Get-ChildItem", nil, "child items" } },
  rescript = {
    { "map", "Array", "transformed" },
    { "lastIndexOfOpt", "Array", "final index" },
    { "compare", "Nullable", "nullable values" },
  },
  ring = {
    { "AppArguments", nil, "effective arguments" },
    { "IsBetween", nil, "inclusive interval" },
  },
  css = {
    { "not", nil, "most specific argument" },
    { "scroll-button", nil, "directional button" },
    { "-webkit-scrollbar-thumb", nil, "draggable thumb" },
  },
  sass = {
    { "ceil", "math", "highest whole" },
    { "rgb", nil, "translucent red", "($red $green $blue / $alpha)", "color" },
    { "rgb", nil, "green and blue", "($color, $alpha)", "color" },
    { "adjust-hue", nil, "color.adjust" },
  },
  scala = {
    { "getOrElse", "Option", "nonempty" },
    {
      "withIn",
      "Console",
      "default input",
      "(reader: Reader)(thunk: => T)",
      "T",
    },
  },
  starlark = { { "intersection", "set", "in common" } },
  swift = {
    { "unsafeArgv", "CommandLine", "raw argv" },
    {
      "map",
      "Sequence",
      "closure",
      "(_ transform: (Element) throws(E) -> T)",
      "[T]",
    },
  },
  tcl = { { "after", nil, "time delay" } },
  edp = {
    {
      "BFGS",
      nil,
      "Minimize an objective",
      "(J, DJ, u, eps, nbiter, nbiterline)",
    },
  },
  objc = {
    { "initWithData", "NSXMLDTD", "type definition" },
    {
      "stringWithFormat",
      "NSString",
      "printf-style",
      "(NSString* format, ...)",
      "NSString",
    },
    {
      "isEqualToString",
      "NSString",
      "equal as a string",
      "(NSString* aString)",
      "BOOL",
    },
  },
  gabc = { { "transcriber", nil, "entered the GABC" } },
  marte = { { "Threads", nil, "RealTimeThread" } },
  st = {
    { "Q", "R_TRIG", "one scan" },
    { "SQRT", nil, "square root", "(IN: ANY_REAL)", "ANY_REAL" },
  },
  tex = {
    { "sum", nil, "Summation" },
    { "newcommand", nil, "Define a new command" },
  },
  zig = {
    {
      "takeByte",
      "std.Io.Reader",
      "error.EndOfStream",
      "(r: *Reader)",
      "Error!u8",
    },
  },
  gdscript = {
    { "ok_button_text", "AcceptDialog", "OK button" },
    { "keep_title_visible", "AcceptDialog", "Overrides" },
    { "confirmed", "AcceptDialog", "Emitted", "()", "Signal" },
    { "new", "GDScript", "instance of the script" },
    { "_get_reserved_words", "ScriptLanguageExtension", "keywords" },
    {
      "_area_add_shape",
      "PhysicsServer3DExtension",
      "PhysicsServer3D.area_add_shape",
    },
  },
  go = {
    { "Reader", "bufio.ReadWriter", "Embedded field", nil, "*Reader" },
    { "Pos", "ast.Node", "first character" },
    { "Bool", "reflect", "v.Kind()", nil, "Kind" },
  },
  csharp = {
    { "Add", "List", "Adds an object", "(T item)", "void" },
    { "NewGuid", "Guid", "GUID object", "()", "Guid" },
    { "Pi", "Vector128", "numeric constant", nil, "Vector128<T>" },
    { "DayNumber", "DateOnly", "Proleptic Gregorian", nil, "int" },
    {
      "Contains",
      "String",
      "comparison",
      "(char value, StringComparison comparisonType)",
      "bool",
    },
  },
  java = {
    { "MAX_VALUE", "Integer", "2^(31)-1", nil, "int" },
    { "MONDAY", "DayOfWeek", "Monday", nil, "DayOfWeek" },
    { "values", "DayOfWeek", "declaration order", "()", "DayOfWeek[]" },
    { "in", "System", "standard", nil, "InputStream" },
  },
  javascript = {
    { "createObjectURL", "URL", "blob URL", nil, "string" },
    { "from", "Iterator", "iterable object" },
    { "catch", "Promise", "rejection", nil, "Promise<T | TResult>" },
    { "constructor", "Object", "initial value", nil, "Function" },
    { "highlights", "CSS", "HighlightRegistry", nil, "HighlightRegistry" },
    { "JSTag", "WebAssembly", "exceptions", nil, "Tag" },
    { "TEXTURE7", "WebGLRenderingContextBase", "activeTexture" },
    { "createRenderbuffer", "WebGLRenderingContextBase", "WebGLRenderbuffer" },
    { "MAX_TEXTURE_SIZE", "WebGLRenderingContextBase", "getParameter" },
  },
  nim = {
    { "mode", "strtabs", "comparison policy" },
    { "algorithm", nil, "openArray" },
  },
  odin = {
    { "print_decimal", "rexcode_ir", "decimal notation" },
    { "matrix4x4_determinant", "linalg", "singular" },
    { "abs_i_sub_intel", "rexcode_spirv", "OpAbsISubINTEL" },
  },
  php = {
    { "HTML_NO_DEFAULT_NS", "Dom", "namespace", nil, "int" },
    { "class", "ReflectionMethod", "Class name", nil, "string" },
    { "FETCH_ASSOC", "PDO", "column name" },
    { "id", "PhpToken", "T_*", nil, "int" },
    { "T_ABSTRACT", nil, "PhpToken::tokenize" },
  },
  python = {
    { "sleep", "asyncio", "delay", "(delay: float)", "None" },
    { "name", "ast.FunctionDef", "node.name", nil, "str" },
    { "c_size_t", "ctypes", "byte counts" },
    { "visit_Name", "ast.NodeVisitor", "generic_visit" },
    { "FunctionDef", "ast", "function definition" },
  },
  ruby = {
    { "append", "Array", "Alias for `push`", "(*Elem obj)", "Array" },
    { "store", "Hash", "Alias for `[]=`", nil, "V" },
    { "Waiter", "Process", "Process.detach" },
    { "atime", "File.Stat", "access time" },
  },
  v = {
    { "identity", "canvas.Matrix", "identity transform", "()", "Matrix" },
    { "allowed", "ratelimit.BucketStats", "admitted" },
    { "pi", "math", "radians" },
  },
}

test.describe("Language packages", function()
  local catalog = assert(Definitions.load())
  local libraries = setmetatable({
    catalog = catalog,
    databases = {},
    workspace = { options = {} },
    root = require("core").temp_filename("-catalog"),
  }, Libraries)
  test.after_each(function()
    libraries:clear()
    if system.get_file_info(libraries.root) then
      common.rm(libraries.root, true)
    end
  end)

  test.test("selects EditorConfig only for its own filename", function()
    for _, path in ipairs {
      ".editorconfig",
      "src/.editorconfig",
      "src\\.editorconfig",
    } do
      test.equal(
        Languages.detect({ abs_filename = path, syntax = { name = "INI" } }),
        "EditorConfig"
      )
      test.not_ok(Languages.matches("INI", path))
    end
    test.equal(Languages.detect({ abs_filename = "project.ini" }), "INI")
    test.not_ok(Languages.matches("EditorConfig", "sample.editorconfig"))
  end)

  for _, entry in ipairs(catalog.entries) do
    local language = entry.spec.language
    local rule = Languages.rules(language)
    local separators = {}
    for _, operators in ipairs {
      entry.spec.operators or {},
      entry.spec.namespace_operators or {},
    } do
      for _, operator in ipairs(operators) do
        separators[operator] = true
      end
    end
    if next(separators) then
      test.test(
        language .. " keeps unresolved member lookups scoped",
        function()
          for operator in pairs(separators) do
            check_receiver(language, operator)
          end
        end
      )
    end
    for operator, policy in pairs(rule.accessors or {}) do
      test.test(
        language .. " applies its " .. operator .. " access policy",
        function()
          local _, actual = Languages.accessor(language, "object" .. operator)
          test.equal(actual, operator)
          local query =
            { language = language, access = policy, operator = operator }
          local tag = {
            name = "render",
            kind = "method",
            scope = "Widget",
            signature = "(arg)",
          }
          for _, receiver in ipairs { "type", "instance" } do
            query.receiver_kind = receiver
            local expected = policy.members
            if expected == "receiver" then expected = receiver end
            if expected == "type" or expected == "instance" then
              tag.static = expected == "type"
              test.ok(Access.accepts(tag, query, 0))
              tag.static = not tag.static
              test.not_ok(Access.accepts(tag, query, 0))
            end
            if policy.arguments then
              local presented = Access.present(tag, query)
              test.equal(tag.signature, "(arg)")
              test.ok(presented.signature:match("^%b()$"))
            end
            if policy.callable then
              test.not_ok(
                Access.accepts({ name = "x", kind = "field" }, query, 0)
              )
            end
          end
        end
      )
    end
    if rule.fold or folded[entry.rule] then
      test.test(
        language
          .. " recognizes mixed-case keywords and retains the declared name",
        function()
          local case = assert(
            folded[entry.rule],
            "Missing case-folding fixture for " .. language
          )
          local mixed = case[1]:gsub(
            "(%a)(%a)",
            function(a, b) return a:upper() .. b end
          )
          for _, text in ipairs { case[1], mixed, case[1]:upper() } do
            local lines = Scanner.lines(text:gsub("@", "LogBook"))
            local tags = Scanner.scan(language, lines)
            test.equal(tags[1].kind, case[2])
            test.equal(tags[1].name, "LogBook")
            test.equal(
              tags[1].col,
              lines[tags[1].line]:find("LogBook", 1, true)
            )
          end
        end
      )
    end
    if not rule.fold and rule.symbols.class == "type" then
      test.test(
        language .. " keeps Class available as a case-sensitive identifier",
        function()
          local tags = Scanner.scan(language, Scanner.lines("class Class {}"))
          test.equal(tags[1].name, "Class")
          test.equal(tags[1].kind, "class")
        end
      )
    end
    test.test(language .. " loads its scanner and definitions", function()
      test.ok(entry.rule)
      test.ok(Languages.has_rules(language))
      test.equal(type(rule.patterns), "table")
      test.equal(type(rule.symbols), "table")
      test.equal(type(rule.extract), "function")
      local tags, refs, locals, imports = Scanner.scan(language, { "  \n" })
      test.equal(#tags + #refs + #locals + #imports, 0)
      libraries:load(language)
      local db = libraries.databases[language]
      local index = db.index
      for _, source in ipairs(db.interfaces) do
        if source.origin == "bundled" then
          test.equal(system.absolute_path(source.root), source.root)
          local path = source.root
            .. PATHSEP
            .. "stdlib"
            .. PATHSEP
            .. "sample.api"
          test.equal(Languages.detect({ abs_filename = path }), source.language)
          test.ok(libraries:is_interface(language, path))
        end
      end
      -- Exercise the same file discovery, database writes and published
      -- batches as the editor, without a separate thread for each package.
      local out = { push = function() end, pop = function() end }
      ---@param batch table
      function out:supply(batch)
        ---Expose the published batch to the workspace reader.
        function out:first() return batch end
        local workspace = {
          libraries = libraries,
          worker = { out = out, language = language, session = {} },
        }
        repeat
          Workspace.receive(workspace)
        until not workspace.worker.batch
        test.is_nil(workspace.error)
      end
      local stats = Project.scan({
        language = language,
        package = Languages.package(language),
        interfaces = db.interfaces,
        cache = libraries.root,
        limit = 10000000,
      }, out, { first = function() end })
      test.is_nil(stats.interfaces and stats.interfaces.message)
      test.equal(stats.interfaces.failed, 0)
      local example, documented, first_missing
      local missing = 0
      local mnemonics, instruction_count = {}, 0
      local overloads = {}
      for _, file in pairs(index.files) do
        for _, tag in ipairs(file.tags) do
          if file.reader and file.reader.language == language then
            if instructions[entry.rule] then
              test.equal(tag.kind, "instruction")
              test.not_ok(mnemonics[tag.name], tag.name)
              mnemonics[tag.name] = true
              instruction_count = instruction_count + 1
              test.equal(tag.declaration:match("^%S+"), tag.name)
              test.ok(tag.provider and tag.provider ~= "", tag.name)
              test.ok(
                tag.examples and tag.examples[1]:find(tag.name, 1, true),
                tag.name
              )
              test.not_ok(
                tag.documentation:find("No synopsis", 1, true),
                tag.name
              )
            end
            if Documentation.has_summary(tag.documentation) then
              documented = true
            else
              first_missing = first_missing or tag.name .. (tag.signature or "")
              missing = missing + 1
            end
          end
          if
            tag.signature
            and tag.name == "sortAsc"
            and tag.scope == "array"
          then
            overloads[tag.signature] = tag.documentation
          end
          test.ok(tag.name ~= "" and tag.kind ~= "")
          if tag.signature then test.ok(tag.signature:find("(", 1, true)) end
          if tag.requires then test.ok(tag.requires.statement) end
          if
            file.reader
            and file.reader.language == language
            and not tag.name:find("%s")
            and tag.access ~= "local"
            and (not example or not example.signature and tag.signature)
          then
            example = tag
          end
        end
      end
      test.ok(
        missing == 0,
        ("%s has %d undocumented declarations including %s"):format(
          language,
          missing,
          first_missing or ""
        )
      )
      if language == "C3" then
        for _, scope in ipairs { "double[<2>]", "double[<3>]" } do
          local query = { imports = {}, preferred = {}, qualified = scope }
          local cross = index:complete("cross", nil, "double", query).cross
          test.ok(cross, scope)
          test.equal(cross.tag.scope, scope)
        end
      end
      if language == "AngelScript" then
        test.contains(overloads["()"], "entire array")
        test.contains(overloads["(uint startAt, uint count)"], "startAt")
      end
      if instructions[entry.rule] then
        test.equal(instruction_count, instructions[entry.rule])
      end
      for _, expected in ipairs(summaries[entry.rule] or {}) do
        local name, owner, text, signature, result =
          table.unpack(expected, 1, 5)
        local found
        for tag in pairs(index.names[name] or {}) do
          if
            tag.scope == owner
            and (not signature or signature == tag.signature)
            and tag.documentation
            and tag.documentation:find(text, 1, true)
          then
            if result then test.equal(tag.typeref, result) end
            found = true
            break
          end
        end
        test.ok(found, language .. " description for " .. name)
      end
      test.ok(documented, language .. " has documented library symbols")
      test.ok(example, language .. " has indexed library symbols")
      local query = { imports = {}, preferred = {}, qualified = example.scope }
      local item = index:complete(
        example.name,
        nil,
        Index.short_type(example.scope, language),
        query
      )[example.name]
      test.ok(item, language .. " should offer " .. example.name)
      test.match(item.desc, "^```[^%s`]+\n")
      test.contains(item.desc, "\n```\n\n")
      if example.signature then test.ok(item.tag.signature, example.name) end
    end)
  end

  for _, case in ipairs {
    { "Java", "class Box { public int count(int x) { return x; } }", "int" },
    { "C#", "class Box { public int count(int x) { return x; } }", "int" },
    { "Go", "func (b *Box) count(x int) int { return x }", "int" },
    { "Rust", "impl Box { pub fn count(&self, x: i32) -> i32 { x } }", "i32" },
    { "Kotlin", "class Box { fun count(x: Int): Int { return x } }", "Int" },
    { "Swift", "struct Box { func count(x: Int) -> Int { return x } }", "Int" },
    { "Ruby", "class Box\n  def count(x)\n    x\n  end\nend" },
  } do
    test.test(
      case[1] .. " retains receiver, parameter and return information",
      function()
        local tags, _, locals = Scanner.scan(case[1], Scanner.lines(case[2]))
        local method, param
        for _, tag in ipairs(tags) do
          if tag.name == "count" then method = tag end
        end
        for _, tag in ipairs(locals) do
          if tag.name == "x" then param = tag end
        end
        test.ok(method and param)
        test.equal(method.kind, "method")
        test.equal(method.scope, "Box")
        test.equal(method.typeref, case[3])
        test.equal(param.typeref, case[3])
        test.equal(param.last, method.last)
      end
    )
  end
  for _, case in ipairs {
    { "INI", "[server]", "server" },
    { "EditorConfig", "[*.lua]\nindent_size = 2", "*.lua" },
    { "Markdown", "## Getting started", "Getting started" },
    { "HTML", '<div id="results">', "results" },
    { "XML", '<entry id="item"/>', "item" },
    { "JSON", '{"quantity": 3}', "quantity" },
    { "PostgreSQL", "CREATE TABLE Entries (id INTEGER)", "Entries" },
    {
      "PostgreSQL",
      "CREATE UNIQUE INDEX IF NOT EXISTS Demo_idx ON Items(id)",
      "Demo_idx",
    },
    { "PostgreSQL", "SELECT 'AS hidden' AS Label", "Label" },
    { "Awk script", 'BEGIN { FS = "," }', "FS" },
    { "PowerShell", '$message = "hello"', "message" },
    { "Perl", 'my $message = "hello"', "message" },
    {
      "Blueprint",
      "template $DemoWindow : Gtk.ApplicationWindow {",
      "DemoWindow",
    },
    { "Blueprint", "Gtk.Button submit_button {", "submit_button" },
    {
      "CMake",
      "cmake_minimum_required(VERSION 3.10)\nADD_LIBRARY(Widgets STATIC view.c)",
      "Widgets",
    },
    { "Meson", "option('enable-debug', type: 'boolean')", "enable-debug" },
    { "Starlark", 'cc_library(\n    name = "draw",\n)', "draw" },
    { "Erlang", "-define(TIMEOUT, 20).", "TIMEOUT" },
    { "Objective-C", "- (NSString *)render:(NSArray *)items;", "render" },
    { "PowerShell", "function Get-ItemName($name) { }", "Get-ItemName" },
    { "Tcl", "namespace eval demo {", "demo" },
    { "Shell script", "build() { echo ok; }", "build" },
  } do
    test.test(
      case[1] .. " records the source position of named entries",
      function()
        local tags = Scanner.scan(case[1], Scanner.lines(case[2]))
        test.equal(tags[1].name, case[3])
        test.equal(
          tags[1].col,
          (Scanner.lines(case[2])[tags[1].line]:find(case[3], 1, true))
        )
      end
    )
  end
end)
