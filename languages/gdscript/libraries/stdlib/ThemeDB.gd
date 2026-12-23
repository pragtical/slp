## A singleton that provides access to static information about `Theme` resources used by the engine and by your project.
class ThemeDB extends Object:

  ## Returns a reference to the default engine `Theme`. This theme resource is responsible for the out-of-the-box look of `Control` nodes and cannot be overridden.
  func get_default_theme() -> Theme: pass

  ## Returns a reference to the custom project `Theme`. This theme resources allows to override the default engine theme for every control node in the project.
  func get_project_theme() -> Theme: pass

  ## Emitted when one of the fallback values had been changed. Use it to refresh the look of controls that may rely on the fallback theme items.
  signal fallback_changed()

  ## The fallback base scale factor of every `Control` node and `Theme` resource. Used when no other value is available to the control.
  var fallback_base_scale: float

  ## The fallback font of every `Control` node and `Theme` resource. Used when no other value is available to the control.
  var fallback_font: Font

  ## The fallback font size of every `Control` node and `Theme` resource. Used when no other value is available to the control.
  var fallback_font_size: int

  ## The fallback icon of every `Control` node and `Theme` resource. Used when no other value is available to the control.
  var fallback_icon: Texture2D

  ## The fallback sound of every `Control` node and `Theme` resource. Used when no other value is available to the control.
  var fallback_sound: AudioStream

  ## The fallback stylebox of every `Control` node and `Theme` resource. Used when no other value is available to the control.
  var fallback_stylebox: StyleBox
