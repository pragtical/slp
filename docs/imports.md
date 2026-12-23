# Installed library search

Use this guide to choose a search folder for a library outside your project.
SLP prefers project files and personal interfaces. Installed declarations
for an import take priority over matching bundled ones.
The worker searches for installed source only when a recorded import needs it.
It follows the imports in those files without loading them into the runtime.

For example, press **Alt+D** on `#include <wx/app.h>` to open an installed
header such as `/usr/include/wx-3.4/wx/app.h`. SLP uses the header and its
dependencies for completion, signature help and navigation. Project renames
exclude installed files. See the [import search rules](rules.md#installed-library-search)
for how a language specifies its search paths.

## Choosing a directory

Find your language in the [table](#source-layouts) below. The example filename
is relative to the directory to add. If `slp/io/init.lua` is
under `/opt/modules`, set the Lua root to `/opt/modules`. For a JavaScript
package, choose the directory containing the packages, usually `node_modules`.
Use the display name from the [language catalog](languages.md) as the key.
Keep only the entries you need and adjust the example paths for your system.

```lua
local config = require "core.config"
config.plugins.slp.import_paths = {
  ["C++"] = { "/opt/sdk/include", "/usr/include/wx-3.4" },
  Lua = { "/opt/modules" },
  JavaScript = { "C:/SDK/node_modules" },
  ["C#"] = { "D:/Libraries/src" },
  Go = { "/opt/go/src" },
  Python = { "/opt/venv/lib/python3.14/site-packages" },
  V = { "/opt/v/vlib" },
  OpenSCAD = { "C:/Tools/OpenSCAD/libraries" },
}
```

Use absolute paths for the operating system where Pragtical runs.
The first match wins.
After checking local dependencies, SLP tries the configured list, an optional
tool's results, the package's SLP environment variable and its automatic
locations. Imports inside an installed file can also resolve beside that
file when its language permits.
Relative paths must stay inside the selected root.

The environment variable is `SLP_<PACKAGE>_PATH`. Use the uppercase folder
name from the linked rules file, such as `SLP_CPP_PATH`, `SLP_SH_PATH` or
`SLP_ASSEMBLY_RISCV_PATH`. Separate directories with a semicolon on Windows
and a colon on other platforms. Set the variable before launching Pragtical.
Run **SLP → Rebuild Index** after changing settings or installing new sources.

## Installed SDKs

V looks for a [module in the local V library](https://github.com/vlang/v/blob/master/vlib/v/pref/pref.v).
Set `VROOT` to the installation directory or point `import_paths.V` at
its `vlib` directory. For `import os`, SLP tries `os.vh`, then declaration
files inside `os/`, then the module's ordinary `.v` sources, excluding tests.
V's [compiler cache](https://github.com/vlang/v/blob/master/vlib/v/README.md)
can contain build-specific `.vh` files. To use a particular build, provide
the corresponding module root. SLP does not select a compiler cache by date.

The same preference applies to all languages with installed source lookup.
For example, Python tries `.pyi` before `.py` and D tries `.di` before `.d`.
An imported SDK can supply an updated signature while the bundled library
continues to supply other declarations in the same scope. Turn off
**Search installed libraries** to use bundled and personal interfaces alone.

In C, C++ and Objective-C, SLP compares the entire include filename.
`#include <vector>` cannot select `wx/vector.h`. For extensionless standard
C++ headers SLP looks for installed headers, including libstdc++ version
directories and libc++'s `c++/v1`, before using the bundled interface.
Set an explicit path or compiler probe to match a particular toolchain.

## Project dependencies

SLP reads local files on demand. It neither downloads dependencies nor
runs build scripts, autoloaders or package managers. An ignored dependency
directory such as `node_modules` can still provide an imported library.
Unrelated files in it stay out of the index. If a package file was already
indexed as project source, the import points to that same file.

| Package layout | How SLP resolves an import |
| --- | --- |
| [npm](https://nodejs.org/api/modules.html#loading-from-node_modules-folders) | JavaScript and TypeScript search the project root's `node_modules` and read static `package.json` entry points. TypeScript also tries `@types`. |
| [Composer](https://getcomposer.org/doc/06-config.md#vendor-dir) | PHP uses `vendor` or a relative `config.vendor-dir` from `composer.json`. It reads [PSR-4 prefixes](https://getcomposer.org/doc/04-schema.md#psr-4) from `composer/installed.json` inside that directory, trying the longest matching prefix first. |
| [Cargo](https://doc.rust-lang.org/cargo/guide/cargo-home.html) | Rust reads registry versions in `Cargo.lock` and simple inline dependency renames in `Cargo.toml`. It tries [vendored crates](https://doc.rust-lang.org/cargo/commands/cargo-vendor.html), then `CARGO_HOME/registry/src` or the default `.cargo/registry/src` under the home directory. The entry point is `src/lib.rs`. Ambiguous locked versions, Git checkouts and custom library paths need explicit configuration. |
| [Go modules](https://go.dev/ref/mod#module-cache) | Go tries `vendor`, then explicit `go.mod` requirements in `GOMODCACHE` or the module cache under `GOPATH`. Replaced modules are skipped during cache lookup. |
| [Python virtual environments](https://docs.python.org/3/library/venv.html) | Python tries `.venv` and `venv` under the project root, including Windows and versioned Unix `site-packages` layouts. |
| [LuaRocks](https://github.com/luarocks/luarocks/wiki) | Lua, Teal, MoonScript, Fennel and Nelua try their own source extensions in versioned `lua_modules/share/lua` and `~/.luarocks/share/lua` trees. Version folders are tried in reverse filename order. |
| [Bundler](https://bundler.io/v2.0/guides/deploying.html) and RubyGems | Ruby tries `vendor/bundle`, `BUNDLE_PATH` and installed gem `lib` directories. A `Gemfile.lock` restricts these lookups to matching name and version pairs. |
| [Dart Pub](https://dart.dev/tools/pub/package-layout) | `.dart_tool/package_config.json` maps `package:` URIs to the package's own source folder. A local path must remain in the project. A file URI must be under the project or the Pub cache. |
| [Nimble](https://github.com/nim-lang/nimble/blob/master/src/nimble.nim) | Nim tries `src` and package roots in `nimbledeps` and the user cache, including `pkgs2` directories with a hash suffix. SLP checks versions against `nimble.lock` when present. |
| [Mix](https://mix.hexdocs.pm/main/Mix.html) and [Rebar3](https://rebar3.org/docs/basic_usage/) | Elixir searches `deps` or `MIX_DEPS_PATH` and umbrella apps. Erlang searches `apps`, `deps`, `_build/default/lib` and installed applications. |
| [Swift Package Manager](https://docs.swift.org/main/documentation/packagemanagerdocs/gettingstarted/) | SLP looks for module sources under `.build/checkouts/*/Sources`. In SDKs it accepts public `.swiftinterface` files and skips private interfaces. |
| [Maven](https://maven.apache.org/repositories/layout.html) and [Gradle](https://docs.gradle.org/current/userguide/dependency_caching.html) | Java, Kotlin, Scala, Groovy and Clojure use static group, artifact and version coordinates from `pom.xml` or quoted dependency strings in `build.gradle` and `build.gradle.kts`. SLP also recognizes simple [sbt](https://docs.scala-lang.org/scala3/book/tools-sbt.html) and [deps.edn](https://clojure.org/reference/deps_edn) coordinates. See [source archives](#source-archives). |
| [NuGet](https://learn.microsoft.com/en-us/nuget/consume-packages/managing-the-global-packages-and-cache-folders) | C# reads `obj/project.assets.json` or literal `PackageReference` attributes in a root `.csproj`. It looks in `src` and C# or language-neutral `contentFiles` trees, plus local `packages` source folders. Assemblies alone cannot provide source declarations. |
| [vcpkg](https://learn.microsoft.com/en-us/vcpkg/users/buildsystems/manual-integration/) | C, C++ and Objective-C check `vcpkg_installed/<triplet>/include` and `VCPKG_ROOT/installed/<triplet>/include`. Set `VCPKG_DEFAULT_TRIPLET` to limit lookup to a specific target. |
| [C3](https://c3-lang.org/blog/c3_0_8_6_fetching_libraries/) and [DUB](https://github.com/dlang/dub) | C3 searches unpacked `.c3l` directories under `dependency-search-paths` from `project.json` or `lib` and `libs`. D tries `source` and `src` under package versions in `dub.selections.json`. |
| [Cabal](https://cabal.readthedocs.io/en/stable/cabal-project-description-file.html) and Stack | Haskell checks simple `packages` and `optional-packages` paths, single-level directory globs in `cabal.project` and `.stack-work/unpacked`. |
| Elm and [Julia Pkg](https://pkgdocs.julialang.org/dev/depots/) | Elm uses exact direct and indirect dependency versions from an application's `elm.json`. Julia checks project-relative manifest paths and depot source trees. It skips ambiguous installed versions. |
| [Haxelib](https://lib.haxe.org/documentation/creating-a-haxelib-package/) | Haxe and HXML check the version selected by `.current` and the library's `classPath`. Use configured paths for development overrides. |
| [Sass](https://sass-lang.com/documentation/at-rules/use/) and CSS | For packages in `node_modules`, SLP reads stylesheet entries and exact export keys in `package.json`. Sass understands `pkg:` imports and partials. |
| [ReScript](https://rescript-lang.org/docs/manual/build-monorepo-setup/) | Declared dependencies in `rescript.json` or `bsconfig.json` select directories in `node_modules`. SLP checks `.resi` before `.res`. |
| [Meson](https://mesonbuild.com/Wrap-dependency-system-manual.html) and CMake | Meson follows a wrap's static `directory` to a local `meson.build`. CMake checks `cmake` and `cmake/Modules`. |
| [Godot](https://docs.godotengine.org/en/stable/tutorials/plugins/editor/making_plugins.html) and [MiniScript](https://wiki.miniscript.org/Import) | GDScript resolves `res://addons/` scripts. MiniScript tries `lib` and `MS_IMPORT_PATH` for quoted module names. |
| [CUE](https://cuelang.org/docs/reference/modules/) and Nix | CUE checks local `cue.mod/pkg`, `usr` and `gen` trees. Nix supports ordinary directories and named local roots in `NIX_PATH`. |
| [Perl](https://metacpan.org/dist/local-lib/view/lib/local/lib.pm) and [R](https://rstudio.github.io/renv/reference/paths.html) | Perl checks `local/lib/perl5` and home installations. R checks readable package sources under `renv/library/<version>/<platform>`. |
| [PowerShell](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_psmodulepath) | Module directories under `PSModulePath` can contain version folders. Higher numeric versions are tried first. |
| [Typst](https://github.com/typst/packages/blob/main/README.md) | A versioned import such as `@preview/example:1.2.0` selects an installed package's `typst.toml` entry point. |
| [Zig](https://ziglang.org/devlog/2026/) | Simple `build.zig.zon` entries select local paths or `zig-pkg/<hash>` sources. Custom module mappings in `build.zig` need explicit search paths. |

These checks use the opened project root. For nested workspaces, open the
package as a project or add its dependency directories to `import_paths`.
SLP skips symlinks and rejects paths that leave their approved directory.
Metadata can select an entry inside a known directory. It cannot add a
new absolute search root.

## Source archives

For a JVM dependency, install the matching `-sources.jar` in your local
Maven or Gradle cache. Extracted source directories with the same base
name work too. Java can also read `JAVA_HOME/lib/src.zip` and older
`JAVA_HOME/src.zip` layouts. Clojure can read source entries in the
main artifact JAR. The worker uses the importing language's scanner.
For example, a Kotlin search needs Kotlin sources.

SLP reads only selected members from local, unencrypted ZIP32 archives
using stored or [DEFLATE](https://www.rfc-editor.org/rfc/rfc1951.html)
compression. It checks the length and CRC before parsing. **Alt+D** opens
the member in a clean buffer without writing files to the project or the
cache. Save an edited copy under a new name. For unusual archive layouts,
extract the sources yourself and add a source directory to `import_paths`.

## Optional tools

Set `config.plugins.slp.import_tools` using the same language names as
`import_paths`. Each value must be an absolute path to a trusted executable
outside the project. SLP never asks a tool to build the project, download
dependencies or evaluate a source file. The search works without a tool.
By default, SLP runs no compiler or interpreter. Configured probes use
fixed arguments and empty input.

```lua
local config = require "core.config"
config.plugins.slp.import_tools = {
  C = "/usr/bin/gcc",
  ["C++"] = "/usr/bin/g++",
  Python = "/usr/bin/python3",
}
```

| Language | Executable | Search information |
| --- | --- | --- |
| C, C++, Objective-C | GCC or Clang | [Include search list](https://gcc.gnu.org/onlinedocs/cpp/Search-Path.html) for the selected dialect |
| Go | `go` | [`go env GOROOT GOPATH`](https://pkg.go.dev/cmd/go#hdr-Print_Go_environment_information), with the local toolchain and workspace discovery off |
| Odin | `odin` | The installation directory from [`odin root`](https://github.com/odin-lang/Odin/issues/4728) |
| PHP | `php` | [Include path](https://www.php.net/manual/en/function.get-include-path.php) and `PHP_DATADIR` with [configuration files disabled](https://www.php.net/manual/en/features.commandline.options.php) |
| Python | `python3` or `python.exe` | [`sysconfig`](https://docs.python.org/3/library/sysconfig.html) pure library and standard library locations in isolated mode without `site` |
| Rust | `rustc` | [Compiler sysroot](https://doc.rust-lang.org/rustc/command-line-arguments/print-options.html#sysroot) with the `rust-src` source directory appended |

A failed probe leaves the other locations available. **SLP → Index Status**
shows installed file counts and whether a search limit was reached. Turn off
**Search installed libraries** to disable these lookups.

## Source layouts

Of the 121 language packages, 89 record source imports. All 89 accept
configured roots. Of these, 72 also have automatic lookup locations and
56 use a project or package layout rule. The remaining 32 packages
do not currently record source imports. Embedded languages use their own
rules for imports within the regions they own.

Each row links to its rule and shows a [tested example](../tests/importsearch.lua).
The second column is the spelling in the import, without quotation marks.
The third column shows one possible source file. A package directory can
supply several files, for example all eligible Go files in `slp.dev/io`.

The last column lists environment variables SLP reads and indicates when
it also checks conventional Unix locations. **Configured** means to use
`import_paths` or the package's SLP variable. All rows accept both.
Environment variables here describe SLP's search hints. A language runtime
or build tool may interpret them differently.

| Language | Import spelling | Example under the root | Automatic locations |
| --- | --- | --- | --- |
| [AngelScript](../languages/angelscript/rules.lua) | `slp.as` | `slp.as` | Configured |
| [AutoHotkey](../languages/autohotkey_v1/rules.lua) | `Slp` | `Lib/Slp.ahk` | user directories |
| [Awk script](../languages/awk/rules.lua) | `slp.awk` | `slp.awk` | `AWKPATH`, Unix paths |
| [Batch](../languages/batch/rules.lua) | `slp.cmd` | `slp.cmd` | `PATH` |
| [Bend](../languages/bend/rules.lua) | `slp/io` | `slp/io.bend` | Configured |
| [Blade](../languages/blade/rules.lua) | `slp` | `slp.b` | Unix paths |
| [Buzz](../languages/buzz/rules.lua) | `buzz:slp` | `slp.buzz` | `BUZZ_PATH`, Unix paths |
| [C](../languages/c/rules.lua) | `slp.h` | `slp.h` | `CPATH`, `C_INCLUDE_PATH`, `INCLUDE`, `MINGW_PREFIX`, `SDKROOT`, Unix paths, `VCPKG_ROOT`, `VCPKG_DEFAULT_TRIPLET`, project triplets |
| [C#](../languages/csharp/rules.lua) | `Slp.IO` | `Slp/IO/Lib.cs` | `NUGET_PACKAGES`, local and user packages |
| [C++](../languages/cpp/rules.lua) | `slp.hpp` | `slp.hpp` | `CPATH`, `CPLUS_INCLUDE_PATH`, `INCLUDE`, `MINGW_PREFIX`, `SDKROOT`, Unix paths, `VCPKG_ROOT`, `VCPKG_DEFAULT_TRIPLET`, project triplets |
| [C3](../languages/c3/rules.lua) | `slp::io` | `slp/io.c3` | `C3_LIB`, `C3_HOME`, unpacked libraries, Unix paths |
| [CMake](../languages/cmake/rules.lua) | `SlpIO` | `SlpIO.cmake` | `CMAKE_MODULE_PATH`, `CMAKE_ROOT`, Unix paths, `cmake` |
| [CSS](../languages/css/rules.lua) | `slp.css` | `slp.css` | `node_modules` |
| [CUE](../languages/cue/rules.lua) | `slp.dev/io` | `slp.dev/io/lib.cue` | `cue.mod` |
| [Caddyfile](../languages/caddyfile/rules.lua) | `slp.conf` | `slp.conf` | Configured |
| [Carbon](../languages/carbon/rules.lua) | `slp` | `slp.carbon` | Configured |
| [Clojure](../languages/clojure/rules.lua) | `slp.io-lib` | `slp/io_lib.clj` | `CLASSPATH`, `MAVEN_REPO_LOCAL`, `GRADLE_USER_HOME`, user caches |
| [D](../languages/d/rules.lua) | `slp.io` | `slp/io/package.d` | Unix paths, `DUB_HOME`, DUB packages |
| [Dart](../languages/dart/rules.lua) | `package:slp/io.dart` | `slp/lib/io.dart` | `DART_SDK`, `FLUTTER_ROOT`, `PUB_CACHE`, package config |
| [Elixir](../languages/elixir/rules.lua) | `Slp.FileTools` | `lib/slp/file_tools.ex` | `MIX_DEPS_PATH`, `ELIXIR_HOME`, Mix apps, Unix paths |
| [Elm](../languages/elm/rules.lua) | `Slp.IO` | `src/Slp/IO.elm` | `ELM_HOME`, user cache |
| [Erlang](../languages/erlang/rules.lua) | `slp/include/io.hrl` | `slp/include/io.hrl` | `ERL_LIBS`, Rebar3 and Unix apps |
| [Fennel](../languages/fennel/rules.lua) | `slp.io` | `slp/io.fnl` | LuaRocks |
| [Fortran](../languages/fortran/rules.lua) | `slp.inc` | `slp.inc` | `CPATH`, `INCLUDE`, Unix paths, `build/dependencies/*/include` |
| [FreeFEM++](../languages/edp/rules.lua) | `slp.idp` | `slp.idp` | `FF_INCLUDEPATH`, Unix paths |
| [GDScript](../languages/gdscript/rules.lua) | `res://slp/io.gd` | `slp/io.gd` | `addons` |
| [GLSL](../languages/glsl/rules.lua) | `slp.glsl` | `slp.glsl` | `VULKAN_SDK`, `INCLUDE` |
| [Go](../languages/go/rules.lua) | `slp.dev/io` | `slp.dev/io/lib.go` | `vendor`, `GOMODCACHE`, `GOPATH`, `GOROOT`, user directories, Unix paths |
| [Gravity](../languages/gravity/rules.lua) | `slp.gravity` | `slp.gravity` | Configured |
| [Groovy](../languages/groovy/rules.lua) | `slp.Lib` | `slp/Lib.groovy` | `CLASSPATH`, `GROOVY_HOME`, `MAVEN_REPO_LOCAL`, `GRADLE_USER_HOME`, user caches |
| [HLSL](../languages/hlsl/rules.lua) | `slp.hlsli` | `slp.hlsli` | `VULKAN_SDK`, `INCLUDE` |
| [Hare](../languages/hare/rules.lua) | `slp::io` | `slp/io/lib.ha` | `HAREPATH`, Unix paths |
| [Haskell](../languages/hs/rules.lua) | `Slp.IO` | `Slp/IO.hs` | Cabal and Stack packages |
| [Haxe](../languages/haxe/rules.lua) | `slp.Lib` | `slp/Lib.hx` | `HAXE_STD_PATH`, Unix paths, `HAXELIB_PATH`, local and Unix Haxelib repositories |
| [Haxe Compiler Arguments](../languages/haxe_args/rules.lua) | `tools/slp.hxml` | `tools/slp.hxml` | `HAXELIB_PATH`, local and Unix Haxelib repositories |
| [Java](../languages/java/rules.lua) | `slp.Lib.read` | `slp/Lib.java` | `CLASSPATH`, `JAVA_HOME`, `MAVEN_REPO_LOCAL`, `GRADLE_USER_HOME`, user caches |
| [JavaScript](../languages/javascript/rules.lua) | `slp` | `slp/index.js` | `node_modules`, `NODE_PATH`, user directories, Unix paths |
| [Jiyu](../languages/jiyu/rules.lua) | `slp.jiyu` | `slp.jiyu` | Configured |
| [Julia](../languages/julia/rules.lua) | `Slp` | `Slp/src/Slp.jl` | `JULIA_LOAD_PATH`, user directories, `JULIA_DEPOT_PATH` |
| [Kotlin](../languages/kotlin/rules.lua) | `slp.Lib` | `slp/Lib.kt` | `CLASSPATH`, `KOTLIN_HOME`, `MAVEN_REPO_LOCAL`, `GRADLE_USER_HOME`, user caches |
| [LilyPond](../languages/lilypond/rules.lua) | `slp.ily` | `slp.ily` | `LILYPOND_DATADIR`, Unix paths |
| [Liquid](../languages/liquid/rules.lua) | `slp` | `snippets/slp.liquid` | `snippets` |
| [Lobster](../languages/lobster/rules.lua) | `slp` | `slp.lobster` | `modules`, Unix paths |
| [Lua](../languages/lua/rules.lua) | `slp.io` | `slp/io/init.lua` | `LUA_PATH_5_x`, `LUA_PATH`, Unix paths, LuaRocks |
| [Makefile](../languages/make/rules.lua) | `slp.mk` | `slp.mk` | Unix include paths |
| [Meson](../languages/meson/rules.lua) | `slp` | `slp/meson.build` | `subprojects`, wrap directories |
| [MiniScript](../languages/miniscript/rules.lua) | `slp` | `slp.ms` | `lib`, `MS_IMPORT_PATH` |
| [MoonScript](../languages/moon/rules.lua) | `slp.io` | `slp/io.moon` | LuaRocks |
| [Nelua](../languages/nelua/rules.lua) | `slp.io` | `slp/io.nelua` | `NELUA_PATH`, Unix paths, LuaRocks |
| [Nginx](../languages/nginx/rules.lua) | `conf/slp.conf` | `conf/slp.conf` | Configured |
| [Nim](../languages/nim/rules.lua) | `slp/io` | `slp/io.nim` | `NIM_LIB_PREFIX`, Unix paths, `NIMBLE_DIR`, Nimble packages |
| [Nix](../languages/nix/rules.lua) | `slp/lib` | `slp/lib/default.nix` | `NIX_PATH` |
| [Objective-C](../languages/objc/rules.lua) | `slp.h` | `slp.h` | `CPATH`, `OBJC_INCLUDE_PATH`, `INCLUDE`, `MINGW_PREFIX`, `SDKROOT`, Unix paths, `VCPKG_ROOT`, `VCPKG_DEFAULT_TRIPLET`, project triplets |
| [Odin](../languages/odin/rules.lua) | `core:slp` | `core/slp/lib.odin` | `ODIN_ROOT` |
| [OpenSCAD](../languages/openscad/rules.lua) | `slp.scad` | `slp.scad` | `OPENSCADPATH`, user directories, Unix paths |
| [PHP](../languages/php/rules.lua) | `Slp\IO\Lib` | `Slp/IO/src/Lib.php` | Composer vendor directory, `COMPOSER_VENDOR_DIR`, `COMPOSER_HOME`, user directories, Unix paths |
| [PICO-8](../languages/pico8/rules.lua) | `slp.lua` | `slp.lua` | Configured |
| [PKGBUILD](../languages/pkgbuild/rules.lua) | `slp.sh` | `slp.sh` | `PATH` for bare `.sh`, `.bash`, `.zsh` and `.ksh` filenames |
| [Pascal](../languages/pascal/rules.lua) | `Slp` | `slp.pas` | `FPCDIR`, Unix source packages |
| [Perl](../languages/perl/rules.lua) | `Slp::IO` | `Slp/IO.pm` | `PERL5LIB`, `PERLLIB`, Unix paths, local and user libraries |
| [PostgreSQL](../languages/psql/rules.lua) | `slp.sql` | `slp.sql` | Configured |
| [PowerShell](../languages/powershell/rules.lua) | `Slp` | `Slp/Slp.psm1` | `PSModulePath` |
| [Python](../languages/python/rules.lua) | `slp.io` | `slp/io/__init__.pyi` | `.venv`, `venv`, `PYTHONPATH`, `VIRTUAL_ENV`, `CONDA_PREFIX`, user directories, Unix paths |
| [R](../languages/r/rules.lua) | `slp.R` | `slp.R` | `R_LIBS`, `R_LIBS_USER`, `R_LIBS_SITE`, `renv/library` |
| [RISC-V Assembly](../languages/assembly_riscv/rules.lua) | `slp.inc` | `slp.inc` | Configured |
| [ReScript](../languages/rescript/rules.lua) | `Slp` | `src/Slp.res` | `node_modules` |
| [Ring](../languages/ring/rules.lua) | `slp.ring` | `slp.ring` | [Ring library paths](https://ring-lang.github.io/doc1.28/programstructure.html), `ring/bin` on `PATH` |
| [Rivet](../languages/rivet/rules.lua) | `slp.io` | `slp/io.ri` | Configured |
| [Ruby](../languages/ruby/rules.lua) | `slp/io` | `slp/io.rb` | `RUBYLIB`, Unix paths, `BUNDLE_PATH`, `GEM_HOME`, `GEM_PATH`, bundled gems |
| [Rust](../languages/rust/rules.lua) | `slp::io::Reader` | `slp/io/mod.rs` | `vendor`, `CARGO_HOME`, `RUST_SRC_PATH` |
| [SSH config](../languages/ssh_config/rules.lua) | `config.d/slp` | `config.d/slp` | Configured |
| [Sass](../languages/sass/rules.lua) | `slp/io` | `slp/_io.scss` | `SASS_PATH`, `node_modules` |
| [Scala](../languages/scala/rules.lua) | `slp.Lib` | `slp/Lib.scala` | `CLASSPATH`, `SCALA_HOME`, `MAVEN_REPO_LOCAL`, `GRADLE_USER_HOME`, user caches |
| [Shell script](../languages/sh/rules.lua) | `slp.sh` | `slp.sh` | `PATH` for bare `.sh`, `.bash`, `.zsh` and `.ksh` filenames |
| [Starlark](../languages/starlark/rules.lua) | `@slp//lib:io.bzl` | `slp/lib/io.bzl` | `external` |
| [Swift](../languages/swift/rules.lua) | `Slp` | `Sources/Slp/Lib.swift` | `.build/checkouts`, `SDKROOT`, `SWIFT_ROOT` |
| [Tau](../languages/tau/rules.lua) | `slp/io` | `slp/io.tau` | Configured |
| [Tcl](../languages/tcl/rules.lua) | `slp.tcl` | `slp.tcl` | `TCL_LIBRARY` |
| [TeX](../languages/tex/rules.lua) | `slp` | `slp.tex` | `TEXINPUTS`, `TEXMFHOME`, `texmf` |
| [Teal](../languages/teal/rules.lua) | `slp.io` | `slp/io.d.tl` | `LUA_PATH_5_x`, `TL_PATH`, `LUA_PATH`, Unix paths, LuaRocks |
| [TypeScript](../languages/typescript/rules.lua) | `slp` | `slp/index.d.ts` | `node_modules`, `NODE_PATH`, user directories, Unix paths |
| [Typst](../languages/typst/rules.lua) | `slp.typ` | `slp.typ` | `TYPST_PACKAGE_PATH`, `TYPST_PACKAGE_CACHE_PATH`, user caches |
| [Umka](../languages/umka/rules.lua) | `slp.um` | `slp.um` | Configured |
| [Uxntal](../languages/tal/rules.lua) | `slp.tal` | `slp.tal` | Configured |
| [V](../languages/v/rules.lua) | `slp.io` | `slp/io/lib.v` | `VEXE`, Unix paths, `VMODULES`, `VROOT`, user directories |
| [Wren](../languages/wren/rules.lua) | `slp/io` | `slp/io.wren` | Configured |
| [Zig](../languages/zig/rules.lua) | `slp` | `slp/src/root.zig` | `ZIG_LIB_DIR`, Unix paths, `zig-pkg`, local packages |
| [innosetup](../languages/iss/rules.lua) | `slp.iss` | `slp.iss` | [`INCLUDE`](https://jrsoftware.org/inno-setup/documentation/topic_include.htm) |
| [x86 Assembly](../languages/assembly_x86/rules.lua) | `slp.inc` | `slp.inc` | Configured |

## How to handle other layouts

- **SDK versions.** C, C++ and Objective-C also check immediate subdirectories
  of each include root. Python, CMake, Ruby and Perl have rules for common
  versioned installation folders. To select a particular version, list its
  directory first in `import_paths`.
- **Package entry points.** JavaScript and TypeScript read small local
  [package manifests](https://nodejs.org/api/packages.html#package-entry-points).
  They recognize root exports, exact subpath exports, `main`, `module`,
  `types` and `typings`. They also try index files. TypeScript can find
  `@types` packages. For wildcard exports, generated code or a custom
  loader, use an explicit source tree or [interface stubs](libraries.md).
- **Namespaces.** Alongside PSR-4, PHP tries literal includes, namespace
  paths and common vendor/package/`src` layouts.
  Java and related languages can resolve a member through its containing
  class and a wildcard through a source directory.
- **Language paths.** [Lua templates](https://www.lua.org/manual/5.4/manual.html#pdf-package.path)
  contribute the directory before a `?` path component. SLP tries its own
  module and index filenames there. [Sass partials](https://sass-lang.com/documentation/at-rules/use/#partials)
  and [Dart package URIs](https://dart.dev/tools/pub/package-layout) use their
  own filename rules. A Starlark label such as `@slp//lib:io.bzl` assumes a
  root containing the repository directory `slp`.
- **Source availability.** SLP needs readable files. For a dependency
  distributed as bytecode, a native binary or an unsupported archive,
  configure a directory containing the extracted source in the
  expected layout. SLP does not solve version constraints. Dynamic imports,
  wildcard filesystem patterns and arbitrary expressions are outside the
  literal search.

See [writing search policies](rules.md#installed-library-search) for callback
contracts, traversal limits and examples. [Installed library records](database.md#installed-library-records)
explains cache reuse and how installed declarations stay out of project renames.
