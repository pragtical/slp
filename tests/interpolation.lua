---Test expression boundaries inside string literals across language packages.

local test = require "core.test"
local Definitions = require "plugins.slp.protocol.definitions"
local Languages = require "plugins.slp.protocol.languages"
local Scanner = require "plugins.slp.scanners.scanner"
local Interpolation = require "plugins.slp.completion.interpolation"

-- Go beyond recognizing the marker. Exercise each scanner's real
-- declaration syntax through the same binding lookup as the popup.
local bindings = {
  autohotkey_v1 = { "name = text" },
  batch = { "set name=x" },
  cmake = { "set(name x)" },
  dart = { "var name = 'x';", [["$na]] },
  env = { "name=x" },
  groovy = { "def name = 'x'", [["$na]] },
  haxe = { "var name = 1;", [['$na]] },
  htaccess = { "Define name x" },
  ini = { "[settings]\nname=x" },
  julia = { "name = 1", [["$na]] },
  kotlin = { "val name = 1", [["$na]] },
  make = { "name := x" },
  meson = { "name = 'x'" },
  nginx = { "set $name x;" },
  perl = { "my @name = (1);" },
  php = { "$name = 1;" },
  pkgbuild = { "name=x" },
  powershell = { "$name = 1", [["$na]] },
  psql = { [[\set name 1]] },
  rust = { "let name = 1;" },
  scala = { "val name = 1" },
  sh = { "name=x" },
  tcl = { "set name x" },
}

-- Each positive example ends at the caret. The second spelling must
-- remain literal, even when completion is requested manually.
local cases = {
  autohotkey_v1 = { [[MsgBox, "%na]], [[x := "%na]], "names" },
  batch = { 'echo "%na', 'echo "%%na', "names" },
  blade = { [['${na]], [['\${na]] },
  buzz = { '"{na', '"\\{na' },
  caddyfile = { '"{$na', '"{na', "names" },
  cmake = { 'set(v "${na', 'set(v "\\${na', "names" },
  csharp = { '$"hi {na', '$"hi {{na' },
  cue = { '"\\(na', '"\\\\(na' },
  d = { 'i"$(na', '"$(na' },
  dart = { [["hi ${na]], [[r"hi ${na]] },
  eex = { [[<a href="<%= na]], [[<a href="<%%= na]] },
  ejs = { [[<a href="<%- na]], [[<a href="<%# na]] },
  elixir = { [["#{na]], [[~S"#{na]] },
  env = { [[KEY="${na]], [[KEY='${na]], "names" },
  erb = { [[<a href="<%= na]], [[<a href="<%%= na]] },
  gravity = { [["\(na]], [["\\(na]] },
  groovy = { [["${na]], [['${na]] },
  haxe = { [['${na]], [["${na]] },
  heex = { [[<div id={@na]], [[<div id="{@na]] },
  htaccess = { [[Define Target "${na]], [[Define Target "\${na]], "names" },
  ini = { [[key = "%(na]], [[key = "%%(na]], "names" },
  iss = { [["{#na]], [["{na]] },
  javascript = { [[`hi ${na]], [[`hi \${na]] },
  julia = { [["$(na]], [[raw"$(na]] },
  kotlin = { [["${na]], [["\${na]] },
  liquid = { [[<b title="{{ na]], [[<b title="{ na]] },
  lobster = { [["{na]], [["{{na]] },
  make = { [[echo "$(na]], [[echo "$$(na]], "names" },
  meson = { [[f'@na]], [['@na]], "names" },
  moon = { [["#{na]], [['#{na]] },
  nginx = { [[set $path "$na]], [[set $path "\$na]], "names" },
  nim = { [[fmt"{na]], [[fmt"{{na]] },
  nix = { [["${na]], [["\${na]] },
  perl = { [["@na]], [['@na]], "names" },
  php = { [[echo "hello $na]], [[echo 'hello $na]], "names" },
  pkgbuild = { [[echo "$na]], [[echo '$na]], "names" },
  powershell = { [["$($na]], [["`$(na]] },
  psql = { [[SELECT :'na]], [[SELECT 'na]], "names" },
  python = { [[rf"hi {na]], [[r"hi {na]] },
  rescript = { [[`${na]], [["${na]] },
  ring = { [[puts("#{na]], [[see "#{na]] },
  ruby = { [["#{na]], [['#{na]] },
  rust = { [[println!("{na]], [[let s = "{na]], "names" },
  sass = { [["#{$na]], [["\#{$na]] },
  scala = { [[s"hi $na]], [[s"hi $$na]], "names" },
  sh = { [[echo "${na]], [[echo '\${na]], "names" },
  ssh_config = { [[IdentityFile "${na]], [[IdentityFile "\${na]], "names" },
  swift = { [["\(na]], [["\\(na]] },
  tau = { [["{na]], [["{{na]] },
  tcl = { [[puts "$na]], [[puts "\$na]], "names" },
  typescript = { [[`hi ${na]], [["hi ${na]] },
  v = { [['${na]], [[r'${na]] },
  wren = { [["%(na]], [["\%(na]] },
}

---Ask the language which interpolation context owns the insertion point.
---@param rules table
---@param text string
local function at(rules, text)
  local doc = { lines = Scanner.lines(text) }
  local n = #doc.lines
  return Interpolation.at(rules, doc, n, #doc.lines[n])
end

test.describe("String completion", function()
  for _, entry in ipairs(assert(Definitions.load()).entries) do
    local rules = Languages.rules(entry.spec.language)
    local case = cases[entry.rule]
    local binding = bindings[entry.rule]
    if binding then
      test.test(
        entry.rule .. " offers a declared binding and excludes future bindings",
        function()
          local source = binding[1] .. "\n"
          local lines =
            Scanner.lines(source .. "\n" .. (source:gsub("name", "nameLater")))
          local tags = Scanner.scan(entry.spec.language, lines)
          local prefix = binding[2] or case[1]
          local site = at(rules, source .. prefix)
          local query = {
            line = #Scanner.lines(source) + 1,
            col = 1,
            visible = {},
            doc = { lines = lines },
          }
          local items =
            Interpolation.bindings(site, { tags = tags }, query, site.partial)
          test.ok(items.name, binding[1] .. " " .. prefix)
          test.is_nil(items.nameLater)
        end
      )
    end
    if case or rules.interpolation then
      test.test(
        entry.rule .. " restricts completion to its interpolation syntax",
        function()
          test.ok(case, "Missing interpolation cases for " .. entry.rule)
          local site = at(rules, case[1])
          test.ok(site and site[case[3] or "expression"], case[1])
          test.equal(at(rules, case[2]), false, case[2])
          test.is_nil(at(rules, "value = 42"))
        end
      )
    end
  end

  test.test(
    "distinguishes command substitutions from arithmetic and literal text",
    function()
      for _, case in ipairs {
        { "Shell script", "for item in $(sys" },
        { "Shell script", [[echo "prefix $(sys]] },
        { "Shell script", "echo `sys" },
        { "PKGBUILD", "value=$(sys" },
        { "PowerShell", [[Write-Host "$(sys]] },
        { "Tcl", [[puts "[sys]] },
      } do
        local site = at(Languages.rules(case[1]), case[2])
        test.ok(site and site.commands, case[2])
        test.equal(site.body, "sys")
      end
      local rules = Languages.rules("Shell script")
      for _, text in ipairs {
        [[echo '\$(sys]],
        [[echo "\$(sys]],
        [[echo '$(sys]],
        [[echo "$(date) sys]],
        [[echo "$(echo 'sys]],
        [[echo $((sys]],
        [[echo "$sys]],
        [[echo "${sys]],
        [[# $(sys]],
      } do
        local site = at(rules, text)
        test.not_ok(site and site.commands, text)
      end
    end
  )

  test.test(
    "keeps completed fields, nested strings, comments and format text quiet",
    function()
      for _, pair in ipairs {
        { "Buzz", [[$"{na]] },
        { "Buzz", [[@"{na]] },
        { "PHP", [[check("arr]] },
        { "PHP", [[echo "\$na]] },
        { "PHP", [[echo "{$row['name']} arr]] },
        { "Ruby", [[%q{#{na]] },
        { "Ruby", "text = <<~'TEXT'\n#{na" },
        { "Perl", [[q($na]] },
        { "Elixir", [[~S(#{na]] },
        { "Shell script", "cat <<'END'\n$na" },
        { "Kotlin", [[$$"""hi $na]] },
        { "Wren", [["""%(na]] },
        { "V", [['${age:03]] },
        { "V", [['\${na]] },
        { "PHP", [[echo "$row['na]] },
        { "PHP", [[echo "hello $na text]] },
        { "PHP", [[// echo "$na]] },
        { "PHP", "echo <<<'TEXT'\nhello $na" },
        { "Python", [[f"{{na]] },
        { "Python", [[f"{na:fo]] },
        { "Python", [[f"{repl('na]] },
        { "Python", [[f"{ {'key': 1} } literal]] },
        { "Python", [[f"{repl("na]] },
        { "JavaScript", [[`hi ${fn({open: "}"})} na]] },
        { "JavaScript", [[`hi ${fn('na]] },
        { "JavaScript", [[`hi ${value /* na]] },
        { "Python", [[f"{x # na]] },
        { "Lua", [[print("arr]] },
        { "Lua", "local s = [[\nabc" },
        { "Lua", "-- hi" },
        { "C", [[printf("%s na]] },
        { "Starlark", [[f"{na]] },
        { "C#", [[@"{na]] },
        { "Rust", [[format!("{{na]] },
        { "Meson", [[f'@name@ na]] },
        { "Meson", [[f'@name + na]] },
      } do
        test.equal(
          at(Languages.rules(pair[1]), pair[2]),
          false,
          pair[1] .. " " .. pair[2]
        )
      end
    end
  )

  test.test(
    "handles repeated fields, multiline delimiters and quote prefixes",
    function()
      for _, pair in ipairs {
        { "PHP", [[echo "{$row['na]], "keys" },
        { "PHP", [[echo "{$row["na]], "keys" },
        { "Buzz", "`first\n{na" },
        { "PHP", [[echo "$row[na]], "keys" },
        { "PHP", [[echo "{$user->na]], "members" },
        { "PHP", [[echo "$one $na]], "names" },
        { "PHP", "echo <<<TEXT\nhello $na", "names" },
        { "Kotlin", [["""hi $na]], "names" },
        { "C#", [[$@"{na]] },
        { "C#", [[@$"{na]] },
        { "Ruby", [[%Q{#{na]] },
        { "Ruby", "text = <<~TEXT\n#{na" },
        { "Perl", [[qq($na]], "names" },
        { "Elixir", [[~s(#{na]] },
        { "Shell script", "cat <<END\n$na", "names" },
        { "Kotlin", [[$$"""hi $$na]], "names" },
        { "V", [["${age > na]] },
        { "Python", [[f"{amount:{na]] },
        { "C#", [[$$"""hi {{na]] },
        { "Swift", [[#"\#(na]] },
        { "Python", "Fr'''hi\n{na" },
        { "Python", [[t'{na]] },
        { "Python", [[f"{{hi}} {na]] },
        { "JavaScript", "`hello\n${fn({open: '}'}) + na" },
        { "JavaScript", [[`hi ${fn('x')} ${na]] },
        { "Meson", "f'''hi\n@na", "names" },
        { "Groovy", [["$obj.na]], "members" },
      } do
        local site = at(Languages.rules(pair[1]), pair[2])
        test.ok(
          site and site[pair[3] or "expression"],
          pair[1] .. " " .. pair[2]
        )
      end
    end
  )
end)
