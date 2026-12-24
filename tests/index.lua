---Exercise symbol ranking, lookup, completion and presentation.

local test = require "core.test"
local Doc = require "core.doc"
local MarkdownView = require "core.markdownview"
local Index = require "plugins.slp.index.symbols"
local Context = require "plugins.slp.analysis.context"
local Imports = require "plugins.slp.analysis.imports"
local PathIndex = require "plugins.slp.completion.pathindex"
local Outline = require "plugins.slp.ui.outline"
local Scanner = require "plugins.slp.scanners.scanner"

---Install a set of tags in the index as one source file.
---@param index slp.index
---@param path string|core.doc
---@param language string
---@param tags slp.tag[]
local function put(index, path, language, tags)
  for i, tag in ipairs(tags) do
    tag.line = tag.line or i
    tag.kind = tag.kind or "function"
    tag.language, tag.path = language, path
  end
  index:replace(path, {
    path = path,
    tags = tags,
    references = {},
    languages = { [language] = true },
  })
end

test.describe("Symbol index", function()
  test.test("orders live declarations by line and then by name", function()
    local index = Index.new()
    for _, lines in ipairs { { 1, 2, 2, 3 }, { 3, 2, 2, 1 } } do
      local tags = {}
      for i, name in ipairs { "one", "zulu", "alpha", "three" } do
        tags[i] = { name = name, line = lines[i] }
      end
      put(index, "example.lua", "Lua", tags)
      test.equal(tags[1].line, 1)
      test.equal(tags[2].name, "alpha")
      test.equal(tags[3].name, "zulu")
      test.equal(tags[4].line, 3)
    end
  end)

  test.test("formats qualified names without changing indexed paths", function()
    for _, case in ipairs {
      { "PHP", "App.UI", "namespace", "class", [[App\UI\Item]] },
      { "PHP", "App.UI", "namespace", "function", [[App\UI\Item]] },
      {
        "PHP",
        "App.UI.View",
        "class",
        "property",
        [[App\UI\View::$Item]],
        true,
      },
      {
        "PHP",
        "App.UI.View",
        "class",
        "property",
        [[App\UI\View->Item]],
        false,
      },
      { "PHP", "App.UI.View.run", "method", "parameter", "$Item" },
      { "C++", "acme.ui.View", "class", "method", "acme::ui::View::Item" },
      { "C3", "std.io", "module", "function", "std::io::Item" },
      { "C3", "std.io.File", "class", "method", "std::io::File.Item" },
      { "Buzz", "app.net", "namespace", "function", [[app\net\Item]] },
      {
        "Rust",
        "app.net.Client",
        "struct",
        "method",
        "app::net::Client::Item",
        true,
      },
      {
        "Rust",
        "app.net.Client",
        "struct",
        "method",
        "app::net::Client.Item",
        false,
      },
      {
        "Clojure",
        "clojure.string",
        "module",
        "function",
        "clojure.string/Item",
      },
      { "R", "app.tools", "module", "function", "app.tools::Item" },
      { "PowerShell", "App.View", "class", "method", "[App.View]::Item", true },
      { "Tcl", "app.ui", "namespace", "function", "app::ui::Item" },
      { "Erlang", "lists", "module", "function", "lists:Item" },
      { "Fortran", "data.entry", "type", "field", "data%entry%Item" },
      { "Java", "app.ui", "package", "class", "app.ui.Item" },
    } do
      local tag = {
        name = "Item",
        language = case[1],
        scope = case[2],
        scope_kind = case[3],
        kind = case[4],
        static = case[6],
      }
      test.equal(Index.label(tag), case[5], case[1])
      test.equal(tag.scope, case[2])
    end
  end)

  test.test(
    "uses the call operator unless the language qualifies by type",
    function()
      local tag = {
        language = "Lua",
        name = "draw",
        signature = "()",
        kind = "method",
        scope = "gfx.View",
        scope_kind = "class",
        operator = ":",
      }
      test.equal(Index.label(tag, { operator = "." }), "gfx.View.draw()")
      test.equal(Index.label(tag), "gfx.View:draw()")
      tag.language = "C++"
      tag.operator = "::"
      test.equal(Index.label(tag, { operator = "->" }), "gfx::View::draw()")
      test.equal(Index.label(tag, { operator = "." }), "gfx::View::draw()")
      test.equal(Index.label(tag), "gfx::View::draw()")
    end
  )

  test.test(
    "displays type paths in outlines and details without rewriting source types",
    function()
      local tag = {
        name = "View",
        kind = "class",
        language = "C++",
        path = "view.h",
        line = 1,
        inherits = "ui.Widget,ui.Control",
      }
      test.contains(Index.detail(tag), "inherits ui::Widget,ui::Control")
      test.equal(tag.inherits, "ui.Widget,ui.Control")
      tag.kind, tag.name, tag.inherits = "field", "view", nil
      for _, pair in ipairs {
        { "ui.View", "ui::View" },
        { "std::vector<ui::View>", "std::vector<ui::View>" },
        { "Args...", "Args..." },
        { "0.5", "0.5" },
        { '"ui.View"', '"ui.View"' },
      } do
        tag.typeref = pair[1]
        local item = Outline.items({ tag })[1]
        test.equal(item.label, "view · " .. pair[2])
        test.contains(item.tooltip, " · " .. pair[2])
        test.equal(tag.typeref, pair[1])
      end
    end
  )

  test.test(
    "refreshes forwarded imports after edits and search path changes",
    function()
      local index = Index.new()
      ---Register an optional forwarding import in the fixture.
      ---@param name string
      ---@param spec? string
      ---@param forward? boolean
      local function add(name, spec, forward)
        local path = name:gsub("/", PATHSEP)
        local file = { language = "C", path = path, tags = {}, imports = {} }
        if spec then
          file.imports[1] = { line = 1, spec = spec, forward = forward }
        end
        index:replace(path, file)
        return path
      end
      local source = add("src/main.c", "api.h")
      local api = add("src/api.h", "detail.h", true)
      ---Inspect direct and transitive imports after replacing a file.
      local function lookup()
        local _, preferred, included =
          Imports.collect(index, index.files[source], 2, {})
        test.equal(preferred[api], 1)
        return preferred, included
      end
      local _, included = lookup()
      test.ok(included["detail.h"])
      local far = add("vendor/detail.h", "api.h", true)
      test.equal(lookup()[far], 2)
      local near = add("src/detail.h", "extra.h", true)
      local extra = add("src/extra.h")
      test.is_nil(lookup()[far])
      test.equal(lookup()[near], 2)
      test.equal(lookup()[extra], 2)
      add("src/detail.h", "extra.h", false)
      local updated, visible = lookup()
      test.is_nil(updated[extra])
      test.is_nil(visible["extra.h"])
      index:replace(near, nil)
      test.equal(lookup()[far], 2)
      index:replace(far, nil)
      test.is_nil(lookup()[far])
    end
  )

  test.test(
    "updates header spellings without widening explicit paths",
    function()
      local index = Index.new()
      local root = require("core").projects[1].path
      ---@param name string
      local function add(name)
        local path = root .. PATHSEP .. name:gsub("/", PATHSEP)
        index:replace(path, { path = path, language = "C", tags = {} })
        return path
      end
      local source = add("src/main.h")
      local same = add("src/local.h")
      local first = add("deps/include/Kit/part.h")
      local second = add("other/Kit/part.h")
      add("deps/OtherKit/private.h")
      add("deps/Kit/source.c")
      ---@param partial string
      local function complete(partial)
        return PathIndex.complete_headers(index, nil, source, partial)
      end
      index.files[source].imports = { { spec = "Kit/part.h" } }
      test.ok(complete("")["Kit/part.h"])
      test.ok(complete("Ki")["Kit/part.h"])
      test.ok(complete("par")["part.h"])
      test.ok(complete("Kit\\pa")["Kit\\part.h"])
      test.ok(complete("../deps/inc")["../deps/include/Kit/part.h"])
      test.is_nil(next(complete("./Kit/")))
      test.ok(complete("./lo")["./local.h"])
      test.is_nil(next(complete("./main")))
      test.is_nil(next(complete("it/")))
      local names = complete("Kit/")
      test.equal(next(names), "Kit/part.h")
      test.is_nil(next(names, "Kit/part.h"))
      local extra = add("deps/include/Kit/extra.h")
      test.ok(complete("Kit/")["Kit/extra.h"])
      index:replace(extra, nil)
      test.is_nil(complete("Kit/")["Kit/extra.h"])
      index:replace(first, nil)
      test.ok(complete("Kit/")["Kit/part.h"])
      index:replace(second, nil)
      test.is_nil(next(complete("Kit/")))
      index:replace(same, nil)
      test.is_nil(next(complete("./lo")))
    end
  )

  test.test(
    "ranks module roots without widening explicit relative imports",
    function()
      local index = Index.new()
      ---@param name string
      local function add(name)
        local path = name:gsub("/", PATHSEP)
        index:replace(path, {
          path = path,
          language = "Lua",
          tags = {},
          references = {},
        })
        return path
      end
      local source = add("src/app/views/page.lua")
      local far = add("src/tools/init.lua")
      local near = add("src/app/tools/init.lua")
      local unrelated = add("src/application/tools.lua")
      local paths = Imports.resolve(index, source, "tools")
      test.ok(paths[near])
      test.is_nil(paths[far])
      test.is_nil(paths[unrelated])
      test.is_nil(next(Imports.resolve(index, source, "./tools")))
      test.ok(Imports.resolve(index, source, "../../tools")[far])

      local sibling = add("src/app/views/tools.lua")
      paths = Imports.resolve(index, source, "tools")
      test.ok(paths[sibling])
      test.is_nil(paths[near])
      paths = Imports.resolve(index, sibling, "tools")
      test.ok(paths[near])
      test.is_nil(paths[sibling])

      local other = add("tests/main.lua")
      paths = Imports.resolve(index, other, "tools")
      test.ok(
        paths[far] and paths[near] and paths[unrelated] and paths[sibling]
      )
    end
  )

  for _, case in ipairs {
    { "Lua", "init.lua", "lua" },
    { "Fennel", "init.fnl", "fnl" },
    { "MoonScript", "init.moon", "moon" },
    { "Python", "__init__.py", "py" },
    { "JavaScript", "index.js", "js", "/" },
    { "TypeScript", "index.ts", "ts", "/" },
    { "Rust", "mod.rs", "rs", "::" },
  } do
    local language, entry, extension, separator = table.unpack(case)
    test.test("resolves a qualified checkout in " .. language, function()
      local index = Index.new()
      local join = separator or "."
      local prefix = "vendor" .. join .. "widget"
      local spec = prefix .. join .. "ui" .. join .. "panel"
      ---Install a file under the same artificial workspace on every platform.
      ---@param name string
      ---@param imports? table[]
      local function add(name, imports)
        local path = name:gsub("/", PATHSEP)
        index:replace(path, {
          path = path,
          language = language,
          tags = {},
          imports = imports,
          references = {},
        })
        return path
      end
      local root = add("src/widget/" .. entry, { { spec = spec, line = 1 } })
      local client = add("src/widget/other/client." .. extension, {
        { spec = spec, line = 1, forward = true },
      })
      local target = add("src/widget/ui/panel." .. extension)
      local duplicate = add("src/widget/tests/ui/panel." .. extension)
      local outside = add("src/main." .. extension, {
        { spec = "widget" .. join .. "other" .. join .. "client", line = 1 },
      })
      local matches = Imports.resolve(index, root, spec)
      test.ok(matches[target])
      test.is_nil(matches[duplicate])
      test.ok(Imports.resolve(index, client, spec)[target])
      test.ok(Imports.resolve(index, client, prefix)[root])
      test.is_nil(next(Imports.resolve(index, outside, spec)))
      test.is_nil(next(Imports.resolve(index, client, "other.widget.ui.panel")))
      test.is_nil(
        next(Imports.resolve(index, client, "./vendor/widget/ui/panel"))
      )

      local exact = add("src/vendor/widget/ui/panel." .. extension)
      matches = Imports.resolve(index, client, spec)
      test.ok(matches[exact])
      test.is_nil(matches[target])
      index:replace(exact, nil)
      local _, preferred = Imports.collect(index, index.files[outside], 2, {})
      test.equal(preferred[target], 2)
      add("src/widget/" .. entry, {})
      test.is_nil(next(Imports.resolve(index, client, spec)))
      local _, updated = Imports.collect(index, index.files[outside], 2, {})
      test.is_nil(updated[target])
    end)
  end

  test.test(
    "only the importing file contributes an alias for a resolved module",
    function()
      local project, library = Index.new(), Index.new()
      put(project, "source", "Example", {})
      project.files.source.language = "Example"
      local query = {
        imports = { helperAlias = { paths = { module = true }, line = 3 } },
        preferred = {},
        line = 4,
      }
      local item =
        project:complete("helperAl", "source", nil, query).helperAlias
      test.equal(item.tag.path, "source")
      test.equal(item.tag.line, 3)
      test.is_nil(
        library:complete("helperAl", nil, nil, Context.library_query(query)).helperAlias
      )
    end
  )

  test.test(
    "renders source verbatim and separates Markdown notes from code",
    function()
      local index = Index.new()
      local declaration =
        "local example = [[\n```\n![literal](no-file)\n```\n]]"
      put(index, "example.lua", "Lua", {
        {
          name = "example",
          kind = "variable",
          declaration = declaration,
          documentation = "**Details** and ![image](no-file)",
        },
      })
      local item = index:complete("example", "example.lua").example
      local view = MarkdownView({ text = item.desc })
      test.equal(view.blocks[1].type, "code")
      test.equal(view.blocks[1].info, "lua")
      test.equal(table.concat(view.blocks[1].lines, "\n"), declaration)
      test.equal(view.blocks[2].type, "paragraph")
      test.contains(item.desc, "**Details** and [image](no-file)")
      test.equal(item.tag.declaration, declaration)
      test.not_ok(Index.detail(item.tag):find("```", 1, true))
    end
  )

  for _, case in ipairs {
    {
      language = "C",
      declaration = "int measure\n(\n  const char *text,\n  int length\n);",
    },
    {
      language = "JavaScript",
      declaration = "function measure(text,\n  options = makeOptions(')', [1, 2])\n)",
      body = " { return text.length; }",
    },
    {
      language = "Python",
      declaration = "def measure(\n    text: str,\n    limit: int = 10,\n) -> int:",
      body = "\n    return len(text)",
    },
    {
      language = "Lua",
      declaration = "function measure(\n  text,\n  limit)",
      body = "\n  return #text\nend",
    },
  } do
    test.test(
      case.language .. " renders the entire multiline declaration in Markdown",
      function()
        local index = Index.new()
        local lines = Scanner.lines(case.declaration .. (case.body or ""))
        local tags = Scanner.scan(case.language, lines)
        put(index, "source", case.language, tags)
        local item = index:complete("meas", "source").measure
        local block = MarkdownView({ text = item.desc }).blocks[1]
        test.equal(block.type, "code")
        test.equal(table.concat(block.lines, "\n"), case.declaration)
        test.not_ok(Index.label(item.tag):find("\n"))
      end
    )
  end

  ---Build a fresh index from the JSON fixture.
  ---@param source string
  local function json_tree(source)
    local index = Index.new()
    local tags = Scanner.scan("JSON", Scanner.lines(source))
    put(index, "example.json", "JSON", tags)
    return Outline.items(tags), index
  end

  test.test(
    "keeps compact JSON in source order, including duplicate and separator-bearing keys",
    function()
      local tree = json_tree(
        [=[{"z.a/b:c":{"name":1},"a":{"name":"two"},"a":{"name":null},"":{"a\"b":true}}]=]
      )
      test.equal(#tree, 4)
      test.equal(tree[1].name, "z.a/b:c")
      test.equal(tree[1].childs[1].data.kind, "number")
      test.equal(tree[1].childs[1].data.scope, "z.a/b:c")
      test.equal(tree[2].childs[1].data.kind, "string")
      test.equal(tree[3].childs[1].data.kind, "null")
      test.equal(tree[4].name, '""')
      test.equal(tree[4].childs[1].name, 'a\\"b')
      test.equal(tree[4].childs[1].data.kind, "boolean")
    end
  )

  test.test(
    "nests JSON arrays, scalar items and empty containers without indexing positions as names",
    function()
      local tree, index = json_tree(
        [=[[[{"id":0},{"id":1}],-123.4e+5,false,null,"[{,}]",{},[]]]=]
      )
      test.equal(#tree, 7)
      test.equal(tree[1].name, "[0]")
      test.equal(tree[1].childs[2].name, "[1]")
      test.equal(Index.label(tree[1].childs[2].data), "[0][1]")
      test.equal(tree[1].childs[2].childs[1].data.scope, "[0][1]")
      for i, kind in ipairs {
        "array",
        "number",
        "boolean",
        "null",
        "string",
        "object",
        "array",
      } do
        test.equal(tree[i].data.kind, kind)
      end
      test.is_nil(index.names["[0]"])
      test.equal(#index:search(""), 2)
      test.equal(#index:lookup("id", "example.json"), 2)
    end
  )

  test.test(
    "tracks comments, incomplete values and unfinished JSON containers",
    function()
      local tree = json_tree([=[{
      "one": /* } */ {
        "missing": , // "ignored": 1
        "text": "a string with // and {", },
      "two": [ {"name": ]=])
      test.equal(#tree, 2)
      test.equal(#tree[1].childs, 2)
      test.equal(tree[1].childs[1].data.kind, "property")
      test.equal(tree[1].data.last, 4)
      test.equal(tree[2].childs[1].childs[1].name, "name")
      test.equal(tree[2].childs[1].childs[1].data.scope, "two[0]")
    end
  )

  test.test(
    "bounds deep container trees and recovers the next sibling",
    function()
      local tree = json_tree(
        '{"deep":' .. ("["):rep(400) .. ("]"):rep(400) .. ',"tail":true}'
      )
      test.equal(#tree, 2)
      test.equal(tree[2].name, "tail")
    end
  )

  test.test(
    "ranks overloads by qualifier and language, and updates all lookup tables on edits",
    function()
      local index = Index.new()
      put(
        index,
        "a.py",
        "Python",
        { { name = "build", scope = "A" }, { name = "big" } }
      )
      put(
        index,
        "b.py",
        "Python",
        { { name = "build", scope = "B" }, { name = "B", inherits = "A" } }
      )
      put(
        index,
        "main.lua",
        "Lua",
        { { name = "build" }, { name = "builder" } }
      )
      local tags = index:lookup("build", "a.py", "B")
      test.equal(#tags, 3)
      test.equal(tags[1].path, "b.py")
      test.equal(tags[2].path, "a.py")
      test.equal(tags[3].path, "main.lua")
      local items = index:complete("bu", "a.py")
      test.ok(items.build)
      test.is_nil(items.builder)
      test.ok(index.derived.A)
      index:replace("b.py", nil)
      test.equal(index.count, 4)
      test.is_nil(index.derived.A)
      test.is_nil(index.members.B)
      put(index, "a.py", "Python", {})
      test.is_nil(index.names.big)
      test.is_nil(index.prefixes.bi)
      test.equal(#index:lookup("build", "main.lua"), 1)
    end
  )

  test.test(
    "resolves typed receivers and restricts member completion",
    function()
      local index = Index.new()
      put(index, "a.cpp", "C++", {
        { name = "Viewer", kind = "class" },
        { name = "panel", kind = "variable", typeref = "ui::Viewer *" },
        { name = "show", scope = "ui::Viewer" },
        { name = "shadow" },
      })
      local doc = Doc()
      doc.abs_filename = "a.cpp"
      doc:insert(1, 1, "panel->show()")
      local name, _, _, receiver = Context.symbol(index, doc, 1, 10)
      test.equal(name, "show")
      test.equal(receiver, "Viewer")
      local items = index:complete("sh", doc.abs_filename, receiver)
      test.ok(items.show)
      test.is_nil(items.shadow)
    end
  )

  test.test(
    "completes scopes without inventing definitions and prefers explicit tags",
    function()
      local index = Index.new()
      put(
        index,
        "main.cpp",
        "C++",
        { { name = "panel", kind = "variable", typeref = "ui::Viewer" } }
      )
      put(index, "viewer.cpp", "C++", {
        { name = "show", scope = "ui::Viewer", scope_kind = "class" },
      })
      put(index, "other.py", "Python", { { name = "Viewer", kind = "class" } })
      local item = index:complete("vie", "main.cpp").Viewer
      test.ok(item)
      test.equal(item.tag.kind, "class")
      test.contains(item.desc, "viewer.cpp")
      test.is_nil(index:complete("Vie", "main.cpp", "Viewer").Viewer)
      test.equal(#index:lookup("Viewer", "main.cpp"), 1)
      put(index, "viewer.h", "C++", { { name = "Viewer", kind = "struct" } })
      test.equal(index:complete("Viewer", "main.cpp").Viewer.tag.kind, "struct")
      index:replace("viewer.h", nil)
      index:replace("other.py", nil)
      test.is_nil(index.names.Viewer)
      test.equal(index:type_of("panel", "main.cpp"), "Viewer")
      test.equal(index:complete("V", "main.cpp").Viewer.tag.kind, "class")
      put(index, "more.cpp", "C++", { { name = "zoom", scope = "Viewer" } })
      index:replace("viewer.cpp", nil)
      test.ok(index:complete("Viewer", "main.cpp").Viewer)
      index:replace("more.cpp", nil)
      test.is_nil(index:complete("Viewer", "main.cpp").Viewer)
      test.is_nil(index.prefixes.vi)
    end
  )

  test.test(
    "filters inferred scopes by language and skips anonymous and non-code names",
    function()
      local index = Index.new()
      put(index, "other.lua", "Lua", { { name = "open", scope = "Foreign" } })
      put(index, "current.c", "C", {
        { name = "state", scope = "__anon0b647ab20b03" },
        { name = "item", scope = "Some Title" },
        { name = "path", scope = "src/file.c" },
      })
      test.is_nil(index:complete("Fo", "current.c").Foreign)
      test.is_nil(index:complete("__an", "current.c").__anon0b647ab20b03)
      test.is_nil(index:complete("Tit", "current.c").Title)
      test.is_nil(index:complete("c", "current.c").c)
    end
  )

  test.test(
    "includes inherited methods once and resolves duplicate method names by scope",
    function()
      local index = Index.new()
      put(index, "inherit.py", "Python", {
        { name = "Base", kind = "class", inherits = "Child" },
        { name = "Child", kind = "class", inherits = "Base" },
        { name = "compute", scope = "Base" },
        { name = "draw", scope = "Child" },
        { name = "draw", scope = "Other" },
      })
      local items = index:complete("", "inherit.py", "Child")
      test.ok(items.compute)
      test.ok(items.draw)
      test.is_nil(items.Base)
      local definitions = index:definitions("draw", "inherit.py", "Child")
      test.equal(#definitions, 1)
      test.equal(definitions[1].scope, "Child")
    end
  )

  test.test(
    "offers inherited library methods without creating project jump targets",
    function()
      local index, library, doc = Index.new(), Index.new(), Doc()
      doc.abs_filename = "ui.py"
      put(index, "ui.py", "Python", {
        { name = "Dialog", kind = "class", inherits = "Widget" },
        { name = "resize", scope = "Dialog" },
      })
      put(library, "sdk", "Python", {
        { name = "draw", scope = "Widget", library = "SDK" },
        { name = "resize", scope = "Widget", library = "SDK" },
        { name = "remove", scope = "Unrelated", library = "SDK" },
      })
      local query = Context.at(index, doc, 1, 1, library)
      local items = index:complete("", "ui.py", "Dialog", query)
      test.equal(items.draw.tag.library, "SDK")
      test.equal(items.resize.tag.scope, "Dialog")
      test.is_nil(items.remove)
      test.equal(#Context.definitions(index, query, "remove", "Dialog"), 0)
      test.equal(#index:definitions("draw", "ui.py", "Dialog"), 0)
      test.is_nil(index.names.draw)
    end
  )

  test.test("keeps order and missing parents in document outlines", function()
    local index = Index.new()
    put(index, "f.lua", "Lua", {
      { line = 7, name = "save", scope = "UI.Dialog" },
      { line = 2, name = "UI" },
      { line = 3, name = "open", scope = "UI.Dialog" },
    })
    local tags = index.files["f.lua"].tags
    local tree = Outline.items(tags)
    test.equal(#tree, 1)
    test.equal(tree[1].childs[1].childs[1].name, "open")
    test.equal(tree[1].childs[1].childs[2].name, "save")
    test.equal(index:search("", tags)[1].tag.line, 2)
    test.equal(index:search("Dialog.save")[1].tag.line, 7)
  end)

  test.test(
    "walks generic and diamond inheritance from classes with no direct members",
    function()
      local index = Index.new()
      put(index, "tree.cpp", "C++", {
        { name = "Base", kind = "class" },
        { name = "Left", kind = "class", inherits = "Base" },
        { name = "Right", kind = "class", inherits = "Base" },
        {
          name = "Child",
          kind = "class",
          inherits = "ui::Left<Key,Value>, Right",
        },
        { name = "open", scope = "Base" },
        { name = "open", scope = "Right" },
        { name = "open", scope = "Unrelated" },
        { name = "close", scope = "Base" },
        { name = "secret", scope = "Base", access = "private" },
        { name = "external", scope = "Value" },
      })
      put(index, "other.py", "Python", { { name = "extra", scope = "Child" } })
      local items = index:complete("", "tree.cpp", "Child")
      test.equal(items.open.tag.scope, "Right")
      test.ok(items.close)
      test.is_nil(items.extra)
      test.is_nil(items.external)
      test.is_nil(items.secret)
      test.is_nil(items.Base)
      test.equal(#index:definitions("close", "tree.cpp", "Child"), 1)
      test.equal(
        index:definitions("open", "tree.cpp", "Child")[1].scope,
        "Right"
      )
      test.equal(#index:definitions("secret", "tree.cpp", "Child"), 0)
      test.equal(#index:implementations("Base", "tree.cpp"), 3)
      index:replace("tree.cpp", nil)
      test.is_nil(index.bases.Child)
      test.is_nil(index.derived.Left)
    end
  )

  test.test(
    "resolves chained return and field types and stops at cyclic aliases",
    function()
      local index, doc = Index.new(), Doc()
      doc.abs_filename = "app.cpp"
      put(index, "app.cpp", "C++", {
        { name = "factory", kind = "variable", typeref = "Factory" },
        { name = "create", scope = "Factory", typeref = "ui::View *" },
        { name = "layout", scope = "View", kind = "field", typeref = "Layout" },
        { name = "paint", scope = "Layout" },
        { name = "paint", scope = "Other" },
        { name = "a", kind = "variable", declaration = "auto a = b;" },
        { name = "b", kind = "variable", declaration = "auto b = a;" },
      })
      doc:insert(1, 1, "factory.create(size(2))->layout.paint()\na.")
      local name, _, _, receiver = Context.symbol(index, doc, 1, 34)
      test.equal(name, "paint")
      test.equal(receiver, "Layout")
      test.equal(
        index:definitions(name, doc.abs_filename, receiver)[1].scope,
        "Layout"
      )
      test.ok(Context.receiver(index, doc, 2, 3))
    end
  )

  test.test(
    "bounds workspace results and retains a late exact match",
    function()
      local index, tags = Index.new(), {}
      for i = 1, 1000 do
        tags[i] = { name = "query" .. i }
      end
      tags[1001] = { name = "query" }
      put(index, "many.c", "C", tags)
      local results = index:search("query")
      test.equal(#results, 200)
      test.equal(results[1].text, "query")
    end
  )

  test.test(
    "keeps exact completions outside the sample and above the result limit",
    function()
      local index, tags = Index.new(), {}
      for i = 1, 300 do
        tags[i] = { name = "query" .. i, signature = "()" }
      end
      put(index, "current.c", "C", tags)
      put(index, "api.c", "C", { { name = "query" }, { name = "q" } })
      test.equal(index:complete("q", "current.c").q.tag.path, "api.c")
      test.equal(index:complete("query", "current.c").query.tag.path, "api.c")
    end
  )

  test.test(
    "tracks nested arguments across lines and ignores commas in strings",
    function()
      local index, doc = Index.new(), Doc()
      put(index, "a.py", "Python", { { name = "present" } })
      doc.abs_filename = "a.py"
      doc:insert(1, 1, "view.present(call(a, b),\n 'x,y', [1, 2], ")
      doc:set_selection(2, math.huge)
      local name, receiver, argument = Context.call(index, doc)
      test.equal(name, "present")
      test.equal(receiver, "view")
      test.equal(argument, 4)
    end
  )

  test.test(
    "recognizes nested parameter types and quoted defaults in signatures",
    function()
      local signature =
        [[(map<Key, Value> items, cb = fn(1, 2), label = "a, b", ...)]]
      local params = {}
      require("plugins.slp.analysis.locals").parameters(
        signature,
        function(text, start)
          test.equal(signature:sub(start, start + #text - 1), text)
          params[#params + 1] = text
        end
      )
      test.equal(#params, 4)
      test.equal(params[1], "map<Key, Value> items")
      test.equal(params[3], 'label = "a, b"')
    end
  )

  test.test(
    "handles punctuation and UTF-8 in symbols and byte columns",
    function()
      local index, doc = Index.new(), Doc()
      put(index, "test.lisp", "Lisp", { { name = "get-name" } })
      doc:insert(1, 1, "(get-name élève)")
      test.equal(Context.symbol(index, doc, 1, 8), "get-name")
      test.equal(Context.symbol(index, doc, 1, 13), "élève")
      test.equal(Context.column("type UserId = User", "User"), 15)
    end
  )
end)
