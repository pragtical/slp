---Describe PHPDoc tags, type positions and parameter spellings.

---Build a PHPDoc property tag with an example and parameter spelling.
---@param description string
---@param name string
local function property(description, name)
  return { description, "/** @" .. name .. " string $title Page title. */" }
end

return {
  markers = { "@" },
  blocks = { { "/**", "*/", "^%*?%s*" } },
  skip = { "^%s*#%[.-%]%s*$" },
  tags = {
    param = {
      "Describe an argument. The type is optional, the variable includes its dollar sign.",
      "/** @param string $text Text to parse. */\nfunction parse(string $text): void {}",
      target = "parameter",
      sigil = "$",
      word = "[%w_$]+",
      prefixes = { "%s+[^%s$%.]%S*%s+%.*", "%s+%.*" },
    },
    ["return"] = {
      "Describe the return type and value.",
      "/** @return string[] Lines without terminators. */",
      target = "result",
    },
    throws = {
      "Explain when an exception is thrown.",
      "/** @throws InvalidArgumentException If the path is empty. */",
    },
    var = {
      "Specify the type of a variable or property.",
      "/** @var array<string, int> $counts */",
    },
    property = property("Document a magic property.", "property"),
    ["property-read"] = property(
      "Document a readable magic property.",
      "property-read"
    ),
    ["property-write"] = property(
      "Document a writable magic property.",
      "property-write"
    ),
    method = {
      "Describe a method dispatched through a magic call.",
      "/** @method string getName() Fetch the display name. */",
    },
    template = {
      "Declare a generic type for static analysis.",
      "/** @template T of Model */",
    },
    extends = {
      "Specify the type arguments supplied to a parent.",
      "/** @extends Collection<User> */",
    },
    implements = {
      "Specify the arguments to an implemented interface.",
      "/** @implements IteratorAggregate<int, User> */",
    },
    mixin = {
      "Identify a class whose members are forwarded.",
      "/** @mixin Logger */",
    },
    see = { "Point to related documentation.", "/** @see Parser::parse() */" },
    since = { "Record the first supporting version.", "/** @since 2.1.0 */" },
    deprecated = {
      "State the deprecation version and replacement.",
      "/** @deprecated 2.1.0 Use parse() instead. */",
    },
    internal = {
      "Mark code intended for internal use.",
      "/** @internal Used by the dispatcher. */",
    },
  },
}
