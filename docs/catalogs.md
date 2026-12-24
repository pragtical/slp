# Offline catalogs

Each package describes its syntax in `rules.lua` and its selection, operators
and core vocabulary in `definitions.lua`. The worker indexes [source interfaces](libraries.md)
on first use. The [language table](languages.md) links to their directories
and counts declarations before deduplication.

Run `stylua --verify languages` after regeneration to apply the repository
style to Lua strings and tables. The Java, C#, JavaScript, Ruby and PHP
generators record static members from their respective API sources.
Keep the same flag on overlapping hand-written definitions.

## C standard headers

The C catalog lists all 31 headers in [WG14 N3220, section 7.1.2](https://www.open-std.org/jtc1/sc22/wg14/www/docs/n3220.pdf).
**Go to Definition** opens a documented interface for each one. The files
describe the language APIs independently of the host compiler, target ABI
and enabled extensions. An entry for a header does not establish complete
declaration coverage or indicate that the installed compiler provides it.

Run `pragtical run tools/update_c.lua` to regenerate `complex.h`, `stdatomic.h`,
`stdbit.h` and `tgmath.h`. The last also uses the curated `math.h` summaries.
Edit `iso646.h`, `stdalign.h`, `stdckdint.h` and `stdnoreturn.h` directly.
The stubs label earlier C11 and C17 spellings retained for older projects.
Generic atomic signatures use `A` for the atomic type, `C` for its value type
and `M` for the operand. The stubs do not implement macro expansion.

To check the added headers, compare names against Annex B sections 2, 8,
14, 16, 17, 19, 24 and 26. Expand the five `atomic_fetch_key` operations
in each form and skip compiler feature switches and pragmas. This checks
390 C23 names. Keep the older alignment macros and `ATOMIC_VAR_INIT`
separate. Run `pragtical run tools/catalog.lua check-docs c` and follow
the [inventory check instructions](#inventory-comparisons).

## Assembly

Instruction declarations live in the [x86](../languages/assembly_x86/libraries/stdlib/)
and [RISC-V](../languages/assembly_riscv/libraries/stdlib/) libraries. The
editor indexes the bundled files on demand. Each entry has a description,
a syntax line, an example and a provider. An example such as
`vadd.vv v8, v24, v16, v0.t` uses concrete registers. The optional mask in
the operand template appears as `[, v0.t]`. Names like `target` stand
for labels in the surrounding program.

**RISC-V** covers all 1,397 instruction files in the pinned
[Unified Database](https://github.com/riscv/riscv-unified-db/tree/c3b9d11c025cec87e6f6f5f3bd600554a3b515d8/spec/std/isa/inst).
Another 116 entries cover aliases and pseudo-instructions from the
[assembly manual](https://github.com/riscv-non-isa/riscv-asm-manual/blob/4eca8c45961c6be85c35690d7279936e108991e2/src/asm-manual.adoc)
and [ISA manuals](https://docs.riscv.org/reference/isa/). Extension labels
identify frozen and development proposals. Some assemblers lack these
spellings. For example, on RV64 use `c.addiw a0, 0` if `c.sext.w a0`
is unavailable.

**x86** covers the 2,640 names in the expanded
[NASM 3.02 tables](https://github.com/netwide-assembler/nasm/tree/fbdc88565ccccfa0e8c69b21b1953d1eded02e89/x86),
including condition-code aliases and data directives. The
[iced tables](https://github.com/icedland/iced/tree/72454427952bbd7bc545e9c110b7c803faa2022a)
supplement these with processor-specific and historical forms, including
[Knights Corner](https://www.ece.lsu.edu/koppel/gp/refs/xeon-phi-isa-ref-manual.pdf).
Exclude the decoder placeholders `invalid`, `undoc`, `reservednop` and the
zero-length encoder directive `zero_bytes`. These two inventories contain
2,767 distinct supported names in total. The 2,780 documented entries also
include prefixes and GNU assembler string forms. The examples use Intel
syntax. Some vendor-specific and decoder spellings require a different
assembler. NASM mode flags include `LONG` for 64-bit mode and `NOLONG`
for forms outside that mode. Summaries also draw from the
[Opcodes Database](https://github.com/Maratyszcza/Opcodes/tree/b606dded8508b3f0e2deb2a663ceda8467f2566d).

The inventories describe the linked source snapshots. Completions do not
check the local CPU, assembler dialect or enabled extensions. They include
privileged, obsolete and proposed operations. Treat examples as syntax
illustrations. Running a snippet requires the appropriate environment.

### Regenerate the assembly libraries

Check out the linked revisions of the Unified Database, NASM, Opcodes
and iced. In the NASM checkout, use its Perl scripts to expand the
instruction templates and condition codes.

```sh
(cd /path/to/nasm &&
  perl -I. -Iperllib x86/preinsns.pl x86/insns.dat x86/insns.xda &&
  perl -I. -Iperllib x86/insns.pl -n x86/insns.xda x86/insnsn.c)
```

From the plugin directory, run the relevant command. Append `check` for a
read-only comparison against the bundled files and their license notices.

```sh
pragtical run tools/update_assembly.lua riscv /path/to/riscv-unified-db
pragtical run tools/update_assembly.lua x86 /path/to/nasm /path/to/Opcodes /path/to/iced
```

The generator parses its output with the library reader and checks every
upstream name. It rejects duplicate entries, missing documentation, stale
files and missing summaries. Update [RISC-V rules for generation](../tools/assembly_riscv.lua),
[x86 summaries](../tools/assembly_x86.txt) and [example overrides](../tools/assembly_examples.txt)
when the upstream tables change. Keep the counts in `tests/packages.lua`
and the [language catalog](languages.md) synchronized. Use NASM and GNU
`as` for x86 and `llvm-mc` for RISC-V to assemble examples without executing
the output. Check any unsupported mnemonics against the source tables.

For these revisions, NASM 3.02 and GNU Binutils 2.47 accepted 2,673
x86 examples in total. The remaining 107 use specialized spellings,
including the 84 Knights Corner entries. Their operands were checked
against iced's [encoder test data](https://github.com/icedland/iced/blob/72454427952bbd7bc545e9c110b7c803faa2022a/src/UnitTests/Intel/Encoder/OpCodeInfos.txt).
LLVM 23.1.7 accepted 1,486 RISC-V examples with the appropriate RV32 or
RV64 extensions. Of the 27 unrecognized names, 26 were checked against
the Unified Database templates and `c.sext.w` against the
[compressed instruction specification](https://docs.riscv.org/reference/isa/v20240411/_attachments/riscv-unprivileged.pdf#page=176).
A template match checks the operand shape only.

## LuaJIT

The [LuaJIT library](../languages/lua/libraries/luajit/) includes hand-written
LuaJIT 2.1 definitions. Completion details and symbol help identify these
entries as **LuaJIT built-ins**. The editor offers them in Lua files without
probing the project's runtime. Module availability depends on the target
build. A catalog entry for `ffi.C` describes the namespace. The scanner
does not parse C declarations embedded in strings or load native libraries.

For example, type `profiler.` after `local profiler = require "jit.profile"`.
The callback API offers `start`, `stop` and `dumpstack`. Import `jit.p` for
report generation. For buffers, `local buffer = require("string.buffer")`
provides `buffer.new`, and `local b = buffer.new()` provides methods such as
`b:put` and `b:get`. The import shown in a hint is an example binding.

Check the [FFI API](https://luajit.org/ext_ffi_api.html),
[JIT controls](https://luajit.org/ext_jit.html),
[profiler](https://luajit.org/ext_profiler.html),
[string buffers](https://luajit.org/ext_buffer.html),
[BitOp API](https://bitop.luajit.org/api.html) and
[Lua extensions](https://luajit.org/extensions.html) when updating definitions.
For build-dependent helpers, check the [JIT implementation](https://github.com/LuaJIT/LuaJIT/blob/v2.1/src/lib_jit.c)
and [bundled Lua modules](https://github.com/LuaJIT/LuaJIT/tree/v2.1/src/jit).

## Updating SDK data

SLP ships with the generated catalogs. Only maintainers refreshing
them need the SDKs listed below. Run the Lua generator from the plugin
root with one or more target names. **Omitting targets refreshes all eleven
targets.** The generator writes modules directly into `libraries/stdlib/`,
checking that the scanner can parse them before publication. It leaves
unrelated files alone. Review obsolete modules when the SDK changes.
Keep hand-maintained modules separate from generated files.

```sh
pragtical run tools/update_api.lua meson cmake zig
pragtical run tools/update_api.lua python javascript typescript ruby
pragtical run tools/update_python_docs.lua /path/to/cpython
pragtical run tools/update_api.lua go java rust
DOTNET_REF=/path/to/Microsoft.NETCore.App.Ref/11.0.1/ref/net11.0 \
  MONO_CECIL=/path/to/Mono.Cecil.dll pragtical run tools/update_api.lua csharp
pragtical run tools/catalog.lua
```

The last command prints the rows for `docs/languages.md`. Review changes
to imports, receivers, overloads and return types, then run
[the editor tests](testing.md). SDK versions can expose different APIs.
The Java target requires a recent JDK with matching source files. Set
`JAVA` to its `java` executable and `JDK_SOURCES` to `lib/src.zip` if
the archive lives outside the JDK. [JavaApi.java](../tools/JavaApi.java)
extracts declaration trees and Javadoc through the JDK compiler API.
Include public constructors of concrete classes and the implicit public
default when the source declares no constructor. The JavaScript target
reads construct signatures in TypeScript interface and global declarations.
It keeps their overloads, usage examples and available parameter comments.
The generator pairs global variables with their interfaces, including
DOM aliases such as `document` for `Document` and intersection types
such as `Window & typeof globalThis`. Check `Math.abs`, `JSON.parse` and
`Atomics.add` alongside a static method such as `Array.isArray`.
The string, number and boolean value types inherit the instance members
of `Object`. Their constructor names remain separate. TypeScript includes
this runtime catalog. Compare constructor counts and
descriptions separately from the named member inventories below.
Check source headers and update the [Java notices](../languages/java/libraries/stdlib/LICENSE)
when switching versions.

The C# generator reads all reference assemblies in the
[.NET 11.0.1 targeting pack](https://www.nuget.org/packages/Microsoft.NETCore.App.Ref/11.0.1)
and pairs them with the XML documentation in that directory. Use Mono's
`csc` and `mono` with Mono.Cecil 0.11. Set `DOTNET_REF` to the extracted
reference directory and `MONO_CECIL` to the Cecil assembly. The generator
reads metadata without loading the target assemblies. It writes one file
per top-level type in its namespace directory and indexes nested types
under their parent. Retain [the API documentation license](../languages/csharp/libraries/stdlib/LICENSE)
with these stubs. Only maintainers need the targeting pack and build tools.

The SDK generator reads local declarations and invokes SDK tools with
Pragtical's process API. The Python target parses Typeshed stubs with
the native tokenizer and needs no Python interpreter. Set `TYPESHED` or
`TYPESCRIPT` to select explicit data directories. Otherwise the generator
checks the global npm directory and common system locations.

The Python documentation pass reads [the reference manual](https://github.com/python/cpython/tree/v3.14.10/Doc/library)
and docstrings in [Lib](https://github.com/python/cpython/tree/v3.14.10/Lib)
from a CPython 3.14.10 checkout without importing those modules.
It fills missing docstrings by module, class and member, then checks that
the reader still sees each declaration and its summary. Existing descriptions
take precedence. For modules that Typeshed still describes for older Python
targets, consult the [Python 3.11 library reference](https://docs.python.org/3.11/library/)
and [CPython 3.11.10 sources](https://github.com/python/cpython/tree/v3.11.10/Lib).
Keep the removal version in the module description. Long keyword-only
signatures, including Tk widget options, may span up to 4,096 characters
after normalization.

For browser APIs, set `MDN_CONTENT` to a local checkout of
[MDN content](https://github.com/mdn/content/tree/ea44523accc72919fbe4abf0b36d8ed32b7bd9c8).
The JavaScript generator reads the page linked by the SDK or matches the
interface and member name to a page. It matches [WebGL constants](https://developer.mozilla.org/en-US/docs/Web/API/WebGL_API/Constants)
by both name and numeric value. Keep the [license and attribution](../languages/javascript/libraries/stdlib/LICENSE)
with the generated files.

| Target | Source used for the bundled snapshot | Coverage |
| --- | --- | --- |
| Meson | [Reference manual](https://mesonbuild.com/Reference-manual.html) 1.12.1 | Functions, methods, object types and opaque return types with typed arguments and object relationships. Set `MESON_REFERENCE` to the installed `reference_manual.json` |
| CMake | [Command reference](https://cmake.org/cmake/help/latest/manual/cmake-commands.7.html) 4.5.1 | Command signatures, variables, properties, modules and command argument keywords from the installed help files |
| Zig | [Standard library](https://ziglang.org/documentation/master/std/) 0.17.1 | [tools/zig.lua](../tools/zig.lua) follows direct public file imports from `std.zig` in the directory reported by `zig env`. Functions, constants, variables, fields and enum members are grouped by module. Computed imports and generic instantiations require compiler evaluation and remain unresolved. |
| Python | [Typeshed](https://github.com/python/typeshed/tree/main/stdlib) bundled with Pyright 1.1.412 | Built-ins, public modules, nested classes, annotated fields, async functions and explicit re-exports. Excludes the separate `typing_extensions` package. Set `TYPESHED` to the stdlib directory. Conditional declarations can include several platform and version variants |
| JavaScript and TypeScript | [TypeScript library declarations](https://github.com/microsoft/TypeScript/tree/main/src/lib) 6.0.3 | JavaScript provides ECMAScript and DOM interfaces, globals, constructor members, event maps and namespaces. TypeScript adds the SDK's global type aliases, including [utility types](https://www.typescriptlang.org/docs/handbook/utility-types.html). Set `TYPESCRIPT` to the TypeScript package directory. Requires Node.js |
| Ruby | [Core RBS](https://github.com/ruby/rbs/tree/master/core) 3.9.2 | Public members, mixins and parent types read through Ruby and the `rbs` gem. Resolve aliases with `RBS::DefinitionBuilder`, including aliases of inherited methods and operators |
| Go | [Standard packages](https://pkg.go.dev/std) 1.27.5 | Exported declarations, methods, embedded and function-valued fields in public packages from `go list std` for Linux amd64, read by [GoApi.go](../tools/GoApi.go) |
| Java | [Java SE API](https://docs.oracle.com/en/java/javase/) | OpenJDK 27.0.1 `java.base` source trees, including Javadoc, parameter names, fields, constants, [implicit enum methods](https://docs.oracle.com/javase/specs/jls/se25/html/jls-8.html#jls-8.9.3), selected inherited methods and static flags |
| C# | [Base class library](https://learn.microsoft.com/en-us/dotnet/api/) | Public types, methods, constructors, fields, properties and events from Microsoft.NETCore.App.Ref 11.0.1. XML documentation supplies 53,110 summaries. The remaining 5,614 use their declaration and call form. C# keyword aliases are separate |
| Rust | [Standard library](https://doc.rust-lang.org/std/) 1.100.1 | Use [update_manuals.lua](library-sources.md#offline-reference-manuals) for the API reference. The separate source extractor reads inherent methods with `rustc` and `rust-src`. Trait resolution and macro-generated methods are incomplete |

Run `php -n tools/update_php.php /path/to/doc-en` to combine reflection
from PHP 8.5.14 with summaries from a local [PHP manual checkout](https://github.com/php/doc-en).
The active build determines the available [extensions](https://www.php.net/manual/en/extensions.membership.php).
Keep namespaced functions and constants qualified and avoid embedding
machine-specific values from the build.

Run `pragtical run tools/update_css.lua` to fetch the pinned
[Microsoft CSS data](https://github.com/microsoft/vscode-custom-data/blob/f7e2fd8071f51ca72b76508639599dedb1549296/web-data/data/browsers.css-data.json)
or pass a local copy with `pragtical run tools/update_css.lua path/to/browsers.css-data.json`.
The generator verifies the SHA-256 digest before writing `properties.api`
and `selectors.api`. It combines the property's own choices with shared
keyword lists and appends global values last. The lists cover a subset of
valid CSS expressions.
The [generator](../tools/update_css.lua) combines duplicate selector spellings,
adds syntax and examples and supplements the selector data
using [MDN](https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Selectors),
[CSS Overflow 5](https://drafts.csswg.org/css-overflow-5/) and
[View Transitions 2](https://drafts.csswg.org/css-view-transitions-2/).
The property catalog includes examples of
[box shorthands](https://www.w3.org/TR/css-box-4/#margin-shorthand) and
[layered backgrounds](https://www.w3.org/TR/css-backgrounds-3/#background).
The [Lua stubs](../languages/lua/libraries/stdlib/) adapt
[LuaLS annotations](https://github.com/LuaLS/lua-language-server) and note
availability in the [Lua 5.1 through 5.5 manuals](https://www.lua.org/manual/).
The [LuaJIT package](../languages/lua/libraries/luajit/) describes runtime
extensions and compatibility functions separately. Check version notes
before using an API on another runtime.

See [Library sources](library-sources.md) for the C++ header map,
AutoHotkey v1, compiler trees, SDK references, and offline manual inputs.

## Refresh from a source checkout

Run these commands from the plugin directory. The final argument names
a source tree or data file on the maintainer's machine. These inputs are
only needed for regeneration.

```sh
pragtical run tools/update_sources.lua angelscript path/to/sdk
pragtical run tools/update_sources.lua gdscript path/to/godot
pragtical run tools/update_c3.lua path/to/c3c
pragtical run tools/update_v.lua path/to/v
pragtical run tools/update_html.lua path/to/browsers.html-data.json
pragtical run tools/catalog.lua check-docs angelscript
```

[update_sources.lua](../tools/update_sources.lua) accepts the following
targets. A source snapshot can include development APIs. Check the intended
release, module availability and license before publishing.

| Target | Declaration sources and coverage |
| --- | --- |
| `angelscript` | [SDK manual](https://www.angelcode.com/angelscript/sdk/docs/manual/doc_script_stdlib.html), SDK 2.39.0, documented add-ons registered by the embedding host |
| `clojure` | [Clojure](https://github.com/clojure/clojure/tree/master/src/clj/clojure) public functions and macros with docstrings, first recognized argument list |
| `d` | [Phobos](https://github.com/dlang/phobos/tree/master/std) functions with adjacent Ddoc and multiline process overloads |
| `elixir` | [Elixir](https://github.com/elixir-lang/elixir/tree/main/lib/elixir/lib) core modules and documented definitions |
| `elm` | [elm/core 1.0.5](https://github.com/elm/core/tree/1.0.5) exposed modules, documented functions and values |
| `gdscript` | [Godot](https://github.com/godotengine/godot/tree/master/doc/classes) core and module XML, including signals and inherited property overrides, excluding editor-only classes |
| `haxe` | [Haxe](https://github.com/HaxeFoundation/haxe/tree/development/std) root and haxe packages, selected classes and documented members |
| `nim` | [Nim](https://github.com/nim-lang/Nim/tree/version-2-2/lib) 2.2 library sources |
| `odin` | [Odin core](https://github.com/odin-lang/Odin/tree/master/core) procedures with single-line signatures, line and block comments |
| `wren` | [Wren core](https://github.com/wren-lang/wren/tree/main/doc/site/modules/core) class pages, named members and overloads |

The C3 and V tools consume the library directories in the
[C3 compiler](https://github.com/c3lang/c3c) and [V](https://github.com/vlang/v)
checkouts. The source snapshots used here are C3 0.8.7 and V 0.5.3. The
C3 tool includes platform variants, `libc`, vector and pointer receivers,
and public `excuse` names. It skips private, local, experimental and test
declarations. V coverage depends on the platform declarations in the tree.
HTML uses the [pinned web data](https://github.com/microsoft/vscode-custom-data/blob/f7e2fd8071f51ca72b76508639599dedb1549296/web-data/data/browsers.html-data.json)
and an element's own attribute choices. For example, `type` has different
values for `input`, `button` and `script`.

To check coverage independently, run
`pragtical run tools/catalog.lua check-inventory <package> <file>` with
a reference list extracted from the upstream API. Put one exact name on
each line. Qualify a member as `owner.name` using its indexed scope. Add
the exact parenthesized signature to distinguish overloads. Repeated
lines require separate declarations. Blank lines are ignored. This check
covers library declarations and allows additional declarations. An empty
list or a missing entry fails the check. Keep the upstream list independent
of the generated stubs so that omissions are visible.

For a complete set, name each reference file after its language directory
with the suffix `.names`, such as `lua.names` and `assembly_x86.names`.
Run the following from the plugin root.

```sh
pragtical run tools/catalog.lua check-inventories /path/to/inventories
```

The command reads each library through the interface scanner, checks each
list independently and prints the total number of matched reference entries.
A missing or empty file fails the run. When names are missing, the report
includes the package and the number of unmatched occurrences.

### Inventory comparisons

The 93 comparisons below cover 267,557 reference entries. This includes
4,037 instruction names. The [grammar checks](#grammar-and-template-checks)
cover the other 29 packages. See the [source notes](library-sources.md)
for compiler and manual snapshots. Keep reference files outside the
checkout and count repeated names separately. Each row describes the
specific API surface checked. Matching names does not establish that
every overload, dynamic export or platform-specific extension is present.
Check documentation and signature quality separately.

| Package | Reference list | Entries |
| --- | --- | ---: |
| AngelScript | SDK 2.39.0 standard add-on manual, counting named callable prototypes with their owners | 111 |
| Apache .htaccess | Directives whose manual context explicitly includes `.htaccess` | 282 |
| Assembly, RISC-V | Instruction names in the [Unified Database](#assembly), before adding pseudos | 1,397 |
| Assembly, x86 | Expanded [NASM](#assembly) instruction and directive names, before adding other spellings | 2,640 |
| AutoHotkey v1 | Standalone identifiers and slash-separated variants in the command index | 331 |
| AWK | [GNU awk 5.4.1](https://ftp.gnu.org/gnu/gawk/gawk-5.4.1.tar.xz) built-ins in `awkgram.y` and special variables from `main.c`, including conditional `intdiv0` | 73 |
| Bash | Identifier-shaped built-in command names in the Bash 5.3 index | 58 |
| Batch | Internal names in [Wine cmd](https://github.com/wine-mirror/wine/blob/master/programs/cmd/builtins.c) checked against the [Windows command reference](https://learn.microsoft.com/windows-server/administration/windows-commands/windows-commands) | 46 |
| Bend | Base definitions, types and laws | 557 |
| BibTeX | Entry types and standard fields in [BibTeXing](https://mirrors.ctan.org/biblio/bibtex/base/btxdoc.pdf) sections 3.1 and 3.2 | 38 |
| Blade | Public names from the 0.0.86 modules and VM native registrations, including TTY fields | 1,819 |
| Blueprint | Identifier-like terminals in the [grammar reference](https://gnome.pages.gitlab.gnome.org/blueprint-compiler/reference/index.html) | 44 |
| Buzz | [0.6.0 library](https://github.com/buzz-language/buzz/tree/0.6.0/src/lib) namespaces, public types, functions, members and exported aliases | 487 |
| C | Clang C compatibility headers excluding removed and C++-only names | 725 |
| C# | Public metadata from the 11.0.1 targeting pack read with System.Reflection.Metadata. Count overloads separately, fold extension accessors into properties and skip compiler-generated grouping types and special methods other than constructors | 58,724 |
| C++ | Clang qualified standard names and unqualified macro names | 2,636 |
| C3 | Public functions, macros, type declarations, constants and error names from the [0.8.7 source tree](https://github.com/c3lang/c3c/tree/v0.8.7/lib/std), excluding deprecated APIs | 7,399 |
| C7 | [Cel7](https://rxi.itch.io/cel7) documented forms, counting both forms of each of `peek` and `poke` | 20 |
| Caddyfile | Names in the default handler order, including response handlers and renamed directives ([source](https://github.com/caddyserver/caddy/tree/5e8b49ad6fd12e6509f48b92b66b8c1416917f09)) | 40 |
| Carbon | Public core declarations, aliases and members outside implementation files | 162 |
| Clojure | Named public functions and macros with docstrings in the Clojure source files, including punctuation and type hints ([source](https://github.com/clojure/clojure/tree/fa861c4ea728b99cdd8daee82de3ae7bb8dfea77)) | 772 |
| CMake | Command list from the installed CMake executable | 133 |
| CSS | 910 properties, 113 pseudo-classes and 92 pseudo-elements from the generator using [VS Code custom data](https://github.com/microsoft/vscode-custom-data/blob/f7e2fd8071f51ca72b76508639599dedb1549296/web-data/data/browsers.css-data.json) | 1,115 |
| CUE | Built-ins registered in the generated `pkg/**/pkg.go` files of 0.18.1 | 345 |
| D | Named functions with adjacent triple-slash Ddoc and a type-first declaration in Phobos, excluding templates and type declarations ([source](https://github.com/dlang/phobos/tree/d30a62d07374a0c6e08f59e051a6c3cd028a4962)) | 177 |
| Dart | SDK documentation index | 12,983 |
| Elixir | Direct one-line function specs in the Elixir core library, excluding infix operators ([source](https://github.com/elixir-lang/elixir/tree/6b20068b3df0994ddd1b711b7ccc2bbaff3e6e01)) | 937 |
| Elm | Lowercase exposed values in the elm/core 1.0.5 module documentation, including constants | 231 |
| Erlang | Module and function pairs in the OTP 29.2 manual, combining arities | 4,202 |
| Fe | Primitive names in the reference interpreter ([source](https://github.com/rxi/fe/tree/ed4cda96bd582cbb08520964ba627efb40f3dd91)) | 26 |
| Fennel | Language reference headings, special forms, comparisons, arithmetic and bit operations | 71 |
| Fortran | Numbered intrinsic procedure headings in the GNU Fortran 16.2 manual | 299 |
| FreeFEM | Function and global variable headings | 155 |
| GABC | Unique field names in the header example | 20 |
| GDScript | Non-editor classes, methods, signals, members and constants in core and engine module XML, counting overrides ([source](https://github.com/godotengine/godot/tree/1c20993ef3873430525f437aba20de7a7996c312)) | 23,351 |
| GLSL | Distinct shading function names in the Khronos GL4 XML prototypes | 161 |
| GNU Make | Named function forms with arguments in the 4.4 manual | 38 |
| Go | Public package names, methods and exported fields from `go list -export std` via `go/types`, excluding internal, vendor and built-in packages | 14,006 |
| Gravity | Literal member names bound on built-in classes in the core runtime ([source](https://github.com/marcobambini/gravity/tree/fd28a7383e996c083b85774c3858d7ab4d6b3070)) | 64 |
| Groovy | Public method pairs in `groovy.*` packages outside test packages, combining overloads | 3,122 |
| Hare | Exported functions in library sources by module | 2,493 |
| Haskell | Lowercase named value anchors in the GHC 9.14.1 `base` pages outside GHC.Internal, including record selectors | 3,285 |
| Haxe arguments | Literal compiler flag spellings in args.ml | 99 |
| Haxe | Member anchors in the 4.3.7 index, including enums and generic methods, excluding the third-party mbedTLS bindings | 2,637 |
| HLSL | Compiler intrinsic declarations including resource methods | 1,304 |
| HTML | Elements, scoped attributes and global attributes from [VS Code custom data](https://github.com/microsoft/vscode-custom-data/blob/f7e2fd8071f51ca72b76508639599dedb1549296/web-data/data/browsers.html-data.json), excluding the obsolete attributes listed in the generator | 594 |
| Inno Setup | Function names in the Pascal Script help XML | 348 |
| Java | Exported top-level public types and their public fields and named methods in the OpenJDK 27.0.1 `java.base` class files, excluding synthetic methods | 12,819 |
| JavaScript | TypeScript 6.0.3 checker globals and named interface members from ES5, ES2015–2025 and DOM libraries | 11,394 |
| Jiyu | Public declarations in the Array, Basic and Compiler modules of the Jiyu snapshot, excluding nested foreign functions ([source](https://github.com/zhuowei/jiyu/tree/b6f9d7121b6713cc881591a47daac53044867029)) | 25 |
| Julia | Identifier-named callable bindings with parameter lists in the Base and stdlib manual pages, combining modules and overloads | 1,659 |
| Kotlin | Stdlib type and receiver names from the [Kotlin 2.5.0 API pages](https://kotlinlang.org/api/core/kotlin-stdlib/) | 6,450 |
| LilyPond | Directly assigned Scheme-backed music, event and void functions in the distribution | 198 |
| Liquid | Single-word lowercase tag and filter names in the reference index | 66 |
| Lobster | Named callable entries in the generated built-in HTML manual with overload counts | 879 |
| Lua | Library anchors in the Lua 5.1–5.5 manuals plus public globals and module keys in [LuaJIT 2.1](https://luajit.org/extensions.html) | 278 |
| Meson | Functions, objects and methods from the 1.12.1 `reference_manual.json` | 261 |
| MiniScript | Named Intrinsic.Create registrations in the C# interpreter ([source](https://github.com/JoeStrout/miniscript/tree/417ec7c0a220fd5d1270bf4037f339c4d42f7efd)) | 56 |
| Nelua | Library manual headings | 422 |
| Nginx | Directive anchors in the server manual, excluding njs | 841 |
| Nim | Single-line exported routines with adjacent documentation in system, pure, std and core, excluding private and deprecated directories ([source](https://github.com/nim-lang/Nim/tree/67431dd864330c76f1e2de2c2539e2dc97ff4380)) | 1,503 |
| Nix | Evaluator built-ins including `builtins.foldl'`, excluding Nixpkgs | 115 |
| Objective-C | Documented Foundation header methods grouped by class and leading selector word | 1,331 |
| Odin | Named public procedures with a simple single-line parameter list in core, excluding private and deprecated declarations ([source](https://github.com/odin-lang/Odin/tree/ce0970c30fec8d3135738494d260ff881314a529)) | 4,939 |
| OpenSCAD | Literal names registered by the built-in module and function initializers, including development features ([source](https://github.com/openscad/openscad/tree/c942675e674204c1beace9b2d62b7b322e6d2aa4)) | 81 |
| OpenSSH | Client option names in the mdoc manual | 104 |
| Pascal | Documented free routines in System, SysUtils, Math, Types and Strings, matched case-insensitively | 695 |
| Perl | Identifier-based function names in the `perlfunc` index, combining usage variants | 244 |
| PHP | Internal functions, types, public members and constants exposed by PHP 8.5.14 with `-n` | 4,639 |
| PICO-8 | Alphabetic function headings in the console manual | 103 |
| PostgreSQL | Named signatures with a parameter list and result in the version 19 function reference, combining overloads | 626 |
| PowerShell | Verb-noun cmdlets in the 7.7 command index, excluding help topics | 304 |
| Python | Public declarations and explicit re-exports in the Pyright 1.1.412 Typeshed snapshot, collected with `ast.parse` across conditional branches | 21,169 |
| R | Named usage calls from the fourteen standard packages listed by the generator | 1,700 |
| ReScript | Single-line public let and external function bindings in Stdlib interfaces | 732 |
| Ring | Standard class methods and core functions excluding tests and external database bindings | 253 |
| Rivet | Named public declarations and aliases in the final pre-reset [Rivet core and std source trees](https://github.com/StunxFS/weld/tree/810b430e6a45d25bc5b443f440c4a067c65bffed/lib), excluding operator spellings | 466 |
| Ruby | Public identifier methods and aliases in the root RBS 3.9.2 core files, including names ending in `!` or `?` | 1,737 |
| Rust | Named method anchors on standard library types, normalized to receiver and method | 21,749 |
| Sass | Function index entries including global aliases and module functions | 129 |
| Scala | Scaladoc declarations with explicit result types in the Scala 2.13 library, grouped by file, excluding constructors, runtime and tools | 1,511 |
| Starlark | Environment and built-in methods in the specification | 89 |
| Swift | Public named functions and variables in core Swift files, including static members, excluding underscored identifiers | 1,261 |
| Tau | Exported functions and numeric constants in non-test library modules | 410 |
| Tcl | Primary command names in Tcl 9 command manual headings | 131 |
| TeX | Named control words in the LaTeX2e command tables and index | 890 |
| TypeScript | Public global type aliases from the same declaration files as JavaScript | 382 |
| Typst | Top-level function macros in the library source, including math and calc scopes | 82 |
| Umka | Language intrinsics, exported types and functions from the library manual, counting overloads | 118 |
| Uxntal | Opcode bytes including mode combinations | 256 |
| V | Non-deprecated top-level functions, static factories, constants and types in the portable V 0.5.3 library | 5,238 |
| Wren | Named methods and properties from core class pages, excluding operators ([source](https://github.com/wren-lang/wren/tree/99d2f0b8fc2686134b32b18166e037639f7e9f2c)) | 115 |
| Zig | Top-level public functions, constants and variables reachable through direct public file imports | 8,755 |

Count each nonempty reference line, including the final line if the file
has no trailing newline. Use the same public spelling as the index. For
Lua, omit the C API and replace the file method separator with a dot.
For PHP, use canonical reflected class names and dot-separated scopes.
For JavaScript, merge constructor interfaces with the owning type and
use the indexed browser and primitive names. Keep type aliases in the
TypeScript list. For Go, Python and Kotlin, check the package path before
collapsing identical owner and member names across packages. Follow the
[Kotlin extraction notes](library-sources.md#offline-reference-manuals)
when one page documents multiple receivers.

For Java, read the class files with the JDK Class-File API. Enumerate
the unqualified exports of `java.base`, skip nested classes and combine
public declared members by owner and name. For Ruby, collect member names
from `RBS::Parser.parse_signature` before resolving aliases. Check both
overloads and receivers separately in the editor.

Check changed signatures and parameter help through the editor as well.
An index derived from a manual can omit undocumented APIs. A source
extractor can miss aliases, macros, conditional exports and dynamically
constructed declarations. The SDK table above and the source notes
identify the scope of individual inputs.

### Grammar and template checks

For formats and language constructs, compare the named forms in the
corresponding specification. These 29 inventories check 338 tokens and
templates separately from function and member inventories. Each row
identifies the forms covered. Runtime APIs inherited from another package
are checked with their provider.

| Package | Reference forms | Entries |
| --- | --- | ---: |
| Brainfuck | All commands from the [language reference](https://www.brainfuck.org/brainfuck.html) | 8 |
| Diff | [Git patch](https://git-scm.com/docs/diff-format) extended header names | 11 |
| Dotenv | [Dotenv](https://nodejs.org/api/environment_variables.html) assignment, quoting, comment and export tokens | 5 |
| EditorConfig | All keys in [EditorConfig 0.17.2](https://spec.editorconfig.org/#supported-pairs), including the preamble directive. Numeric widths and spelling locales have representative suggestions. | 9 |
| EEx | [EEx tag forms](https://hexdocs.pm/eex/EEx.html) and delimiters | 6 |
| EJS | [EJS](https://ejs.co/) standard delimiters and include helper | 11 |
| ERB | [ERB](https://docs.ruby-lang.org/en/3.3/ERB.html) tag delimiters, escapes and explicit trim mode | 8 |
| fstab | [Linux mount](https://man7.org/linux/man-pages/man8/mount.8.html) identifiers, mount policies and option pairs | 33 |
| Gemtext | [Gemtext](https://geminiprotocol.net/docs/gemtext-specification.gmi) link, heading, list, quote and preformatted line markers | 7 |
| Gettext PO | [Gettext](https://www.gnu.org/software/gettext/manual/html_node/PO-Files.html) message fields, comment markers and common flags | 16 |
| Git ignore | [Git ignore](https://git-scm.com/docs/gitignore) wildcards, negation, escaping and pattern forms | 12 |
| go.mod | [Go module directives](https://go.dev/doc/modules/gomod-ref) | 10 |
| go.sum | [Go checksum file](https://go.dev/ref/mod#go-sum-files) hash prefix and module file suffix | 2 |
| GraphQL | [GraphQL](https://spec.graphql.org/September2026/) standard scalars and directives | 10 |
| HEEx | [HEEx](https://hexdocs.pm/phoenix_live_view/Phoenix.Component.html) embedded template forms and conditional and iteration attributes | 8 |
| INI | [INI](https://docs.python.org/3/library/configparser.html) section, comment and assignment forms | 5 |
| JSON | [RFC 8259](https://www.rfc-editor.org/rfc/rfc8259.html#section-3) literal names | 3 |
| KDL | [KDL 2](https://kdl.dev/spec/) keyword literals | 6 |
| Lox | Native global in the [reference interpreter](https://github.com/munificent/craftinginterpreters/blob/master/java/com/craftinginterpreters/lox/Interpreter.java) | 1 |
| Markdown | [CommonMark](https://spec.commonmark.org/0.31.2/) heading, fence, list, quotation, break and link patterns | 19 |
| MARTe2 | [MARTe2](https://vcis.f4e.europa.eu/marte2-docs/master/html/core/app/gams/gam.html) application, GAM and signal keys | 21 |
| MoonScript | [MoonScript](https://moonscript.org/reference/) inheritance, exports and unpacking. The Lua package supplies the runtime. | 4 |
| PKGBUILD | [PKGBUILD](https://man.archlinux.org/man/PKGBUILD.5) variables, checksum arrays and packaging stages | 39 |
| Structured Text | [IEC structured text](https://content.helpme-codesys.com/en/libs/Standard/Current/index.html) timers, counters, triggers, latches, numeric, bit shift, selection and string operations | 41 |
| Teal | [Teal](https://teal-language.org/book/latest/interfaces.html) type declarations and narrowing functions alongside the Lua runtime | 5 |
| TOML | Booleans, special floating-point literals and nondecimal prefixes in [TOML 1.1](https://toml.io/en/v1.1.0) | 11 |
| v.mod | Manifest keys in [V 0.5.3](https://github.com/vlang/v/blob/0.5.3/vlib/v/vmod/parser.v) | 13 |
| XML | [XML 1.0](https://www.w3.org/TR/xml/#sec-predefined-ent) predefined entities | 5 |
| YAML | Directives and [YAML 1.2.2 core schema](https://yaml.org/spec/1.2.2/) tags | 9 |

### Checking descriptions

Run `pragtical run tools/catalog.lua check-docs` to audit every package.
Append a folder identifier to audit just one. A missing summary prints
the file, line and declaration and causes a nonzero exit. Each overload
is checked independently. The check rejects link-only text, leading
maintainer TODOs and unfilled `ctypes` docstrings. This
tests whether comments survive parsing. Review the text against the
source manual for correctness and compare the available names with the
upstream inventory to find APIs absent from the stubs.

### Preserving supplemental documentation

When the SDK omits a description, edit the declaration's native comment
in the bundled library. Keep the existing stubs in place when refreshing.
They contain the supplemental text used by the generators. A fresh copy
of an SDK alone cannot recreate those comments.

The SDK generator matches the import path, owner, name, signature, result
and base type. Source generators also match the rendered declaration in
its own file. They preserve the order of repeated signatures, including
generic overloads whose constraints are omitted in the stub. PHP matches
the namespace, class and declaration while refreshing manual links and
parameter annotations. A changed declaration needs a fresh review.

When checking a refresh, compare the declarations and descriptions after
two runs using the same SDK. Run the [generator and package tests](testing.md)
to check parameter-only comments, module docstrings and SQLite lookups.
Godot's `@GDScript.gd` contains global functions. The separate `GDScript.gd`
describes the script resource and its constructor.

Useful references for supplemental comments include the
[MDN WebGL tables](https://developer.mozilla.org/en-US/docs/Web/API/WebGL_API/Constants),
[Go syntax nodes](https://pkg.go.dev/go/ast),
[PHP DOM reference](https://www.php.net/manual/en/class.dom-node.php),
[Nim standard modules](https://nim-lang.org/docs/lib.html),
[D ranges](https://dlang.org/phobos/std_range.html),
[Odin linear algebra](https://pkg.odin-lang.org/core/math/linalg/),
[V HTTP library](https://modules.vlang.io/net.http.html) and
[C3 standard library](https://c3-lang.org/stdlib/).

## Checking language behavior

- For outline changes, check the examples of block and flow collections in
  [YAML 1.2.2](https://yaml.org/spec/1.2.2/), tables and quoted keys in
  [TOML](https://toml.io/en/v1.0.0), headings and code fences in
  [CommonMark](https://spec.commonmark.org/0.31.2/) and the
  [HTML element categories](https://html.spec.whatwg.org/multipage/syntax.html#void-elements).
- Meson's [build options](https://mesonbuild.com/Build-options.html) can
  supply types for `get_option`. Additional hand-written entries cover
  [filesystem](https://mesonbuild.com/Fs-module.html),
  [Python](https://mesonbuild.com/Python-module.html),
  [pkg-config](https://mesonbuild.com/Pkgconfig-module.html),
  [GNOME](https://mesonbuild.com/Gnome-module.html),
  [Windows](https://mesonbuild.com/Windows-module.html) and
  [keyval](https://mesonbuild.com/Keyval-module.html) helpers.
- For qualified lookups consult the [PHP namespace resolution rules](https://www.php.net/manual/en/language.namespaces.rules.php),
  [late static binding](https://www.php.net/manual/en/language.oop5.late-static-bindings.php),
  [C# using directives](https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/keywords/using-directive),
  [Kotlin imports](https://kotlinlang.org/docs/packages.html) and
  [Rust use declarations](https://doc.rust-lang.org/reference/items/use-declarations.html).
- Receiver behavior draws on [Lua method syntax](https://www.lua.org/manual/5.4/manual.html#3.4.10),
  [Lua inheritance](https://www.lua.org/pil/16.2.html) and
  [Python inheritance](https://docs.python.org/3/tutorial/classes.html#inheritance).
  Compare [PHP named arguments](https://www.php.net/manual/en/functions.arguments.php)
  and [Kotlin named arguments](https://kotlinlang.org/docs/functions.html#named-arguments)
  when adding another call syntax.
- Compare hand-written entries with their library references, including
  [Dart core](https://dart.dev/libraries/dart-core), [Elixir Enum](https://elixir.hexdocs.pm/Enum.html),
  [Erlang lists](https://www.erlang.org/doc/apps/stdlib/lists.html),
  [Godot String](https://docs.godotengine.org/en/stable/classes/class_string.html),
  [Haxe Array](https://api.haxe.org/Array.html), [Wren List](https://wren.io/modules/core/list.html),
  [Nim strutils](https://nim-lang.org/docs/strutils.html), [OpenSCAD](https://openscad.org/cheatsheet/),
  [GNU Make](https://www.gnu.org/software/make/manual/html_node/Functions.html)
  and [PostgreSQL](https://www.postgresql.org/docs/current/functions-string.html).

Hand-written entries target common operations. Some hosts configure the
language's available libraries. Mark optional imports explicitly and
keep operator lists specific to the language. For functional languages
and shader intrinsics, parenthesized labels
describe arguments for display. Command packages can supply literal usage
with `@syntax`. Accepting a completion inserts the name. It does not rewrite
the expression into another language's call syntax.

### Command coverage

The shell catalog includes all 155 names in the POSIX.1-2024 utilities
index, including optional facilities. Of those, 22 already occur in the
builtin catalog and 133 have [separate interfaces](../languages/sh/libraries/stdlib/posix).
The name check does not establish exhaustive flag coverage. The interfaces
describe common options and mark GNU extensions. Installed completers can
add more switches, subject to the [static reader's limits](libraries.md#installed-commands).

The shell package uses the Bash catalog by default. It selects a separate
`cd` policy for Fish, Zsh and explicit POSIX shell scripts. Other builtins
can vary by shell and release. Batch and Tcl include hand-written switches
for common commands. PowerShell includes named parameters from the indexed
parameter sets. Dynamic and provider-specific options may vary at runtime.
See [command metadata](library-sources.md#command-metadata) for sources and
[personal command help](libraries.md#command-help) for external utilities.
