---Exercise namespace, receiver and type resolution across project files.

local test = require "core.test"
local Doc = require "core.doc"
local Access = require "plugins.slp.analysis.access"
local Index = require "plugins.slp.index.symbols"
local Context = require "plugins.slp.analysis.context"
local Counterpart = require "plugins.slp.navigation.counterpart"
local Languages = require "plugins.slp.protocol.languages"
local Scanner = require "plugins.slp.scanners.scanner"
local Semantics = require "plugins.slp.analysis.semantics"

---Install a scanned project file and its reference information.
---@param index slp.index
---@param language string
---@param path string|core.doc
---@param source string
local function add(index, language, path, source)
  local lines = Scanner.lines(source)
  local tags, refs, locals, imports = Scanner.scan(language, lines)
  for _, group in ipairs { tags, locals } do
    for _, tag in ipairs(group) do
      tag.path, tag.language = path, language
    end
  end
  index:replace(path, {
    tags = tags,
    locals = locals,
    imports = imports,
    references = refs,
    buffer = true,
    languages = { [language] = true },
    language = language,
    path = path,
  })
  return { lines = lines, abs_filename = path, slp_language = language }
end

---Request suggestions at the end of the indicated line.
---@param index slp.index
---@param doc core.doc
---@param line integer
local function complete(index, doc, line)
  local col = #doc.lines[line]
  local query = Context.at(index, doc, line, col)
  local receiver = Context.receiver(index, doc, line, col, nil, query)
  return index:complete("", doc.abs_filename, receiver, query), receiver, query
end

---Prepare a document with declarations and its matching live index.
---@param index slp.index
---@param language string
---@param source string
local function declaration_doc(index, language, source)
  local file = add(index, language, "example", source)
  local doc = Doc()
  doc:insert(1, 1, source)
  doc.abs_filename, doc.slp_language = file.abs_filename, language
  return doc
end

test.describe("Member access policies", function()
  test.test("matches optional inputs around required arguments", function()
    local rules = { receiver_union = { separator = "|", skip = {} } }
    local tag = {
      name = "render",
      extra = { optional = { target = true, options = true } },
      parameters = {
        { name = "target", typeref = "Window" },
        { name = "image", typeref = "Photo | Drawing" },
        { name = "options", typeref = "Options" },
      },
    }
    ---@param ... any
    local function rank(...) return Semantics.call_rank(rules, tag, 3, { ... }) end
    test.is_nil(rank())
    test.ok(rank("Drawing") > rank(false))
    test.ok(rank("Photo", "Options") > rank("Options", "Photo"))
    test.ok(rank("Window", "Photo") > rank("Photo", "Window"))
    test.is_nil(rank("Window", "Photo", "Options", "Other"))
  end)

  for _, case in ipairs {
    { "JavaScript", "function build(x) {}", "build(1)." },
    { "PHP", "<?php\nfunction build($x) {}", "build(1)->" },
  } do
    local language, source, expression = table.unpack(case)
    test.test("fills missing global call results in " .. language, function()
      local index, library = Index.new(), Index.new()
      add(index, language, "bundle", source)
      local project = assert(next(index.names.build))
      local doc = add(index, language, "main", expression .. "\n")
      ---@param path string
      ---@param result string
      local function stub(path, result)
        add(library, language, path, source .. "\nclass " .. result .. " {}")
        for _, tag in ipairs(library.files[path].tags) do
          tag.library = "personal"
          if tag.name == "build" then tag.typeref = result end
        end
      end
      stub("api", "Panel")
      ---Resolve the same call with different shadows and imports.
      ---@param binding? table
      ---@param preferred? integer
      ---@param import? table
      local function lookup(binding, preferred, import)
        local col = #doc.lines[1]
        local query = Context.at(index, doc, 1, col, library)
        query.visible.build = binding
        query.preferred.bundle = preferred
        query.imports.build = import
        return Context.receiver(index, doc, 1, col, library, query)
      end
      test.equal(lookup(), "Panel")
      test.is_nil(project.typeref)
      test.equal(index:definitions("build", "main")[1], project)
      local shadowed = lookup({ name = "build", kind = "parameter" })
      if language == "PHP" then
        -- A parameter named $build cannot shadow the function build().
        test.equal(shadowed, "Panel")
      else
        test.not_equal(shadowed, "Panel")
      end
      test.not_equal(lookup(nil, 1), "Panel")
      local import = { name = "build", paths = { bundle = true } }
      test.not_equal(lookup(nil, nil, import), "Panel")
      local path = project.path
      project.path = doc.abs_filename
      test.not_equal(lookup(), "Panel")
      project.path = path
      project.alias = "localFactory"
      test.not_equal(lookup(), "Panel")
      project.alias = nil
      project.typeref = "Other"
      test.not_equal(lookup(), "Panel")
      project.typeref = nil
      stub("overload", "Other")
      test.not_equal(lookup(), "Panel")
      test.not_equal(lookup(), "Other")
    end)
  end

  test.test("classifies named objects through the active package", function()
    local object = { kind = "object", name = "Service" }
    local library = { names = { Service = { [object] = true } } }
    local class = { kind = "class", name = "Service" }
    for _, case in ipairs {
      { "JavaScript", "instance" },
      { "TypeScript", "instance" },
      { "EJS", "instance" },
      { "Scala", "type" },
      { "Kotlin", "type" },
    } do
      local language, expected = table.unpack(case)
      local query =
        { language = language, library = library, visible = {}, imports = {} }
      local index = { names = {} }
      ---@param kind string
      local function check(kind)
        Access.bind(index, query, object, ".", object.name)
        test.equal(query.receiver_kind, kind, language)
      end
      check(expected)
      index.names.Service = { [class] = true }
      check("type")
      query.visible.Service = { kind = "variable" }
      check("instance")
    end
  end)

  test.test("narrows only configured nullable receiver types", function()
    ---@param language string
    ---@param text string
    local function resolve(language, text)
      local rules = Languages.rules_for(language)
      return Semantics.receiver_type(rules.receiver_union, text)
    end
    test.equal(resolve("TypeScript", "null | Panel | undefined"), "Panel")
    test.equal(resolve("Python", "Panel | None"), "Panel")
    test.equal(resolve("PHP", "Panel|false"), "Panel")
    test.equal(resolve("Ruby", "(Panel | nil)"), "Panel")
    for _, text in ipairs {
      "Panel | Other | null",
      "Panel |",
      "null | undefined",
      "Box<Panel | null>",
      "Panel | None",
    } do
      test.equal(resolve("JavaScript", text), text)
    end
    test.equal(resolve("Java", "Panel | null"), "Panel | null")
  end)

  test.test(
    "distinguishes qualified definitions from calls on a type",
    function()
      local scoped = [[namespace ui { struct Panel { void draw(int value); }; }
void ui::Panel::draw(int x) {}
void outside() { ui::Panel::draw(1); }
]]
      local extension = [[class Panel {}
fun Panel.draw(x: Int) {}
fun outside() { Panel.draw(1) }
]]
      for _, language in ipairs { "C++", "HLSL", "Kotlin" } do
        local index = Index.new()
        local source = language == "Kotlin" and extension or scoped
        local doc = declaration_doc(index, language, source)
        for line = 2, 3 do
          local col = doc.lines[line]:find("draw")
          local name, _, _, receiver, _, query =
            Context.symbol(index, doc, line, col + 1)
          local tags = Context.definitions(index, query, name, receiver)
          if line == 2 then
            test.equal(#tags, 1, language)
            test.equal(tags[1].line, line, language)
            test.equal(tags[1].col, col, language)
            if source == scoped then
              test.equal(
                Index.label(tags[1], query),
                "ui::Panel::draw(int x)",
                language
              )
              local matches = Counterpart.matches({ index }, tags[1], true)
              test.equal(#matches, 1, language)
              test.equal(matches[1].line, 1, language)
            end
          else
            test.is_nil(query.declarator, language)
            test.equal(#tags, 0, language)
          end
        end
      end
    end
  )

  test.test("C# keeps explicit methods on the interface receiver", function()
    local index = Index.new()
    local doc = add(
      index,
      "C#",
      "sample.cs",
      [[
interface IPanel { void Draw(int id); }
class Panel : IPanel {
  void IPanel.Draw(int index) {}
  public void Clear() {}
  object field = Factory.Create();
  void Run(IPanel view, Panel panel) {
    view.
    panel.
  }
}
]]
    )
    local view = complete(index, doc, 7)
    local panel = complete(index, doc, 8)
    test.ok(view.Draw)
    test.is_nil(view.Clear)
    test.ok(panel.Clear)
    test.is_nil(panel.Draw)
    test.is_nil(index.names.Create)
  end)

  test.test("keeps the original callable at receiver declarations", function()
    local method = "local Panel = {}\nfunction Panel:draw(x) end"
    for _, case in ipairs {
      { "Lua", method },
      { "PICO-8", method },
      { "Teal", "local Panel = {}\nfunction Panel.draw(x) end" },
      { "Nelua", method },
      { "Ruby", "class Panel\n  def self.draw(x)\n  end\nend" },
      { "Julia", "module Panel\nend\nfunction Panel.draw(x)\nend" },
      { "Carbon", "class Panel {}\nfn Panel.draw[self: Self](x: i32) {}" },
      {
        "C3",
        "module test;\nstruct Panel { int x; }\nfn void Panel.draw(Panel* self) {}",
      },
      {
        "Go",
        "package ui\ntype Panel struct {}\nfunc (p Panel) draw(x int) {}",
      },
      {
        "Rust",
        "struct Panel {}\nimpl Panel {\n fn draw(&self, x: i32) {}\n}",
      },
      { "V", "struct Panel {}\nfn (p Panel) draw(x int) {}" },
    } do
      local language, source = case[1], case[2]
      local index = Index.new()
      local doc = declaration_doc(index, language, source)
      local tag = assert(next(index.names.draw), language)
      local name, _, _, receiver, _, query =
        Context.symbol(index, doc, tag.line, tag.col + 1)
      local tags = Context.definitions(index, query, name, receiver)
      test.equal(#tags, 1, language)
      test.equal(tags[1], tag, language)
    end
  end)

  test.test(
    "filters bare PHP namespace suggestions before ranking and scope inference",
    function()
      local index = Index.new()
      add(
        index,
        "PHP",
        "library.php",
        [[<?php
namespace Other;
class Component {}
namespace Other\Shared;
class Remote {}
namespace Site\Shared;
class LocalType {}
]]
      )
      ---@param prefix string
      ---@param partial string
      ---@param header? string
      local function lookup(prefix, partial, header)
        local doc = add(
          index,
          "PHP",
          "client.php",
          "<?php\n"
            .. (header or "namespace Site;")
            .. "\n"
            .. prefix
            .. partial
            .. "\n"
        )
        local line = #doc.lines
        local start = #doc.lines[line] - #partial
        local query = Context.at(index, doc, line, start)
        local receiver = Context.receiver(index, doc, line, start, nil, query)
        return index:complete(partial, "client.php", receiver, query)
      end
      for _, partial in ipairs { "", "S", "Sit", "Site" } do
        test.is_nil(lookup("", partial).Site)
        test.ok(lookup("\\", partial).Site)
        test.ok(lookup("use ", partial).Site)
        test.ok(lookup("", partial, "").Site)
      end
      test.is_nil(lookup("", "Other").Other)
      test.is_nil(lookup("namespace Site; ", "Sit", "").Site)
      test.is_nil(lookup("namespace Site { ", "Sit", "").Site)
      test.is_nil(lookup("use Other; ", "Sit").Site)
      test.ok(lookup("namespace Site; UsE ", "Sit", "").Site)
      test.equal(lookup("", "Sha").Shared.tag.scope, "Site")
      test.equal(lookup("\\Other\\", "Sha").Shared.tag.scope, "Other")
      local alias =
        lookup("", "Loc", "namespace Site;\nuse Other\\Shared as Local;")
      test.equal(alias.Local.tag.scope, "Other")
      local shadow = "namespace Site;\nuse Other\\Shared as Site;"
      test.equal(lookup("", "Sit", shadow).Site.tag.scope, "Other")
      test.is_nil(lookup("\\", "Sit", shadow).Site.tag.scope)
      test.is_nil(lookup("use ", "Sit", shadow).Site.tag.scope)
      add(
        index,
        "PHP",
        "nested.php",
        "<?php\nnamespace Site\\Site;\nclass Entry {}"
      )
      test.equal(lookup("", "Sit").Site.tag.scope, "Site")
      add(index, "PHP", "nested.php", "<?php\nnamespace Site;\nclass Site {}")
      test.equal(lookup("", "Sit").Site.tag.kind, "class")
    end
  )

  test.test(
    "distinguishes opening child namespaces from importing only types",
    function()
      for _, case in ipairs {
        { "C++", "using namespace Outer;", true },
        { "AngelScript", "using namespace Outer;", true },
        { "C#", "using Outer;", false },
      } do
        local index = Index.new()
        add(
          index,
          case[1],
          "library",
          "namespace Outer { namespace Nested {} }"
        )
        local doc = add(index, case[1], "client", case[2] .. "\nNes")
        local query = Context.at(index, doc, 2, 1)
        local items = index:complete("Nes", "client", nil, query)
        test.equal(items.Nested ~= nil, case[3], case[1])
      end
    end
  )

  test.test(
    "resolves a PHP variable independently of the class or import with that name",
    function()
      local index = Index.new()
      add(
        index,
        "PHP",
        "api.php",
        [[<?php
namespace Site;
class Api {
  public static function init(): Api {}
  public function run() {}
}
class Other {
  public static function load() {}
  public function read() {}
}
$Api = new Api();
]]
      )
      local doc = add(
        index,
        "PHP",
        "client.php",
        [[<?php
namespace Site;
use Site\Api as Alias;
class Client {
  public static function check() {
    $Api::
    $Api->
    $Api?->
    $Alias::
    $self::
    $Api::init()->
    $copy = $Api;
    $copy::
    $Api = new Other();
    $Api::
    $Api->
    Api::
    $copy = $Api;
    $copy::
    $Alias = new Other();
    $Alias::
    Alias::
  }
  public function open(Other $Api, $Alias) {
    $Api::
    $Alias::
    $this->
  }
}
$Api::
$Api = new Other();
$Api->
Api::
]]
      )
      for _, line in ipairs { 6, 7, 8, 9, 10, 11, 13, 26, 30 } do
        local items, receiver, query = complete(index, doc, line)
        test.is_nil(next(items), "unexpected members on line " .. line)
        test.equal(#Context.definitions(index, query, "init", receiver), 0)
      end
      for _, line in ipairs { 15, 19, 21, 25 } do
        local items = complete(index, doc, line)
        test.ok(items.load, "unknown variable type on line " .. line)
        test.is_nil(items.init)
      end
      for _, line in ipairs { 17, 22, 33 } do
        local items = complete(index, doc, line)
        test.ok(items.init, "class masked on line " .. line)
        test.is_nil(items.load)
      end
      test.ok(complete(index, doc, 16).read)
      test.ok(complete(index, doc, 27).open)
      test.ok(complete(index, doc, 32).read)
    end
  )

  test.test(
    "does not infer PowerShell variable types from a matching class name",
    function()
      local index = Index.new()
      local doc = add(
        index,
        "PowerShell",
        "model.ps1",
        [[class Box {
  [void] read() {}
}
$Box.
$Box?.
[Box]$Box = [Box]::new()
$Box.
]]
      )
      test.is_nil(next((complete(index, doc, 4))))
      test.is_nil(next((complete(index, doc, 5))))
      test.ok(complete(index, doc, 7).read)
    end
  )

  test.test("keeps Perl package methods off an unbound scalar", function()
    local index = Index.new()
    local doc = add(
      index,
      "Perl",
      "model.pl",
      [[package Tools;
sub read {}
Tools->
$Tools->
]]
    )
    test.ok(complete(index, doc, 3).read)
    test.is_nil(next((complete(index, doc, 4))))
  end)

  test.test("Rust scope access does not create a local named Self", function()
    local index = Index.new()
    local doc = add(
      index,
      "Rust",
      "model.rs",
      [[struct Widget { value: usize }
impl Widget {
  fn create() {}
  fn render(&self) {
    Self::
    self.
    self.render();
  }
}
]]
    )
    local class, _, query = complete(index, doc, 5)
    test.is_nil(query.visible.Self)
    test.ok(class.create and class.render)
    test.is_nil(class.value)
    local instance = complete(index, doc, 6)
    test.ok(instance.render and instance.value)
    test.is_nil(instance.create)
  end)

  test.test(
    "PowerShell requires a bracketed type literal for static access",
    function()
      local index = Index.new()
      local doc = add(
        index,
        "PowerShell",
        "model.ps1",
        [[class Box {
  static [void] create() {}
  [void] read() {}
}
[Box]$obj = [Box]::new()
[Box]::
Box::
$obj::
$obj.
$obj?.
]]
      )
      test.ok(complete(index, doc, 6).create)
      for line = 7, 8 do
        test.is_nil(next((complete(index, doc, line))))
      end
      for line = 9, 10 do
        local instance = complete(index, doc, line)
        test.ok(instance.read)
        test.is_nil(instance.create)
      end
    end
  )

  for _, language in ipairs { "C", "C++", "C#" } do
    test.test(
      language .. " distinguishes explicit pointer and value declarations",
      function()
        local index = Index.new()
        local doc = add(
          index,
          language,
          "client",
          [[struct Box { int value; };
void tick(Box *ptr, Box obj) {
  Box localBox;
  Box *other;
  ptr->
  obj.
  localBox.
  other->
  ptr.
  obj->
  localBox->
  other.
}
]]
        )
        for line = 5, 8 do
          test.ok(complete(index, doc, line).value, doc.lines[line])
        end
        for line = 9, 12 do
          local items, receiver, query = complete(index, doc, line)
          test.is_nil(items.value)
          test.equal(#Context.definitions(index, query, "value", receiver), 0)
        end
      end
    )
  end

  test.test(
    "limits protected methods and explicit parent calls to valid contexts",
    function()
      local index = Index.new()
      local doc = add(
        index,
        "PHP",
        "types.php",
        [[<?php
namespace Shop;
class Base {
  protected function view() {}
  private function secret() {}
  public static
    function load() {}
}
class Child extends Base {
  public function show() {
    parent::
  }
  public static function check() {
    parent::
    $this->
  }
}
(new Child())->
]]
      )
      local instance = complete(index, doc, 11)
      test.ok(instance.view and instance.load)
      test.is_nil(instance.secret)
      local class = complete(index, doc, 14)
      test.ok(class.load)
      test.is_nil(class.view)
      test.is_nil(next((complete(index, doc, 15))))
      local outside = complete(index, doc, 18)
      test.ok(outside.show)
      test.is_nil(outside.view)
      test.is_nil(outside.secret)
      test.is_nil(outside.load)
    end
  )

  test.test(
    "resolves shared PHP names by owner for completion and jumps",
    function()
      local index = Index.new()
      add(
        index,
        "PHP",
        "globals.php",
        [[<?php
class GlobalService {}
function globalFunction() {}
$hidden = 1;
]]
      )
      add(
        index,
        "PHP",
        "model.php",
        [[<?php
namespace Site;
class Form {
 public static function check() {}
 public static $count;
 public const LIMIT = 1;
 public function save() {}
}
namespace Site\Form;
class Child {}
function helper() {}
const OTHER = 2;
namespace Site\Plugins\Nested;
class Entry {}
]]
      )
      local doc = add(
        index,
        "PHP",
        "client.php",
        [[<?php
namespace Site;
use Site\Form as Alias;
\Site\Form::
Alias::
\Site\Form\
Alias\
\Site\Plugins::
\Site\Plugins\
\Site\Plugins::Nested\
$instance = new Form();
$instance?->
\
]]
      )
      ---Compare completion and navigation for visible and hidden names.
      ---@param line integer
      ---@param wanted string
      ---@param forbidden string
      local function check(line, wanted, forbidden)
        local items, receiver, query = complete(index, doc, line)
        ---@param name string
        local function definitions(name)
          return Context.definitions(index, query, name, receiver)
        end
        for name in wanted:gmatch("%S+") do
          test.ok(items[name], doc.lines[line] .. name)
          test.ok(
            #definitions((name:gsub("^%$", ""))) > 0,
            "missing jump to " .. name
          )
        end
        for name in forbidden:gmatch("%S+") do
          test.is_nil(items[name])
          test.equal(#definitions(name), 0)
        end
      end
      for _, line in ipairs { 4, 5 } do
        check(line, "check $count LIMIT", "Child helper OTHER save")
      end
      for _, line in ipairs { 6, 7 } do
        check(line, "Child helper OTHER", "check count LIMIT save")
      end
      check(8, "", "Nested Entry")
      check(9, "Nested", "Entry")
      check(10, "", "Entry")
      check(12, "save", "Child helper OTHER check count LIMIT")
      check(13, "Site GlobalService globalFunction", "Form save hidden")
    end
  )

  test.test(
    "AngelScript limits scoped methods to the receiver hierarchy",
    function()
      local index = Index.new()
      local doc = add(
        index,
        "AngelScript",
        "model.as",
        [[enum Mode { Read, Write }
class Parent {
  void render() {}
  int size;
}
class Child : Parent {
  void render() {
    Parent::
  }
}
void other() {
  Parent::
  Mode::
}
]]
      )
      local base = complete(index, doc, 8)
      test.ok(base.render)
      test.is_nil(base.size)
      test.is_nil(next((complete(index, doc, 12))))
      local mode = complete(index, doc, 13)
      test.ok(mode.Read and mode.Write)
    end
  )

  test.test("C# alias qualifiers refer to namespaces only", function()
    local index = Index.new()
    add(
      index,
      "C#",
      "model.cs",
      [[class GlobalService {}
namespace Site {
  class Form {
    public static void Check() {}
    public static Form Make() {}
    public void Save() {}
  }
}
]]
    )
    local doc = add(
      index,
      "C#",
      "client.cs",
      [[using Alias = Site;
using TypeAlias = Site.Form;
Alias::
Alias::Form.
global::
global::Site.
global::Site.Form.
Site::
Site::Form.
Site.Form::
TypeAlias::
TypeAlias?.
TypeAlias->
TypeAlias.
Alias::Form.Make().
global::Site.Form.Make().
global::Site::Form.
]]
    )
    for _, line in ipairs { 3, 6 } do
      local items = complete(index, doc, line)
      test.ok(items.Form)
      test.is_nil(items.Check)
    end
    local global = complete(index, doc, 5)
    test.ok(global.Site and global.GlobalService)
    test.is_nil(global.Form)
    for _, line in ipairs { 4, 7, 14 } do
      local items = complete(index, doc, line)
      test.ok(items.Check, doc.lines[line])
      test.is_nil(items.Save)
    end
    for line = 8, 13 do
      test.is_nil(next((complete(index, doc, line))), doc.lines[line])
    end
    for _, line in ipairs { 15, 16 } do
      local items = complete(index, doc, line)
      test.ok(items.Save, doc.lines[line])
      test.is_nil(items.Check)
    end
    test.is_nil(next((complete(index, doc, 17))))
  end)

  test.test(
    "resolves PHP from the current namespace, including roots, imports and real subnamespaces",
    function()
      local index = Index.new()
      add(
        index,
        "PHP",
        "model.php",
        [[<?php
namespace Site;
class Form {
 public static function check() {}
 public function save() {}
 public const LIMIT = 1;
 public static $count;
 public $title;
 public static function create(): Form {}
 public static function child(): Child\Form {}
}
namespace Site\Child;
class Form { public static function nested() {} public function showChild() {} }
]]
      )
      local doc = add(
        index,
        "PHP",
        "consumer.php",
        [[<?php
namespace Site;
use Site\Form as Alias;
Site\
Site\Form::
\Site\
\Site\Form->
\Site\Form::
Form::
Alias::
namespace\Form::
Child\Form::
$form = new Form();
$form->
$form?->
Form::$
\Site\Form::create()->
Site\Form::create()->
\Site\Form->save()->
return \Site\Form::
use Site\
Form::child()->
Form::save()->
]]
      )
      for _, line in ipairs { 4, 5, 7, 18, 19, 23 } do
        test.is_nil(
          next((complete(index, doc, line))),
          "unexpected completion on line " .. line
        )
      end
      for _, line in ipairs { 6, 21 } do
        local items = complete(index, doc, line)
        test.ok(items.Form and items.Child)
        test.is_nil(items.save)
      end
      for _, line in ipairs { 8, 9, 10, 11, 20 } do
        local items, receiver, query = complete(index, doc, line)
        test.ok(
          items.check and items.LIMIT and items["$count"],
          "static access on line " .. line
        )
        test.is_nil(items.title)
        test.is_nil(items.nested)
        test.is_nil(items.save)
        test.equal(#Context.definitions(index, query, "save", receiver), 0)
      end
      local nested = complete(index, doc, 12)
      test.ok(nested.nested)
      test.is_nil(nested.check)
      local child = complete(index, doc, 22)
      test.ok(child.showChild)
      test.is_nil(child.save)
      for _, line in ipairs { 14, 15, 17 } do
        local items = complete(index, doc, line)
        test.ok(items.save and items.title, "instance access on line " .. line)
        test.is_nil(items.check)
        test.is_nil(items.LIMIT)
        test.is_nil(items.count)
      end
      local properties = complete(index, doc, 16)
      test.ok(properties.count)
      test.is_nil(properties["$count"])
      test.is_nil(properties.check)
    end
  )

  for _, language in ipairs { "Lua", "Teal", "Nelua", "PICO-8" } do
    test.test(
      "adapts the receiver in "
        .. language
        .. " without editing stored signatures",
      function()
        local index = Index.new()
        local doc = add(
          index,
          language,
          "element.lua",
          [[local Element = {}
function Element:draw(x, y) end
function Element:reset() end
function Element.update(self, dt) end
Element.
Element:
]]
        )
        local dot = complete(index, doc, 5)
        local colon = complete(index, doc, 6)
        test.equal(dot.draw.tag.signature, "(self, x, y)")
        test.equal(dot.reset.tag.signature, "(self)")
        test.equal(dot.update.tag.signature, "(self, dt)")
        test.equal(colon.draw.tag.signature, "(x, y)")
        test.equal(colon.update.tag.signature, "(dt)")
        test.equal(colon.reset.tag.signature, "()")
        test.equal(index:lookup("draw")[1].signature, "(x, y)")
        test.equal(index:lookup("update")[1].signature, "(self, dt)")
      end
    )
  end

  for _, case in ipairs {
    {
      "Rust",
      "impl Box { fn create() {} fn show(&self, x: i32) {} }",
      "let item = Box::new();",
      "item.",
      "(x: i32)",
    },
    {
      "Python",
      "class Box:\n    def show(self, x): pass",
      "item = Box()",
      "item.",
      "(x)",
    },
    { "MoonScript", "class Box\n  show: (x) => x", "", "Box\\", "(x)" },
    {
      "Go",
      "type Box struct {}\nfunc (b Box) show(x int) {}",
      "",
      "Box.",
      "(b Box, x int)",
    },
    {
      "Zig",
      "const Box = struct { pub fn show(self: Box, x: i32) void {} };",
      "const item: Box = .{};",
      "item.",
      "(x: i32)",
    },
  } do
    local language, body, init, expression, signature = table.unpack(case)
    test.test("adapts the first argument in " .. language, function()
      local index = Index.new()
      local doc = add(
        index,
        language,
        "source",
        body .. "\n" .. init .. "\n" .. expression .. "\n"
      )
      local items = complete(index, doc, #doc.lines)
      test.ok(items.show)
      test.equal(items.show.tag.signature, signature)
      test.is_nil(items.create)
    end)
  end

  for _, case in ipairs {
    {
      "Kotlin",
      "class Box { companion object { fun create() {} } fun read() {} }\nval box = Box()",
    },
    {
      "Scala",
      "object Box { def create() {} }\nclass Box { def read() {} }\nval box = new Box()",
    },
    {
      "Ruby",
      "class Box\n  class << self\n    def create()\n    end\n  end\n  def read()\n  end\nend\nbox = Box.new()",
    },
  } do
    test.test(
      "keeps " .. case[1] .. " companion members on their type",
      function()
        local index = Index.new()
        local doc = add(index, case[1], "source", case[2] .. "\nBox.\nbox.\n")
        local class = complete(index, doc, #doc.lines - 1)
        local instance = complete(index, doc, #doc.lines)
        test.ok(class.create)
        test.is_nil(class.read)
        test.ok(instance.read)
        test.is_nil(instance.create)
      end
    )
  end

  test.test(
    "keeps explicit Python arguments on unbound and static methods",
    function()
      local index = Index.new()
      local doc = add(
        index,
        "Python",
        "source.py",
        [[class Box:
    def read(self, key): pass
    @staticmethod
    def parse(data): pass
    @classmethod
    def create(cls, size): pass
value = Box()
Box.
value.
]]
      )
      local class = complete(index, doc, 8)
      local instance = complete(index, doc, 9)
      test.equal(class.read.tag.signature, "(self, key)")
      test.equal(instance.read.tag.signature, "(key)")
      for _, items in ipairs { class, instance } do
        test.equal(items.create.tag.signature, "(size)")
        test.equal(items.parse.tag.signature, "(data)")
      end
    end
  )

  for _, case in ipairs {
    {
      "Ruby",
      "\n def self.create()\n end\n def read()\n end\nend\n",
      "value = Box.new()",
      ".",
      "value.",
    },
    { "JavaScript", "static create() {} read() {}", "const box = new Box();" },
    { "TypeScript", "static create() {} read() {}", "const box = new Box();" },
    {
      "Java",
      "public static void create() {} public void read() {}",
      "Box box = new Box();",
    },
    {
      "C#",
      "public static void create() {} public void read() {}",
      "Box box = new Box();",
    },
    { "D", "static void create() {} void read() {}", "Box box = new Box();" },
    {
      "Haxe",
      "static function create() {} function read() {}",
      "var box = new Box();",
    },
    {
      "PowerShell",
      "\n static [void] create() {}\n [void] read() {}\n",
      "[Box]$box = [Box]::new();",
      "::",
      "$box.",
      "[Box]",
    },
    {
      "Dart",
      "static void create() {} void read() {}",
      "Box box = new Box();",
    },
    { "C++", "public: static void create(); void read();", "Box box;", "::" },
    {
      "PHP",
      "static function create() {} function read() {}",
      "$box = new Box();",
      "::",
      "$box->",
    },
  } do
    local language, body, init, op, value = table.unpack(case)
    test.test("separates class and instance members in " .. language, function()
      local index = Index.new()
      local source = language == "Ruby" and "class Box" .. body
        or "class Box { " .. body .. " };\n"
      local doc = add(
        index,
        language,
        "source",
        source
          .. init
          .. "\n"
          .. (case[6] or "Box")
          .. (op or ".")
          .. "\n"
          .. (value or "box.")
          .. "\n"
      )
      local class = complete(index, doc, #doc.lines - 1)
      local instance = complete(index, doc, #doc.lines)
      test.ok(class.create)
      test.is_nil(class.read)
      test.ok(instance.read)
      test.is_nil(instance.create)
    end)
  end
end)

test.describe("Qualified declarations", function()
  test.test("matches forward declarations by scope and type family", function()
    local index = Index.new()
    local doc = add(
      index,
      "C++",
      "api.hpp",
      [[
namespace UI {
class Panel;
struct Opaque;
}
]]
    )
    add(
      index,
      "C++",
      "other.cpp",
      [[
namespace Network { class Panel {}; struct Opaque {}; }
namespace UI { union Opaque { int value; }; }
]]
    )
    add(index, "C++", "panel.cpp", "namespace UI { struct Panel {}; }")
    ---@param name string
    ---@param line integer
    local function target(name, line)
      local query = Context.at(index, doc, line, #doc.lines[line])
      local matches = index:definitions(name, doc.abs_filename, nil, query)
      test.equal(#matches, 1)
      return matches[1]
    end
    test.equal(target("Panel", 2).path, "panel.cpp")
    test.equal(target("Opaque", 3).path, "api.hpp")
  end)

  test.test(
    "follows an imported forward declaration to its fields and body",
    function()
      local index = Index.new()
      add(index, "C", "api.h", "typedef struct Node Handle;\n")
      add(index, "C", "impl.c", "struct Node { int count; };\n")
      local doc = add(
        index,
        "C",
        "client.c",
        [[
#include "api.h"
void check(Handle *node) {
  node->
}
]]
      )
      local items = complete(index, doc, 3)
      test.ok(items.count)
      local query = Context.at(index, doc, 2, 12)
      test.ok(query.preferred["api.h"])
      local matches = index:definitions("Node", "client.c", nil, query)
      test.equal(#matches, 1)
      test.equal(matches[1].path, "impl.c")
    end
  )

  test.test(
    "folds PHP declaration keywords without folding identifiers or aliases",
    function()
      local index = Index.new()
      add(
        index,
        "PHP",
        "library.php",
        [[<?php
Namespace Support\Public;
Interface Target { PUBLIC Function Send(); }
Trait Report { Public Function Warn() {} }
Class BaseLog { Public Function Flush() {} }
Namespace Service;
USE Support\Public\BaseLog AS ParentLog;
Class EventLog EXTENDS ParentLog IMPLEMENTS \Support\Public\Target {
  USE \Support\Public\Report;
  PUBLIC FUNCTION Send() {}
  PUBLIC FUNCTION Class() {}
  PRIVATE FUNCTION Internal() {}
}
]]
      )
      local doc = add(
        index,
        "PHP",
        "client.php",
        [[<?php
USE Service\EventLog AS Audit;
$logger = NEW Audit();
$logger->
]]
      )
      local methods = complete(index, doc, 4)
      test.ok(methods.Send and methods.Class and methods.Warn and methods.Flush)
      test.is_nil(methods.Internal)
      test.is_nil(methods.send)
      test.equal(index:lookup("Class")[1].scope, "Service.EventLog")
    end
  )

  test.test(
    "keeps separate PHP namespaces and alias targets in one file",
    function()
      local index = Index.new()
      add(
        index,
        "PHP",
        "types.php",
        [[<?php
namespace Shop\UI;
class Card extends Element {
  function render(): Receipt {}
}
class Element { function visible() {} }
class Receipt { function total() {} }
namespace Admin\UI;
class Card { function destroy() {} }
class Element { function hidden() {} }
class Receipt { function adminOnly() {} }
]]
      )
      local doc = add(
        index,
        "PHP",
        "app.php",
        [[<?php
namespace Shop\UI;
use Admin\UI\Card as Moderation;
use Admin\UI as BackOffice;
$x = new Card();
$x->
$y = new Moderation();
$y->
$z = new \Admin\UI\Card();
$z->
$a = new BackOffice\Card();
$a->
$x->render()->
\Shop\
\Shop\UI\
]]
      )
      local items, receiver, query = complete(index, doc, 6)
      test.ok(items.render and items.visible)
      test.is_nil(items.destroy)
      test.is_nil(items.hidden)
      test.equal(
        index:definitions("render", "app.php", receiver, query)[1].line,
        4
      )
      for _, line in ipairs { 8, 10, 12 } do
        local methods = complete(index, doc, line)
        test.ok(methods.destroy)
        test.is_nil(methods.render)
      end
      local chained = complete(index, doc, 13)
      test.ok(chained.total)
      test.is_nil(chained.adminOnly)
      local children = complete(index, doc, 14)
      test.ok(children.UI)
      test.is_nil(children.Card)
      local classes = complete(index, doc, 15)
      test.ok(classes.Card and classes.Receipt)
      test.is_nil(classes.destroy)
    end
  )

  test.test(
    "resolves grouped imports, qualified parameters and declaration-site return types",
    function()
      local index = Index.new()
      add(
        index,
        "PHP",
        "vendor.php",
        [[<?php
namespace Vendor\Lib {
 use Domain\Payment as Result;
 class Gateway { public function send(): Result {} }
}
namespace Domain { class Payment { function paid() {} } }
namespace Demo { class Payment { function wrong() {} } class Gateway { function wrong() {} } }
]]
      )
      local doc = add(
        index,
        "PHP",
        "main.php",
        [[<?php
namespace Demo;
use Vendor\Lib\{Gateway as Client, Token};
function process(Client $api, \Domain\Payment $p) {
 $api->
 $api->send()->
 $p->
}
]]
      )
      test.ok(complete(index, doc, 5).send)
      for _, line in ipairs { 6, 7 } do
        local items = complete(index, doc, line)
        test.ok(items.paid)
        test.is_nil(items.wrong)
      end
    end
  )

  for _, case in ipairs {
    {
      "Java",
      "package org.front;",
      "package org.back;",
      "import org.front.Box;",
      "Box item = new Box();",
    },
    {
      "C#",
      "namespace org.front;",
      "namespace org.back;",
      "using org.front;",
      "var item = new Box();",
    },
    {
      "Kotlin",
      "package org.front",
      "package org.back",
      "import org.front.Box as Visible",
      "val item: Visible = Visible()",
      "fun",
    },
    {
      "C++",
      "namespace org::front {",
      "namespace org::back {",
      "using namespace org::front;",
      "Box item;",
      "void",
      "};",
    },
  } do
    test.test(case[1] .. " separates same-named classes by package", function()
      local lang, index = case[1], Index.new()
      ---@param scope string
      ---@param name string
      local function definition(scope, name)
        return scope
          .. "\nclass Box { public "
          .. (case[6] or "void")
          .. " "
          .. name
          .. "() {} }"
          .. (case[7] or "")
      end
      add(index, lang, "first", definition(case[2], "right"))
      add(index, lang, "second", definition(case[3], "wrong"))
      local doc =
        add(index, lang, "main", case[4] .. "\n" .. case[5] .. "\nitem.\n")
      local items = complete(index, doc, 3)
      test.ok(items.right)
      test.is_nil(items.wrong)
    end)
  end
end)

test.describe("Instance receivers", function()
  for _, case in ipairs {
    {
      "Java",
      "class Base { public int inherited() {} }",
      "class Child extends Base { public void run() {",
      "this.",
      "super.",
    },
    {
      "C#",
      "class Base { public int inherited() {} }",
      "class Child : Base { public void run() {",
      "this.",
      "base.",
    },
    {
      "Python",
      "class Base:\n    def inherited(self): pass",
      "class Child(Base):\n    def run(self):",
      "        self.",
      "        super().",
    },
    {
      "Kotlin",
      "open class Base { fun inherited() {} }",
      "class Child(val a: Int) : Base() { fun run() {",
      "this.",
      "super.",
    },
    {
      "JavaScript",
      "class Base { inherited() {} }",
      "class Child extends Base { run() {",
      "this.",
      "super.",
    },
    {
      "Swift",
      "class Base { func inherited() {} }",
      "class Child : Base { func run() {",
      "self.",
      "super.",
    },
  } do
    test.test(case[1] .. " separates instance and base calls", function()
      local index = Index.new()
      add(index, case[1], "base", case[2])
      local doc = add(
        index,
        case[1],
        "child",
        table.concat({ case[3], case[4], case[5], "" }, "\n")
      )
      local _, newlines = case[3]:gsub("\n", "")
      local own = complete(index, doc, newlines + 2)
      local parent = complete(index, doc, newlines + 3)
      test.ok(own.run and own.inherited)
      test.ok(parent.inherited)
      test.is_nil(parent.run)
    end)
  end

  test.test(
    "distinguishes declaring type and late-bound fluent returns",
    function()
      local index = Index.new()
      local doc = add(
        index,
        "PHP",
        "late.php",
        [[<?php
namespace Demo;
class Base {
 function chain(): static { return $this; }
 function baseType(): self { return $this; }
}
class Child extends Base { function childOnly() {} }
$record = new Child();
$record->chain()->
$record->baseType()->
]]
      )
      test.ok(complete(index, doc, 9).childOnly)
      local parent = complete(index, doc, 10)
      test.ok(parent.chain)
      test.is_nil(parent.childOnly)
    end
  )

  test.test(
    "follows imported bases, traits, overrides and implementations by namespace",
    function()
      local index = Index.new()
      add(
        index,
        "PHP",
        "lib.php",
        [[<?php
namespace PublicApi;
class Base { function inherited() {} function replaced() {} private function hidden() {} }
trait Labels { function label() {} }
namespace Other;
class Base { function wrong() {} }
class Unrelated extends Base {}
]]
      )
      local doc = add(
        index,
        "PHP",
        "client.php",
        [[<?php
namespace Client;
use PublicApi\Base as ParentClass;
use PublicApi\Labels;
class Child extends ParentClass {
 use Labels;
 function replaced() {
  $this->
  parent::
 }
}
class Leaf extends Child {}
]]
      )
      local items, receiver, query = complete(index, doc, 8)
      test.ok(items.inherited and items.label and items.replaced)
      test.is_nil(items.wrong)
      test.is_nil(items.hidden)
      test.equal(
        index:definitions("replaced", "client.php", receiver, query)[1].line,
        7
      )
      items, receiver, query = complete(index, doc, 9)
      test.ok(items.inherited)
      test.is_nil(items.label)
      test.equal(
        index:definitions("replaced", "client.php", receiver, query)[1].line,
        3
      )
      local children = index:implementations(
        "ParentClass",
        "client.php",
        Context.at(index, doc, 5, 21)
      )
      test.equal(#children, 2)
      test.equal(children[1].name, "Child")
      test.equal(children[2].name, "Leaf")
      test.equal(
        #index:implementations("Base", "lib.php", { namespace = "PublicApi" }),
        2
      )
    end
  )

  test.test(
    "inherits the returned Lua table through a renamed require",
    function()
      local index = Index.new()
      add(
        index,
        "Lua",
        "view.lua",
        [[local View = {}
function View:draw() end
function View:update() end
return View
]]
      )
      add(index, "Lua", "other.lua", "function View:wrong() end\n")
      local doc = add(
        index,
        "Lua",
        "main.lua",
        [[local Parent = require "view"
local Panel = Parent:extend()
function Panel:update()
  self:
end
]]
      )
      local items = complete(index, doc, 4)
      test.ok(items.draw and items.update)
      test.is_nil(items.wrong)
      test.equal(items.update.tag.path, "main.lua")
    end
  )

  test.test(
    "binds implicit Lua self, captured receivers and a shadowing local",
    function()
      local index = Index.new()
      local doc = add(
        index,
        "Lua",
        "lib.lua",
        [[local Widget, Other = {}, {}
function Widget:init()
  self.title = "Demo"
  self.child = Other:new()
end
function Other:delete() end
function Widget:start()
  local function later()
    self.
    self.child:
  end
  do
    local self = Other:new()
    self:
  end
  self:
end
function Widget.update(self)
  self.
end
]]
      )
      for _, n in ipairs { 9, 19 } do
        local methods = complete(index, doc, n)
        test.ok(
          methods.title and methods.child and methods.start and methods.init
        )
        test.is_nil(methods.delete)
      end
      local methods = complete(index, doc, 16)
      test.ok(methods.start and methods.init)
      test.is_nil(methods.title)
      test.is_nil(methods.child)
      for _, n in ipairs { 10, 14 } do
        local methods = complete(index, doc, n)
        test.ok(methods.delete)
        test.is_nil(methods.start)
      end
    end
  )

  for _, case in ipairs {
    { "JavaScript", "class Box { run() {", "this", ".", "} }" },
    { "PHP", "<?php class Box { function run() {", "$this", "->", "} }" },
    { "TypeScript", "class Box { run() {", "this", "?.", "} }" },
    { "Python", "class Box:\n    def run(self):", "self", ".", "" },
  } do
    test.test("tracks assigned instance fields in " .. case[1], function()
      local code = case[2]
        .. "\n        "
        .. case[3]
        .. (case[1] == "PHP" and "->" or ".")
        .. "label = 'demo'\n        "
        .. case[3]
        .. case[4]
        .. "\n"
        .. case[5]
      local index = Index.new()
      local doc = add(index, case[1], "lib", code)
      local methods = complete(index, doc, case[1] == "Python" and 4 or 3)
      test.ok(methods.label and methods.run)
    end)
  end

  test.test(
    "recognizes only operators declared by the active package",
    function()
      local Languages = require "plugins.slp.protocol.languages"
      test.is_nil(Languages.accessor("PHP", "$card."))
      test.is_nil(Languages.accessor("PHP", "$card>"))
      test.is_nil(Languages.accessor("Lua", "obj->"))
      test.is_nil(Languages.accessor("CSS", "color:"))
      test.equal(Languages.accessor("PHP", "$card?->"), 5)
      test.equal(Languages.accessor("C++", "std::"), 3)
      test.equal(Languages.accessor("Fortran", "item%"), 4)
      test.equal(Languages.accessor("Buzz", "std\\"), 3)
      test.equal(Languages.accessor("Blade", "self."), 4)
    end
  )

  test.test(
    "keeps only explicit module exports and follows aliases to the original factory",
    function()
      local index = Index.new()
      add(
        index,
        "JavaScript",
        "src/ui.js",
        [[class Panel { draw() {} }
function build() { const view = new Panel(); return view; }
function internal() {}
export { build as create, build as make };
export default Panel;
]]
      )
      local doc = add(
        index,
        "JavaScript",
        "src/main.js",
        [[import * as ui from "./ui";
import Screen, { create as factory } from "./ui";
ui.
ui.create().
factory().
const screen = new Screen();
screen.
]]
      )
      local public, receiver, query = complete(index, doc, 3)
      test.ok(public.create and public.make and public.default)
      test.is_nil(public.internal)
      test.is_nil(public.build)
      test.is_nil(public.draw)
      test.equal(
        index:definitions("create", "src/main.js", receiver, query)[1].line,
        2
      )
      for _, line in ipairs { 4, 5, 7 } do
        local items = complete(index, doc, line)
        test.ok(items.draw)
        test.is_nil(items.internal)
      end
    end
  )

  test.test(
    "resolves multiple Python bases, public names and constructed results",
    function()
      local index = Index.new()
      add(
        index,
        "Python",
        "models.py",
        [[__all__ = ['create', 'Child']
class Base:
    def inherited(self): pass
class Other:
    def second(self): pass
class Child(Base, Other):
    def local_action(self): pass
def create():
    return Child()
def hidden(): pass
]]
      )
      local doc = add(
        index,
        "Python",
        "client.py",
        "import models\nmodels.\nmodels.create().\n"
      )
      local names = complete(index, doc, 2)
      test.ok(names.create and names.Child)
      test.is_nil(names.hidden)
      test.is_nil(names.Base)
      local members = complete(index, doc, 3)
      test.ok(members.inherited and members.second and members.local_action)
      test.is_nil(members.hidden)
    end
  )

  test.test(
    "follows metatable factories and assigned inheritance across Lua files",
    function()
      local index = Index.new()
      add(
        index,
        "Lua",
        "view.lua",
        [[local Base = {}
function Base:paint() end
local View = setmetatable({}, { __index = Base })
function View:show() end
local hidden = {}
function hidden:leak() end
function View.create()
  return setmetatable({}, View)
end
return View
]]
      )
      local doc = add(
        index,
        "Lua",
        "main.lua",
        [[local ui = require "view"
local v = ui.create()
v:
ui.create():
]]
      )
      for _, line in ipairs { 3, 4 } do
        local names = complete(index, doc, line)
        test.ok(names.paint and names.show)
        test.is_nil(names.leak)
      end
    end
  )

  test.test(
    "retains a factory's imported result and filters unrelated classes",
    function()
      local index = Index.new()
      add(
        index,
        "JavaScript",
        "src/panel.js",
        "export class Panel { show() {} }"
      )
      add(
        index,
        "JavaScript",
        "src/other.js",
        "export class Panel { hide() {} }"
      )
      add(
        index,
        "JavaScript",
        "src/factory.js",
        [[import { Panel as Screen } from "./panel";
export function create() {
  return new Screen();
}
]]
      )
      local doc = add(
        index,
        "JavaScript",
        "src/main.js",
        [[import { create } from "./factory";
create().
]]
      )
      local items = complete(index, doc, 2)
      test.ok(items.show)
      test.is_nil(items.hide)
    end
  )

  test.test(
    "includes inherited members of a returned class with no methods of its own",
    function()
      local index = Index.new()
      add(
        index,
        "Lua",
        "base.lua",
        "local Base = {}\nfunction Base:draw() end\nreturn Base"
      )
      add(
        index,
        "Lua",
        "child.lua",
        'local Base = require "base"\nlocal Child = Base:extend()\nreturn Child'
      )
      local doc =
        add(index, "Lua", "app.lua", 'local View = require "child"\nView:')
      local methods = complete(index, doc, 2)
      test.ok(methods.draw)
      test.equal(methods.draw.tag.path, "base.lua")
      test.is_nil(methods.Child)
    end
  )
end)

test.describe("LuaCATS types", function()
  ---@param source string
  local function inspect(source)
    local index = Index.new()
    local doc = add(index, "Lua", "types.lua", [=[
---@class example.A
---@field public alpha number
---@field private secret number
---@field protected inherited boolean
---@field [integer] example.B
---@operator add(example.A): example.B
---@operator call: example.B

---@class example.B
---@field beta string

---@class (exact) Both : example.A, example.B
---@field own string

---@alias Either example.A | example.B
]=] .. "\n" .. source)
    ---@param expr string
    ---@param nth? integer
    return function(expr, nth)
      for i, line in ipairs(doc.lines) do
        if line == expr .. ".\n" then
          if (nth or 1) == 1 then return complete(index, doc, i) end
          nth = nth - 1
        end
      end
      error("missing expression " .. expr)
    end
  end

  test.test(
    "projects indexers, tuples, optional fields, records and maps without leaking table functions",
    function()
      local at = inspect([=[
---@type [example.A, example.B]
local pair
pair[2].
---@type table<string, example.B>
local map
map['key'].
---@type (example.A | example.B)[]
local many
many[1].
---@type {foo?: example.A, nested: {bar: example.B}}
local record
record.
record.foo.
record.nested.
record.nested.bar.
---@type { [string]: example.A }
local dict
dict['foo'].
---@type example.A
local array
array[1].
]=])
      test.ok(at("pair[2]").beta)
      test.is_nil(at("pair[2]").alpha)
      test.ok(at("map['key']").beta)
      test.ok(at("many[1]").alpha and at("many[1]").beta)
      test.ok(at("record").foo and at("record").nested)
      test.is_nil(at("record").sort)
      test.ok(at("record.foo").alpha)
      test.ok(at("record.nested").bar)
      test.ok(at("record.nested.bar").beta)
      test.ok(at("dict['foo']").alpha)
      test.ok(at("array[1]").beta)
    end
  )

  test.test(
    "combines bases, access control, casts and operator results at the caret",
    function()
      local at = inspect([=[
---@type Either
local ab
ab.
---@cast ab -example.A
ab.
---@cast ab +example.A, +?
ab.
---@type Both
local c
c.
function Both:method()
self.
end
---@type example.A
local a
a().
local sum=a + a
sum.
local asserted = other --[[@as example.B]]
asserted.
local assertedList = other --[==[@as example.A[]]==]
assertedList[1].
(other --[[@as example.B]]).
]=])
      test.ok(at("ab").alpha and at("ab").beta)
      test.is_nil(at("ab", 2).alpha)
      test.ok(at("ab", 2).beta)
      test.ok(at("ab", 3).alpha)
      local child = at("c")
      test.ok(child.own and child.alpha and child.beta)
      test.is_nil(child.secret)
      test.is_nil(child.inherited)
      test.ok(at("self").inherited)
      test.is_nil(at("self").secret)
      test.ok(at("a()").beta)
      test.ok(at("sum").beta)
      test.ok(at("asserted").beta)
      test.ok(at("assertedList[1]").alpha)
      test.ok(at("(other --[[@as example.B]])").beta)
    end
  )

  test.test(
    "substitutes class, parent, alias and method type parameters without modifying the declaration",
    function()
      local at = inspect([=[
---@class Box<T>
---@field value T
---@field get fun(self: Box<T>): T
---@field identity fun<R>(item: R): R

---@alias Response<T> {item: T}
---@type Response<example.B>
local response
response.item.
---@type Box<example.A>
local box
box.
box.value.
box:get().
---@type example.B
local b
box.identity(b).
---@class Child : Box<example.B>
---@type Child
local other
other:get().
---@class Dict<T>: { [string]: T }
---@type Dict<example.B>
local any
any['x'].
]=])
      test.ok(at("response.item").beta)
      test.equal(at("box").value.tag.typeref, "example.A")
      test.ok(at("box.value").alpha and at("box:get()").alpha)
      test.ok(at("box.identity(b)").beta)
      test.ok(at("other:get()").beta)
      test.is_nil(at("other:get()").alpha)
      test.ok(at("any['x']").beta)
    end
  )

  test.test(
    "selects documented returns by slot, receiver, literal overload and generic argument",
    function()
      local at = inspect([=[
---@generic T
---@param name `T`
---@return T
function make(name) end
make("example.A").
---@generic T
---@param thing T
---@return T, T[]
function identity(thing) end
---@type example.B
local b
local id, copies = identity(b)
id.
copies[1].
---@return example.B
---@overload fun(name: "a"): example.A
---@overload fun(index: integer): example.A
function create(name) end
create("a").
create("b").
create(1).
---@type fun(x: integer): example.A
local callback
callback(1).
---@type example.A, example.B
local left, right
left.
right.
---@return example.B ok
---@return example.A err # error record
function run() end
left, right = run()
left.
right.
local first, second = identity(
  b
)
first.
second[1].
local function read()
  local data
  data = create("a")
data.
end
]=])
      test.ok(at('make("example.A")').alpha)
      test.ok(at("id").beta and at("copies[1]").beta)
      test.ok(at('create("a")').alpha and at('create("b")').beta)
      test.ok(at("create(1)").alpha)
      test.ok(at("callback(1)").alpha)
      test.ok(at("left").alpha and at("right").beta)
      test.ok(at("left", 2).beta and at("right", 2).alpha)
      test.ok(at("first").beta and at("second[1]").beta)
      test.ok(at("data").alpha)
    end
  )
end)

test.describe("LuaCATS contracts", function()
  test.test(
    "keeps type-only declarations, injected fields and package members off the public object",
    function()
      local index = Index.new()
      local api = add(
        index,
        "Lua",
        "contract.lua",
        [[---@class (exact) Options
---@field public active boolean
local Options={}
Options.unexpected=1
---@package
function Options:internal() end
---@class Options.Metadata
---@field name string

Options.
]]
      )
      local public = add(
        index,
        "Lua",
        "client.lua",
        [[---@type Options
local options
options.
]]
      )
      local same = complete(index, api, 10)
      test.ok(same.internal and same.active)
      test.is_nil(same.unexpected)
      test.is_nil(same.Metadata)
      local other = complete(index, public, 3)
      test.ok(other.active)
      test.is_nil(other.internal)
      test.is_nil(other.unexpected)
      test.is_nil(other.Metadata)
    end
  )
end)
