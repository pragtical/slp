---Share symbol glyphs, colors and labels between completion and tree views.

local Definitions = require "plugins.slp.protocol.definitions"
local config = require "core.config"
local style = require "core.style"

local Icons = {}
local font = renderer.font.load(
  Definitions.root .. PATHSEP .. "fonts" .. PATHSEP .. "symbols.ttf",
  16 * SCALE,
  {
    antialiasing = "grayscale",
    hinting = "none",
  }
)
-- Include a copy of the UI font so scaling the icons never resizes the UI.
local label_font = type(style.font) == "table" and style.font[1] or style.font
font = renderer.font.group { font, label_font:copy(14 * SCALE) }
style.syntax_fonts.slp_symbols = font

-- Kind names are shared across parsers, but their letters need not be.
-- Preserve the original kind label even when several kinds share an icon.
local kinds = {}

---Assign one glyph and theme color to a family of symbol kinds.
---@param id integer
---@param color string
---@param names string
local function register(id, color, names)
  local icon = { char = utf8.char(0xE000 + id), color = color }
  for name in names:gmatch("%S+") do
    kinds[name] = icon
  end
end

register(0, "keyword", "symbol tag label anchor instruction")
register(
  1,
  "function",
  "command subcommand function func fun procedure subroutine prototype generator callback"
)
register(2, "function", "method submethod constructor destructor accessor")
register(3, "literal", "class object exception pseudoclass")
register(4, "keyword2", "variable var externvar global globalvar")
register(5, "keyword2", "local localvar localvariable functionvar")
register(6, "string", "parameter param arg argument macroparam tparam option")
register(7, "keyword2", "field member recordfield column")
register(8, "keyword2", "property attribute key")
register(8, "string", "string")
register(
  9,
  "number",
  "constant const literal value enumerator enumconstant enummember number boolean null"
)
register(
  10,
  "literal",
  "module submodule package namespace library schema group scope directory"
)
register(11, "literal", "type typedef subtype alias template typeparameter")
register(12, "literal", "interface trait protocol")
register(13, "number", "enum enumeration")
register(14, "keyword", "keyword keyword2 operator")
register(
  15,
  "string",
  "file header sourcefile script section subsection chapter title code"
)
register(16, "keyword", "macro define id selector pseudoelement")
register(17, "keyword", "event signal trigger")
register(18, "keyword2", "struct union record table array")

local method_scopes =
  { class = true, interface = true, struct = true, trait = true, object = true }

---Choose the icon and readable kind label for a declaration.
---@param tag slp.tag
local function describe(tag)
  local kind = tag.kind or "symbol"
  if kind == "function" and method_scopes[tag.scope_kind] then
    kind = "method"
  end
  if kind == "keyword2" then kind = "keyword" end
  if kind == "normal" then kind = "symbol" end
  return kinds[kind:lower()] or kinds.symbol, kind
end

---Return the tree glyph and color for the current selection state.
---@param tag slp.tag
---@param highlight? boolean
function Icons.tree(tag, highlight)
  if not tag or not tag.kind then return end
  local icon = describe(tag)
  return icon.char, font, highlight and style.accent or style.syntax[icon.color]
end

---Keep the spelling used for matching and insertion independent of the UI.
---When Autocomplete hides its info column, include the kind in our icon
---instead. Leave both its own icons and its global settings untouched.
---@param ac table
---@param items table
function Icons.decorate(ac, items)
  local inline = config.plugins.autocomplete.hide_info
  for _, item in pairs(items) do
    local icon, kind = describe(item.tag)
    local label = (item.display_kind or kind)
      :gsub("(%l)(%u)", "%1 %2")
      :gsub("^%l", string.upper)
    local key = "slp:" .. (inline and "inline:" or "") .. label
    if not ac.icons[key] then
      local glyph = inline and icon.char .. " " .. label or icon.char
      ac.add_icon(key, glyph, font, icon.color)
    end
    item.info, item.icon = label, key
  end
end

return Icons
