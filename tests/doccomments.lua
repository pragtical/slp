---Verify tag examples and declaration-aware documentation suggestions.

local test = require "core.test"
local Languages = require "plugins.slp.protocol.languages"
local Scanner = require "plugins.slp.scanners.scanner"
local Comments = require "plugins.slp.completion.doccomments"

---Request documentation suggestions at the marked byte position.
---@param language string
---@param source string
local function at(language, source)
  local pos = assert(source:find("¦", 1, true))
  local left = source:sub(1, pos - 1)
  local _, rows = left:gsub("\n", "")
  local doc = { lines = Scanner.lines(left .. source:sub(pos + #"¦")) }
  local col = #left:match("[^\n]*$") + 1
  local site =
    Comments.site(Languages.rules(language), language, doc, rows + 1, col)
  return site and site.items or {}, site
end

test.describe("Documentation completion", function()
  local samples = {
    ["C#"] = '/// <param name="te¦">The input.</param>\npublic int split(string text) {}',
    Swift = "/// - Parameter te¦: Input.\nfunc split(_ text: String) {}",
    C3 = "<*\n @param [in] te¦\n*>\nfn int split(char* text) {}",
    Ruby = "# @param [String] te¦\ndef split(text)\nend",
    R = "#' @param te¦\nsplit <- function(text) {}",
    Buzz = "/// @param te¦\nexport fun split(text: str) > void {}",
    Blade = "/** @param string te¦ */\ndef split(text) {}",
    Zig = "/// @param te¦\nfn split(text: []const u8) void {}",
    GDScript = "## Split [param te¦]\nfunc split(text: String):\n  pass",
    Dart = "/// Split [te¦]\nvoid split(String text) {}",
    Lua = "---@param te¦\nlocal function split(text, mode) end",
    Teal = "---@param te¦\nlocal function split(text: string) end",
    Nelua = "---@param te¦\nlocal function split(text: string) end",
    ["PICO-8"] = "---@param te¦\nfunction split(text) end",
    C = "/*! @param[in] te¦ */\nint split(const char *text);",
    ["C++"] = "/// \\param te¦\nvoid split(const char *text);",
    ["Objective-C"] = "/// @param te¦\n- (void)split:(NSString *)text;",
    GLSL = "/// @param te¦\nfloat split(float text) {}",
    HLSL = "/// @param te¦\nfloat split(float text) {}",
    AngelScript = "/// @param te¦\nvoid split(string text);",
    JavaScript = "/**\n * @param {string} te¦\n */\nfunction split(text) {}",
    TypeScript = "/** @param te¦ */\nsplit(text: string): void {}",
    PHP = "/**\n * @param string $te¦\n */\npublic static function split(\n  string $text\n): int {}",
    Java = "/** @param te¦ */\npublic int split(String text) {}",
    Kotlin = "/** @param te¦ */\nfun split(text: String) {}",
    Scala = "/** @param te¦ */\ndef split(text: String) = text",
    Haxe = "/** @param te¦ */\nfunction split(text:String) {}",
    Groovy = "/** @param te¦ */\ndef split(String text) {}",
  }
  for language, source in pairs(samples) do
    test.test(language .. " completes a documented parameter", function()
      local items = at(language, source)
      local name = language == "PHP" and "$text" or "text"
      test.ok(items[name], source)
      test.equal(items[name].tag.kind, "parameter")
      test.contains(items[name].desc, "split")
      test.is_nil(items.mode)
    end)
  end

  test.test(
    "limits the list to undocumented parameters of the next method",
    function()
      local items = at(
        "Lua",
        [[local text = "outer"
---@param alpha string
---@param ¦
---@param width? integer
function Doc:split(
  alpha, text,
  width, ...
) end
local function split(unrelated) end]]
      )
      test.ok(items.text and items["..."])
      test.is_nil(items.alpha)
      test.is_nil(items.width)
      test.is_nil(items.unrelated)
      test.is_nil(items.self)
      test.ok(
        at("Lua", "---@param text¦\nlocal split = function(text) end").text
      )
    end
  )

  test.test(
    "matches a table name and direct fields before returning to Lua type completion",
    function()
      local src = "\nlocal Config = { title = 'name', nested = { other = 2 } }"
      test.ok(at("Lua", "---@class Con¦" .. src).Config)
      test.ok(at("Lua", "---@enum Con¦" .. src).Config)
      local items = at("Lua", "---@class Config\n---@field private ¦" .. src)
      test.ok(items.title and items.nested)
      test.is_nil(items.other)
      local _, site = at("Lua", "---@field private title str¦" .. src)
      test.is_nil(site)
    end
  )

  test.test(
    "recognizes the immediate declaration across decorators and type lines",
    function()
      test.ok(
        at("C", "/// @param t¦\nstatic int\nsplit(char *text, int mode);").text
      )
      test.ok(
        at(
          "C++",
          "/// @tparam ¦\ntemplate<typename T, class U>\nvoid split(T text, U mode);"
        ).U
      )
      test.ok(
        at("C++", "/// @param ¦\ntemplate<class T>\nvoid split(T text);").text
      )
      test.ok(
        at(
          "Java",
          "/** @param ¦ */\n@Override\npublic int split(String text) {}"
        ).text
      )
      test.ok(
        at("Java", "/// @throws IO¦\nint read() throws IOException {}").IOException
      )
      test.ok(
        at("PHP", "/** @return in¦ */\n#[Pure]\nfunction split(): int {}").int
      )
      test.ok(
        at("PHP", "/** @param string te¦ */\nfunction split($text) {}")["$text"]
      )
      local props = at(
        "Kotlin",
        "/** @property ¦ */\nclass Box(val text: String, var count: Int, mode: Int) {}"
      )
      test.ok(props.text and props.count)
      test.is_nil(props.mode)
      test.is_nil(props.val)
      test.is_nil(props.var)
    end
  )

  test.test(
    "matches optional arguments, alternate tag names and repeatable links",
    function()
      local items = at(
        "JavaScript",
        [[/**
 * @arg {string} path - File to open.
 * @param {string} [¦]
 */
export const split = (text, path = '') => text;]]
      )
      test.ok(items.text)
      test.is_nil(items.path)
      local variables = at(
        "PHP",
        [[/**
 * @param $path File to open.
 * @param string ¦
 */
function split($text, $path) {}]]
      )
      test.ok(variables["$text"])
      test.is_nil(variables["$path"])
      test.ok(
        at(
          "TypeScript",
          "/** @param te¦ */\npublic static split(text: string): void {}"
        ).text
      )
      test.ok(
        at(
          "C#",
          [[/// <summary>Split <paramref name="te¦"/> here.</summary>
/// <param name="text">The input.</param>
void split(string text) {}]]
        ).text
      )
    end
  )

  test.test(
    "does not look through unrelated declarations, comments or strings",
    function()
      for _, source in ipairs {
        "-- @param te¦\nfunction split(text) end",
        "--- Contact team@pa¦",
        "local s = [[\n---@param te¦\nfunction split(text) end\n]]",
        "---@param ¦\nlocal value = 42\nfunction split(text) end",
        "---@param ¦\n\nfunction split(text) end",
        "---@param te¦",
        "---@param te¦\nlocal function split(",
      } do
        test.is_nil(next((at("Lua", source))), source)
      end
      test.is_nil(
        next((at("JavaScript", "/* @param te¦ */\nfunction split(text) {}")))
      )
      test.is_nil(
        next((at("Java", "/** @param te¦\nvoid split(String text) {}")))
      )
      test.is_nil(next((at("JSON", '"@param ¦"'))))
    end
  )

  test.test(
    "shows an example for every configured tag and covers every package",
    function()
      for _, language in ipairs(Languages.list()) do
        local spec = Languages.rules_for(language).doc_comments
        if spec then
          test.ok(samples[language], language)
          local opener = spec.lines and spec.lines[1] or spec.blocks[1][1]
          local tags = at(language, opener .. " " .. spec.markers[1] .. "¦")
          for name, entry in pairs(spec.tags) do
            test.ok(
              entry[1] and entry[2] and entry[2]:find(name, 1, true),
              language .. " " .. name
            )
            if name ~= "" then
              test.ok(tags[name], language .. " " .. name)
              test.contains(tags[name].desc, entry[2])
            end
          end
        end
      end
    end
  )
end)
