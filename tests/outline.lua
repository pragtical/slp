---Check outline hierarchy, ordering and source ranges.

local test = require "core.test"
local Index = require "plugins.slp.index.symbols"
local Outline = require "plugins.slp.ui.outline"
local Scanner = require "plugins.slp.scanners.scanner"

---Scan a source fixture for outline construction.
---@param language string
---@param source string
local function scan(language, source)
  local lines = Scanner.lines(source)
  local tags = Scanner.scan(language, lines)
  local index = Index.new()
  for _, tag in ipairs(tags) do
    tag.path, tag.language = "example", language
    if not tag.indexed then
      test.equal(
        lines[tag.line]:sub(tag.col, tag.col + #tag.name - 1),
        tag.name,
        language
      )
    end
    test.ok(
      tag.depth and tag.depth < 128 and tag.stop and tag.last >= tag.line,
      tag.name
    )
  end
  index:replace("example", {
    path = "example",
    tags = tags,
    references = {},
    languages = { [language] = true },
  })
  return Outline.items(tags), index
end

---Reduce a tree to names and nesting for comparison.
---@param items table
local function shape(items)
  local names = {}
  for _, item in ipairs(items) do
    local children = item.childs and "(" .. shape(item.childs) .. ")" or ""
    names[#names + 1] = item.name .. children
  end
  return table.concat(names, " ")
end

test.describe("Structured outlines", function()
  test.test(
    "groups workflow mappings, indentless lists and inline objects",
    function()
      local tree, index = scan(
        "YAML",
        [=[
name: Build
on:
  pull_request:
    branches:
      - '*'
  workflow_dispatch:
jobs:
  build:
    config:
    - { name: "GCC", cc: gcc, cxx: g++ }
    - { name: 'clang', cc: clang, cxx: clang++ }
    steps:
      - name: Checkout
        uses: actions/checkout@v7
        with: { fetch-depth: 0 }
      - name: Build
        run: |
          don't: parse
          - "shell code
  publish:
    steps: []
]=]
      )
      test.equal(
        shape(tree),
        "name on(pull_request(branches([0])) workflow_dispatch) "
          .. "jobs(build(config([0](name cc cxx) [1](name cc cxx)) "
          .. "steps([0](name uses with(fetch-depth)) [1](name run))) publish(steps))"
      )
      test.is_nil(index.names["[0]"])
      test.is_nil(index.names.parse)
      local config = tree[3].childs[1].childs[1]
      test.equal(config.data.kind, "array")
      test.equal(config.childs[2].childs[2].data.scope, "jobs.build.config[1]")
      test.equal(config.data.last, 11)
      test.equal(#index:lookup("name", "example"), 5)
    end
  )

  test.test(
    "keeps YAML key spelling, document boundaries and repeated keys",
    function()
      local tree = scan(
        "YAML",
        [=[
# comment:
"Category: CI":
- changed-files:
  - any-glob:
    - .github/*
    - https://example.org/a
'path.to/a': &base
  child: one
merge here:
  <<: *base
  text: >-
    ignore: me
---
root:
  - - alpha
    - beta
  - [a, { nested: [x, y] }]
root: # editing
  unfinished:
]=]
      )
      test.equal(
        shape(tree),
        "Category: CI([0](changed-files([0](any-glob([0] [1]))))) "
          .. "path.to/a(base child) merge here(<< text) root([0]([0] [1]) [1]([0] [1](nested([0] [1])))) "
          .. "root(unfinished)"
      )
      test.equal(tree[1].data.col, 2)
      test.equal(tree[2].childs[1].data.kind, "anchor")
    end
  )

  test.test("limits depth and resumes at the next sibling", function()
    for _, case in ipairs {
      { "YAML", ("- "):rep(201) .. "leaf: 1\ntail: 2" },
      { "XML", ("<node>"):rep(201) .. ("</node>"):rep(201) .. "<tail/>" },
      { "KDL", ("node { "):rep(201) .. ("} "):rep(201) .. "\ntail" },
    } do
      local tree = scan(case[1], case[2])
      test.equal(#tree, 2, case[1])
      test.equal(tree[2].name, "tail")
    end
  end)

  test.test(
    "ends an unfinished inline YAML collection at the next block sibling",
    function()
      local tree =
        scan("YAML", "group:\n  work: [{ x: 1, y:\n  next: done\ntail: ok\n")
      test.equal(shape(tree), "group(work([0](x y)) next) tail")
      test.equal(tree[1].childs[1].data.last, 2)
    end
  )

  test.test(
    "preserves root anchors and ignores keys inside multiline YAML strings",
    function()
      local tree =
        scan("YAML", '&base\nmessage: "first\n  false: second"\nafter: ok')
      test.equal(shape(tree), "base message after")
      test.equal(tree[1].data.kind, "anchor")
      test.equal(tree[2].data.last, 3)
    end
  )

  test.test(
    "keeps TOML paths qualified exactly once and treats quoted dots literally",
    function()
      local tree = scan("TOML", '[a]\n[a.b]\nport=80\n["a.b"]\nport=90')
      test.equal(shape(tree), 'a(a.b(port)) "a.b"(port)')
      test.equal(tree[1].childs[1].childs[1].data.scope, "a.b")
    end
  )

  for _, language in ipairs {
    "HTML",
    "Elixir Template",
    "EJS",
    "html-eruby",
    "HEEx",
    "Liquid",
  } do
    test.test("tracks nested elements and void tags in " .. language, function()
      local tree = scan(
        language,
        [=[<main><BR><input disabled>
  <!-- <ignored> --><div
    id="box.a">It's <b>text</b></div>
  <script>const html = "<span>";</script>
  <div id='box.a'><i/></div></MAIN><aside/>]=]
      )
      test.equal(
        shape(tree),
        'main(BR input div[id="box.a"](b) script div[id="box.a"](i)) aside'
      )
      test.equal(tree[1].childs[3].data.col, 9)
      test.equal(tree[1].childs[3].data.line, 3)
    end)
  end

  test.test(
    "shows full CSS rules and preserves each class lookup position",
    function()
      local tree, index = scan(
        "CSS",
        [=[
/* .ignored { } */
fieldset
{ border: solid 1px #abc; }
fieldset legend { padding: 0; }
fieldset.j-collapsed legend,
fieldset.j-collapsed legend *
{ color: #fff; }
fieldset.j-collapsed > div { display: none; }
fieldset.j-collapsible legend a.j-expand:hover {}
]=]
      )
      test.equal(#tree, 5)
      test.equal(tree[1].label, "fieldset")
      test.equal(tree[2].label, "fieldset legend")
      test.equal(
        tree[3].label,
        "fieldset.j-collapsed legend, fieldset.j-collapsed legend *"
      )
      test.equal(tree[3].data.line, 5)
      test.equal(tree[3].data.last, 7)
      test.equal(tree[4].label, "fieldset.j-collapsed > div")
      test.equal(tree[4].data.col, 1)
      test.equal(
        tree[5].label,
        "fieldset.j-collapsible legend a.j-expand:hover"
      )
      test.equal(#index:lookup("j-collapsed", "example"), 3)
      test.equal(index:lookup("j-expand", "example")[1].col, 33)
      for _, name in ipairs { "fieldset", "ignored", "abc", "fff" } do
        test.is_nil(index.names[name])
      end
    end
  )

  for _, language in ipairs { "CSS", "Sass" } do
    test.test(
      "keeps nested blocks and selector punctuation in " .. language,
      function()
        local tree, index = scan(
          language,
          [=[
@media screen and (min-width: 40em) {
  #app .card[data-mode="x, }"]:is(:hover, :focus) {
    --fg: #abc;
    & > button::before { content: ".ignored { }"; }
  }
}
@keyframes fade { from { opacity: 0 } 50%, to { opacity: 1 } }
*:focus {} :root { --color: #abc } [hidden] {}
]=]
        )
        test.equal(#tree, 5)
        test.equal(tree[1].label, "@media screen and (min-width: 40em)")
        local rule = tree[1].childs[1]
        test.equal(
          rule.label,
          '#app .card[data-mode="x, }"]:is(:hover, :focus)'
        )
        test.equal(rule.childs[1].label, "--fg")
        test.equal(rule.childs[2].label, "& > button::before")
        test.equal(tree[2].label, "@keyframes fade")
        test.equal(tree[2].childs[2].label, "50%, to")
        test.equal(tree[3].label, "*:focus")
        test.equal(tree[4].label, ":root")
        test.equal(tree[5].label, "[hidden]")
        test.equal(index:lookup("app", "example")[1].col, 4)
        test.equal(index:lookup("card", "example")[1].col, 9)
        test.is_nil(index.names.ignored)
        test.is_nil(index.names.abc)
      end
    )
  end

  test.test(
    "recognizes indented Sass selectors, interpolation and declaration values",
    function()
      local tree, index = scan(
        "Sass",
        [=[
#app
  fieldset legend
    color: #abc
    &:hover
      --theme: #fff
  .card-#{$name}
    display: block
]=]
      )
      test.equal(
        shape(tree),
        "#app(fieldset legend(&:hover(--theme)) .card-#{$name})"
      )
      test.is_nil(index.names.abc)
      test.is_nil(index.names.fff)
    end
  )

  test.test(
    "keeps the next CSS rule visible during edits and preserves selector spacing",
    function()
      local tree, index = scan(
        "CSS",
        [=[
input/**/.field { width: calc(100% - }
.niño#日曜日, form /* note */ input { color: #fff; }
.a\{b { display: block; }
]=]
      )
      test.equal(#tree, 3)
      test.equal(tree[1].label, "input.field")
      test.equal(tree[2].label, ".niño#日曜日, form input")
      test.equal(index:lookup("日曜日", "example")[1].col, 8)
      test.equal(tree[3].label, [=[.a\{b]=])
    end
  )

  test.test(
    "distinguishes repeated markup elements by their static attributes",
    function()
      local tree, index = scan(
        "HTML",
        [=[
<div id="nav" class="menu open"><div class="entry"></div><div CLASS="tools"></div></div>
<input class="field" data-id="ignored"><div class="{{dynamic}}"></div>
]=]
      )
      test.equal(
        shape(tree),
        "div#nav.menu.open(div.entry div.tools) input.field div"
      )
      test.equal(index:lookup("nav", "example")[1].col, 10)
      test.is_nil(index.names.entry)
      test.is_nil(index.names.ignored)
      local xml = scan(
        "XML",
        '<resources><item name="one"/><item name="two"/></resources>'
      )
      test.equal(shape(xml), 'resources(item[name="one"] item[name="two"])')
    end
  )

  for _, case in ipairs {
    {
      "CSS",
      ".card { --fg: #abc; .title { --size: 1em; } } .tail {}",
      ".card(--fg .title(--size)) .tail",
    },
    {
      "Sass",
      ".card { $fg: red; .title { $size: 1em; } } .tail {}",
      ".card(fg .title(size)) .tail",
    },
    {
      "Sass",
      ".card\n  .title\n    $fg: red\n.tail\n  color: red",
      ".card(.title(fg)) .tail",
    },
    {
      "XML",
      '<root><br><x:a id="inner"/></br><br/></root>',
      'root(br(x:a[id="inner"]) br)',
    },
    { "XML", "<doc><![CDATA[ <ignored/> ]]><item/></doc>", "doc(item)" },
    { "Markdown", "# A\n~~~yaml\n# skip\n~~~\n## OK", "A(OK)" },
    { "Markdown", "# A\n~~~\n~~~text\n# inside\n~~~~\n## OK", "A(OK)" },
    {
      "Markdown",
      "# A\n### B\n```\n# not a heading\n```\n[b]: link\n## C\n# D",
      "A(B(b) C) D",
    },
    { "Gemtext", "# A\n## B\n=> /link Here\n# C", "A(B(/link)) C" },
    {
      "TeX",
      "\\chapter{A}\n\\section{B}\n\\label{C}\n\\section{D}",
      "A(B(C) D)",
    },
    { "Typst", "= A\n== B\n#let x = 1\n= C", "A(B(x)) C" },
    { "Diff", "+++ a\n@@ -1 +1 @@ fix\n+++ b", "a(fix) b" },
    { "INI", "key=1\n[a.b]\nx=1\n[b]\nx=2", "key a.b(x) b(x)" },
    {
      "EditorConfig",
      "root = true\n # [ignored]\n[lib/[!ab]*.{c,h}]\n  Indent_Size = 2\n; fake = no\n[*.md]\ncustom.key = x#y;z",
      "root lib/[!ab]*.{c,h}(Indent_Size) *.md(custom.key)",
    },
    {
      "TOML",
      "[a]\nx=1\n[a.b]\ny=2\n[[pkg]]\nz=3\n[[pkg]]\nz=4",
      "a(x a.b(y)) pkg(z) pkg(z)",
    },
    { "TOML", '[a]\ntext = """\n[hidden]\nx=1\n"""\ny=2', "a(text y)" },
    {
      "SSH config",
      "Host a\n  User first\nMatch all\n  Port 22",
      "a(User) all(Port)",
    },
    {
      "Caddyfile",
      "handle /api/* { respond 200 }\nhandle /docs/* { file_server }",
      "handle /api/*(respond) handle /docs/*(file_server)",
    },
    {
      "Nginx",
      "server\n{\n  location /a { return 200; } location /b { return 401; }\n}",
      "server(location /a(return) location /b(return))",
    },
    {
      "Caddyfile",
      "example.com {\n  handle {\n    respond 200\n  }\n}\nnext {}",
      "example.com(handle(respond)) next",
    },
    {
      "Nginx",
      "http { server { listen 80; } }\nevents {}",
      "http(server(listen)) events",
    },
    {
      ".htaccess File",
      "<Files abc>\nRequire all denied\n</Files>\nOptions None",
      "Files abc(Require) Options",
    },
    {
      "CUE",
      'root: { first: 1, "data": { other: 2 } }\ntail: 3',
      "root(first data(other)) tail",
    },
    { "KDL", "root { a 1; b { leaf 2; } }\ntail", "root(a b(leaf)) tail" },
    {
      "MARTe",
      "+App = {\n Class = Test\n +Obj = {}\n}\nTail = 1",
      "App(Class Obj) Tail",
    },
    {
      "V Mod",
      "Module {\n name: 'a'\n config: { test: 1 }\n}",
      "name config(test)",
    },
    {
      "Go Mod",
      "require (\n example.org/lib v1\n)\ngo 1.22",
      "require(example.org/lib) go",
    },
    { "LilyPond", "\\score {\n \\layout {}\n}\nfoo = 1", "score(layout) foo" },
    {
      "Tcl",
      "namespace eval app {\n proc run {x} {\n set y 1\n }\n}\nset other 1",
      "app(run(y)) other",
    },
    { "Brainfuck", "++[>++[-]<-][]", "[([) [" },
  } do
    test.test(
      "keeps the parent of each " .. case[1] .. " record",
      function() test.equal(shape(scan(case[1], case[2])), case[3]) end
    )
  end
end)
