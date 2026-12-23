## A resource used for styling/skinning `Control`s and `Window`s.
class Theme extends Resource:

  ## Adds an empty theme type for every valid data type.
  func add_type(theme_type: StringName) -> void: pass

  ## Removes all the theme properties defined on the theme resource.
  func clear() -> void: pass

  ## Removes the `Color` property defined by `name` and `theme_type`, if it exists.
  func clear_color(name: StringName, theme_type: StringName) -> void: pass

  ## Removes the constant property defined by `name` and `theme_type`, if it exists.
  func clear_constant(name: StringName, theme_type: StringName) -> void: pass

  ## Removes the `Font` property defined by `name` and `theme_type`, if it exists.
  func clear_font(name: StringName, theme_type: StringName) -> void: pass

  ## Removes the font size property defined by `name` and `theme_type`, if it exists.
  func clear_font_size(name: StringName, theme_type: StringName) -> void: pass

  ## Removes the icon property defined by `name` and `theme_type`, if it exists.
  func clear_icon(name: StringName, theme_type: StringName) -> void: pass

  ## Removes the sound property defined by `name` and `theme_type`, if it exists.
  func clear_sound(name: StringName, theme_type: StringName) -> void: pass

  ## Removes the `StyleBox` property defined by `name` and `theme_type`, if it exists.
  func clear_stylebox(name: StringName, theme_type: StringName) -> void: pass

  ## Removes the theme property of `data_type` defined by `name` and `theme_type`, if it exists.
  func clear_theme_item(data_type: int, name: StringName, theme_type: StringName) -> void: pass

  ## Unmarks `theme_type` as being a variation of another theme type. See `set_type_variation`.
  func clear_type_variation(theme_type: StringName) -> void: pass

  ## Returns the `Color` property defined by `name` and `theme_type`, if it exists.
  func get_color(name: StringName, theme_type: StringName) -> Color: pass

  ## Returns a list of names for `Color` properties defined with `theme_type`. Use `get_color_type_list` to get a list of possible theme type names.
  func get_color_list(theme_type: String) -> PackedStringArray: pass

  ## Returns a list of all unique theme type names for `Color` properties. Use `get_type_list` to get a list of all unique theme types.
  func get_color_type_list() -> PackedStringArray: pass

  ## Returns the constant property defined by `name` and `theme_type`, if it exists.
  func get_constant(name: StringName, theme_type: StringName) -> int: pass

  ## Returns a list of names for constant properties defined with `theme_type`. Use `get_constant_type_list` to get a list of possible theme type names.
  func get_constant_list(theme_type: String) -> PackedStringArray: pass

  ## Returns a list of all unique theme type names for constant properties. Use `get_type_list` to get a list of all unique theme types.
  func get_constant_type_list() -> PackedStringArray: pass

  ## Returns the `Font` property defined by `name` and `theme_type`, if it exists.
  func get_font(name: StringName, theme_type: StringName) -> Font: pass

  ## Returns a list of names for `Font` properties defined with `theme_type`. Use `get_font_type_list` to get a list of possible theme type names.
  func get_font_list(theme_type: String) -> PackedStringArray: pass

  ## Returns the font size property defined by `name` and `theme_type`, if it exists.
  func get_font_size(name: StringName, theme_type: StringName) -> int: pass

  ## Returns a list of names for font size properties defined with `theme_type`. Use `get_font_size_type_list` to get a list of possible theme type names.
  func get_font_size_list(theme_type: String) -> PackedStringArray: pass

  ## Returns a list of all unique theme type names for font size properties. Use `get_type_list` to get a list of all unique theme types.
  func get_font_size_type_list() -> PackedStringArray: pass

  ## Returns a list of all unique theme type names for `Font` properties. Use `get_type_list` to get a list of all unique theme types.
  func get_font_type_list() -> PackedStringArray: pass

  ## Returns the icon property defined by `name` and `theme_type`, if it exists.
  func get_icon(name: StringName, theme_type: StringName) -> Texture2D: pass

  ## Returns a list of names for icon properties defined with `theme_type`. Use `get_icon_type_list` to get a list of possible theme type names.
  func get_icon_list(theme_type: String) -> PackedStringArray: pass

  ## Returns a list of all unique theme type names for icon properties. Use `get_type_list` to get a list of all unique theme types.
  func get_icon_type_list() -> PackedStringArray: pass

  ## Returns the sound property defined by `name` and `theme_type`, if it exists.
  func get_sound(name: StringName, theme_type: StringName) -> AudioStream: pass

  ## Returns a list of names for sound properties defined with `theme_type`. Use `get_sound_type_list` to get a list of possible theme type names.
  func get_sound_list(theme_type: String) -> PackedStringArray: pass

  ## Returns a list of all unique theme type names for sound properties. Use `get_type_list` to get a list of all unique theme types.
  func get_sound_type_list() -> PackedStringArray: pass

  ## Returns the `StyleBox` property defined by `name` and `theme_type`, if it exists.
  func get_stylebox(name: StringName, theme_type: StringName) -> StyleBox: pass

  ## Returns a list of names for `StyleBox` properties defined with `theme_type`. Use `get_stylebox_type_list` to get a list of possible theme type names.
  func get_stylebox_list(theme_type: String) -> PackedStringArray: pass

  ## Returns a list of all unique theme type names for `StyleBox` properties. Use `get_type_list` to get a list of all unique theme types.
  func get_stylebox_type_list() -> PackedStringArray: pass

  ## Returns the theme property of `data_type` defined by `name` and `theme_type`, if it exists.
  func get_theme_item(data_type: int, name: StringName, theme_type: StringName) -> Variant: pass

  ## Returns a list of names for properties of `data_type` defined with `theme_type`. Use `get_theme_item_type_list` to get a list of possible theme type names.
  func get_theme_item_list(data_type: int, theme_type: String) -> PackedStringArray: pass

  ## Returns a list of all unique theme type names for `data_type` properties. Use `get_type_list` to get a list of all unique theme types.
  func get_theme_item_type_list(data_type: int) -> PackedStringArray: pass

  ## Returns a list of all unique theme type names. Use the appropriate `get_*_type_list` method to get a list of unique theme types for a single data type.
  func get_type_list() -> PackedStringArray: pass

  ## Returns the name of the base theme type if `theme_type` is a valid variation type. Returns an empty string otherwise.
  func get_type_variation_base(theme_type: StringName) -> StringName: pass

  ## Returns a list of all type variations for the given `base_type`.
  func get_type_variation_list(base_type: StringName) -> PackedStringArray: pass

  ## Returns `true` if the `Color` property defined by `name` and `theme_type` exists.
  func has_color(name: StringName, theme_type: StringName) -> bool: pass

  ## Returns `true` if the constant property defined by `name` and `theme_type` exists.
  func has_constant(name: StringName, theme_type: StringName) -> bool: pass

  ## Returns `true` if `default_base_scale` has a valid value.
  func has_default_base_scale() -> bool: pass

  ## Returns `true` if `default_font` has a valid value.
  func has_default_font() -> bool: pass

  ## Returns `true` if `default_font_size` has a valid value.
  func has_default_font_size() -> bool: pass

  ## Returns `true` if the `Font` property defined by `name` and `theme_type` exists, or if the default theme font is set up (see `has_default_font`).
  func has_font(name: StringName, theme_type: StringName) -> bool: pass

  ## Returns `true` if the font size property defined by `name` and `theme_type` exists, or if the default theme font size is set up (see `has_default_font_size`).
  func has_font_size(name: StringName, theme_type: StringName) -> bool: pass

  ## Returns `true` if the icon property defined by `name` and `theme_type` exists.
  func has_icon(name: StringName, theme_type: StringName) -> bool: pass

  ## Returns `true` if the sound property defined by `name` and `theme_type` exists.
  func has_sound(name: StringName, theme_type: StringName) -> bool: pass

  ## Returns `true` if the `StyleBox` property defined by `name` and `theme_type` exists.
  func has_stylebox(name: StringName, theme_type: StringName) -> bool: pass

  ## Returns `true` if the theme property of `data_type` defined by `name` and `theme_type` exists.
  func has_theme_item(data_type: int, name: StringName, theme_type: StringName) -> bool: pass

  ## Returns `true` if `theme_type` is marked as a variation of `base_type`.
  func is_type_variation(theme_type: StringName, base_type: StringName) -> bool: pass

  ## Adds missing and overrides existing definitions with values from the `other` theme resource.
  func merge_with(other: Theme) -> void: pass

  ## Removes the theme type, gracefully discarding defined theme items. If the type is a variation, this information is also erased. If the type is a base for type variations, those variations lose their base.
  func remove_type(theme_type: StringName) -> void: pass

  ## Renames the `Color` property defined by `old_name` and `theme_type` to `name`, if it exists.
  func rename_color(old_name: StringName, name: StringName, theme_type: StringName) -> void: pass

  ## Renames the constant property defined by `old_name` and `theme_type` to `name`, if it exists.
  func rename_constant(old_name: StringName, name: StringName, theme_type: StringName) -> void: pass

  ## Renames the `Font` property defined by `old_name` and `theme_type` to `name`, if it exists.
  func rename_font(old_name: StringName, name: StringName, theme_type: StringName) -> void: pass

  ## Renames the font size property defined by `old_name` and `theme_type` to `name`, if it exists.
  func rename_font_size(old_name: StringName, name: StringName, theme_type: StringName) -> void: pass

  ## Renames the icon property defined by `old_name` and `theme_type` to `name`, if it exists.
  func rename_icon(old_name: StringName, name: StringName, theme_type: StringName) -> void: pass

  ## Renames the sound property defined by `old_name` and `theme_type` to `name`, if it exists.
  func rename_sound(old_name: StringName, name: StringName, theme_type: StringName) -> void: pass

  ## Renames the `StyleBox` property defined by `old_name` and `theme_type` to `name`, if it exists.
  func rename_stylebox(old_name: StringName, name: StringName, theme_type: StringName) -> void: pass

  ## Renames the theme property of `data_type` defined by `old_name` and `theme_type` to `name`, if it exists.
  func rename_theme_item(data_type: int, old_name: StringName, name: StringName, theme_type: StringName) -> void: pass

  ## Renames the theme type `old_theme_type` to `theme_type`, if the old type exists and the new one doesn't exist.
  func rename_type(old_theme_type: StringName, theme_type: StringName) -> void: pass

  ## Creates or changes the value of the `Color` property defined by `name` and `theme_type`. Use `clear_color` to remove the property.
  func set_color(name: StringName, theme_type: StringName, color: Color) -> void: pass

  ## Creates or changes the value of the constant property defined by `name` and `theme_type`. Use `clear_constant` to remove the property.
  func set_constant(name: StringName, theme_type: StringName, constant: int) -> void: pass

  ## Creates or changes the value of the `Font` property defined by `name` and `theme_type`. Use `clear_font` to remove the property.
  func set_font(name: StringName, theme_type: StringName, font: Font) -> void: pass

  ## Creates or changes the value of the font size property defined by `name` and `theme_type`. Use `clear_font_size` to remove the property.
  func set_font_size(name: StringName, theme_type: StringName, font_size: int) -> void: pass

  ## Creates or changes the value of the icon property defined by `name` and `theme_type`. Use `clear_icon` to remove the property.
  func set_icon(name: StringName, theme_type: StringName, texture: Texture2D) -> void: pass

  ## Creates or changes the value of the sound property defined by `name` and `theme_type`. Use `clear_sound` to remove the property.
  func set_sound(name: StringName, theme_type: StringName, sound: AudioStream) -> void: pass

  ## Creates or changes the value of the `StyleBox` property defined by `name` and `theme_type`. Use `clear_stylebox` to remove the property.
  func set_stylebox(name: StringName, theme_type: StringName, texture: StyleBox) -> void: pass

  ## Creates or changes the value of the theme property of `data_type` defined by `name` and `theme_type`. Use `clear_theme_item` to remove the property.
  func set_theme_item(data_type: int, name: StringName, theme_type: StringName, value: Variant) -> void: pass

  ## Marks `theme_type` as a variation of `base_type`.
  func set_type_variation(theme_type: StringName, base_type: StringName) -> void: pass

  ## The default base scale factor of this theme resource. Used by some controls to scale their visual properties based on the global scale factor. If this value is set to `0.0`, the global scale factor is used (see `ThemeDB.fallback_base_scale`).
  var default_base_scale: float

  ## The default font of this theme resource. Used as the default value when trying to fetch a font resource that doesn't exist in this theme or is in invalid state. If the default font is also missing or invalid, the engine fallback value is used (see `ThemeDB.fallback_font`).
  var default_font: Font

  ## The default font size of this theme resource. Used as the default value when trying to fetch a font size value that doesn't exist in this theme or is in invalid state. If the default font size is also missing or invalid, the engine fallback value is used (see `ThemeDB.fallback_font_size`).
  var default_font_size: int

  ## Theme's `Color` item type.
  const DATA_TYPE_COLOR = 0

  ## Theme's constant item type.
  const DATA_TYPE_CONSTANT = 1

  ## Theme's `Font` item type.
  const DATA_TYPE_FONT = 2

  ## Theme's font size item type.
  const DATA_TYPE_FONT_SIZE = 3

  ## Theme's icon `Texture2D` item type.
  const DATA_TYPE_ICON = 4

  ## Theme's `StyleBox` item type.
  const DATA_TYPE_STYLEBOX = 5

  ## Theme's `AudioStream` item type.
  const DATA_TYPE_SOUND = 6

  ## Maximum value for the DataType enum.
  const DATA_TYPE_MAX = 7
