## A themed button that can contain text and an icon.
class Button extends BaseButton:

  ## Text alignment policy for the button's text.
  var alignment: int

  ## If set to something other than `TextServer.AUTOWRAP_OFF`, the text gets wrapped inside the node's bounding rectangle.
  var autowrap_mode: int

  ## Autowrap space trimming flags. See `TextServer.BREAK_TRIM_START_EDGE_SPACES` and `TextServer.BREAK_TRIM_END_EDGE_SPACES` for more info.
  var autowrap_trim_flags: int

  ## If `true`, text that is too large to fit the button is clipped horizontally. If `false`, the button will always be wide enough to hold the text. The text is not vertically clipped, and the button's height is not affected by this property.
  var clip_text: bool

  ## When enabled, the button's icon will expand/shrink to fit the button's size while keeping its aspect. See also [theme_item icon_max_width].
  var expand_icon: bool

  ## Flat buttons don't display decoration.
  var flat: bool

  ## Button's icon, if text is present the icon will be placed before the text.
  var icon: Texture2D

  ## Specifies if the icon should be aligned horizontally to the left, right, or center of a button. Uses the same `HorizontalAlignment` constants as the text alignment. If centered horizontally and vertically, text will draw on top of the icon.
  var icon_alignment: int

  ## Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is used instead.
  var language: String

  ## The button's text that will be displayed inside the button's area.
  var text: String

  ## Base text writing direction.
  var text_direction: int

  ## Sets the clipping behavior when the text exceeds the node's bounding rectangle.
  var text_overrun_behavior: int

  ## Specifies if the icon should be aligned vertically to the top, bottom, or center of a button. Uses the same `VerticalAlignment` constants as the text alignment. If centered horizontally and vertically, text will draw on top of the icon.
  var vertical_icon_alignment: int
