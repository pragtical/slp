---Exercise shared scanner families and package-specific extraction policies.

local test = require "core.test"
local Scanner = require "plugins.slp.scanners.scanner"
local Languages = require "plugins.slp.protocol.languages"
local Locals = require "plugins.slp.analysis.locals"

---Tokenize a source string with optional reuse of an earlier line cache.
---@param language string
---@param source string
---@param cache? table
local function parse(language, source, cache)
  local lines = Scanner.lines(source)
  local tags, refs, locals = Scanner.scan(language, lines, cache)
  for _, group in ipairs { tags, refs, locals } do
    for _, tag in ipairs(group) do
      test.equal(
        lines[tag.line]:sub(tag.col, tag.col + #tag.name - 1),
        tag.name
      )
    end
  end
  local names = {}
  for _, tag in ipairs(tags) do
    names[tag.name] = tag
  end
  return names, refs, locals, tags
end

test.describe("Symbol rules", function()
  test.test(
    "separates destructors from constructors and other prefix expressions",
    function()
      for _, language in ipairs { "C++", "C#", "AngelScript", "D" } do
        local name = language == "D" and "this" or "Panel"
        local source = [[class Panel {
  %s() {}
  ~%s() {}
  int mask() { return ~readBits(); }
  // ~%s() {}
}
]]
        local names, _, _, tags =
          parse(language, source:format(name, name, name))
        test.equal(names[name].kind, "constructor", language)
        local finalizer = names["~" .. name]
        test.equal(finalizer.kind, "destructor", language)
        test.equal(finalizer.scope, "Panel", language)
        test.equal(finalizer.signature, "()", language)
        test.equal(finalizer.line, 3, language)
        test.equal(finalizer.col, 3, language)
        test.equal(finalizer.last, 3, language)
        test.equal(#tags, 4, language)
      end
    end
  )

  for _, language in ipairs { "C", "C++", "Objective-C" } do
    test.test(language .. " recognizes parenthesized function names", function()
      local names, refs = parse(
        language,
        [[
/// Create a table.
/// @param narr Initial array capacity.
LUA_API void  (lua_createtable) (lua_State *L, int narr, int nrec);
extern const char *(label) (int id);
int (increment)
  (int n) { return n + 1; }
typedef void *(*Allocator)(int n);
void (*notify)(int value);
struct Callbacks { int (*next)(void); };
// void (commented)(int n);
const char *text = "void (quoted)(int n);";
void use(void) { lua_createtable(L, 0, 1); }
]]
      )
      local prototype = names.lua_createtable
      test.equal(prototype.kind, "prototype")
      test.equal(prototype.col, 16)
      test.equal(prototype.typeref, "void")
      test.equal(prototype.signature, "(lua_State *L, int narr, int nrec)")
      test.equal(prototype.parameters[2].name, "narr")
      test.equal(
        prototype.parameters[2].documentation,
        "Initial array capacity."
      )
      test.equal(names.label.typeref, "char")
      test.equal(names.increment.kind, "function")
      test.equal(names.increment.signature, "(int n)")
      test.equal(names.Allocator.kind, "type")
      test.equal(names.notify.kind, "variable")
      test.equal(names.next.kind, "field")
      test.is_nil(names.void)
      test.is_nil(names.commented)
      test.is_nil(names.quoted)
      test.equal(#refs, 1)
      test.equal(refs[1].name, "lua_createtable")
    end)
  end

  test.test(
    "keeps source-local functions separate from header helpers and static methods",
    function()
      for language, path in pairs {
        C = "unit.c",
        ["C++"] = "unit.cpp",
        ["Objective-C"] = "unit.m",
      } do
        local lines = Scanner.lines([[
static void helper(int n);
static void helper(int value) {}
void publish(void) {}
]])
        local tags = Scanner.scan(language, lines, nil, nil, { path = path })
        test.equal(tags[1].access, "local")
        test.equal(tags[2].access, "local")
        test.is_nil(tags[3].access)
        local header =
          Scanner.scan(language, lines, nil, nil, { path = "unit.h" })
        test.is_nil(header[2].access)
      end
      local lines =
        Scanner.lines("class Api { public: static void helper(int n); };")
      local methods =
        Scanner.scan("C++", lines, nil, nil, { path = "unit.cpp" })
      test.equal(methods[2].access, "public")
    end
  )

  test.test("distinguishes C++ header units from exported imports", function()
    local lines = Scanner.lines([[
#include <stdio.h>
import <vector>;
export import "kit/item.hpp";
// import <comment>;
const char *s = "import <string>;";
]])
    local _, _, _, imports = Scanner.scan("C++", lines)
    test.equal(#imports, 3)
    test.equal(imports[1].spec, "stdio.h")
    test.ok(imports[1].forward)
    test.equal(imports[2].spec, "vector")
    test.not_ok(imports[2].forward)
    test.equal(imports[3].spec, "kit/item.hpp")
    test.ok(imports[3].forward)
    local _, _, _, plain = Scanner.scan("C", lines)
    test.equal(#plain, 1)
  end)

  test.test("keeps keyword spellings inside sigiled PHP identifiers", function()
    local names = parse(
      "PHP",
      [[<?php
      CLASS Details {
        public $class;
        public $return;
        public function show() {}
      }
    ]]
    )
    test.equal(names.Details.kind, "class")
    test.equal(names.class.kind, "property")
    test.equal(names["return"].scope, "Details")
    test.equal(names.show.kind, "method")
  end)

  test.test("CMake completes keywords only in an argument slot", function()
    local rules = Languages.rules("CMake")
    local values = {
      target_link_libraries = { "PUBLIC", "PRIVATE", "INTERFACE" },
      option = { "ON", "OFF" },
    }
    ---@param text string
    local function context(text)
      local lines = Scanner.lines(text)
      return rules.value_context(
        { lines = lines },
        #lines,
        #lines[#lines],
        values
      )
    end
    local key, args = context("TARGET_LINK_LIBRARIES(editor\n  PRI")
    test.equal(key, "target_link_libraries")
    test.equal(
      rules.value_signature(key, args, "PRI", values[key]).format("PRIVATE"),
      "target_link_libraries(editor\n  PRIVATE)"
    )
    test.equal(context('option(DEBUG "Build debug" OF'), "option")
    for _, input in ipairs({
      "target_link_libraries(PRI",
      "target_link_libraries(editor mylib",
      "target_link_libraries(editor ${PRI",
      "# target_link_libraries(editor PRI",
      'option(DEBUG "Build debug',
    }) do
      test.is_nil(context(input))
    end
  end)

  test.test(
    "keeps documentation and commented declarations out of source symbols",
    function()
      for _, spec in ipairs {
        {
          "Haxe",
          "/** Use pop to remove the final item. */",
          "// final invalid",
          "class Array {}",
        },
        {
          "C3",
          "<* fn void item(); *>",
          "// const invalid;",
          "struct Array {}",
        },
        {
          "Java",
          "/** class item {} */",
          "// class invalid {}",
          "class Array {}",
        },
      } do
        local names, refs = parse(spec[1], table.concat(spec, "\n", 2))
        test.ok(names.Array, spec[1])
        test.is_nil(names.item)
        test.is_nil(names.invalid)
        for _, ref in ipairs(refs) do
          test.not_equal(ref.name, "item")
        end
      end
    end
  )

  test.test(
    "C3 keeps module declarations, receivers, contract comments and macro prefixes",
    function()
      local names = parse(
        "C3",
        [[module std::collections::anylist;
alias AnyPredicate;
<*
  Get the first element.
  @require index < self.size
*>
fn any? AnyList.get_any(&self, sz index);
macro AnyList.first(&self, $Type);
macro fault @catch(#expr);
fn bool[<*>] mask(int count);
const int[] VALUES;
typedef AnyList;
]]
      )
      test.equal(names.anylist.scope, "std.collections")
      test.equal(names.AnyPredicate.kind, "alias")
      test.equal(names.get_any.scope, "std.collections.anylist.AnyList")
      test.equal(names.get_any.typeref, "any?")
      test.equal(names.get_any.signature, "(&self, sz index)")
      test.equal(names.get_any.line, 7)
      test.equal(names.first.scope, names.get_any.scope)
      test.ok(names["@catch"])
      test.equal(names.mask.typeref, "bool[<*>]")
      test.equal(names.VALUES.typeref, "int[]")
      test.equal(names.AnyList.kind, "typedef")
    end
  )

  test.test(
    "distinguishes legal function names from control words in typed languages",
    function()
      for _, example in ipairs {
        { "AngelScript", "void throw(const string &in message);" },
        { "C3", "fn void throw() {}" },
        { "GLSL", "void throw() {}" },
        { "Objective-C", "void throw(void);" },
      } do
        local names = parse(example[1], example[2])
        test.ok(names.throw and names.throw.signature, example[1])
      end
      for _, language in ipairs { "Java", "C#", "D", "Dart", "HLSL" } do
        local names, refs = parse(language, "void run() { throw(error); }")
        test.is_nil(names.throw)
        for _, ref in ipairs(refs) do
          test.not_equal(ref.name, "throw", language)
        end
      end
    end
  )

  test.test(
    "keeps Objective-C exception directives separate from ordinary calls",
    function()
      local _, refs = parse(
        "Objective-C",
        [[void run(void) {
  @try { @throw (error); }
  @catch (id exception) { throw(exception); }
}
]]
      )
      test.equal(#refs, 1)
      test.equal(refs[1].name, "throw")
      test.equal(refs[1].line, 3)
    end
  )

  for _, case in ipairs {
    {
      "Haxe",
      "class LogBook { static var Count:Int; static function RecordError() {} }",
    },
    {
      "Swift",
      "class LogBook { static var Count = 0; static func RecordError() {} }",
    },
    {
      "GDScript",
      "class_name LogBook\nstatic var Count = 0\nstatic func RecordError():\n    pass",
    },
  } do
    test.test(
      case[1] .. " retains names after multiple declaration keywords",
      function()
        local names = parse(case[1], case[2])
        test.equal(names.RecordError.kind, "method")
        test.equal(names.RecordError.scope, "LogBook")
        test.equal(names.Count.scope, "LogBook")
        for _, name in ipairs { "var", "function", "func" } do
          test.is_nil(names[name])
        end
      end
    )
  end

  test.test(
    "dispatches files without a highlighting syntax and shares headers",
    function()
      test.equal(Languages.detect { filename = "a.lua" }, "Lua")
      test.equal(Languages.detect { filename = "a.jsx" }, "JavaScript")
      test.equal(
        Languages.detect { filename = "a.php", slp_language = "CSS" },
        "CSS"
      )
      test.ok(Languages.matches("C", "api.h"))
      test.ok(Languages.matches("C++", "api.h"))
      test.not_ok(Languages.matches("C", "main.cpp"))
      test.is_nil(Languages.detect { filename = "unrelated.txt" })
    end
  )

  test.test(
    "separates declarations, assignments, calls, comments and literals",
    function()
      local names, refs, locals, tags = parse(
        "Lua",
        [=[
local lib = {}
local function square(x) return x * x end
function lib:open(a,
                  b)
  local temp = square(a)
  return temp + b
end
lib.close = function() end
-- function wrong() end
local label = { alt = "function" }
local data = [[
  function invalid() end
]]
]=]
      )
      test.equal(#tags, 4)
      test.equal(names.alt.scope, "label")
      test.equal(names.open.scope, "lib")
      test.equal(names.open.last, 7)
      test.equal(names.open.signature, "(a, b)")
      test.equal(names.close.kind, "method")
      test.equal(names.square.kind, "function")
      test.equal(#refs, 1)
      test.equal(refs[1].name, "square")
      local file = { buffer = true, tags = tags, locals = locals }
      local visible = Locals.visible(file, {}, 6, 3)
      test.ok(visible.a and visible.b and visible.temp and visible.lib)
      test.is_nil(Locals.visible(file, {}, 8, 1).temp)
    end
  )

  test.test(
    "indexes Lua table declarations once and keeps private bindings local",
    function()
      local names, _, locals, tags = parse(
        "Lua",
        [[
PublicAPI = { config = { port = 1234 } }
PublicAPI = {}
local PrivateAPI
PrivateAPI = {}
function PrivateAPI.open() end
function load() temporary = {} end
if PublicAPI == {} then end
]]
      )
      test.equal(names.PublicAPI.kind, "module")
      test.equal(names.PublicAPI.line, 1)
      test.equal(names.config.scope, "PublicAPI")
      test.equal(names.port.scope, "PublicAPI.config")
      test.equal(names.open.scope, "PrivateAPI")
      test.is_nil(names.temporary)
      test.is_nil(names.PrivateAPI)
      test.equal(locals[1].name, "PrivateAPI")
      test.equal(#tags, 5)
    end
  )

  test.test(
    "preserves LuaCATS declarations at block boundaries and end of file",
    function()
      local source = [=[
---@class A.Base
---@field public id string?
---A flag with `Markdown`.
---@field public ready boolean
---@field package internal integer
---@field private hidden? string
---@field protected name string # Name.
---@field [integer] A.Base

---@class (exact) api.Child : A.Base, Mix
---@field public callback fun(name: string, ...: any): A.Base
local Child = {}

local text = "---@class Bogus"
--[[
---@field public bogus string
]]
---@class api.Tail
---@field public last string
]=]
      local names, _, _, tags = parse("Lua", source)
      test.equal(names.Base.type_name, "A.Base")
      test.equal(names.Base.container, "A.Base")
      test.equal(names.id.typeref, "string?")
      test.equal(names.id.scope, "A.Base")
      test.equal(names.id.access, "public")
      test.equal(names.ready.documentation, "A flag with `Markdown`.")
      test.equal(names.internal.access, "package")
      test.equal(names.hidden.typeref, "string?")
      test.equal(names.name.access, "protected")
      test.equal(names.name.documentation, "Name.")
      test.equal(names.Child.inherits, "A.Base,Mix")
      test.equal(names.Child.type_name, "api.Child")
      test.ok(names.Child.extra.annotation.exact)
      test.equal(names.callback.signature, "(name: string, ...: any)")
      test.equal(names.callback.typeref, "A.Base")
      test.equal(names.last.scope, "api.Tail")
      test.is_nil(names.public)
      test.is_nil(names.integer)
      test.is_nil(names.Bogus)
      test.is_nil(names.bogus)
      test.equal(#tags, 10)
    end
  )

  test.test(
    "retains LuaCATS callable contracts, parameter help and declaration directives",
    function()
      local names, _, locals, tags = parse(
        "Lua",
        [=[
---@diagnostic disable-next-line: unused-local
local setup
---@class Service
local S={}
---Start the task.
---@version >5.2, JIT
---@deprecated Use launch instead.
---@async
---@nodiscard
---@see Service.launch
---@package
---@param target? table<string, Item[]> # Input map.
---@vararg string
---@return Result? output # Processed items.
---@return string? err
---@overload fun(): Result
function S:run(target, ...) end
---@private
function S:hidden() end
---@protected
function S:inherit() end
]=]
      )
      local main = tags[2]
      test.equal(main.name, "run")
      test.equal(main.access, "package")
      test.equal(
        main.signature,
        "(target?: table<string, Item[]>, ...: string)"
      )
      test.equal(main.typeref, "Result?")
      test.equal(main.parameters[1].typeref, "table<string, Item[]>")
      test.equal(main.parameters[1].documentation, "Input map.")
      test.equal(main.parameters[2].name, "...")
      for _, note in ipairs {
        "Start the task.",
        ">5.2, JIT",
        "Use launch instead.",
        "Asynchronous",
        "Use the return value",
        "Service.launch",
        "Processed items.",
      } do
        test.contains(main.documentation, note)
      end
      test.equal(main.extra.annotation.results[2], "string?")
      local overload = Languages.rules("Lua").overloads(main)[1]
      test.equal(overload.signature, "()")
      test.equal(overload.typeref, "Result")
      test.equal(tags[3].name, "hidden")
      test.equal(names.hidden.access, "private")
      test.equal(names.inherit.access, "protected")
      test.equal(locals[2].typeref, "table<string, Item[]>")
    end
  )

  test.test(
    "limits Lua comment lookups to type references and skips visibility, labels and prose",
    function()
      local at = Languages.rules("Lua").comment_types
      for _, text in ipairs {
        "---@field public item? api.Widget | nil # Label",
        "---@field protected [api.Widget] string",
        "---@class (exact) View: Parent, api.Widget",
        "---@generic T : api.Widget",
        "---@alias List<T> { children: table<integer,api.Widget[]> }",
        "---@overload fun(callback: fun(name: string): api.Widget)",
        "---@operator add(api.Widget): Result",
        "---@operator add(Value): api.Widget",
        "---@cast data +api.Widget",
        "--[=[@as api.Widget[]]=]",
        "---@return (string | api.Widget)[]",
        "---| api.Widget",
      } do
        local first = text:find("api.Widget", 1, true)
        local allowed, start, stop = at(text, first + 5)
        test.ok(allowed, text)
        test.equal(text:sub(start, stop - 1), "api.Widget")
      end
      for _, text in ipairs {
        "---@field public Widget string",
        "---@param x string Widget",
        "---@type { Widget: string }",
        "---@overload fun(Widget: number): integer",
        "---ordinary Widget",
        "---@diagnostic disable: Widget",
      } do
        test.not_ok(at(text, text:find("Widget") + 1), text)
      end
    end
  )

  test.test(
    "recovers from incomplete, recursive and deeply nested LuaCATS types",
    function()
      local source = "---@alias Loop Loop\n---@class Broken\n---@field public thing "
        .. ("table<"):rep(500)
        .. "\n---@field optional?\n---@field [\n---@field missing fun(thing: (\n---@class (exact)\n---@return { ok:\nfunction alive() end"
      local names = parse("Lua", source)
      test.ok(names.alive)
      test.ok(names.Loop)
    end
  )

  test.test(
    "propagates multiline state and reuses unaffected token rows",
    function()
      local cache = {}
      local names = parse(
        "Lua",
        "--[[\nfunction ignored() end\n]]\nfunction good() end",
        cache
      )
      test.is_nil(names.ignored)
      local row = cache[4]
      names = parse(
        "Lua",
        "--\nfunction ignored() end\n]]\nfunction good() end",
        cache
      )
      test.ok(names.ignored and names.good)
      test.equal(row, cache[4])
    end
  )

  test.test(
    "extracts parameter types, inheritance and method bodies from PHP",
    function()
      local names, refs, locals = parse(
        "PHP",
        [[<?php
/* function notHere() {} */
class Window extends Base {
  public function show(Panel $arg) {
    $copy = $arg;
    $copy->display();
  }
}
]]
      )
      test.equal(names.Window.inherits, "Base")
      test.equal(names.show.scope, "Window")
      test.equal(names.show.last, 7)
      test.is_nil(names.notHere)
      test.equal(locals[1].name, "arg")
      test.equal(locals[1].typeref, "Panel")
      test.equal(locals[2].name, "copy")
      test.equal(refs[1].name, "display")
    end
  )

  test.test(
    "recognizes JavaScript class members, arrows and nested calls",
    function()
      local names, refs = parse(
        "JavaScript",
        [[
export class Panel extends Widget {
  render(item) { paint(item); }
}
const square = x => x * x;
const total = (a, b) => square(a) + square(b);
const fake = "function wrong() {}";
]]
      )
      test.equal(names.Panel.inherits, "Widget")
      test.equal(names.render.scope, "Panel")
      test.equal(names.total.signature, "(a, b)")
      test.equal(names.square.kind, "function")
      test.is_nil(names.wrong)
      test.equal(#refs, 3)
    end
  )

  test.test(
    "distinguishes C headers, macros, prototypes, definitions and calls",
    function()
      local names, refs = parse(
        "C",
        [[
#include "math_utils.h"
#define MAX_SIZE 32
int square(int x);
static int sample(void) { return square(3); }
]]
      )
      test.equal(names.MAX_SIZE.kind, "macro")
      test.equal(names.square.kind, "prototype")
      test.equal(names.sample.kind, "function")
      test.equal(refs[1].name, "math_utils.h")
      test.equal(refs[2].name, "square")
      local cpp = parse(
        "C++",
        "class Panel : public Widget { void show(); };\nvoid Panel::show() {}"
      )
      test.equal(cpp.Panel.inherits, "Widget")
      test.equal(cpp.show.scope, "Panel")
    end
  )

  test.test(
    "distinguishes forward typedefs from variables and complete records",
    function()
      for _, language in ipairs { "C", "C++", "Objective-C" } do
        local names, _, _, tags = parse(
          language,
          [[
typedef struct Metric Metric;
typedef union Value Value;
typedef struct Node
  Handle;
struct Metric current;
typedef struct Point { int x; } Point;
]]
        )
        test.equal(#tags, 7, language)
        test.equal(names.Metric.kind, "struct")
        test.equal(names.Metric.col, 16)
        test.is_nil(names.Metric.last)
        test.equal(names.Value.kind, "union")
        test.equal(names.Node.type_name, "Handle")
        test.equal(names.Handle.kind, "type")
        test.equal(names.Handle.typeref, "Node")
        test.equal(names.current.kind, "variable")
        test.equal(names.current.typeref, "Metric")
        test.equal(names.Point.last, 6)
        test.equal(names.x.scope, "Point")
      end
    end
  )

  test.test(
    "keeps later C functions and enum members after conditional branches share a closing brace",
    function()
      local source = [[
static void push_integer(int value) {
  #if VERSION < 503
    if (value > 0) {
      first(value);
  #else
    if (value < 0) {
      second(value);
  #endif
    } else {
      fallback(value);
    }
}
static int before(void) { return 1; }
typedef enum { EXEC, QUERY, SINGLE_VALUE, SINGLE_ROW, EXECUTE } Operation;
static int run(int x, Operation op) { return x; }
int open_database(void) { return run(0, QUERY); }
]]
      for _, language in ipairs { "C", "C++", "Objective-C" } do
        local names, refs, locals = parse(language, source)
        test.equal(names.push_integer.last, 12)
        test.equal(locals[1].last, 12)
        test.equal(refs[1].name, "first")
        test.equal(refs[2].name, "second")
        test.equal(refs[3].name, "fallback")
        for _, name in ipairs { "before", "run", "open_database" } do
          test.equal(names[name].kind, "function")
          test.is_nil(names[name].scope)
        end
        test.equal(names.run.parameters[2].typeref, "Operation")
        test.equal(names.Operation.kind, "enum")
        test.is_nil(names.Operation.scope)
        for _, name in ipairs {
          "EXEC",
          "QUERY",
          "SINGLE_VALUE",
          "SINGLE_ROW",
          "EXECUTE",
        } do
          test.equal(names[name].kind, "enumerator")
          test.equal(names[name].scope, "Operation")
        end
      end
    end
  )

  test.test(
    "isolates macro replacement text from surrounding declarations",
    function()
      for language, path in pairs {
        C = "unit.c",
        ["C++"] = "unit.cpp",
        ["Objective-C"] = "unit.m",
      } do
        local lines = Scanner.lines([[
#define ENTER(x) { \
  check(x)
#ifndef PRIVATE
# define PRIVATE static
#endif
int testing_function(int args);
static int local_function(void);
]])
        local tags, refs =
          Scanner.scan(language, lines, nil, nil, { path = path })
        test.equal(#tags, 4, language)
        test.equal(tags[1].name, "ENTER")
        test.equal(tags[2].name, "PRIVATE")
        test.equal(tags[3].name, "testing_function")
        test.equal(tags[3].kind, "prototype")
        test.is_nil(tags[3].access)
        test.equal(tags[4].access, "local")
        test.equal(#refs, 1)
        test.equal(refs[1].name, "check")
      end
    end
  )

  test.test(
    "keeps preprocessor directives out of declarations and call scopes",
    function()
      local source = [[
#if defined(PLATFORM)
#pragma warning(disable : 4054)
  # pragma intrinsic(encode)
#endif
#define PUBLIC_API
#pragma \
  pack(push, 1)
struct Entry { int value; };
#pragma pack(pop)
void warning(int code) {
  #pragma message("building")
  report(code);
}
]]
      for _, language in ipairs {
        "C",
        "C++",
        "Objective-C",
        "GLSL",
        "HLSL",
        "FreeFEM++",
      } do
        local names, refs, _, tags = parse(language, source)
        test.equal(#tags, 4, language)
        test.equal(names.PUBLIC_API.kind, "macro")
        test.is_nil(names.PUBLIC_API.scope)
        test.is_nil(names.Entry.scope)
        test.equal(names.value.scope, "Entry")
        test.equal(names.warning.line, 10)
        test.equal(names.warning.last, 13)
        test.is_nil(names.warning.scope)
        test.equal(#refs, 1)
        test.equal(refs[1].name, "report")
        test.equal(refs[1].scope, "warning")
      end
    end
  )

  test.test("skips configured directives across scanner families", function()
    for _, case in ipairs {
      { "AngelScript", "#pragma register(feature)", "void next() {}" },
      { "Fortran", "#pragma warning(disable : 4054)", "subroutine next()" },
      { "Fortran", "#if defined(SYSTEM)", "subroutine next()\n#endif" },
      { "Haskell", "#pragma warning(disable : 4054)", "next :: Int" },
      { "innosetup", "#Pragma verboselevel(1)", "#define next 1" },
      { "Swift", '#warning("review")', "func next() {}" },
      { "Swift", "#if canImport(Foundation)", "func next() {}\n#endif" },
      { "V", "#flag -DVALUE=func(1)", "fn next() {}" },
      { "x86 Assembly", "%pragma test option(1)", "next:" },
      { "x86 Assembly", "#pragma warning(disable : 4054)", "next:" },
    } do
      local language, directive, code = table.unpack(case)
      local names, refs, _, tags =
        parse(language, "  " .. directive .. "\n" .. code)
      test.equal(#refs, 0, language)
      test.equal(#tags, 1, language)
      test.equal(names.next.line, 2, language)
      test.is_nil(names.next.scope)
    end
  end)

  test.test(
    "keeps declarations after parenthesized pragmas on the same line",
    function()
      for _, case in ipairs {
        { "C", '_Pragma("once")' },
        { "C++", "__pragma(warning(disable: 4054))" },
        { "Objective-C", '_Pragma("pack(push, 1)")' },
        { "D", "pragma(inline, true)" },
        { "Dart", "@pragma('vm:entry-point')" },
      } do
        local names, refs, _, tags =
          parse(case[1], case[2] .. " void real() { run(); }")
        test.equal(#tags, 1, case[1])
        test.equal(names.real.kind, "function")
        test.equal(#refs, 1, case[1])
        test.equal(refs[1].name, "run")
      end
    end
  )

  test.test(
    "ignores directives inside a signature and preserves macro references",
    function()
      local source = [[
#define SIZE 10
#undef SIZE
int work(
  #pragma warning(disable: 4054)
  int value
) {
  return warning(value);
}
]]
      local occurrences = {}
      local tags, refs = Scanner.scan("C", Scanner.lines(source), nil, nil, {
        occurrences = occurrences,
      })
      test.equal(#tags, 2)
      test.equal(tags[2].parameters[1].name, "value")
      test.not_ok(tags[2].signature:find("pragma"))
      test.not_ok(tags[2].declaration:find("pragma"))
      test.equal(#refs, 1)
      test.equal(refs[1].name, "warning")
      test.equal(occurrences.SIZE[2], "2:8")
    end
  )

  test.test(
    "ignores code-like directive text without losing a pending body",
    function()
      for _, language in ipairs {
        "C",
        "C++",
        "Objective-C",
        "C#",
        "GLSL",
        "HLSL",
      } do
        local names, refs, _, tags = parse(
          language,
          [[
#if UNSUPPORTED
#error use alternative()
#else
#warning replace legacy()
int current()
#pragma message("enabled")
{
  return value();
}
#endif
]]
        )
        test.equal(#tags, 1, language)
        test.equal(names.current.last, 9)
        test.equal(names.current.extra.condition, "#else")
        test.equal(#refs, 1)
        test.equal(refs[1].name, "value")
        test.equal(refs[1].scope, "current")
      end
    end
  )

  test.test(
    "keeps directives inside a class from displacing its methods",
    function()
      local names, refs, _, tags = parse(
        "AngelScript",
        [[
class Device {
  #pragma register(feature)
  void next() {}
}
]]
      )
      test.equal(#tags, 2)
      test.equal(names.next.scope, "Device")
      test.equal(#refs, 0)
    end
  )

  test.test("ends quoted diagnostics at the end of the logical line", function()
    local source = [[
#if BROKEN
# error "Conflicting configuration options \
   are defined but at most one is allowed: \
   FIRST, SECOND"
#endif
#define LIMIT 10
void run() { process(); }
]]
    for _, language in ipairs {
      "C",
      "C++",
      "Objective-C",
      "GLSL",
      "HLSL",
      "FreeFEM++",
    } do
      local cache = {}
      for _ = 1, 2 do
        local names, refs, _, tags = parse(language, source, cache)
        test.equal(#tags, 2, language)
        test.equal(names.LIMIT.line, 6)
        test.equal(names.run.line, 7)
        test.equal(#refs, 1)
        test.equal(refs[1].name, "process")
      end
    end
  end)

  test.test("keeps C# region labels out of the class outline", function()
    local names, refs, _, tags = parse(
      "C#",
      [[
class Store {
  #region Store's public interface (v2)
  #pragma warning disable CS0168
  public int Size() { return 0; }
  #endregion
}
]]
    )
    test.equal(#tags, 2)
    test.equal(names.Size.scope, "Store")
    test.equal(#refs, 0)
  end)

  test.test(
    "groups only macros belonging to the same conditional across brace grammars",
    function()
      local source = [[#if FIRST
// #define SIZE 5
#elif SECOND
#define SIZE 10
#else
#define SIZE 20
#endif
#undef SIZE
#ifdef OTHER
#define SIZE 30
#else
#define SIZE 40
#endif
]]
      for _, language in ipairs { "C", "C++", "Objective-C", "GLSL", "HLSL" } do
        local _, _, _, tags = parse(language, source)
        test.equal(#tags, 4, language)
        for i, tag in ipairs(tags) do
          test.equal(tag.name, "SIZE")
          test.equal(tag.kind, "macro")
          test.equal(tag.extra.reference_group, i <= 2 and 1 or 9, language)
        end
      end
    end
  )

  test.test(
    "keeps nested conditional alternatives independent in brace grammars",
    function()
      local source = [[
int choose(int n) {
#if FIRST
  #if INNER
  if (n == 1) {
  #else
  if (n == 2) {
  #endif
#elif SECOND
  if (n == 3) {
#else
  if (n == 4) {
#endif
    return n;
  }
  return 0;
}
int after(int n) { return n; }
]]
      for _, language in ipairs { "C", "C++", "C#", "GLSL", "HLSL" } do
        local names = parse(language, source)
        test.equal(names.choose.last, 16)
        test.equal(names.after.line, 17)
        test.is_nil(names.after.scope)
      end
    end
  )

  test.test(
    "restores shared outer blocks closed in each alternative and ignores directive expressions",
    function()
      local names, refs = parse(
        "C",
        [[
int choose(int n) {
# if defined(FIRST) || \
    defined(SECOND)
  return a(n);
}
int first(void) { return 1; }
# else
  return b(n);
}
int second(void) { return 2; }
# endif
int after(void) { return 3; }
]]
      )
      test.equal(#refs, 2)
      test.equal(refs[1].scope, "choose")
      test.equal(refs[2].scope, "choose")
      test.equal(names.choose.last, 9)
      test.ok(names.first and names.second and names.after)
    end
  )

  test.test(
    "keeps enum initializers and alternate enumerators inside the named type",
    function()
      local names = parse(
        "C++",
        [[
enum class Mode {
  Simple = MAKE_FLAG(One, Two),
#ifdef ADVANCED
  Advanced
#else
  Basic
#endif
};
void finish() {}
]]
      )
      for _, name in ipairs { "Simple", "Advanced", "Basic" } do
        test.equal(names[name].kind, "enumerator")
        test.equal(names[name].scope, "Mode")
      end
      test.is_nil(names.One)
      test.is_nil(names.Two)
      test.is_nil(names.finish.scope)
    end
  )

  test.test(
    "separates CSS selectors and custom properties from colors and comments",
    function()
      local names, _, _, tags = parse(
        "CSS",
        [[
/* .ignored {} */
.title, #header { color: #fff; --custom-size: 10px; }
@keyframes slide { from { opacity: 0; } }
]]
      )
      test.equal(#tags, 5)
      test.ok(names.from.indexed)
      test.equal(names.title.kind, "class")
      test.equal(names.header.kind, "id")
      test.equal(names["--custom-size"].kind, "property")
      test.equal(names.slide.kind, "keyframes")
      test.is_nil(names.fff)
    end
  )
  test.test(
    "separates Lua branches, file-private helpers and callback arguments",
    function()
      local names, _, locals, tags = parse(
        "Lua",
        [[
local function privateHelper(value)
  if value then
    local first = value
  else
    local second = value
    run(function(callbackArg)
      print(callbackArg)
    end)
    print(value)
  end
end
]]
      )
      test.equal(names.privateHelper.access, "local")
      local file = { buffer = true, tags = tags, locals = locals }
      local nested = Locals.visible(file, {}, 7, 9)
      test.ok(nested.callbackArg and nested.value)
      test.equal(nested.second.alias, "value")
      test.is_nil(nested.first)
      test.is_nil(Locals.visible(file, {}, 9, 5).callbackArg)
      test.is_nil(Locals.visible(file, {}, 11, 1).second)
    end
  )

  test.test(
    "extracts Python and TypeScript typed methods without a highlighter",
    function()
      for language, source in pairs {
        Python = [[class Panel(View):
    def show(self, page: Page) -> Size:
        return draw(page)

def separate():
    pass
]],
        TypeScript = [[class Panel extends View {
  public show(page: Page): Size { return draw(page); }
}
function separate() {}
]],
      } do
        local names, refs = parse(language, source)
        test.equal(names.Panel.inherits, "View")
        test.equal(names.show.scope, "Panel")
        test.equal(names.show.typeref, "Size")
        local args = names.show.parameters
        test.equal(args[#args].typeref, "Page")
        test.equal(refs[1].name, "draw")
        test.is_nil(names.separate.scope)
      end
    end
  )

  test.test(
    "resumes long native token rows and preserves declaration columns",
    function()
      local body = ("local text = 'ø'\n"):rep(80)
      local long = ("call(); "):rep(1500)
      local names, refs =
        parse("Lua", body .. long .. "function afterLongLine() end\n")
      test.equal(names.afterLongLine.col, #long + 10)
      test.equal(#refs, 1500)
    end
  )
  test.test(
    "ignores colons inside selectors, strings, comments and nested CSS functions",
    function()
      local css = Languages.rules("CSS")
      ---@param text string
      local function context(text)
        local lines = Scanner.lines(text)
        return css.value_context({ lines = lines }, #lines, #lines[#lines])
      end
      test.equal(
        context(".main {\n text-align /* comment */ :\n  r"),
        "text-align"
      )
      test.is_nil(context(".link:hover"))
      test.is_nil(context('.a { content: "text-align: '))
      test.is_nil(context("/* comment\n text-align: "))
      test.is_nil(context(".a { width: calc("))
      test.is_nil(context(".a { text-align: right;"))
    end
  )

  test.test(
    "binds parameter prose from package-specific comment formats",
    function()
      for language, source in pairs {
        ["C#"] = '/// <summary>Split a line.</summary>\n/// <param name="text">\n/// The input.\n/// </param>\npublic int split(string text) {}',
        Swift = "/// - Parameters:\n///   - text: The input.\n///   - count: Maximum parts.\nfunc split(_ text: String, count: Int) {}",
        ["Objective-C"] = "@interface Lines\n/// @param text The input.\n- (void)split:(NSString *)text;\n@end",
        C3 = '<*\n @param [in] text : "The input."\n*>\nfn int split(char* text) {}',
        Blade = "/** @param string text The input. */\ndef split(text) {}",
        Ruby = "# @param [String] text The input.\ndef split(text)\nend",
        R = "#' @param text The input.\nsplit <- function(text) {}",
        TypeScript = "/** @param text - The input. */\nfunction split(text: string): void {}",
      } do
        local tag = assert(parse(language, source).split, language)
        test.equal(tag.parameters[1].name, "text", language)
        test.equal(tag.parameters[1].documentation, "The input.", language)
        if language == "Swift" then
          test.equal(tag.parameters[2].documentation, "Maximum parts.")
        end
      end
    end
  )

  test.test("preserves untyped documentation in Markdown help", function()
    for language, source in pairs {
      C = "/// @param[in] seconds Duration in seconds.\n/// @return The result.\nint convert(int seconds);",
      ["C++"] = "/// @param seconds Duration in seconds.\n/// @return The result.\nint convert(int seconds);",
      Java = "/**\n * @param seconds Duration in seconds.\n * @return The result.\n */\npublic int convert(int seconds) {}",
      Zig = "/// @param seconds: Duration in seconds.\n/// @return The result.\nfn convert(seconds: i32) i32 {}",
      Buzz = "/// @param seconds Duration in seconds.\n/// @return The result.\nexport fun convert(seconds: int) > int {}",
    } do
      local tag = assert(parse(language, source).convert, language)
      test.equal(
        tag.parameters[1].documentation,
        "Duration in seconds.",
        language
      )
      test.contains(tag.documentation, "The result.")
      test.ok(tag.typeref ~= "The")
    end
  end)

  test.test(
    "keeps docstrings and typed API documentation attached to symbols",
    function()
      local py = parse(
        "Python",
        [=[def convert(text: str) -> int:
    """Return the count."""
    return len(text)
]=]
      )
      test.equal(py.convert.documentation, "Return the count.")
      test.equal(py.convert.typeref, "int")
      local js = parse(
        "JavaScript",
        [[/**
 * Build a label.
 * @param {number} size - Number of entries.
 * @returns {string}
 */
function label(size) { return String(size); }
]]
      )
      test.equal(js.label.documentation, "Build a label.")
      test.equal(js.label.typeref, "string")
      test.equal(js.label.parameters[1].typeref, "number")
      test.equal(js.label.parameters[1].documentation, "Number of entries.")
    end
  )

  test.test(
    "rejects ambiguous returns and preserves explicit result annotations",
    function()
      local names = parse(
        "TypeScript",
        [[
function mixed(n) {
  if (n) { return new Client(); }
  return new Server();
}
function unknown(n) {
  if (n) { return new Client(); }
  return other();
}
function explicit(): Model { return new Client(); }
function consistent(n) {
  if (n) { return new Client(); }
  return new Client();
}
function passThrough(value: Model) { return value; }
]]
      )
      test.is_nil(names.mixed.typeref)
      test.is_nil(names.unknown.typeref)
      test.equal(names.explicit.typeref, "Model")
      test.equal(names.consistent.typeref, "Client")
      test.equal(names.passThrough.typeref, "Model")
    end
  )

  test.test(
    "rejects exports and return expressions in comments and strings",
    function()
      local names = parse(
        "JavaScript",
        [[
// export default class Wrong {}
const text = "export { hidden }";
function hidden() {
  /* return new Wrong(); */
  return new Actual();
}
export function publicName() {}
]]
      )
      test.not_ok(names.hidden.exported)
      test.equal(names.hidden.typeref, "Actual")
      test.ok(names.publicName.exported)
      test.is_nil(names.Wrong)
    end
  )

  for _, language in ipairs({ "CSS", "Sass" }) do
    test.test("recognizes only selector prefixes in " .. language, function()
      local Context = require "plugins.slp.analysis.context"
      ---Use the vertical bar as a caret marker.
      ---@param text string
      local function phrase(text)
        local col = assert(text:find("|", 1, true))
        local doc = {
          slp_language = language,
          lines = Scanner.lines(text:gsub("|", "")),
        }
        local first, last, kind = Context.phrase(doc, 1, col)
        if first then
          return kind .. ":" .. doc.lines[1]:sub(first, last - 1)
        end
      end
      test.equal(phrase(":|"), "pseudoClass:")
      test.equal(phrase("a:ho|ver"), "pseudoClass:hover")
      test.equal(phrase("&:focus-vi|sible"), "pseudoClass:focus-visible")
      test.equal(phrase("input[required]:|"), "pseudoClass:")
      test.equal(phrase("a:not(:di|sabled)"), "pseudoClass:disabled")
      test.equal(phrase(":is(a, button):fo|"), "pseudoClass:fo")
      test.equal(phrase("button:hover::|"), "pseudoElement:")
      test.equal(phrase("li::ma|rker"), "pseudoElement:marker")
      test.equal(phrase(".item::-webkit-sc|"), "pseudoElement:-webkit-sc")
      test.equal(phrase("a { text-al|ign: left }"), "property:text-align")
      test.equal(phrase("a { color:red; font-s| }"), "property:font-s")
      test.is_nil(phrase("a { display: inline-bl|ock }"))
      test.is_nil(phrase("a { /* text-al| */ }"))
      test.is_nil(phrase("/* a:ho| */"))
      test.is_nil(phrase("a { color:r|ed }"))
      test.is_nil(phrase("a { --theme:bl|ue }"))
      test.is_nil(phrase("a { background:url(https:|) }"))
      test.is_nil(phrase('a { content: "a::be|" }'))
      test.is_nil(phrase("@media (width:|)"))
      test.is_nil(phrase([[.escaped\:ho|]]))
      test.is_nil(phrase("button:::be|"))
      test.equal(phrase("a#head.|"), "class:")
      test.equal(phrase("a#he|ad.example"), "id:head")
      test.equal(phrase("a:not(.ex|ample-name)"), "class:example-name")
      test.equal(phrase(".rés|umé"), "class:résumé")
      test.is_nil(phrase("a { color: #c|cc }"))
      test.is_nil(phrase("a { opacity: .5| }"))
      test.is_nil(phrase('a { background: url("x,y"), red |}'))
      test.is_nil(phrase("a { background: transparent, #f|ff }"))
      test.equal(phrase('a[href="a,b"], input[ty|]'), "attribute:ty")
      test.is_nil(phrase("a { background: url(#im|age) }"))
      test.is_nil(phrase("/* .fo|o */"))
      test.is_nil(phrase([[a { content: ".car|d" }]]))
      test.is_nil(phrase([[a\.car|d]]))
      test.equal(phrase("input[|"), "attribute:")
      test.equal(phrase("[aria-la|bel]"), "attribute:aria-label")
      test.equal(phrase('input[type="pa|ssword"]'), "value:password")
      test.equal(phrase("a[rel ~= 'ext|ernal']"), "value:external")
      test.equal(phrase('a[title="cost $5, [e|ach]"]'), "value:cost $5, [each]")
      test.equal(phrase("button[disabled][data-|]"), "attribute:data-")
      test.equal(phrase("a[href^|]"), "operator:^")
      test.equal(phrase('a[href$=".png" i|]'), "modifier:i")
      test.is_nil(phrase('/* [attr="|"] */'))
      test.is_nil(phrase('p { content: "see [data-|]" }'))
      test.is_nil(phrase("p { background: url([ref|]) }"))
      test.is_nil(phrase("p { grid-template-columns: 1fr [na|me] }"))
      test.is_nil(phrase([[a\[href|]]))
    end)
  end

  test.test("matches only the active argument span outside comments", function()
    local Context = require "plugins.slp.analysis.context"
    local doc = {
      slp_language = "Meson",
      lines = Scanner.lines([[
get_option('one') + get_option('two-x')
# get_option('one')
message('''get_option('one')''')
]]),
    }
    local first, last, kind = Context.phrase(doc, 1, 36)
    test.equal(doc.lines[1]:sub(first, last - 1), "two-x")
    test.equal(kind, "property")
    test.is_nil(Context.phrase(doc, 2, 16))
    test.is_nil(Context.phrase(doc, 3, 23))
  end)
end)
