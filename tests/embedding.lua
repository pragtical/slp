---Verify guest language boundaries and their projected source positions.

local test = require "core.test"
local Embedding = require "plugins.slp.scanners.embedding"
local Scanner = require "plugins.slp.scanners.scanner"

---Resolve the marked position and check which language owns it.
---@param language string
---@param text string
---@param target string
---@param path? string
local function check(language, text, target, path)
  local pos = assert(text:find("¦", 1, true))
  local before = text:sub(1, pos - 1)
  local _, n = before:gsub("\n", "")
  local col = #before:match("[^\n]*$") + 1
  local lines = Scanner.lines(before .. text:sub(pos + #"¦"))
  local map = Embedding.new(language, lines, path)
  test.equal(map and map:at(n + 1, col) or language, target, text)
  if map then
    local view = map:project(target)
    local streamed = Embedding.new(
      language,
      Scanner.lines(before .. text:sub(pos + #"¦")),
      path
    ):extract(target)
    test.same(streamed, view, text)
    for i, line in ipairs(lines) do
      test.equal(#view[i], #line, text)
      test.equal(view[i]:sub(-1), "\n", text)
    end
  end
end

test.describe("Language embeddings", function()
  test.test("reads the cached prefix after a large deletion", function()
    local original = Scanner.lines(string.rep("int value;\n", 1100))
    local previous = Embedding.new("C", original)
    previous:ensure(#original)
    local lines =
      Scanner.lines(string.rep("int value;\n", 200) .. "int last;\n")
    local map = Embedding.new("C", lines, nil, previous.rows)
    map:resume(200)
    test.same(map:window("C"), lines)
    test.same(map:project("C"), lines)
  end)

  test.test(
    "defers host contributions until a scan, even after repeated caret lookups",
    function()
      local lines = Scanner.lines(
        '<div class="outer">\n<style>a:hover {}</style>\n</div>\n'
      )
      local map = Embedding.new("HTML", lines)
      test.equal(map:at(2, 10), "CSS")
      test.ok(map:window("CSS")[2]:find("hover"))
      test.is_nil(next(map.offers))
      map:ensure(2)
      map:ensure(#lines)
      local tags = {}
      map:append("CSS", tags)
      local found
      for _, tag in ipairs(tags) do
        if tag.name == "outer" then
          found = true
          test.equal(#tag.extra.occurrences, 1)
        end
      end
      test.ok(found)
    end
  )

  test.test("selects HTML raw elements and attribute values", function()
    for _, example in ipairs {
      { '<script type="mo¦dule">', "HTML" },
      { '<SCRIPT data-x=">"\ntype="module">¦</sCRipt>', "JavaScript" },
      { "<scripture>¦</scripture>", "HTML" },
      { '<script type="application/ld+json">{¦}</script>', "JSON" },
      { "<script type=text/plain>¦</script>", "HTML" },
      { '<script lang="ts">¦</script>', "TypeScript" },
      { "<style lang=scss>¦</style>", "Sass" },
      { '<p style="color: ¦"></p>', "CSS" },
      { '<p style="¦" title="tip">', "CSS" },
      { '<p style="color:red"¦>', "HTML" },
      { "<p STYLE = 'text-align:\n ¦'>", "CSS" },
      { "<p style=display:fl¦>", "CSS" },
      { '<p style="text-al¦', "CSS" },
      { '<p data-style="color: ¦">', "HTML" },
      { "<button onclick='f(¦)'>", "JavaScript" },
      { '<p title="<script>¦">', "HTML" },
      { "<!--\n<style>¦</style> -->", "HTML" },
      { "<textarea><script>¦</script></textarea>", "HTML" },
      { "<script>let n = 1</script><style>¦", "CSS" },
      { "<style>a{}</style>¦", "HTML" },
      { "<script>fn(¦</script>", "JavaScript" },
      { "<script>fn()</scr¦ipt>", "HTML" },
    } do
      check("HTML", example[1], example[2])
    end
    check(
      "XML",
      "<svg><script><![CDATA[fn¦()]]></script></svg>",
      "JavaScript",
      "image.svg"
    )
    check("XML", "<doc><script>¦</script></doc>", "XML", "doc.xml")
  end)

  test.test(
    "isolates inline declaration lists while preserving multiline and template boundaries",
    function()
      local lines =
        Scanner.lines([=[<b style="margin:0">é</b><i style='color:<?= $ink ?>;
  text-align: cen'></i><style>p { display: grid }</style>
]=])
      local map = Embedding.new("PHP", lines)
      local _, first = map:at(1, (lines[1]:find("margin")))
      local _, second = map:at(1, (lines[1]:find("color")))
      local _, continued = map:at(2, (lines[2]:find("cen")))
      test.equal(second.kind, "declarations")
      test.equal(continued, second)
      test.not_ok(first == second)
      local css = map:window("CSS", second)
      test.equal(#css[1], #lines[1])
      test.equal(css[1]:find("color"), lines[1]:find("color"))
      test.is_nil(css[1]:find("margin"))
      test.is_nil(css[1]:find("ink"))
      test.contains(css[2], "text-align: cen")
      test.is_nil(css[2]:find("grid"))
      local sheets = map:window("CSS")
      test.is_nil(sheets[2]:find("cen"))
      test.contains(sheets[2], "display: grid")
    end
  )

  test.test(
    "handles PHP before the HTML layer, even across interrupted scripts",
    function()
      for _, example in ipairs {
        { "¦<article>hello</article>", "HTML" },
        { "<?xml version='1.0'?>¦", "HTML" },
        { "<?phpx ¦", "HTML" },
        { "<?PHP echo '?>'; ¦", "PHP" },
        { "<?php /* ?> */ ¦", "PHP" },
        { "<?php // end ?>¦", "HTML" },
        { "<?php echo <<<TEXT\n?>\n¦\nTEXT;", "PHP" },
        { "<a href='<?= $u¦rl ?>'>", "PHP" },
        { "<script>var x = <?= json_encode(¦) ?>;</script>", "PHP" },
        { "<script>let n = <?= 1 ?>; n¦</script>", "JavaScript" },
        { "<?php ?><style>body { color: ¦ }</style>", "CSS" },
        { "<style>a { color: <?= $c¦ ?> }</style>", "PHP" },
        { '<p style="color: <?= $c¦ ?>; display:flex">', "PHP" },
        { '<p style="color: <?= $c ?>; display:fl¦">', "CSS" },
      } do
        check("PHP", example[1], example[2], "index.php")
      end
    end
  )

  test.test(
    "preserves bytes, excludes the other languages and reuses line state",
    function()
      local lines = Scanner.lines(
        [=[<div id="café"><script>function greet() { return "<b>"; }</script></div>
<style>
#title {}
</style>]=]
      )
      local map = Embedding.new("HTML", lines)
      local scripts = map:project("JavaScript")
      test.not_ok(scripts[1]:find("div"))
      test.equal(scripts[3]:match("%S"), nil)
      local tags = Scanner.scan("JavaScript", scripts)
      test.equal(tags[1].name, "greet")
      test.equal(tags[1].col, lines[1]:find("greet"))
      local markup = map:project("HTML")
      test.not_ok(markup[1]:find("greet"))
      test.equal(#Scanner.scan("HTML", markup), 3)
      lines[2] = "<script>\n"
      local changed = Embedding.new("HTML", lines, nil, map.rows)
      test.equal(changed:at(3, 1), "JavaScript")
      test.ok(changed.rows[1] == map.rows[1])
      test.not_ok(changed.rows[3] == map.rows[3])
    end
  )

  test.test(
    "shares static markup names without marking attributes as code",
    function()
      local text = [=[<!-- <div class="ignored"> -->
<script>let fake = '<a id="hidden">'</script>
<section data-class="other" title='id="bad"' CLASS='résumé
  Button-wide Button-wide active' id=Button-only>
  <b class="static <?= $class ?> my-<?= $id ?> <?= $other ?>-suffix"></b>
  <div id="bad value" class="2number md:weird"></div>
</section>
]=]
      local lines = Scanner.lines(text)
      local live = Embedding.new("PHP", lines, "page.php")
      test.equal(live:at(4, 5), "HTML")
      live:ensure(#lines)
      ---Collect the names contributed by a single guest language.
      ---@param map table
      ---@param language string
      local function names(map, language)
        local tags, result = {}, {}
        map:append(language, tags)
        for _, tag in ipairs(tags) do
          if tag.indexed then
            test.ok(tag.kind == "element" or tag.kind == "attribute")
          else
            test.is_nil(result[tag.name])
            test.equal(tag.outline, false)
            test.equal(
              lines[tag.line]:sub(tag.col, tag.col + #tag.name - 1),
              tag.name
            )
            result[tag.name] = tag.kind
          end
        end
        return result
      end
      local expected = {
        ["résumé"] = "class",
        ["Button-wide"] = "class",
        active = "class",
        ["Button-only"] = "id",
        static = "class",
      }
      test.same(names(live, "CSS"), expected)
      test.same(names(live, "Sass"), expected)
      test.same(names(live, "JavaScript"), {})
      local disk = Embedding.new("PHP", Scanner.lines(text), "page.php")
      test.is_nil(disk:extract("CSS"))
      test.same(names(disk, "CSS"), expected)
      lines[4] = "  updated'>\n"
      local changed = Embedding.new("PHP", lines, "page.php", live.rows)
      changed:ensure(#lines)
      test.same(names(changed, "CSS"), {
        ["résumé"] = "class",
        updated = "class",
        static = "class",
      })
    end
  )

  test.test(
    "tracks static attribute details separately at each occurrence",
    function()
      local lines = Scanner.lines([=[<form>
  <input DATA-KEY="First" oninput="update()" disabled>
  <input data-key=
    "Second" style="display:none">
  <input data-key="prefix-<?= $computed ?>">
  <input data-key="multi
    line">
</form>
]=])
      ---@param map table
      local function details(map)
        local tags, names = {}, {}
        map:append("CSS", tags)
        for _, tag in ipairs(tags) do
          if tag.kind == "attribute" then
            test.ok(tag.indexed)
            test.equal(tag.outline, false)
            names[tag.name] = tag.extra.occurrences
          end
        end
        test.is_nil(names.oninput[1][6])
        test.is_nil(names.style[1][6])
        test.is_nil(names.disabled[1][6])
        local values = names["data-key"]
        test.equal(#values, 4)
        test.equal(values[1][6], "First")
        test.equal(values[2][7], 4)
        test.equal(values[2][8], 6)
        test.is_nil(values[3][6])
        test.is_nil(values[4][6])
        return values[2][6]
      end
      local map = Embedding.new("PHP", lines, "form.php")
      map:ensure(#lines)
      test.equal(details(map), "Second")
      local disk =
        Embedding.new("PHP", Scanner.lines(table.concat(lines)), "form.php")
      disk:extract("CSS")
      test.equal(details(disk), "Second")
      lines[4] = '    "Changed" style="display:none">\n'
      local changed = Embedding.new("PHP", lines, "form.php", map.rows)
      changed:ensure(#lines)
      test.equal(details(changed), "Changed")
      test.equal(details(map), "Second")
    end
  )

  test.test("switches template and section languages", function()
    check("innosetup", "[cOdE]\nprocedure ¦Test;", "Pascal")
    check("innosetup", "[Code]\n#pragma ¦verboselevel 1", "innosetup")
    check(
      "innosetup",
      "[Code]\n#pragma verboselevel 1\nprocedure ¦Test;",
      "Pascal"
    )
    check("innosetup", "[Code]\n[Files]\n¦", "innosetup")
    check("html-eruby", "<%= ¦ %>", "Ruby")
    check("EJS", "<% const v = ¦ %>", "JavaScript")
    check("Elixir Template", "<%= @¦name %>", "Elixir")
    check("HEEx", "<style>body { display: ¦ }</style>", "CSS")
    check("HEEx", "<script>if (n) { ¦ }</script>", "JavaScript")
    check("HEEx", "<div id={@¦name}>", "Elixir")
    check("Liquid", "<style>¦</style>", "CSS")
  end)
  test.test(
    "shields inline Markdown examples from embedded markup and math",
    function()
      check("Markdown", "Read `<style>` here.\n¦Next line", "Markdown")
      check("Markdown", "``an ` and <script>``\n~~~yaml\n¦jobs:", "YAML")
      check("Markdown", "```<style>```\n¦Text", "Markdown")
      check("Markdown", "`$¦value$`", "Markdown")
      check("Markdown", "`<style>` <script>¦run()</script>", "JavaScript")
      check("Markdown", "   ```lua\n```extra\nlocal ¦v\n````", "Lua")
    end
  )

  test.test(
    "keeps unknown and empty fences visible without exposing sample markup",
    function()
      local source = "# A\n```example-lang\n<!--\n```\n```\n```\n# B"
      local map = Embedding.new("Markdown", Scanner.lines(source))
      local lines = map:project("Markdown")
      local disk = Embedding.new("Markdown", Scanner.lines(source))
        :extract("Markdown")
      test.same(disk, lines)
      local tags = Scanner.scan("Markdown", lines)
      test.equal(#tags, 2)
      test.equal(tags[2].name, "B")
      test.equal(map.blocks[1].name, "example-lang")
      test.equal(map.blocks[2].name, "Code block")
      test.equal(map.blocks[2].last, 6)
    end
  )

  test.test(
    "tracks fence ranges across cached edits in every fenced format",
    function()
      for _, language in ipairs { "Markdown", "Typst", "Gemtext" } do
        local lines =
          Scanner.lines("  ```lua\nlocal first = 1\n```\n```lua\nlocal second")
        local map = Embedding.new(language, lines)
        map:ensure(#lines)
        test.equal(#map.blocks, 2, language)
        test.equal(map.blocks[1].col, 3)
        test.equal(map.blocks[1].guest, "Lua")
        test.equal(map.blocks[1].body_last, 2)
        test.equal(map.blocks[1].last, 3)
        test.equal(map.blocks[2].line, 4)
        test.equal(map.blocks[2].last, 5)
        lines[6] = "```\n"
        local updated = Embedding.new(language, lines, nil, map.rows)
        updated:ensure(#lines)
        test.equal(updated.blocks[2].last, 6)
        test.equal(updated.blocks[2].body_last, 5)
        test.equal(map.blocks[2].last, 5)
      end
    end
  )

  test.test(
    "keeps labelled code blocks local and handles nested grammars",
    function()
      check("Markdown", "````lua\n```\nlocal ¦name", "Lua")
      check("Markdown", "~~~c++\nint ¦x;\n~~~", "C++")
      check(
        "Markdown",
        "```html\n<script>\nfunction ¦go(){}\n</script>\n```",
        "JavaScript"
      )
      check("Markdown", "```js\nname\n```\n¦end", "Markdown")
      check("Markdown", "```not-a-language\n¦end", "Markdown")
      check("Markdown", "<style>body{color: ¦}</style>", "CSS")
      check("Markdown", "---\nname: ¦\n---", "YAML")
      check("Markdown", "+++\nname = ¦\n+++", "TOML")
      check("Markdown", '{\n"config": ¦\n}', "JSON")
      check("Typst", "```rust\nfn ¦go(){}", "Rust")
      check("Gemtext", "```python\ndef ¦go():", "Python")
      check(
        "TeX",
        "\\begin{minted}[linenos]{python}\n¦\n\\end{minted}",
        "Python"
      )
      check(
        "TeX",
        "\\begin{lstlisting}[language=Java]\n¦\n\\end{lstlisting}",
        "Java"
      )
      check("TeX", "\\begin{luacode*}\nprint(¦)", "Lua")
    end
  )

  test.test(
    "selects native code and excludes ordinary literals and comments",
    function()
      check("Lua", "ffi.cdef([=[struct ¦Data { }]=])", "C")
      check("PICO-8", "ffi.cdef[[ ¦", "PICO-8")
      check("Lua", "-- ffi.cdef[[ ¦", "Lua")
      check("Lua", "return 'ffi.cdef[[ ¦'", "Lua")
      check("Teal", "ffi.cdef 'int ¦n;'", "C")
      check("Nelua", "##[=[local ¦n]=]", "Lua")
      check("Nelua", "x = #|fu¦nc()|#", "Lua")
      check("Nelua", "## print(¦)", "Lua")
      check("Julia", 'x = py"""def ¦show():"""', "Python")
      check("Julia", 'x = icxx"""int ¦foo;"""', "C++")
      check("Julia", 'x = js"""let ¦n"""', "JavaScript")
      check("Julia", 'x = md"""# ¦Heading"""', "Markdown")
      check("Julia", 'x = """# ¦Title"""', "Julia")
      check("Makefile", "all:\n\t@ec¦ho ok", "Shell script")
      check("Makefile", "x = $(shell ec¦ho)", "Shell script")
      check("Elixir", '~H"""\n<input type="¦">\n"""', "HTML")
      check("Elixir", '~H"""\n<div id={@¦name}>\n"""', "Elixir")
      check("Ruby", "doc = <<~SQL\nSELECT ¦", "PostgreSQL")
      check("Perl", "my $doc = <<'HTML';\n<div ¦", "HTML")
      check("Shell script", "cat <<'JSON'\n{¦", "JSON")
      check("PKGBUILD", "cat <<'JSON'\n{¦", "JSON")
      check("Shell script", "cat <<EOF\n¦", "Shell script")
      check("PHP", '<?php $s = "SELECT $nam¦e FROM products"', "PHP")
      check("PHP", '<?php $s = "plain ¦text"', "PHP")
      check("Go", '/*\nint ¦value;\n*/\nimport "C"', "C")
      check("Go", '// int ¦value;\nimport "C"', "C")
      check("Go", "/* documentation ¦ */\nfunc foo() {}", "Go")
      check(
        "PostgreSQL",
        "AS $$\n  return ¦value\n$$ LANGUAGE plpython3u;",
        "Python"
      )
      check("PostgreSQL", "DO LANGUAGE plperl $body$ my ¦$v; $body$", "Perl")
      check("PostgreSQL", "SELECT $$¦$$;", "PostgreSQL")
      check("PHP", "<?php $s = <<<SQL\nSELECT ¦\nSQL;", "PostgreSQL")
      check("PHP", "<?php $s = `ec¦ho`", "Shell script")
    end
  )

  test.test(
    "offers SQL in quoted queries without extracting symbols from strings",
    function()
      local source = [[<?php
function run() {
  query("create table errors_log (" . "name text)");
  query('CREATE INDEX errors_log_index ON errors_log (name)');
  $users = "SELECT name AS label FROM products";
  $text = "Create Page";
  $desc = "Create new content.";
  $prompt = "Select an item";
  $action = "Delete account";
  $sql = "UPDATE users SET
    name = 'Ada'";
}
]]
      local lines = Scanner.lines(source)
      local map = Embedding.new("PHP", lines, "page.php")
      local guest = map:window("PostgreSQL")
      for _, line in ipairs { 3, 4, 5, 10, 11 } do
        local offset = assert(guest[line]:find("%S"))
        test.equal(map:at(line, offset), "PostgreSQL")
        test.equal(#guest[line], #lines[line])
      end
      for line = 6, 9 do
        test.equal(map:at(line, #lines[line] - 3), "PHP")
        test.is_nil(guest[line]:find("%S"))
      end
      test.is_nil(map:project("PostgreSQL"))
      test.is_nil(
        Embedding.new("PHP", Scanner.lines(source)):extract("PostgreSQL")
      )
      local tags = Scanner.scan("PHP", map:project("PHP"))
      test.equal(#tags, 1)
      test.equal(tags[1].name, "run")

      -- An explicitly labelled region can use the same language in this file.
      local mixed = source
        .. "$schema = <<<SQL\nCREATE TABLE users (id int);\nSQL;\n"
      local live = Embedding.new("PHP", Scanner.lines(mixed))
        :project("PostgreSQL")
      local disk = Embedding.new("PHP", Scanner.lines(mixed))
        :extract("PostgreSQL")
      test.same(live, disk)
      local tables = Scanner.scan("PostgreSQL", live)
      test.equal(#tables, 1)
      test.equal(tables[1].name, "users")
    end
  )

  test.test(
    "keeps lookup-only markers out of nested projections in large files",
    function()
      ---Build a fresh region map for each edit scenario.
      local function regions()
        local lines = Scanner.lines(
          "<example><style>.temp {}</style></example>\n" .. ("\n"):rep(360)
        )
        local map = Embedding.new("Lua", lines)
        map.layers = {
          {
            nested = { HTML = true },
            {
              open = "<example>",
              close = "</example>",
              language = "HTML",
              lookup_only = true,
            },
          },
        }
        return map
      end
      local map = regions()
      test.equal(map:at(1, 18), "CSS")
      test.contains(map:window("CSS")[1], ".temp")
      test.is_nil(map:project("CSS"))
      test.is_nil(map:project("HTML"))
      test.is_nil(regions():extract("CSS"))
      test.is_nil(next(map.offers))
    end
  )

  test.test("keeps expressions in the surrounding language", function()
    for _, pair in ipairs {
      { "JavaScript", "page.jsx" },
      { "TypeScript", "page.tsx" },
    } do
      local host, path = pair[1], pair[2]
      check(host, 'const element = <div><input type="¦"></div>', "HTML", path)
      check(host, "const element = <div>{client.¦}</div>", host, path)
      check(host, "let b = a<b && c>¦d;", host, path)
      check(host, "const styles = css`body { width: ¦ }`", "CSS", path)
      check(
        host,
        "const styles = css`body { width: $" .. "{obj.¦} }`",
        host,
        path
      )
      check(host, "const q = gql`query ¦`", "GraphQL", path)
      check(host, "// const q = gql`query ¦`", host, path)
      check(host, 'const sql = "select ¦";', host, path)
    end
    check("JavaScript", "---\nlet ¦value\n---\n", "TypeScript", "file.astro")
    check(
      "TypeScript",
      "const get = <T>(value: ¦T) => value",
      "TypeScript",
      "file.ts"
    )
  end)
  test.test("resolves every package key in a labelled fence", function()
    local definitions = require "plugins.slp.protocol.definitions"
    for _, entry in ipairs(assert(definitions.load()).entries) do
      if entry.rule then
        local language = entry.spec.language
        test.equal(
          require("plugins.slp.protocol.languages").resolve(entry.rule),
          language
        )
        check(
          "Markdown",
          "```" .. entry.rule .. "\n¦\n```",
          language == "HEEx" and "HTML" or language
        )
      end
    end
    check("Markdown", "The result is $\\s¦um$.", "TeX")
    check("Markdown", "$$\n\\s¦um\n$$", "TeX")
    check("Makefile", "target:\n\t@echo $(OB¦JS)", "Makefile")
  end)

  test.test(
    "matches inline assembly and shields comments and ordinary strings",
    function()
      for _, language in ipairs { "C", "C++", "Objective-C", "C3", "Zig" } do
        check(language, 'asm volatile ("no¦p");', "x86 Assembly")
        check(
          language,
          'asm ("ad¦di");',
          "RISC-V Assembly",
          "riscv64/example.c"
        )
        check(language, '// asm ("no¦p");', language)
        check(language, 'const char *s = "asm { no¦p }";', language)
      end
      check("C", 'asm ("no¦p");', "C", "src/arm64/example.c")
      check("V", "asm amd64 { no¦p }", "x86 Assembly")
      check("V", "asm arm64 { no¦p }", "V")
      check("D", "asm { no¦p; }", "x86 Assembly")
      check("Rust", 'asm!("no¦p")', "x86 Assembly")
      check("Odin", "go :: asm() [ #volatile ] { no¦p }", "x86 Assembly")
      check("Nim", 'asm """no¦p"""', "x86 Assembly")
      check("Pascal", "asm\n  no¦p\nend;", "x86 Assembly")
    end
  )
end)
