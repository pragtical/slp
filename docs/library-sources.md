# Library sources

Generation runs on a maintainer's machine. The editor needs only the files
under `languages/<package>/libraries`. It never runs these tools or downloads
a manual on startup. See [catalog maintenance](catalogs.md) for the other
generators, [interfaces](libraries.md) for local packages and
[language coverage](languages.md) for the counts read by the scanner.

## Compiler and SDK sources

Run each command from this checkout with an unpacked, trusted source tree.
Keep the input outside the plugin. Prepare the inputs before regenerating
so the same snapshot is available for comparison.

```sh
pragtical run tools/update_interfaces.lua nelua /path/to/nelua
pragtical run tools/catalog.lua check-docs nelua
pragtical run tools/catalog.lua check-inventory nelua /path/to/nelua.names
```

The second argument to [update_interfaces.lua](../tools/update_interfaces.lua)
is the root of the indicated checkout. The generator reads source as text.
Use an inventory made independently of the generator, one qualified name
per line with a dot between owner and member. Repeat a name for each
overload. Include the parameter list to check its spelling too.

| Package | Snapshot | Inputs |
| --- | --- | --- |
| `bend` | [Bend](https://github.com/bendlang/bend/tree/6dda2093ab084e21529e1906b3d0e55b8b5ebe50) | Bend 2 base types, functions, constructors and laws in `bend2/base.bend` |
| `blade` | [Blade](https://github.com/DiaboloBE/blade-lang/tree/29b3f322ba91588825d7621c731a04db74037eb8) | Blade 0.0.86 modules and native bindings. This dialect uses `.b` files. |
| `buzz` | [Buzz 0.6.0](https://github.com/buzz-language/buzz/tree/77e28595e641cec188b8a6536b7c7886c9b13f0f) | Runtime declarations and exported library functions |
| `carbon` | [Carbon](https://github.com/carbon-language/carbon-lang/tree/afe180dbe19144f62bf1e66296c147013de15d84) | Experimental `core` declarations |
| `cue` | [CUE 0.18.1](https://github.com/cue-lang/cue/tree/b2415e82bb03a0c2aa857bd7fe414ed975027673) | Built-in package definitions and Go source documentation |
| `dart` | [Dart SDK 3.14.4 API archive](https://storage.googleapis.com/dart-archive/channels/stable/release/3.14.4/api-docs/dartdocs-gen-api.zip) | Use `gen-dartdocs` containing `index.json` and the library pages. Place the [SDK license](https://github.com/dart-lang/sdk/blob/3.14.4/LICENSE) there as `LICENSE`. |
| `fennel` | [Fennel](https://github.com/bakpakin/Fennel/tree/d370f8d14236c346ae65c18e1bf3921652b6bbee) | Special forms and macros |
| `glsl` | [Khronos reference pages](https://github.com/KhronosGroup/OpenGL-Refpages/tree/4bdf67a73d040f79bd7b087f5c1e588809e1f329/gl4) | OpenGL 4 shading language XML prototypes and descriptions |
| `hlsl` | [DirectX Shader Compiler](https://github.com/microsoft/DirectXShaderCompiler/tree/9c9779de3d7a60f9ff6bf7e3fdc566dd32de8956) | `utils/hct/gen_intrin_main.txt` including resource methods. Save the [intrinsic overview](https://github.com/MicrosoftDocs/win32/blob/docs/desktop-src/direct3dhlsl/dx-graphics-hlsl-intrinsic-functions.md) and its [license](https://github.com/MicrosoftDocs/win32/blob/docs/LICENSE) as `overview.md` and `doc.license` in the compiler root. |
| `lobster` | [Lobster](https://github.com/aardappel/lobster/tree/30bb351f43dbf7efd7cb1c732cfaf3649c3d70fe) | Built-in functions from the shipped HTML reference. Availability depends on the runtime build. |
| `nelua` | [Nelua](https://github.com/edubart/nelua-lang/tree/a58450563e2d2ec49bff499865c8b5cfdf6ff81a) | Each level-three heading of `docs/pages/libraries.md` contributes a declaration. Convert colons to dots when comparing receiver names. |
| `tau` | [Tau](https://github.com/NicoNex/tau/tree/a667c3007f593351ce2a34e6378b4541b1ee25e1) | Exported functions and numeric constants in `stdlib`. The license in the library covers the generated module directories. |
| `umka` | [Umka](https://github.com/vtereshkov/umka-lang/tree/5381aeeb9243f77ebb7934170fa772da8e702a31) | `doc/lang.md` intrinsics and `doc/lib.md` export signatures, including per-overload notes |
| `hare` | [Hare](https://git.sr.ht/~sircmpwn/hare/tree/3d7e3cb5cc225084d5cdc15c65911619a08080af) | Exported functions including platform variants. Strip platform suffixes from module paths. Exclude `cmd`, `scripts` and test files. |
| `haxe_args` | [Haxe 4.3.7](https://github.com/HaxeFoundation/haxe/tree/4.3.7) | Compiler options in `src/compiler/args.ml`. Place the GPL v2 text in `COPYING`. |
| `iss` | [Inno Setup](https://github.com/jrsoftware/issrc/tree/fa07727e6ab837a1c978854eab350a4966bb5865) | Pascal Script reference in `ISHelp/isxfunc.xml` |
| `lilypond` | [LilyPond 2.26.0](https://github.com/lilypond/lilypond/tree/3596756be0fac1f81066a99d2054329212172b2d) | Documented music functions in `ly` |
| `pascal` | [Free Pascal documentation](https://gitlab.com/freepascal.org/fpc/documentation/-/tree/c4a4e0b09f77230d18268f4ebb591ea463e492a1) | Unpack the [runtime sources](https://gitlab.com/freepascal.org/fpc/source/-/tree/413000c56d7817204c2d34f8a1b396c7f91ce6a3/rtl) under `rtl-src/rtl` in the documentation checkout. Match `xml` entries against the runtime. |
| `pico8` | [pico8-ls](https://github.com/japhib/pico8-ls/tree/8ab1b8ff62dedceac40d052460ed6cc08947af14) | `server/src/parser/builtins.ts` plus hand-written entries from the [PICO-8 manual](https://www.lexaloffle.com/dl/docs/pico-8_manual.html) |
| `rescript` | [ReScript](https://github.com/rescript-lang/rescript/tree/008b31a76bb0f14d146a1b0bb08be386faea29b7) | `packages/@rescript/runtime/Stdlib_*.resi` |
| `rivet` | [Rivet](https://github.com/StunxFS/weld/tree/810b430e6a45d25bc5b443f440c4a067c65bffed) | Use the last tree before the compiler reset for the `.ri` dialect. Read `lib/core/src` and `lib/std/src` with the repository license. Keep native source files in their module directories. |
| `ring` | [Ring](https://github.com/ring-lang/ring/tree/e8126cf7308db2a793e46f954cac879e6e9faf96) | Built-in library sources under `libraries/stdlib`, excluding external database bindings |
| `scala` | [Scala 2.13](https://github.com/scala/scala/tree/6d0932f89c322c3bb40f59d23101af95f4334246) | Scaladoc declarations with explicit result types in `src/library/scala`, including successive parameter groups |
| `starlark` | [Starlark](https://github.com/bazelbuild/starlark/tree/a83fe3cff2932d3e52b9c6896a3d3f83434b2ad5) | Standard environment and built-in type methods from `spec.md` |
| `swift` | [Swift](https://github.com/swiftlang/swift/tree/d828c4d43f63ca39dce42da24aff90e949a22a9c) | Public named functions and properties in `stdlib/public/core`. Preserve Swift doc comments and supply a usage hint from the declaration when no summary is available. |
| `tcl` | [Tcl 9.0](https://github.com/tcltk/tcl/tree/f7088e14ee31861ef8bac76868bbdf2b6d28b7e3) | `doc/*.n` command manuals |
| `typst` | [Typst](https://github.com/typst/typst/tree/1af45c6794f447ea298468aaf4fe651997987d3d) | `crates/typst-library/src` function and element macros. Skip arguments supplied internally by the engine. |
| `edp` | [FreeFEM reference](https://github.com/FreeFem/FreeFem-doc/tree/4f1ea8027f048aeebe5b0d4a6c52e6fb770c0f65) | `source/references/functions.rst` and `global-variables.rst`. The optimization examples supply the BFGS arguments. |
| `objc` | [GNUstep Base](https://github.com/gnustep/libs-base/tree/d5245a19eef438290327e07576b9f4f02b46deb0) | Match Foundation declarations in `Headers/Foundation` to documentation in the headers and `Source` by class, sign and complete selector. GNUstep and Apple Foundation differ. |
| `tex` | [LaTeX2e reference](https://mirrors.ctan.org/info/latex2e-help-texinfo/latex2e.texi) | June 2026, revision 1257. Place `latex2e.texi` in the input directory. Extract alphabetic control words from the function index and command tables. |

For a new source version, regenerate into a clean copy of the plugin and
compare file lists as well as declarations. Generators preserve unrelated
files, including hand-written examples. Remove obsolete generated files
when an upstream release deletes or renames a symbol. Keep upstream
notices with the derived data.

## Offline reference manuals

`tools/update_manuals.lua` writes generated stubs and their `LICENSE` to
`languages/<package>/libraries/stdlib/manual/`. The directory name
identifies the source of the stubs. Regeneration overwrites direct edits
to generated files.

[update_manuals.lua](../tools/update_manuals.lua) reads an offline
[DevDocs](https://devdocs.io/) index and the corresponding pages. Use
`https://documents.devdocs.io/<slug>/index.json` and
`https://documents.devdocs.io/<slug>/db.json`. Save them as `<slug>-index`
and `<slug>-db` with no extension. Save the upstream license as
`<package>.LICENSE` in the same input directory. Run one package at a time.

```sh
pragtical run tools/update_manuals.lua kotlin /path/to/manuals
pragtical run tools/catalog.lua check-docs kotlin
```

The live mirror changes over time. Check the release in the
[DevDocs manifest](https://devdocs.io/docs.json) before refreshing and
update the version in the generator when advancing the snapshot. Keep the
input pair together. Some index entries are topics or examples and have
no declaration. Cross-check public names against the upstream API itself.

| Package | Slug | Source and input license |
| --- | --- | --- |
| `erlang` | `erlang~29` | [OTP 29.2](https://www.erlang.org/doc/apps/stdlib/) and [license](https://github.com/erlang/otp/blob/OTP-29.2/LICENSE.txt) |
| `fortran` | `gnu_fortran~16` | [GNU Fortran 16.2 intrinsics](https://gcc.gnu.org/onlinedocs/gfortran/Intrinsic-Procedures.html) and [FDL](https://www.gnu.org/licenses/fdl-1.3.txt) |
| `groovy` | `groovy~6.0` | [Groovy 6.0.1](https://docs.groovy-lang.org/latest/html/api/) and [license](https://github.com/apache/groovy/blob/GROOVY_6_0_1/LICENSE) |
| `haxe` | `haxe` | [Haxe 4.3.7](https://api.haxe.org/) and the [standard library notice](../languages/haxe/libraries/stdlib/LICENSE) |
| `hs` | `haskell~9` | [GHC 9.14.1 base](https://hackage.haskell.org/package/base) and [license](https://github.com/ghc/ghc/blob/master/libraries/base/LICENSE) |
| `htaccess` | `apache_http_server` | [Apache HTTP Server 2.4.64](https://httpd.apache.org/docs/2.4/mod/directives.html) and [license](https://github.com/apache/httpd/blob/trunk/LICENSE) |
| `julia` | `julia~1.13` | [Julia 1.13.4](https://docs.julialang.org/en/v1/) and [license](https://github.com/JuliaLang/julia/blob/v1.13.4/LICENSE.md) |
| `kotlin` | `kotlin~2` | [Kotlin 2.5.0 stdlib](https://kotlinlang.org/api/core/kotlin-stdlib/) and [license](https://github.com/JetBrains/kotlin/blob/v2.5.0/license/LICENSE.txt) |
| `make` | `gnu_make` | [GNU Make 4.4 functions](https://www.gnu.org/software/make/manual/html_node/Functions.html) and [FDL](https://www.gnu.org/licenses/fdl-1.3.txt) |
| `nginx` | `nginx` | [nginx 1.31.10](https://nginx.org/en/docs/dirindex.html) and [license](https://github.com/nginx/nginx/blob/master/LICENSE) |
| `nix` | `nix` | [Nix 2.34.9 evaluator built-ins](https://nix.dev/manual/nix/latest/language/builtins.html) and [license](https://github.com/NixOS/nix/blob/2.34.9/COPYING) |
| `perl` | `perl~5.44` | [Perl 5.44.0 functions](https://perldoc.perl.org/perlfunc) and [Artistic License](https://github.com/Perl/perl5/blob/v5.44.0/Artistic) |
| `psql` | `postgresql~19` | [PostgreSQL 19.0 functions](https://www.postgresql.org/docs/19/functions.html) and [license](https://github.com/postgres/postgres/blob/REL_19_0/COPYRIGHT) |
| `r` | `r` | [R 4.4.2 distribution](https://stat.ethz.ch/R-manual/R-release/library/base/html/00Index.html) and [license](https://github.com/wch/r-source/blob/trunk/COPYING) |
| `rust` | `rust` | [Rust 1.100.1 standard library](https://doc.rust-lang.org/std/) and [license](https://github.com/rust-lang/rust/blob/1.100.1/LICENSE-MIT) |
| `sh` | `bash` | [Bash 5.3 commands and variables](https://www.gnu.org/software/bash/manual/html_node/) and [FDL](https://www.gnu.org/licenses/fdl-1.3.txt) |
| `liquid` | `liquid` | [Liquid 5.14.0](https://shopify.github.io/liquid/) and [license](https://github.com/Shopify/liquid/blob/main/LICENSE) |
| `powershell` | `powershell~7.7` | [PowerShell 7.7](https://learn.microsoft.com/powershell/module/) and [license](https://github.com/MicrosoftDocs/PowerShell-Docs/blob/main/LICENSE.md) |
| `sass` | `sass` | [Sass 1.109.0](https://sass-lang.com/documentation/modules/) and [license](https://github.com/sass/sass-site/blob/main/LICENSE) |

For Kotlin, use both the [Kotlin index](https://documents.devdocs.io/kotlin~2/index.json)
and the matching [page data](https://documents.devdocs.io/kotlin~2/db.json).
Restrict the comparison to `api/core/kotlin-stdlib/`. Check member receivers
in the declaration blocks as one page can describe several extension
receivers or overloads. Map companion members to their enclosing type and
constructors to the type name. Keep `Dynamic.kt` and `_dynamic.kt` distinct
on case-insensitive filesystems.

When refreshing the [reference inventories](catalogs.md#inventory-comparisons),
compare the manual pages with the search index as well as the generated
interfaces. The readers account for these differences.

- Haskell's Haddock pages include selectors and re-exported functions
  absent from the search index. Argument prose can split the type across
  several table rows.
- Haxe lists enum constructors in the Values section and uses generic
  parameter lists between the function name and its arguments.
- Julia allows signatures to wrap after commas and semicolons. Quoted
  parentheses in R defaults belong to the string.
- PostgreSQL lists several signatures above one shared description.
  Keep each alias and its own example where available.
- Sass shows multiple overloads and global aliases in a single block.
  Preserve each signature and indicate [global function deprecations](https://sass-lang.com/documentation/breaking-changes/import/)
  where a module replacement exists.
- A prime can be part of a Nix identifier, as in `builtins.foldl'`.

## Other inputs

```sh
pragtical run tools/update_autohotkey.lua /path/to/AutoHotkeyDocs
pragtical run tools/update_c.lua
pragtical run tools/update_cpp.lua /path/to/extracted-book
pragtical run tools/update_api.lua cmake
pragtical run tools/update_ssh.lua /path/to/ssh_config.5
pragtical run tools/update_tal.lua
```

- [AutoHotkey v1.1.37.02](https://github.com/AutoHotkey/AutoHotkeyDocs/tree/cf927ad9b30b070143354f815a78ee9d215b17e1)
  supplies v1 syntax and variable names. Add usage guidance in
  [autohotkey_usage.lua](../tools/autohotkey_usage.lua). Qualify a member
  with its receiver, for example `File.Read`. Missing command or method
  help stops the generator before publication.
- Regenerate the [C standard headers](catalogs.md#c-standard-headers) before
  refreshing the supplemental C and C++ declarations.
- Extract [cppreference HTML book 20250209](https://github.com/PeterFeicht/cppreference-doc/releases/tag/v20250209).
  Beside `cppreference-doxygen-web.tag.xml` create `reference-input/` with
  the [Clang header map](https://github.com/llvm/llvm-project/blob/main/clang/lib/Tooling/Inclusions/Stdlib/StdSymbolMap.inc)
  as `std.inc`, the [LLVM notice](https://github.com/llvm/llvm-project/blob/main/clang/LICENSE.TXT)
  as `LLVM-LICENSE`, and [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/legalcode.txt)
  as `CC-LICENSE`. The map can include newer declarations than the book.
  The command also refreshes `c/libraries/stdlib/reference` using the C
  pages and compatibility header map. The C++ package includes C. Skip
  `gets` (removed in C11) and the C++ compatibility declarations
  `to_integer`, `sph_bessel`, `sph_besself` and `sph_bessell` in C.
  Compare C and C++ independently to avoid hiding a missing qualifier.
- [CMake](https://cmake.org/cmake/help/latest/) uses the installed
  `CMAKE_ROOT/Help` tree. The command synopsis supplies signatures.
  [tools/cmake.lua](../tools/cmake.lua) supplies argument choices and
  [the language rule](../languages/cmake/rules.lua) selects their context.
- Use the uncompressed [OpenSSH client manual](https://man.openbsd.org/ssh_config)
  dated September 20, 2026. The generator reads mdoc option descriptions.
- [Uxntal opcodes](https://wiki.xxiivv.com/site/uxntal_opcodes.html)
  supply the instruction layout. The generator expands modes and special
  opcodes into all 256 bytes. Use [uxnasm](https://git.eamoncaddigan.net/uxn/file/src/uxnasm.c.html)
  to assemble each example independently and compare the first byte.
  Immediate jumps use assembler spellings.
- [Gravity](https://github.com/marcobambini/gravity/tree/fd28a7383e996c083b85774c3858d7ab4d6b3070)
  entries follow the runtime class bindings and bundled modules.
- [GABC](https://gregorio-project.github.io/gabc/) defines the header fields.
  [MARTe2](https://vcis.f4e.europa.eu/marte2-docs/master/html/core/app/gams/rtappdetails.html)
  supplies the application structure. Check the Structured Text
  [function blocks](https://www.fernhillsoftware.com/help/iec-61131/common-elements/standard-function-blocks/index.html)
  separately from [functions](https://www.fernhillsoftware.com/help/iec-61131/common-elements/functions.html).
- Hand-written references include [GNU awk](https://www.gnu.org/software/gawk/manual/),
  [Windows commands](https://learn.microsoft.com/windows-server/administration/windows-commands/windows-commands),
  [Blueprint](https://gnome.pages.gitlab.gnome.org/blueprint-compiler/),
  [cel7](https://rxi.itch.io/cel7), [fe](https://github.com/rxi/fe/blob/master/doc/lang.md),
  [Caddy](https://caddyserver.com/docs/caddyfile/directives),
  [GraphQL](https://spec.graphql.org/September2025/), [MiniScript](https://miniscript.org/wiki/Intrinsic_Functions)
  and [OpenSCAD](https://openscad.org/cheatsheet/).

### Command metadata

`tools/update_manuals.lua` reads Bash option lists and PowerShell parameter
sections from the same offline snapshots as the command declarations.
Bash options become `@option` entries. PowerShell uses `.PARAMETER` help
for the arguments of each parameter set. Check the generated stubs alongside
the hand-written usage in `builtins.api` or `builtins.ps1`. Re-run the
editor tests for command completion after regenerating either collection.

The [POSIX.1-2024 utility index](https://pubs.opengroup.org/onlinepubs/9799919799/idx/utilities.html)
and linked utility pages are the checklist for the hand-written
[shell interfaces](../languages/sh/libraries/stdlib/posix). Maintain each
utility in its subject file. Check extensions such as the
[GNU copy options](https://www.gnu.org/software/coreutils/manual/html_node/cp-invocation.html)
separately. Save the index's 155 utility names one per line in a scratch
file and compare them with the combined shell catalog.

```sh
pragtical run tools/catalog.lua check-inventory sh posix-utilities.txt
pragtical run tools/catalog.lua check-docs sh
```

The [Bash builtin reference](https://www.gnu.org/software/bash/manual/html_node/Bourne-Shell-Builtins.html),
[Fish cd manual](https://fishshell.com/docs/current/cmds/cd.html),
[Zsh builtins](https://zsh.sourceforge.io/Doc/Release/Shell-Builtin-Commands.html),
[Windows command reference](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/),
[PowerShell command reference](https://learn.microsoft.com/en-us/powershell/module/)
and [Tcl command reference](https://www.tcl-lang.org/man/tcl9.0/TclCmd/contents.html)
cover the hand-written examples. Additional programs can supply
[personal command help](libraries.md#import-command-help).
