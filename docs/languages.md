# Language catalog

The editor selects one package per active buffer and reuses matching project
files. **Select Language for Document** overrides an ambiguous detection.
Multiple packages can index a shared header. Opening a document can use a
first-line header or an editor syntax name. A project walk uses path matching.

The packages cover the syntax files in [Pragtical](https://github.com/pragtical/pragtical/tree/0540ced4/data/plugins)
and [the plugin collection](https://github.com/pragtical/plugins/tree/e9a80f4/plugins)
at the linked revisions. Those projects supplied file matchers, comment
delimiters and vocabulary. SLP has independent extraction rules.
Some plugins register several syntaxes. Variants such as JSX, TypeScript
with JSX and PHP Source share their main language package.

See [installed library search](imports.md) for import examples, package
layouts, environment variables and optional tool probes.

## How to read the table

Language names link to the base definitions, scanner names to the rules
and signature counts to the library sources. **Names** counts vocabulary
and declarations before deduplication. **Signatures** counts callable
declarations including each overload. **Descriptions** counts library
declarations with a nonempty summary beyond a reference link. **Includes**
lists packages whose symbols are also offered.
Assembly instructions show operand syntax and examples without a callable
signature. See the [assembly inventory](catalogs.md#assembly) for coverage.
A package with zero signatures may still provide signatures for declarations
in your own code. The table describes the bundled files only.
See [catalog sources and maintenance](catalogs.md) for version details.
The [API and instruction inventories](catalogs.md#inventory-comparisons)
and [grammar checks](catalogs.md#grammar-and-template-checks) describe
the reference material checked for each package.

- **Specialized** rules handle the constructs of a particular language.
  The C family shares brace handling. Lua, C, C++, JavaScript, TypeScript,
  Python, PHP and Meson have additional rules for module or type information.
  CSS and Sass use property-specific values. Dialects using the same rules
  as a parent inherit that scanner's limitations.
- **Code** recognizes configured declaration keywords, assignments and
  calls. Scope and parameter tracking depend on the language settings.
  **Typed** recognizes C-like type-first declarations. These families do
  not implement a compiler's type system or visibility rules.
- **Data**, **config**, **sections** and **markup** focus on navigation
  through keys, directives, headings and elements. HTML also has value
  sets for common attributes. Templates reuse vocabulary from other
  languages, with limited analysis of embedded code.
- **Assembly**, **functional**, **Lisp**, **make**, **shell**, **SQL** and
  **tape** use structural patterns for constructs such as labels, functions,
  build targets, database objects and loops. Expect fewer context hints in
  these formats.

Indexing a sample exercises detection and tokenization. Correct binding,
inference and completions need feature-specific examples. See
[testing](testing.md) and [how to extend a scanner](rules.md).

| Language | Scanner | Names | Signatures | Descriptions | Includes |
| --- | --- | ---: | ---: | ---: | --- |
| [.htaccess File](../languages/htaccess/definitions.lua) | [Config](../languages/htaccess/rules.lua) | 940 | [0](../languages/htaccess/libraries/) | 290/290 | — |
| [.ignore file](../languages/ignore/definitions.lua) | [Config](../languages/ignore/rules.lua) | 18 | [0](../languages/ignore/libraries/) | 13/13 | — |
| [AngelScript](../languages/angelscript/definitions.lua) | [Typed](../languages/angelscript/rules.lua) | 180 | [105](../languages/angelscript/libraries/) | 123/123 | — |
| [AutoHotkey](../languages/autohotkey_v1/definitions.lua) | [Code](../languages/autohotkey_v1/rules.lua) | 2258 | [172](../languages/autohotkey_v1/libraries/) | 595/595 | — |
| [Awk script](../languages/awk/definitions.lua) | [Code](../languages/awk/rules.lua) | 139 | [47](../languages/awk/libraries/) | 77/77 | — |
| [Batch](../languages/batch/definitions.lua) | [Assembly](../languages/batch/rules.lua) | 165 | [0](../languages/batch/libraries/) | 55/55 | — |
| [Bend](../languages/bend/definitions.lua) | [Code](../languages/bend/rules.lua) | 593 | [456](../languages/bend/libraries/) | 563/563 | — |
| [BibTeX](../languages/bib/definitions.lua) | [Sections](../languages/bib/rules.lua) | 62 | [0](../languages/bib/libraries/) | 54/54 | — |
| [Blade](../languages/blade/definitions.lua) | [Code](../languages/blade/rules.lua) | 1996 | [1182](../languages/blade/libraries/) | 1964/1964 | — |
| [Blueprint](../languages/blueprint/definitions.lua) | [Code](../languages/blueprint/rules.lua) | 85 | [2](../languages/blueprint/libraries/) | 48/48 | — |
| [Brainfuck](../languages/brainfuck/definitions.lua) | [Tape](../languages/brainfuck/rules.lua) | 16 | [0](../languages/brainfuck/libraries/) | 8/8 | — |
| [Buzz](../languages/buzz/definitions.lua) | [Code](../languages/buzz/rules.lua) | 545 | [144](../languages/buzz/libraries/) | 487/487 | — |
| [C](../languages/c/definitions.lua) | [Specialized](../languages/c/rules.lua) | 1245 | [773](../languages/c/libraries/) | 1170/1170 | — |
| [C#](../languages/csharp/definitions.lua) | [Typed](../languages/csharp/rules.lua) | 58830 | [38729](../languages/csharp/libraries/) | 58739/58739 | — |
| [C++](../languages/cpp/definitions.lua) | [Specialized](../languages/cpp/rules.lua) | 11129 | [9178](../languages/cpp/libraries/) | 10984/10984 | C |
| [C3](../languages/c3/definitions.lua) | [Typed](../languages/c3/rules.lua) | 7753 | [4038](../languages/c3/libraries/) | 7657/7657 | — |
| [Caddyfile](../languages/caddyfile/definitions.lua) | [Config](../languages/caddyfile/rules.lua) | 86 | [0](../languages/caddyfile/libraries/) | 45/45 | — |
| [Carbon](../languages/carbon/definitions.lua) | [Code](../languages/carbon/rules.lua) | 222 | [93](../languages/carbon/libraries/) | 172/172 | — |
| [cel7](../languages/c7/definitions.lua) | [Lisp](../languages/c7/rules.lua) | 22 | [16](../languages/c7/libraries/) | 20/20 | fe |
| [Clojure](../languages/clojure/definitions.lua) | [Lisp](../languages/clojure/rules.lua) | 892 | [773](../languages/clojure/libraries/) | 800/800 | — |
| [CMake](../languages/cmake/definitions.lua) | [Make](../languages/cmake/rules.lua) | 2605 | [493](../languages/cmake/libraries/) | 2580/2580 | — |
| [CSS](../languages/css/definitions.lua) | [Specialized](../languages/css/rules.lua) | 1126 | [11](../languages/css/libraries/) | 1126/1126 | — |
| [CUE](../languages/cue/definitions.lua) | [Data](../languages/cue/rules.lua) | 532 | [251](../languages/cue/libraries/) | 517/517 | — |
| [D](../languages/d/definitions.lua) | [Typed](../languages/d/rules.lua) | 1245 | [1131](../languages/d/libraries/) | 1136/1136 | — |
| [Dart](../languages/dart/definitions.lua) | [Typed](../languages/dart/rules.lua) | 13037 | [4526](../languages/dart/libraries/) | 12983/12983 | — |
| [Diff](../languages/diff/definitions.lua) | [Sections](../languages/diff/rules.lua) | 27 | [0](../languages/diff/libraries/) | 16/16 | — |
| [EditorConfig](../languages/editorconfig/definitions.lua) | [Data](../languages/editorconfig/rules.lua) | 9 | [0](../languages/editorconfig/libraries/) | 9/9 | — |
| [EJS](../languages/ejs/definitions.lua) | [Markup](../languages/ejs/rules.lua) | 11 | [1](../languages/ejs/libraries/) | 11/11 | HTML, JavaScript |
| [Elixir](../languages/elixir/definitions.lua) | [Code](../languages/elixir/rules.lua) | 1363 | [1238](../languages/elixir/libraries/) | 1311/1311 | — |
| [Elixir Template](../languages/eex/definitions.lua) | [Markup](../languages/eex/rules.lua) | 6 | [0](../languages/eex/libraries/) | 6/6 | HTML, Elixir |
| [Elm](../languages/elm/definitions.lua) | [Functional](../languages/elm/rules.lua) | 290 | [239](../languages/elm/libraries/) | 264/264 | — |
| [Erlang](../languages/erlang/definitions.lua) | [Functional](../languages/erlang/rules.lua) | 6142 | [5842](../languages/erlang/libraries/) | 6111/6111 | — |
| [fe](../languages/fe/definitions.lua) | [Lisp](../languages/fe/rules.lua) | 55 | [26](../languages/fe/libraries/) | 26/26 | — |
| [Fennel](../languages/fennel/definitions.lua) | [Lisp](../languages/fennel/rules.lua) | 294 | [74](../languages/fennel/libraries/) | 74/74 | Lua |
| [Fortran](../languages/fortran/definitions.lua) | [Code](../languages/fortran/rules.lua) | 365 | [316](../languages/fortran/libraries/) | 316/316 | — |
| [FreeFEM++](../languages/edp/definitions.lua) | [Typed](../languages/edp/rules.lua) | 703 | [139](../languages/edp/libraries/) | 170/170 | — |
| [fstab](../languages/fstab/definitions.lua) | [Config](../languages/fstab/rules.lua) | 84 | [0](../languages/fstab/libraries/) | 33/33 | — |
| [GABC](../languages/gabc/definitions.lua) | [Sections](../languages/gabc/rules.lua) | 31 | [0](../languages/gabc/libraries/) | 21/21 | — |
| [GDScript](../languages/gdscript/definitions.lua) | [Code](../languages/gdscript/rules.lua) | 23431 | [10774](../languages/gdscript/libraries/) | 23357/23357 | — |
| [Gemtext](../languages/gmi/definitions.lua) | [Sections](../languages/gmi/rules.lua) | 13 | [0](../languages/gmi/libraries/) | 7/7 | — |
| [GLSL](../languages/glsl/definitions.lua) | [Typed](../languages/glsl/rules.lua) | 1083 | [730](../languages/glsl/libraries/) | 753/753 | — |
| [Go](../languages/go/definitions.lua) | [Code](../languages/go/rules.lua) | 14327 | [5167](../languages/go/libraries/) | 14278/14278 | — |
| [Go Mod](../languages/go_mod/definitions.lua) | [Config](../languages/go_mod/rules.lua) | 19 | [0](../languages/go_mod/libraries/) | 10/10 | — |
| [Go Sum](../languages/go_sum/definitions.lua) | [Config](../languages/go_sum/rules.lua) | 3 | [0](../languages/go_sum/libraries/) | 2/2 | — |
| [GraphQL](../languages/graphql/definitions.lua) | [Code](../languages/graphql/rules.lua) | 34 | [4](../languages/graphql/libraries/) | 10/10 | — |
| [Gravity](../languages/gravity/definitions.lua) | [Code](../languages/gravity/rules.lua) | 213 | [113](../languages/gravity/libraries/) | 156/156 | — |
| [Groovy](../languages/groovy/definitions.lua) | [Typed](../languages/groovy/rules.lua) | 4555 | [3985](../languages/groovy/libraries/) | 4486/4486 | — |
| [Hare](../languages/hare/definitions.lua) | [Code](../languages/hare/rules.lua) | 2721 | [2497](../languages/hare/libraries/) | 2655/2655 | — |
| [Haskell](../languages/hs/definitions.lua) | [Functional](../languages/hs/rules.lua) | 3590 | [3368](../languages/hs/libraries/) | 3564/3564 | — |
| [Haxe](../languages/haxe/definitions.lua) | [Code](../languages/haxe/rules.lua) | 3852 | [1692](../languages/haxe/libraries/) | 3807/3807 | — |
| [Haxe Compiler Arguments](../languages/haxe_args/definitions.lua) | [Config](../languages/haxe_args/rules.lua) | 123 | [0](../languages/haxe_args/libraries/) | 107/107 | — |
| [HEEx](../languages/heex/definitions.lua) | [Markup](../languages/heex/rules.lua) | 10 | [0](../languages/heex/libraries/) | 10/10 | HTML, Elixir |
| [HLSL](../languages/hlsl/definitions.lua) | [Typed](../languages/hlsl/rules.lua) | 1591 | [1336](../languages/hlsl/libraries/) | 1384/1384 | — |
| [HTML](../languages/html/definitions.lua) | [Markup](../languages/html/rules.lua) | 735 | [0](../languages/html/libraries/) | 597/597 | — |
| [html-eruby](../languages/erb/definitions.lua) | [Markup](../languages/erb/rules.lua) | 8 | [0](../languages/erb/libraries/) | 8/8 | HTML, Ruby |
| [INI](../languages/ini/definitions.lua) | [Data](../languages/ini/rules.lua) | 7 | [0](../languages/ini/libraries/) | 5/5 | — |
| [innosetup](../languages/iss/definitions.lua) | [Code](../languages/iss/rules.lua) | 415 | [354](../languages/iss/libraries/) | 354/354 | — |
| [Java](../languages/java/definitions.lua) | [Typed](../languages/java/rules.lua) | 16485 | [13709](../languages/java/libraries/) | 16427/16427 | — |
| [JavaScript](../languages/javascript/definitions.lua) | [Specialized](../languages/javascript/rules.lua) | 15647 | [4959](../languages/javascript/libraries/) | 15582/15582 | — |
| [Jiyu](../languages/jiyu/definitions.lua) | [Code](../languages/jiyu/rules.lua) | 90 | [21](../languages/jiyu/libraries/) | 29/29 | — |
| [JSON](../languages/json/definitions.lua) | [Data](../languages/json/rules.lua) | 6 | [0](../languages/json/libraries/) | 3/3 | — |
| [Julia](../languages/julia/definitions.lua) | [Code](../languages/julia/rules.lua) | 2186 | [2120](../languages/julia/libraries/) | 2120/2120 | — |
| [KDL](../languages/kdl/definitions.lua) | [Data](../languages/kdl/rules.lua) | 56 | [0](../languages/kdl/libraries/) | 16/16 | — |
| [Kotlin](../languages/kotlin/definitions.lua) | [Code](../languages/kotlin/rules.lua) | 9125 | [7517](../languages/kotlin/libraries/) | 9047/9047 | — |
| [language_env](../languages/env/definitions.lua) | [Data](../languages/env/rules.lua) | 8 | [0](../languages/env/libraries/) | 5/5 | — |
| [LilyPond](../languages/lilypond/definitions.lua) | [Sections](../languages/lilypond/rules.lua) | 235 | [200](../languages/lilypond/libraries/) | 210/210 | — |
| [Liquid](../languages/liquid/definitions.lua) | [Markup](../languages/liquid/rules.lua) | 109 | [66](../languages/liquid/libraries/) | 81/81 | HTML |
| [Lobster](../languages/lobster/definitions.lua) | [Code](../languages/lobster/rules.lua) | 933 | [888](../languages/lobster/libraries/) | 889/889 | — |
| [Lox](../languages/lox/definitions.lua) | [Code](../languages/lox/rules.lua) | 20 | [1](../languages/lox/libraries/) | 4/4 | — |
| [Lua](../languages/lua/definitions.lua) | [Specialized](../languages/lua/rules.lua) | 330 | [256](../languages/lua/libraries/) | 306/306 | — |
| [Makefile](../languages/make/definitions.lua) | [Make](../languages/make/rules.lua) | 100 | [62](../languages/make/libraries/) | 66/66 | — |
| [Markdown](../languages/md/definitions.lua) | [Sections](../languages/md/rules.lua) | 44 | [0](../languages/md/libraries/) | 19/19 | — |
| [MARTe](../languages/marte/definitions.lua) | [Data](../languages/marte/rules.lua) | 43 | [0](../languages/marte/libraries/) | 21/21 | — |
| [Meson](../languages/meson/definitions.lua) | [Specialized](../languages/meson/rules.lua) | 334 | [268](../languages/meson/libraries/) | 320/320 | — |
| [MiniScript](../languages/miniscript/definitions.lua) | [Code](../languages/miniscript/rules.lua) | 175 | [92](../languages/miniscript/libraries/) | 99/99 | — |
| [MoonScript](../languages/moon/definitions.lua) | [Code](../languages/moon/rules.lua) | 36 | [1](../languages/moon/libraries/) | 4/4 | Lua |
| [Nelua](../languages/nelua/definitions.lua) | [Specialized](../languages/nelua/rules.lua) | 456 | [370](../languages/nelua/libraries/) | 427/427 | Lua |
| [Nginx](../languages/nginx/definitions.lua) | [Config](../languages/nginx/rules.lua) | 1435 | [0](../languages/nginx/libraries/) | 1125/1125 | — |
| [Nim](../languages/nim/definitions.lua) | [Code](../languages/nim/rules.lua) | 2640 | [2384](../languages/nim/libraries/) | 2530/2530 | — |
| [Nix](../languages/nix/definitions.lua) | [Code](../languages/nix/rules.lua) | 157 | [132](../languages/nix/libraries/) | 143/143 | — |
| [Objective-C](../languages/objc/definitions.lua) | [Typed](../languages/objc/rules.lua) | 2649 | [2451](../languages/objc/libraries/) | 2612/2612 | C |
| [Odin](../languages/odin/definitions.lua) | [Code](../languages/odin/rules.lua) | 8208 | [7850](../languages/odin/libraries/) | 8084/8084 | — |
| [OpenSCAD](../languages/openscad/definitions.lua) | [Code](../languages/openscad/rules.lua) | 183 | [88](../languages/openscad/libraries/) | 103/103 | — |
| [Pascal](../languages/pascal/definitions.lua) | [Code](../languages/pascal/rules.lua) | 1710 | [1648](../languages/pascal/libraries/) | 1648/1648 | — |
| [Perl](../languages/perl/definitions.lua) | [Code](../languages/perl/rules.lua) | 755 | [497](../languages/perl/libraries/) | 497/497 | — |
| [PHP](../languages/php/definitions.lua) | [Specialized](../languages/php/rules.lua) | 4779 | [2621](../languages/php/libraries/) | 4689/4689 | — |
| [PICO-8](../languages/pico8/definitions.lua) | [Specialized](../languages/pico8/rules.lua) | 162 | [136](../languages/pico8/libraries/) | 139/139 | Lua |
| [PKGBUILD](../languages/pkgbuild/definitions.lua) | [Shell](../languages/pkgbuild/rules.lua) | 230 | [5](../languages/pkgbuild/libraries/) | 40/40 | Shell script |
| [PLC Structured Text IEC 61131-3](../languages/st/definitions.lua) | [Code](../languages/st/rules.lua) | 167 | [31](../languages/st/libraries/) | 81/81 | — |
| [PO](../languages/po/definitions.lua) | [Sections](../languages/po/rules.lua) | 20 | [0](../languages/po/libraries/) | 16/16 | — |
| [PostgreSQL](../languages/psql/definitions.lua) | [SQL](../languages/psql/rules.lua) | 1205 | [827](../languages/psql/libraries/) | 827/827 | — |
| [PowerShell](../languages/powershell/definitions.lua) | [Code](../languages/powershell/rules.lua) | 858 | [814](../languages/powershell/libraries/) | 816/816 | — |
| [Python](../languages/python/definitions.lua) | [Specialized](../languages/python/rules.lua) | 27204 | [12526](../languages/python/libraries/) | 27156/27156 | — |
| [R](../languages/r/definitions.lua) | [Code](../languages/r/rules.lua) | 1989 | [1957](../languages/r/libraries/) | 1971/1971 | — |
| [ReScript](../languages/rescript/definitions.lua) | [Code](../languages/rescript/rules.lua) | 867 | [793](../languages/rescript/libraries/) | 834/834 | — |
| [Ring](../languages/ring/definitions.lua) | [Code](../languages/ring/rules.lua) | 512 | [251](../languages/ring/libraries/) | 266/266 | — |
| [RISC-V Assembly](../languages/assembly_riscv/definitions.lua) | [Assembly](../languages/assembly_riscv/rules.lua) | 1720 | [0](../languages/assembly_riscv/libraries/) | 1513/1513 | — |
| [Rivet](../languages/rivet/definitions.lua) | [Code](../languages/rivet/rules.lua) | 563 | [379](../languages/rivet/libraries/) | 511/511 | — |
| [Ruby](../languages/ruby/definitions.lua) | [Code](../languages/ruby/rules.lua) | 2617 | [2484](../languages/ruby/libraries/) | 2571/2571 | — |
| [Rust](../languages/rust/definitions.lua) | [Code](../languages/rust/rules.lua) | 36872 | [35631](../languages/rust/libraries/) | 36799/36799 | — |
| [Sass](../languages/sass/definitions.lua) | [Specialized](../languages/sass/rules.lua) | 278 | [240](../languages/sass/libraries/) | 257/257 | CSS |
| [Scala](../languages/scala/definitions.lua) | [Code](../languages/scala/rules.lua) | 2373 | [2076](../languages/scala/libraries/) | 2318/2318 | — |
| [Shell script](../languages/sh/definitions.lua) | [Shell](../languages/sh/rules.lua) | 377 | [16](../languages/sh/libraries/) | 326/326 | — |
| [SSH config](../languages/ssh_config/definitions.lua) | [Config](../languages/ssh_config/rules.lua) | 139 | [0](../languages/ssh_config/libraries/) | 104/104 | — |
| [Starlark](../languages/starlark/definitions.lua) | [Specialized](../languages/starlark/rules.lua) | 146 | [89](../languages/starlark/libraries/) | 96/96 | — |
| [Swift](../languages/swift/definitions.lua) | [Code](../languages/swift/rules.lua) | 2428 | [1492](../languages/swift/libraries/) | 2313/2313 | — |
| [Tau](../languages/tau/definitions.lua) | [Code](../languages/tau/rules.lua) | 483 | [330](../languages/tau/libraries/) | 449/449 | — |
| [Tcl](../languages/tcl/definitions.lua) | [Records](../languages/tcl/rules.lua) | 265 | [219](../languages/tcl/libraries/) | 219/219 | — |
| [Teal](../languages/teal/definitions.lua) | [Specialized](../languages/teal/rules.lua) | 35 | [2](../languages/teal/libraries/) | 5/5 | Lua |
| [TeX](../languages/tex/definitions.lua) | [Sections](../languages/tex/rules.lua) | 935 | [0](../languages/tex/libraries/) | 901/901 | — |
| [TOML](../languages/toml/definitions.lua) | [Data](../languages/toml/rules.lua) | 19 | [0](../languages/toml/libraries/) | 15/15 | — |
| [TypeScript](../languages/typescript/definitions.lua) | [Specialized](../languages/typescript/rules.lua) | 443 | [0](../languages/typescript/libraries/) | 383/383 | JavaScript |
| [Typst](../languages/typst/definitions.lua) | [Sections](../languages/typst/rules.lua) | 464 | [411](../languages/typst/libraries/) | 445/445 | — |
| [Umka](../languages/umka/definitions.lua) | [Code](../languages/umka/rules.lua) | 199 | [127](../languages/umka/libraries/) | 161/161 | — |
| [Uxntal](../languages/tal/definitions.lua) | [Assembly](../languages/tal/rules.lua) | 292 | [0](../languages/tal/libraries/) | 256/256 | — |
| [V](../languages/v/definitions.lua) | [Code](../languages/v/rules.lua) | 15386 | [8752](../languages/v/libraries/) | 15271/15271 | — |
| [V Mod](../languages/v_mod/definitions.lua) | [Data](../languages/v_mod/rules.lua) | 20 | [0](../languages/v_mod/libraries/) | 13/13 | — |
| [Wren](../languages/wren/definitions.lua) | [Code](../languages/wren/rules.lua) | 166 | [79](../languages/wren/libraries/) | 146/146 | — |
| [x86 Assembly](../languages/assembly_x86/definitions.lua) | [Assembly](../languages/assembly_x86/rules.lua) | 3149 | [0](../languages/assembly_x86/libraries/) | 2780/2780 | — |
| [XML](../languages/xml/definitions.lua) | [Markup](../languages/xml/rules.lua) | 32 | [0](../languages/xml/libraries/) | 20/20 | — |
| [YAML](../languages/yaml/definitions.lua) | [Specialized](../languages/yaml/rules.lua) | 32 | [0](../languages/yaml/libraries/) | 21/21 | — |
| [Zig](../languages/zig/definitions.lua) | [Code](../languages/zig/rules.lua) | 44754 | [4849](../languages/zig/libraries/) | 44674/44674 | — |
