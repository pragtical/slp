---Check path completion ranges and escaping in host language syntax.

local core = require "core"
local test = require "core.test"
local Index = require "plugins.slp.index.symbols"
local PathIndex = require "plugins.slp.completion.pathindex"
local Paths = require "plugins.slp.completion.paths"

-- The caret is at the end of each unfinished operand.
local samples = {
  assembly_riscv = '.include "lib/mo',
  assembly_x86 = '%include "lib/mo',
  autohotkey_v1 = "#Include lib/mo",
  awk = '@include "lib/mo',
  batch = "@CALL lib/mo",
  caddyfile = "import lib/mo",
  clojure = '(load-file "lib/mo',
  cmake = "INCLUDE(lib/mo",
  css = '@import "lib/mo',
  d = 'auto data = import("lib/mo',
  dart = "import 'lib/mo",
  edp = 'include "lib/mo',
  elixir = 'Code.require_file("lib/mo',
  erlang = '-include("lib/mo',
  gdscript = 'const M = preload("res://lib/mo',
  gravity = '#include "lib/mo',
  javascript = 'import { load } from "./lib/mo',
  julia = 'include("lib/mo',
  lilypond = '\\include "lib/mo',
  lua = 'dofile "lib/mo',
  make = "-include lib/mo",
  meson = "files('lib/mo",
  nginx = "include lib/mo",
  nim = 'include "lib/mo',
  nix = "import ./lib/mo",
  odin = 'foreign import util "lib/mo',
  perl = 'require "lib/mo',
  php = "include_once('lib/mo",
  pico8 = "#include lib/mo",
  pkgbuild = "source lib/mo",
  powershell = ". lib/mo",
  psql = "\\ir lib/mo",
  r = 'source("lib/mo',
  ring = 'load "lib/mo',
  ruby = 'require_relative "lib/mo',
  rust = 'const S: &str = include_str!("lib/mo',
  sass = '@use "lib/mo',
  sh = ". lib/mo",
  ssh_config = "Include lib/mo",
  tal = "~lib/mo",
  tcl = "source {lib/mo",
  tex = "\\input{lib/mo",
  typescript = 'export * from "./lib/mo',
  typst = '#include "lib/mo',
  umka = 'import "lib/mo',
  v = "content := $embed_file('lib/mo",
  zig = 'const m = @import("lib/mo',
}

local modules = {
  fennel = { '(require "lib.mo', ".fnl" },
  liquid = { "{% render 'lib/mo", ".liquid", "snippets/lib/" },
  lua = { 'require("lib.mo', ".lua" },
  miniscript = { 'import "lib/mo', ".ms" },
  moon = { 'require "lib.mo', ".moon" },
  nelua = { 'require "lib.mo', ".nelua" },
  tau = { 'x = import("lib/mo', ".tau" },
  teal = { 'require "lib.mo', ".d.tl" },
  wren = { 'import "lib/mo', ".wren" },
}

---Identify the path provider and replacement span at the marked position.
---@param key string
---@param text string
local function context(key, text)
  local rules = require("plugins.slp.languages." .. key .. ".rules")
  local doc = { lines = { text .. "\n" } }
  return Paths.context(rules, doc, 1, #text + 1)
end

---Apply the package's path policy to a fixed list of directory entries.
---@param key string
---@param text string
---@param entries table
local function complete(key, text, entries)
  local first, last, kind, groups = context(key, text)
  test.equal(kind, "file")
  test.equal(last, #text + 1)
  local partial = text:sub(first)
  local items = {}
  Paths.complete(items, partial, groups.paths, {
    directory = groups.paths.directory,
    entries = entries,
  })
  return items, groups, partial
end

test.describe("Local import paths", function()
  for key, text in pairs(samples) do
    test.test("completes files in " .. key, function()
      local items, groups, partial =
        complete(key, text, { "more", "model/", "other" })
      local prefix = partial:sub(1, -3)
      test.ok(items[prefix .. "more"] and items[prefix .. "model/"])
      test.is_nil(items[prefix .. "other"])
      test.equal(groups.paths.directory:gsub("^%./", ""), "lib/")
    end)
  end

  for key, sample in pairs(modules) do
    test.test("formats module names in " .. key, function()
      local items, groups, partial =
        complete(key, sample[1], { "more" .. sample[2], "model/", "more.txt" })
      local prefix = partial:sub(1, -3)
      test.ok(items[prefix .. "more"])
      test.ok(items[prefix .. "model" .. prefix:sub(-1)])
      test.is_nil(items[prefix .. "more.txt"])
      test.is_nil(items[prefix .. "more" .. sample[2]])
      test.equal(groups.paths.directory, sample[3] or "lib/")
    end)
  end

  for key, language in pairs {
    lua = "Lua",
    moon = "MoonScript",
    nelua = "Nelua",
    teal = "Teal",
    fennel = "Fennel",
    wren = "Wren",
    tau = "Tau",
    miniscript = "MiniScript",
  } do
    test.test("updates project module names for " .. key, function()
      local rules = require("plugins.slp.languages." .. key .. ".rules")
      local sample = modules[key]
      local index = Index.new()
      ---@param relative string
      ---@param lang? string
      local function add(relative, lang)
        local path = core.projects[1].path
          .. PATHSEP
          .. relative:gsub("/", PATHSEP)
        index:replace(
          path,
          { language = lang or language, tags = {}, path = path }
        )
        return path
      end
      local source = add("scripts/main" .. sample[2])
      local target = add("data/lib/model" .. sample[2])
      local init = add("data/lib/init" .. sample[2])
      add("data/lib/mock.h", "C")
      ---@param text string
      local function lookup(text)
        local items, groups, partial = complete(key, text, {})
        PathIndex.complete_modules(
          items,
          index,
          source,
          1,
          partial,
          groups.paths,
          rules
        )
        return items
      end
      local prefix = sample[1]:sub(-6, -3)
      local name = prefix .. "model"
      local matches = lookup(sample[1])
      test.ok(matches[name])
      test.is_nil(matches[prefix .. "mock.h"])
      test.is_nil(lookup(sample[1]:sub(1, -7) .. "./lib/mo")["./lib/model"])
      local short = sample[1]:sub(1, -5)
      if rules.directory_modules then
        test.ok(lookup(short).lib)
        index:replace(init, nil)
        test.is_nil(lookup(short).lib)
      end
      local duplicate = add("other/lib/model" .. sample[2])
      index:replace(target, nil)
      test.ok(lookup(sample[1])[name])
      index:replace(duplicate, nil)
      test.is_nil(lookup(sample[1])[name])
    end)
  end

  test.test("filters files by the extension required for an import", function()
    for _, case in ipairs {
      { "buzz", 'import "lib/mo', "more.buzz" },
      { "haxe_args", "lib/mo", "more.hxml" },
    } do
      local items =
        complete(case[1], case[2], { "model/", case[3], "more.txt" })
      test.ok(items["lib/model/"] and items["lib/" .. case[3]])
      test.is_nil(items["lib/more.txt"])
    end
  end)

  test.test("requires a literal import operand in code", function()
    for _, case in ipairs {
      { "php", "// include 'lib/mo" },
      { "php", "echo \"require 'lib/mo" },
      { "php", '$require("lib/mo' },
      { "php", 'require "$dir/mo' },
      { "php", "require '/lib/mo" },
      { "php", "include 'https://site/mo" },
      { "php", "include 'app.php'; echo 'lib/mo" },
      { "javascript", "obj.require('lib" },
      { "javascript", "import 'package/lib/mo" },
      { "javascript", "import('node:fs" },
      { "lua", '-- require "lib.mo' },
      { "lua", 'obj:require "lib.mo' },
      { "css", "url(https://site/mo" },
      { "sh", "echo source lib/mo" },
      { "sh", 'source "$HOME/lib/mo' },
      { "ruby", 'require "gem/name' },
      { "buzz", 'import "pkg:log/mo' },
      { "odin", 'import "core:fmt' },
      { "haxe_args", "--help" },
      { "python", 'print("lib/mo' },
    } do
      test.is_nil(context(case[1], case[2]), case[2])
    end
  end)

  test.test("preserves native separators and delimited operands", function()
    for _, case in ipairs {
      { "batch", [[call lib\mo]], [[lib\model\]], [[lib\model\]] },
      { "powershell", [[. 'lib\mo]], [[lib\model\]], [[lib\model\']] },
      { "tex", [[\include{lib/mo]], "lib/model/", "lib/model/}" },
      { "css", "background: url(lib/mo", "lib/model/", "lib/model/" },
      { "javascript", "require('mo", "model/", "./model/'" },
      { "javascript", "import('mo", "model/", "./model/'" },
    } do
      local items, groups = complete(case[1], case[2], { "model/" })
      test.ok(items[case[3]], case[2])
      local inserted, _, more = groups.insert(case[3], items[case[3]].tag)
      test.equal(inserted, case[4])
      test.ok(more)
    end
  end)

  test.test(
    "finishes a directory-only call without a trailing slash",
    function()
      for key, text in pairs {
        cmake = 'add_subdirectory("lib/mo',
        meson = "subdir('lib/mo",
        odin = 'import tool "lib/mo',
      } do
        local items, groups = complete(key, text, { "model/", "more" })
        test.ok(items["lib/model"])
        test.is_nil(items["lib/more"])
        local _, _, more = groups.insert("lib/model", items["lib/model"].tag)
        test.ok(not more)
      end
    end
  )
end)
