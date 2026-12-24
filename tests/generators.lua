---Check offline interface generation against reproducible local fixtures.

local test = require "core.test"
local core = require "core"
local Documentation = require "plugins.slp.protocol.documentation"
local generator = require "plugins.slp.tools.generator"
local reader = require "plugins.slp.scanners.interface"
local scanner = require "plugins.slp.scanners.scanner"
local sha256 = require "plugins.slp.tools.sha256"
local declarations = require "plugins.slp.tools.typeshed"

test.describe("Catalog generators", function()
  test.test(
    "writes SDK members with their own scope and inherited import",
    function()
      local writer = require "plugins.slp.tools.interfaces"
      local method = {
        kind = "method",
        name = "read",
        description = "Read a block.",
        parameters = { { name = "size", typeref = "int", default = "1" } },
        typeref = "bytes",
      }
      local entries = writer.flatten {
        {
          name = "io",
          kind = "module",
          requires = { module = "io", statement = "import io" },
          members = { { name = "File", kind = "class", members = { method } } },
        },
        { name = "Buffer", kind = "class", members = { method } },
      }
      test.equal(entries[2].container, "io.File")
      test.equal(entries[3].signature, "(size: int = 1)")
      test.contains(
        writer.annotations { entries[3] },
        [[
--- Read a block.
---@method read
---@scope io.File
---@requires io import io
---@param size: int = 1
---@return bytes]]
      )
      test.equal(entries[5].scope, "Buffer")
      test.is_nil(entries[5].extra.requires)
    end
  )

  test.test(
    "compares external inventories by scope, signature and repeated names",
    function()
      local include, result =
        generator.inventory("A.open\r\nA.open(int)\nA.open(int)\nclose\n")
      include { name = "open", scope = "B", signature = "(int)" }
      include { name = "open", scope = "A", signature = "(int)" }
      include { name = "open", scope = "A", signature = "(string)" }
      include { name = "close" }
      local count, missing = result()
      test.equal(count, 1)
      test.equal(missing["A.open(int)"], 1)
      include { name = "open", scope = "A", signature = "(int)" }
      test.equal((result()), 0)
      test.not_ok(pcall(generator.inventory, " \r\n"))
    end
  )

  test.test(
    "rejects SDK placeholders while allowing symbols named TODO",
    function()
      test.not_ok(Documentation.has_summary("XXX to be provided"))
      test.not_ok(
        Documentation.has_summary(" [Reference](https://example.org) ")
      )
      test.not_ok(Documentation.has_summary("TODO: implement or deprecate"))
      test.not_ok(Documentation.has_summary("todo(author): review this"))
      test.ok(Documentation.has_summary("TODO returns an empty context."))
    end
  )

  ---Refresh a disposable interface and parse the generated declarations.
  ---@param package string
  ---@param previous string
  ---@param source string
  local function refresh(package, previous, source)
    local syntax =
      require("plugins.slp.languages." .. package .. ".rules").interface
    local path = core.temp_filename("." .. syntax.extension)
    generator.write(path, previous)
    local ok, result = pcall(generator.preserve, path, source, syntax)
    os.remove(path)
    assert(ok, result)
    return reader.scan(syntax, path, scanner.lines(result))
  end

  test.test("keeps prose with its original receiver and overload", function()
    local tags = refresh(
      "ruby",
      [[
class A::Reader
  # Read the next byte.
  def read: () -> Integer
end
]],
      [[
class B::Reader
  def read: () -> Integer
end
class A::Reader
  def read: (Integer count) -> String
  def read: () -> Integer
end
]]
    )
    test.is_nil(tags[2].documentation)
    test.is_nil(tags[4].documentation)
    test.equal(tags[5].documentation, "Read the next byte.")
  end)

  test.test(
    "keeps current parameter annotations when restoring a summary",
    function()
      local declaration = "fn int count(int n);\n"
      local tags = refresh(
        "c3",
        '<*\nCount the entries.\n@param n : "Old description"\n*>\n'
          .. declaration,
        '<*\n@param n : "New description"\n*>\n' .. declaration
      )
      test.contains(tags[1].documentation, "Count the entries.")
      test.equal(tags[1].parameters[1].documentation, "New description")
    end
  )

  test.test(
    "preserves distinct summaries for repeated generic signatures",
    function()
      local declaration = "T parse(T)(string input);\n"
      local previous = "/// Read an integer.\n"
        .. declaration
        .. "/// Read a float.\n"
        .. declaration
      local tags = refresh("d", previous, declaration .. declaration)
      test.equal(tags[1].name, "parse")
      test.equal(tags[1].signature, "(T)(string input)")
      test.equal(tags[1].documentation, "Read an integer.")
      test.equal(tags[2].documentation, "Read a float.")
    end
  )

  test.test(
    "keeps module docstrings separate from updated function descriptions",
    function()
      local tags = refresh(
        "elixir",
        [[
defmodule Demo do
  @moduledoc """
  Module description.
  """
  @doc """
  Old description.
  """
  @spec run() :: atom()
end
]],
        [[
defmodule Demo do
  @doc """
  New description.
  """
  @spec run() :: atom()
end
]]
      )
      test.equal(tags[1].documentation, "Module description.")
      test.equal(tags[2].documentation, "New description.")
    end
  )

  test.test("retains long keyword-only overloads from Typeshed", function()
    local options = {}
    for i = 1, 80 do
      options[i] = "option" .. i .. ": str = ..."
    end
    local header = "def configure(*, "
      .. table.concat(options, ", ")
      .. ") -> None: ..."
    local symbols =
      declarations(header .. "\ndef configure(name: str) -> str: ...")
    test.equal(#symbols, 2)
    test.contains(symbols[1].signature, "option80")
  end)

  test.test(
    "checks the CSS download digest across padding and block boundaries",
    function()
      test.equal(
        sha256(""),
        "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
      )
      test.equal(
        sha256("abc"),
        "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad"
      )
      test.equal(
        sha256("abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq"),
        "248d6a61d20638b8e5c026930c3e6039a33ce45964ff2167f6ecedd419db06c1"
      )
    end
  )

  test.test("resolves Python exports without importing the module", function()
    local base = declarations([[
class Channel:
    size: int
    async def close(self) -> None: ...
    class Message:
        value: bytes
async def receive(delay: float) -> Channel: ...
]])
    local items = declarations(
      [[
from .transport import (Channel as Channel, receive as receive, helper)
]],
      function(mod)
        test.equal(mod, ".transport")
        return base
      end
    )
    test.equal(#items, 2)
    test.equal(items[1].members[1].typeref, "int")
    test.equal(items[1].members[2].kind, "coroutine")
    test.equal(items[1].members[3].members[1].name, "value")
    test.equal(items[2].signature, "(delay: float)")
  end)

  test.test(
    "reads conditional overloads and properties from Python stubs",
    function()
      local symbols = declarations([=[
"""Documentation
def fake() -> int: ...
"""
class Example(Parent, Generic[T]):
    @property
    def visible(self) -> bool: ...
    def _private(self) -> str: ...
    if sys.version_info >= (3, 12):
        def parse(
            self, /, data: dict[str, tuple[int, int]],
            label: str = "a,#()",  # punctuation in the default is literal
        ) -> Self: ...
    else:
        def parse(self, /, data: bytes) -> Self: ...
class _Hidden:
    def other(self) -> int: ...
def open_file(mode: int = 0o644) -> None: ...
]=])
      test.equal(#symbols, 2)
      test.equal(symbols[1].inherits, "Parent")
      local methods = symbols[1].members
      test.equal(#methods, 3)
      test.equal(methods[1].kind, "property")
      test.equal(methods[1].typeref, "bool")
      test.equal(
        methods[2].signature,
        "(data: dict[str, tuple[int, int]], label: str='a,#()')"
      )
      test.equal(methods[2].typeref, "Example")
      test.equal(methods[3].signature, "(data: bytes)")
      test.equal(symbols[2].signature, "(mode: int=420)")
    end
  )
end)
