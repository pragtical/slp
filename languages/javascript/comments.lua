---Define JSDoc tag examples and argument completion.

---Describe a parameter tag with an optional type and default value.
---@param keyword string
local function parameter(keyword)
  return {
    "Describe a parameter, optionally including its type and default.",
    "/** @"
      .. keyword
      .. " {string} text - Text to parse. */\nfunction parse(text) {}",
    target = "parameter",
    param_pattern = "^([%w_$]+)%s+%-?%s*(.+)",
    prefixes = { "%s+%b{}%s+%[?", "%s+%[?" },
  }
end

return {
  markers = { "@" },
  blocks = { { "/**", "*/", "^%*?%s*" } },
  word = "[%w_$]+",
  heads = {
    "^%s*([%w_$]+)%s*(%b())%s*[:{]",
    "^%s*[%w_$]+%s+([%w_$]+)%s*(%b())%s*[:{]",
    "^%s*[%w_$]+%s+[%w_$]+%s+([%w_$]+)%s*(%b())%s*[:{]",
    "^%s*([%w_$]+)%s*:%s*function%s*(%b())",
  },
  argument = "^%.*([%w_$]+)",
  tags = {
    param = parameter("param"),
    arg = parameter("arg"),
    argument = parameter("argument"),
    returns = {
      "Document the result type and meaning.",
      "/** @returns {number} The item count. */",
    },
    ["return"] = {
      "Describe the result of this function.",
      "/** @return {boolean} Whether the key exists. */",
    },
    throws = {
      "Explain which error can be thrown and why.",
      "/** @throws {RangeError} If size is negative. */",
    },
    type = {
      "Specify a value's type.",
      "/** @type {string[]} */\nconst names = [];",
    },
    typedef = {
      "Declare a reusable type.",
      "/** @typedef {{x: number, y: number}} Point */",
    },
    property = {
      "Document a property of an object type.",
      "/** @property {string} title - Page title. */",
    },
    template = { "Declare a type parameter.", "/** @template T */" },
    callback = {
      "Name a callback signature.",
      "/** @callback OnReady\n * @param {string} path\n */",
    },
    class = {
      "Mark a constructor as a class.",
      "/** @class */\nfunction Point() {}",
    },
    extends = { "Identify the base class.", "/** @extends Widget */" },
    implements = {
      "Identify an implemented interface.",
      "/** @implements {Readable} */",
    },
    example = {
      "Show how to call the documented API.",
      "/** @example parse('hello') */",
    },
    deprecated = {
      "Explain which API replaces this one.",
      "/** @deprecated Use parse() instead. */",
    },
    see = { "Link to a related declaration.", "/** @see {@link Parser} */" },
    since = { "Record when the API became available.", "/** @since 2.0.0 */" },
    private = { "Limit the documented member to its owner.", "/** @private */" },
    public = { "Mark the documented member as public.", "/** @public */" },
    protected = {
      "Expose a member to the class and subclasses.",
      "/** @protected */",
    },
  },
}
