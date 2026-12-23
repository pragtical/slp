## A button that represents a link.
class LinkButton extends BaseButton:

  ## Ellipsis character used for text clipping.
  var ellipsis_char: String

  ## Overrides `Control.focus_mode` on `LinkButton`. Defaults to `3`.
  var focus_mode: int

  ## Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is used instead.
  var language: String

  ## Overrides `Control.mouse_default_cursor_shape` on `LinkButton`. Defaults to `2`.
  var mouse_default_cursor_shape: int

  ## Set BiDi algorithm override for the structured text.
  var structured_text_bidi_override: int

  ## Set additional options for BiDi override.
  var structured_text_bidi_override_options: Array

  ## The button's text that will be displayed inside the button's area.
  var text: String

  ## Base text writing direction.
  var text_direction: int

  ## Sets the clipping behavior when the text exceeds the node's bounding rectangle.
  var text_overrun_behavior: int

  ## The underline mode to use for the text.
  var underline: int

  ## The [url=https://en.wikipedia.org/wiki/Uniform_Resource_Identifier]URI[/url] for this `LinkButton`. If set to a valid URI, pressing the button opens the URI using the operating system's default program for the protocol (via `OS.shell_open`). HTTP and HTTPS URLs open the default web browser.
  var uri: String

  ## The LinkButton will always show an underline at the bottom of its text.
  const UNDERLINE_MODE_ALWAYS = 0

  ## The LinkButton will show an underline at the bottom of its text when the mouse cursor is over it.
  const UNDERLINE_MODE_ON_HOVER = 1

  ## The LinkButton will never show an underline at the bottom of its text.
  const UNDERLINE_MODE_NEVER = 2
