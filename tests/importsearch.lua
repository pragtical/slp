---Exercise installed library and package resolution with local directory
---trees.

local core = require "core"
local common = require "core.common"
local test = require "core.test"
local External = require "plugins.slp.libraries.external"
local Languages = require "plugins.slp.protocol.languages"
local Scanner = require "plugins.slp.scanners.scanner"

-- Use real syntax so that the test also catches mismatches between import
-- extraction, inherited dialect policies and the worker's filename mapping.
local examples = {
  angelscript = { '#include "slp.as"', "slp.as" },
  assembly_riscv = { '.include "slp.inc"', "slp.inc" },
  assembly_x86 = { '%include "slp.inc"', "slp.inc" },
  autohotkey_v1 = { "#Include <Slp>", "Lib/Slp.ahk" },
  awk = { '@include "slp.awk"', "slp.awk" },
  batch = { "call slp.cmd", "slp.cmd" },
  bend = { "import slp/io", "slp/io.bend" },
  blade = { "import slp", "slp.b" },
  buzz = { 'import "buzz:slp";', "slp.buzz" },
  c = { "#include <slp.h>", "slp.h" },
  c3 = { "import slp::io;", "slp/io.c3" },
  caddyfile = { "import slp.conf", "slp.conf" },
  carbon = { 'import Core library "slp";', "slp.carbon" },
  clojure = { "(require '[slp.io-lib :as io])", "slp/io_lib.clj" },
  cmake = { "include(SlpIO)", "SlpIO.cmake" },
  cpp = { "#include <slp.hpp>", "slp.hpp" },
  csharp = { "using Slp.IO;", "Slp/IO/Lib.cs" },
  css = { '@import url("slp.css");', "slp.css" },
  cue = { 'import "slp.dev/io"', "slp.dev/io/lib.cue" },
  d = { "import slp.io;", "slp/io/package.d" },
  dart = { "import 'package:slp/io.dart';", "slp/lib/io.dart" },
  edp = { 'include "slp.idp"', "slp.idp" },
  elixir = { "alias Slp.FileTools", "lib/slp/file_tools.ex" },
  elm = { "import Slp.IO exposing (write)", "src/Slp/IO.elm" },
  erlang = { '-include_lib("slp/include/io.hrl").', "slp/include/io.hrl" },
  fennel = { "(local slp (require :slp.io))", "slp/io.fnl" },
  fortran = { "include 'slp.inc'", "slp.inc" },
  gdscript = { 'const Lib = preload("res://slp/io.gd")', "slp/io.gd" },
  glsl = { '#include "slp.glsl"', "slp.glsl" },
  go = { 'import "slp.dev/io"', "slp.dev/io/lib.go" },
  gravity = { '#include "slp.gravity"', "slp.gravity" },
  groovy = { "import slp.Lib", "slp/Lib.groovy" },
  hare = { "use slp::io;", "slp/io/lib.ha" },
  haxe = { "import slp.Lib;", "slp/Lib.hx" },
  haxe_args = { "tools/slp.hxml", "tools/slp.hxml" },
  hlsl = { '#include "slp.hlsli"', "slp.hlsli" },
  hs = { "import qualified Slp.IO as Lib", "Slp/IO.hs" },
  iss = { '#include "slp.iss"', "slp.iss" },
  java = { "import static slp.Lib.read;", "slp/Lib.java" },
  javascript = { "const lib = require('slp')", "slp/index.js" },
  jiyu = { '#include "slp.jiyu"', "slp.jiyu" },
  julia = { "using Slp: read", "Slp/src/Slp.jl" },
  kotlin = { "import slp.Lib", "slp/Lib.kt" },
  lilypond = { '\\include "slp.ily"', "slp.ily" },
  liquid = { "{% render 'slp' %}", "snippets/slp.liquid" },
  lobster = { "import slp", "slp.lobster" },
  lua = { 'local lib = require "slp.io"', "slp/io/init.lua" },
  make = { "include slp.mk", "slp.mk" },
  meson = { "subdir('slp')", "slp/meson.build" },
  miniscript = { 'import "slp"', "slp.ms" },
  moon = { 'import read from require "slp.io"', "slp/io.moon" },
  nelua = { 'local lib = require "slp.io"', "slp/io.nelua" },
  nginx = { "include conf/slp.conf;", "conf/slp.conf" },
  nim = { "import slp/io", "slp/io.nim" },
  nix = { "import <slp/lib>", "slp/lib/default.nix" },
  objc = { '#import "slp.h"', "slp.h" },
  odin = { 'import "core:slp"', "core/slp/lib.odin" },
  openscad = { "use <slp.scad>", "slp.scad" },
  pascal = { "uses Slp, SysUtils;", "slp.pas" },
  perl = { "use Slp::IO;", "Slp/IO.pm" },
  php = { "<?php\nuse Slp\\IO\\Lib;", "Slp/IO/src/Lib.php" },
  pico8 = { "#include slp.lua", "slp.lua" },
  pkgbuild = { "source slp.sh", "slp.sh" },
  powershell = { "Import-Module Slp", "Slp/Slp.psm1" },
  psql = { "\\ir slp.sql", "slp.sql" },
  python = { "from slp.io import read", "slp/io/__init__.pyi" },
  r = { 'source("slp.R")', "slp.R" },
  rescript = { "open Slp", "src/Slp.res" },
  ring = { 'load "slp.ring"', "slp.ring" },
  rivet = { "import slp.io;", "slp/io.ri" },
  ruby = { "require 'slp/io'", "slp/io.rb" },
  rust = { "use slp::io::Reader;", "slp/io/mod.rs" },
  sass = { '@use "slp/io";', "slp/_io.scss" },
  scala = { "import slp.Lib", "slp/Lib.scala" },
  sh = { '. "slp.sh"', "slp.sh" },
  ssh_config = { "Include config.d/slp", "config.d/slp" },
  starlark = { 'load("@slp//lib:io.bzl", "read")', "slp/lib/io.bzl" },
  swift = { "import Slp", "Sources/Slp/Lib.swift" },
  tal = { "~slp.tal", "slp.tal" },
  tau = { 'mod = import("slp/io")', "slp/io.tau" },
  tcl = { "source slp.tcl", "slp.tcl" },
  teal = { 'local lib = require "slp.io"', "slp/io.d.tl" },
  tex = { "\\input{slp}", "slp.tex" },
  typescript = { 'import {read} from "slp"', "slp/index.d.ts" },
  typst = { '#import "slp.typ": read', "slp.typ" },
  umka = { 'import "slp.um"', "slp.um" },
  v = { "import slp.io", "slp/io/lib.v" },
  wren = { 'import "slp/io" for Read', "slp/io.wren" },
  zig = { 'const lib = @import("slp");', "slp/src/root.zig" },
}

---Create an installed-source fixture under the temporary search root.
---@param ctx table
---@param name string
---@param text? string
local function write(ctx, name, text)
  local path = ctx.root .. PATHSEP .. name:gsub("/", PATHSEP)
  if not system.get_file_info(common.dirname(path)) then
    assert(common.mkdirp(common.dirname(path)))
  end
  local file = assert(io.open(path, "wb"))
  file:write(text or "")
  file:close()
  return path
end

---Create a resolver for the test package and its isolated search paths.
---@param ctx table
---@param language string
local function search(ctx, language)
  return External.new({
    language = language,
    roots = {},
    search = { paths = { ctx.root }, platform = PLATFORM },
  }, function() return true end)
end

test.describe("Installed package layouts", function()
  test.before_each(function(ctx) ctx.root = core.temp_filename("-source") end)
  test.after_each(function(ctx)
    if system.get_file_info(ctx.root) then common.rm(ctx.root, true) end
  end)

  test.test(
    "keeps personal interfaces and project sources ahead of SDKs",
    function(ctx)
      local header = write(ctx, "tools/io/api.vh")
      write(ctx, "tools/io/ignored.v")
      local resolver = search(ctx, "V")
      resolver:provide("tools.io", "bundled")
      local entry, group = resolver:resolve("tools.io")
      test.equal(entry.path, header)
      test.equal(#group, 1)
      resolver:provide("custom/tools/io/api.v", "user")
      test.ok(not resolver:resolve("tools.io"))
      local py = search(ctx, "Python")
      local target = write(ctx, "demo.pyi")
      write(ctx, "demo.py")
      py:provide("demo", "bundled")
      test.equal(py:resolve("demo").path, target)
      py:provide("project/demo.py")
      test.ok(not py:resolve("demo"))
    end
  )

  test.test(
    "resolves root-specific Composer PSR-4 paths without PHP",
    function(ctx)
      write(ctx, "composer.json", [[{"config":{"vendor-dir":"deps"}}]])
      write(
        ctx,
        "deps/composer/installed.json",
        [[{"packages":[
      {"name":"acme/library","autoload":{"psr-4":{
        "Another\\":["wrong","source"],"Another\\More\\":"specific/",
        "Outside\\":"../../.."
      }}}
    ]}]]
      )
      local nested = write(ctx, "deps/acme/library/specific/Thing.php")
      write(ctx, "deps/acme/library/source/More/Thing.php")
      local normal = write(ctx, "deps/acme/library/source/Item.php")
      write(ctx, "Private.php")
      local resolver = search(ctx, "PHP")
      test.equal(
        resolver:resolve("Another\\More\\Thing", nil, ctx.root).path,
        nested
      )
      test.equal(resolver:resolve("Another\\Item", nil, ctx.root).path, normal)
      test.ok(not resolver:resolve("Outside\\Private", nil, ctx.root))
      local other = write(ctx, "other/vendor/acme/lib/src/Log.php")
      test.equal(
        resolver:resolve("Acme\\Lib\\Log", nil, ctx.root .. PATHSEP .. "other").path,
        other
      )
    end
  )

  test.test(
    "reads npm package entry points and local Python environments",
    function(ctx)
      write(
        ctx,
        "node_modules/@slp/pkg/package.json",
        [[{"types":"./types/api.d.ts","main":"api.js",
          "exports":{"./extra":{"types":"./types/extra.d.ts","import":"./lib/extra.mjs"}}}]]
      )
      local dts = write(ctx, "node_modules/@slp/pkg/types/api.d.ts")
      local js = write(ctx, "node_modules/@slp/pkg/api.js")
      local extra = write(ctx, "node_modules/@slp/pkg/lib/extra.mjs")
      local types = write(ctx, "node_modules/@slp/pkg/types/extra.d.ts")
      test.equal(
        search(ctx, "JavaScript"):resolve("@slp/pkg/extra", nil, ctx.root).path,
        extra
      )
      test.equal(
        search(ctx, "TypeScript"):resolve("@slp/pkg/extra", nil, ctx.root).path,
        types
      )
      test.equal(
        search(ctx, "TypeScript"):resolve("@slp/pkg", nil, ctx.root).path,
        dts
      )
      test.equal(
        search(ctx, "JavaScript"):resolve("@slp/pkg", nil, ctx.root).path,
        js
      )
      local py = write(ctx, ".venv/lib/python3.13/site-packages/slp/test.pyi")
      test.equal(
        search(ctx, "Python"):resolve("slp.test", nil, ctx.root).path,
        py
      )
      local win = write(ctx, "venv/Lib/site-packages/demo.py")
      test.equal(search(ctx, "Python"):resolve("demo", nil, ctx.root).path, win)
    end
  )

  ---Run the lookup with an isolated package cache.
  ---@param name string
  ---@param root string
  ---@param fn function
  local function with_cache(name, root, fn)
    local old = os.getenv(name)
    system.setenv(name, root)
    local ok, message = pcall(fn)
    system.setenv(name, old)
    if not ok then error(message) end
  end

  test.test(
    "resolves locked Cargo versions, renamed crates and vendored sources",
    function(ctx)
      local lock = [=[
version = 4
[[package]]
name = "slp-lib"
version = "1.2.0"
source = "registry+https://github.com/rust-lang/crates.io-index"
]=]
      write(ctx, "Cargo.lock", lock)
      write(
        ctx,
        "Cargo.toml",
        '[dependencies]\nslp = { package = "slp-lib", version = "1" }\n'
      )
      local dir = "registry/src/index.crates.io-01234567/slp-lib-"
      local lib = write(ctx, dir .. "1.2.0/src/lib.rs")
      write(ctx, dir .. "2.0.0/src/lib.rs")
      local other = write(ctx, dir .. "1.2.0/src/other.rs")
      with_cache("CARGO_HOME", ctx.root, function()
        local resolver = search(ctx, "Rust")
        local _, _, _, refs = Scanner.scan(
          "Rust",
          Scanner.lines([[
extern crate slp_lib as tools;
pub use slp_lib::Thing;
pub mod other;
]])
        )
        test.equal(refs[1].spec, "slp_lib")
        test.equal(refs[1].alias, "tools")
        test.equal(refs[2].spec, "slp_lib::Thing")
        test.equal(refs[3].spec, "other")
        local entry = resolver:resolve("slp_lib::Thing", nil, ctx.root)
        test.equal(entry.path, lib)
        test.equal(resolver:resolve("slp::Thing", nil, ctx.root).path, lib)
        test.equal(resolver:resolve("other", entry, ctx.root).path, other)
        local vendor = write(ctx, "vendor/slp-lib/src/lib.rs")
        test.equal(
          search(ctx, "Rust"):resolve("slp_lib::Thing", nil, ctx.root).path,
          vendor
        )
        write(ctx, "Cargo.lock", lock .. lock:gsub("1%.2%.0", "2.0.0"))
        test.ok(
          not search(ctx, "Rust"):resolve("slp_lib::Thing", nil, ctx.root)
        )
      end)
    end
  )

  test.test(
    "resolves Go modules by version and longest matching prefix",
    function(ctx)
      write(
        ctx,
        "go.mod",
        "module test\nrequire (\nexample.org/Slp v1.2.0\n)\n"
      )
      local go = write(ctx, "example.org/!slp@v1.2.0/io/main.go")
      write(ctx, "example.org/!slp@v1.3.0/io/main.go")
      with_cache("GOMODCACHE", ctx.root, function()
        local spec = "example.org/Slp/io"
        test.equal(search(ctx, "Go"):resolve(spec, nil, ctx.root).path, go)
        local local_dep = write(ctx, "vendor/example.org/Slp/io/main.go")
        test.equal(
          search(ctx, "Go"):resolve(spec, nil, ctx.root).path,
          local_dep
        )
      end)
    end
  )

  -- The third field selects a trusted cache root. Each fixture gets a fresh
  -- project with no configured search path, so only its actual layout works.
  local packages = {
    {
      "meson",
      "subprojects/slp-1.2/meson.build",
      nil,
      "subprojects/slp.wrap",
      "[wrap-file]\ndirectory = slp-1.2",
    },
    { "miniscript", "lib/slp.ms" },
    { "liquid", "snippets/slp.liquid" },
    { "ring", "bin/load/slp.ring" },
    { "sh", "slp.sh", "PATH" },
    { "pkgbuild", "slp.sh", "PATH" },
    { "nix", "slp/lib/default.nix", "NIX_PATH" },
    { "lobster", "modules/slp.lobster" },
    { "pascal", "packages/utility/src/slp.pp", "FPCDIR" },
    { "lua", "lua_modules/share/lua/5.4/slp/io/init.lua" },
    { "teal", "lua_modules/share/lua/5.3/slp/io.d.tl" },
    { "fennel", "lua_modules/share/lua/5.4/slp/io.fnl" },
    { "moon", "lua_modules/share/lua/5.2/slp/io.moon" },
    { "nelua", "lua_modules/share/lua/5.1/slp/io.nelua" },
    { "ruby", "vendor/bundle/ruby/3.3.0/gems/slp-1.4/lib/slp/io.rb" },
    { "nim", "pkgs2/slp-1.2.0-deadbeef/src/slp/io.nim", "NIMBLE_DIR" },
    { "elixir", "deps/other/lib/slp/file_tools.ex" },
    { "erlang", "_build/default/lib/slp/include/io.hrl" },
    { "swift", ".build/checkouts/package/Sources/Slp/Lib.swift" },
    {
      "dart",
      "deps/slp/lib/io.dart",
      nil,
      ".dart_tool/package_config.json",
      [[{"packages":[{"name":"slp","rootUri":"../deps/slp","packageUri":"lib/"}]}]],
    },
    { "perl", "local/lib/perl5/Slp/IO.pm" },
    { "c", "vcpkg_installed/x64-linux/include/slp.h" },
    { "cpp", "installed/x64-linux/include/slp.hpp", "VCPKG_ROOT" },
    { "objc", "vcpkg_installed/x64-linux/include/slp.h" },
    { "fortran", "build/dependencies/slp/include/slp.inc" },
    { "cmake", "cmake/Modules/SlpIO.cmake" },
    { "c3", "libs/slp.c3l/src/slp/io.c3i" },
    { "cue", "cue.mod/pkg/slp.dev/io/lib.cue" },
    {
      "haxe",
      ".haxelib/tools/1,2,3/src/slp/Lib.hx",
      nil,
      ".haxelib/tools/.current",
      "1.2.3",
      ".haxelib/tools/1,2,3/haxelib.json",
      [[{"classPath":"src/"}]],
    },
    {
      "haxe_args",
      ".haxelib/tools/1,2,3/tools/slp.hxml",
      nil,
      ".haxelib/tools/.current",
      "1.2.3",
    },
    {
      "hs",
      "packages/helpers/src/Slp/IO.hs",
      nil,
      "cabal.project",
      "packages: packages/*",
    },
    {
      "d",
      "packages/helper/1.0.0/helper/source/slp/io/package.di",
      "DUB_HOME",
      "dub.selections.json",
      [[{"versions":{"helper":"1.0.0"}}]],
    },
    {
      "elm",
      "0.19.1/packages/example/slp/1.0.0/src/Slp/IO.elm",
      "ELM_HOME",
      "elm.json",
      [[{"elm-version":"0.19.1","dependencies":{"direct":{"example/slp":"1.0.0"}}}]],
    },
    { "julia", "packages/Slp/tree/src/Slp.jl", "JULIA_DEPOT_PATH" },
    {
      "zig",
      "zig-pkg/slp-hash/src/root.zig",
      nil,
      "build.zig.zon",
      [[.{ .dependencies = .{ .slp = .{ .hash = "slp-hash" } } }]],
    },
    { "powershell", "Slp/1.10.0/Slp.psm1", "PSModulePath" },
    {
      "rescript",
      "node_modules/slp/src/Slp.resi",
      nil,
      "rescript.json",
      [[{"dependencies":["slp"]}]],
    },
    { "css", "node_modules/slp.css" },
    { "sass", "node_modules/slp/_io.scss" },
    { "tex", "texmf/tex/latex/slp/slp.tex" },
    { "starlark", "external/slp/lib/io.bzl" },
    {
      "csharp",
      "example/1.0.0/contentFiles/cs/net8.0/Slp/IO/Lib.cs",
      "NUGET_PACKAGES",
      "obj/project.assets.json",
      [[{"libraries":{"Example/1.0.0":{"type":"package","files":["contentFiles/cs/net8.0/Slp/IO/Lib.cs"]}}}]],
    },
    {
      "java",
      "org/acme/util/1.2/util-1.2-sources/slp/Lib.java",
      "MAVEN_REPO_LOCAL",
      "pom.xml",
      "<dependency><groupId>org.acme</groupId><artifactId>util</artifactId><version>1.2</version></dependency>",
    },
    {
      "clojure",
      "org/acme/util/1.2/util-1.2-sources/slp/io_lib.clj",
      "MAVEN_REPO_LOCAL",
      "deps.edn",
      '{:deps {org.acme/util {:mvn/version "1.2"}}}',
    },
    {
      "scala",
      "org/acme/util_2.13/1.2/util_2.13-1.2-sources/slp/Lib.scala",
      "MAVEN_REPO_LOCAL",
      "build.sbt",
      'scalaVersion := "2.13.5"\nlibraryDependencies += "org.acme" %% "util" % "1.2"',
    },
    {
      "groovy",
      "caches/modules-2/files-2.1/org.acme/util/1.2/abcd/util-1.2-sources/slp/Lib.groovy",
      "GRADLE_USER_HOME",
      "build.gradle",
      "implementation 'org.acme:util:1.2'",
    },
    {
      "kotlin",
      "caches/modules-2/files-2.1/org.acme/util/1.2/abcd/util-1.2-sources/slp/Lib.kt",
      "GRADLE_USER_HOME",
      "build.gradle.kts",
      'implementation("org.acme:util:1.2")',
    },
  }

  ---@param ctx table
  ---@param id string
  ---@param text? string
  local function dependency(ctx, id, text)
    local language = assert(Languages.resolve(id))
    local _, _, _, imports =
      Scanner.scan(language, Scanner.lines(text or examples[id][1]))
    local resolver = search(ctx, language)
    resolver.roots = {}
    return resolver:resolve(assert(imports[1], id).spec, nil, ctx.root)
  end

  for _, case in ipairs(packages) do
    test.test("finds package dependencies for " .. case[1], function(ctx)
      local expected = write(ctx, case[2])
      if case[4] then write(ctx, case[4], case[5]) end
      if case[6] then write(ctx, case[6], case[7]) end
      ---Compare the detected dependency with its installed path.
      local function check()
        local found = assert(dependency(ctx, case[1]), case[2])
        test.equal(found.path, expected)
      end
      if case[3] then
        with_cache(case[3], ctx.root, check)
      else
        check()
      end
    end)
  end

  test.test("uses only the locked or selected source tree", function(ctx)
    write(ctx, "Gemfile.lock", "GEM\n  specs:\n    slp (1.0.2)\n")
    write(ctx, "gems/slp-1.0.1/lib/slp/io.rb")
    with_cache("GEM_HOME", ctx.root, function()
      test.is_nil(dependency(ctx, "ruby"))
      local path = write(ctx, "gems/slp-1.0.2/lib/slp/io.rb")
      test.equal(dependency(ctx, "ruby").path, path)
    end)
    write(ctx, "packages/Slp/first/src/Slp.jl")
    local path = write(ctx, "packages/Slp/second/src/Slp.jl")
    with_cache("JULIA_DEPOT_PATH", ctx.root, function()
      test.is_nil(dependency(ctx, "julia"))
      write(ctx, "Manifest.toml", '[[deps.Slp]]\nversion = "1.0.0"')
      write(ctx, "packages/Slp/second/Project.toml", 'version = "1.0.0"')
      test.equal(dependency(ctx, "julia").path, path)
    end)
    with_cache("PSModulePath", ctx.root, function()
      write(ctx, "Slp/1.9/Slp.psm1")
      local newest = write(ctx, "Slp/1.10/Slp.psm1")
      test.equal(dependency(ctx, "powershell").path, newest)
    end)
  end)

  test.test(
    "limits file URIs and metadata paths to authorized trees",
    function(ctx)
      local base = ctx.root:gsub("\\", "/")
      if PLATFORM == "Windows" then base = "/" .. base end
      local path = write(ctx, "cache/hosted/pub.dev/slp-1.2.0/lib/io.dart")
      with_cache("PUB_CACHE", ctx.root .. PATHSEP .. "cache", function()
        ---@param uri string
        local function resolve(uri)
          write(
            ctx,
            ".dart_tool/package_config.json",
            string.format(
              [[{"packages":[{"name":"slp","rootUri":"%s","packageUri":"lib/"}]}]],
              uri
            )
          )
          return dependency(ctx, "dart")
        end
        test.equal(
          resolve("file://" .. base .. "/cache/hosted/pub.dev/slp-1.2.0").path,
          path
        )
        test.is_nil(
          resolve(
            "file://" .. base .. "/cache/../cache/hosted/pub.dev/slp-1.2.0"
          )
        )
        test.is_nil(resolve("../../outside"))
      end)
      write(
        ctx,
        ".dart_tool/package_config.json",
        '{"packages":[1, null, {"name":3}]}'
      )
      test.is_nil(dependency(ctx, "dart"))
      write(
        ctx,
        "build.zig.zon",
        '.{.dependencies=.{.slp=.{.path="../outside"}}}'
      )
      test.is_nil(dependency(ctx, "zig"))
    end
  )

  test.test("supports package URLs and manifest entry points", function(ctx)
    local style = write(ctx, "node_modules/slp/styles/index.scss")
    write(
      ctx,
      "node_modules/slp/package.json",
      [[{"exports":{".":{"sass":"./styles/index.scss"}}}]]
    )
    test.equal(dependency(ctx, "sass", '@use "pkg:slp";').path, style)
    local target = write(ctx, "preview/slp/1.0.0/src/main.typ")
    write(
      ctx,
      "preview/slp/1.0.0/typst.toml",
      '[package]\nentrypoint = "src/main.typ"'
    )
    with_cache(
      "TYPST_PACKAGE_PATH",
      ctx.root,
      function()
        test.equal(
          dependency(ctx, "typst", '#import "@preview/slp:1.0.0": *').path,
          target
        )
      end
    )
    local lib = write(ctx, "renv/library/R-4.3/linux/slp/R/lib.R")
    test.equal(dependency(ctx, "r", "library(slp)").path, lib)
  end)

  test.test(
    "reads modular SDK sources with a sliding window and rejects corrupt data",
    function(ctx)
      local archive = require "plugins.slp.libraries.archive"
      -- Raw DEFLATE with dynamic codes, crossing a 32 KiB window.
      local packed = "edc8bb0d80201400c09e29de1e8ee104482c4cfc45a032ee6ee1103677e59d7d"
        .. "5a971265cdb5c6d8ae396f71a788f3fb656f518ebeb7c139e79c73ce39e79c73"
        .. "ce39e79c73ce39e79c73ce39e79c73ce39e79c73ce39e79c73ce39e79c73ce39"
        .. "e79c73ce39e79c73ce39e79c73ce39e79c73ce39e79c73ce39e79c73ce39e79c"
        .. "73ce39e79c73ce39e79c73ce39e79c73ce39e79c73ce39e79c73ce39e79c73ce"
        .. "39e79c73ce39e79c73ce39e79c73ce39e79c73ce39e79c73ce39e79c73ce39e7"
        .. "9c73ce39e79c73eed77bd20b"
      ---Write a fixed-width little-endian number into the archive fixture.
      ---@param value integer
      ---@param bytes integer
      local function number(value, bytes)
        local result = ""
        for _ = 1, bytes do
          result = result .. string.char(value % 256)
          value = math.floor(value / 256)
        end
        return result
      end
      local name = "java.base/slp/Lib.java"
      local data = packed:gsub(
        "%x%x",
        function(pair) return string.char(tonumber(pair, 16)) end
      )
      local fields = number(20, 2)
        .. number(0, 2)
        .. number(8, 2)
        .. number(0, 4)
        .. number(1171157376, 4)
        .. number(#data, 4)
        .. number(60024, 4)
        .. number(#name, 2)
        .. number(0, 2)
      local header = "PK\3\4" .. fields .. name
      local index = "PK\1\2" .. number(20, 2) .. fields .. number(0, 14) .. name
      local footer = "PK\5\6"
        .. number(0, 4)
        .. number(1, 2)
        .. number(1, 2)
        .. number(#index, 4)
        .. number(#header + #data, 4)
        .. number(0, 2)
      local path = write(ctx, "lib/src.zip", header .. data .. index .. footer)
      with_cache("JAVA_HOME", ctx.root, function()
        local found = assert(dependency(ctx, "java"))
        test.equal(found.archive.path, path)
        local text = "public class Stream {\n"
          .. ("  public int count;\n"):rep(3000)
          .. "}\n"
        test.equal(archive.read(found.archive), text)
        found.archive.crc = 0
        test.is_nil(archive.read(found.archive))
        write(ctx, "lib/src.zip", "PK\3\4broken")
        test.is_nil(dependency(ctx, "java"))
      end)
    end
  )

  test.test(
    "finds Godot add-ons and ignores unrelated resource types",
    function(ctx)
      local target = write(ctx, "addons/tools/slp.gd")
      test.equal(
        dependency(
          ctx,
          "gdscript",
          'const Lib = preload("res://addons/tools/slp.gd")'
        ).path,
        target
      )
      write(ctx, "addons/tools/slp.tscn")
      local _, _, _, imports = Scanner.scan(
        Languages.resolve("gdscript"),
        Scanner.lines('const Lib = preload("res://addons/tools/slp.tscn")')
      )
      test.equal(#imports, 0)
    end
  )

  test.test("covers every package with import syntax", function()
    for _, language in ipairs(Languages.list()) do
      local rule = Languages.rules_for(language)
      if rule.imports and next(rule.imports) then
        assert(
          rule.import_search and examples[Languages.settings(language).rule],
          language
        )
      end
    end
  end)

  for id, example in pairs(examples) do
    test.test("finds installed sources for " .. id, function(ctx)
      local language = assert(Languages.resolve(id), id)
      local expected = write(ctx, example[2])
      local _, _, _, imports = Scanner.scan(language, Scanner.lines(example[1]))
      local spec = assert(imports[1], example[1]).spec
      local resolver = search(ctx, language)
      resolver:provide(spec, "bundled")
      local entry = assert(resolver:resolve(spec), spec)
      test.equal(entry.path, expected)
      resolver:provide("project/" .. example[2])
      test.ok(not resolver:resolve(spec))
    end)
  end

  test.test(
    "honors path lists, template paths and platform-specific probe results",
    function()
      ---Enumerate the package roots for a simulated platform and environment.
      ---@param id string
      ---@param platform string
      ---@param values table
      local function roots(id, platform, values)
        local paths = {}
        local rule = Languages.rules(Languages.resolve(id)).import_search
        rule.roots(
          function(path) paths[path] = true end,
          platform,
          function(key) return values[key] end
        )
        return paths
      end
      for _, case in ipairs {
        { "batch", "PATH", "Windows", "D:/Tools" },
        { "iss", "INCLUDE", "Windows", "D:/Shared" },
        { "edp", "FF_INCLUDEPATH", "Linux", "/opt/includes" },
        { "lilypond", "LILYPOND_DATADIR", "Linux", "/opt/share", "/ly" },
        { "miniscript", "MS_IMPORT_PATH", "Linux", "/opt/scripts" },
      } do
        local paths = roots(case[1], case[3], { [case[2]] = case[4] })
        test.ok(paths[case[4] .. (case[5] or "")], case[1])
      end
      local lua = roots(
        "lua",
        "Windows",
        { LUA_PATH = [[C:\Tools\?.lua;D:\SDK\?\init.lua;;]] }
      )
      test.ok(lua[ [[C:\Tools]] ] and lua[ [[D:\SDK]] ])
      local python = roots(
        "python",
        "Windows",
        { PYTHONPATH = [["C:\Program Files\pkg";D:\Tools]] }
      )
      test.ok(python[ [[C:\Program Files\pkg]] ] and python[ [[D:\Tools]] ])
      local node = roots("javascript", "Linux", { NODE_PATH = "/one:/two" })
      test.ok(node["/one"] and node["/two"])
      local go = Languages.rules("Go").import_search.probe
      local paths = go.parse("C:\\Go\r\nD:\\SDK;E:\\Tools\r\n", "Windows")
      test.equal(
        table.concat(paths, ","),
        [[C:\Go/src,D:\SDK/src,E:\Tools/src]]
      )
      local php = Languages.rules("PHP").import_search.probe
      test.equal(table.concat(php.parse(".:/a:/b", "Linux"), ","), "/a,/b")
      local rust = Languages.rules("Rust").import_search.probe
      test.equal(
        rust.parse("/cross\n")[1],
        "/cross/lib/rustlib/src/rust/library"
      )
      local odin = Languages.rules("Odin").import_search.probe
      test.equal(odin.parse("D:\\Odin\r\n")[1], [[D:\Odin]])
    end
  )

  test.test(
    "keeps the default literal policy usable without a package rule",
    function(ctx)
      local target = write(ctx, "slp.json")
      local resolver = search(ctx, "JSON")
      test.equal(resolver:resolve("slp.json").path, target)
      test.ok(not resolver:resolve("slp"))
    end
  )

  test.test("ignores comments and ordinary strings", function()
    for id, text in pairs {
      lua = [=[-- require "slp"]=],
      sh = "# source slp.sh",
      gdscript = "var line = \"preload('res://slp.gd')\"",
      css = '/* @import "slp.css"; */',
      javascript = [[const s = 'require("slp")']],
      elixir = "# alias Slp.FileTools",
      cmake = "# include(SlpIO)",
      powershell = 'Write-Host "Import-Module Slp"',
    } do
      local _, _, _, imports =
        Scanner.scan(Languages.resolve(id), Scanner.lines(text))
      assert(#imports == 0, id)
    end
  end)

  test.test(
    "supports R package source trees and grouped Java imports",
    function(ctx)
      write(ctx, "slp/R/compute.R")
      write(ctx, "slp/R/other.r")
      write(ctx, "slp/R/ignore.rds")
      write(ctx, "demo/lib/Slp.java")
      write(ctx, "demo/lib/Sibling.java")
      for language, text in pairs {
        R = "library(slp)",
        Java = "import demo.lib.*;",
      } do
        local _, _, _, imports = Scanner.scan(language, Scanner.lines(text))
        local _, group = search(ctx, language):resolve(imports[1].spec)
        test.equal(#group, 2)
      end
    end
  )

  test.test(
    "reads static package entries and confines relative dependencies",
    function(ctx)
      write(
        ctx,
        "slp/package.json",
        [[{"exports":{".":{"import":"./lib/main.mjs","types":"./api/main.d.ts"}}}]]
      )
      write(ctx, "slp/lib/main.mjs")
      write(ctx, "slp/api/main.d.ts")
      write(ctx, "slp/lib/other.js")
      write(ctx, "slp/shared.js")
      local js = search(ctx, "JavaScript")
      local entry = assert(js:resolve("slp"))
      test.equal(entry.name, "slp/lib/main.mjs")
      test.equal(js:resolve("./other", entry).name, "slp/lib/other.js")
      test.equal(js:resolve("../shared", entry).name, "slp/shared.js")
      test.ok(not js:resolve("../../../escape", entry))
      test.equal(
        search(ctx, "TypeScript"):resolve("slp").name,
        "slp/api/main.d.ts"
      )
      write(ctx, "hidden/package.json", [[{"main":"../slp/shared.js"}]])
      test.ok(not js:resolve("hidden"))
      write(ctx, "broken/package.json", "{")
      write(ctx, "broken/index.js")
      test.equal(js:resolve("broken").name, "broken/index.js")
      write(
        ctx,
        "large/package.json",
        string.rep(" ", 65537) .. [[{"main":"entry.js"}]]
      )
      write(ctx, "large/entry.js")
      test.ok(not js:resolve("large"))
      write(ctx, "@types/slp__tools/index.d.ts")
      test.equal(
        search(ctx, "TypeScript"):resolve("@slp/tools").name,
        "@types/slp__tools/index.d.ts"
      )
    end
  )

  test.test(
    "uses all eligible members and skips nested packages and tests",
    function(ctx)
      for _, name in ipairs {
        "a.go",
        "lib.go",
        "nested/sub.go",
        "a_test.go",
        "_ignored.go",
        "other.c",
      } do
        write(ctx, "slp/" .. name)
      end
      local first, group = search(ctx, "Go"):resolve("slp")
      test.equal(first.name, "slp/a.go")
      test.equal(#group, 2)
      test.equal(group[2].name, "slp/lib.go")
    end
  )
end)
