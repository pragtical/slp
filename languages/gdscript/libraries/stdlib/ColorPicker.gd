## A widget that provides an interface for selecting or modifying a color.
class ColorPicker extends VBoxContainer:

  ## Adds the given color to a list of color presets. The presets are displayed in the color picker and the user will be able to select them.
  func add_preset(color: Color) -> void: pass

  ## Adds the given color to a list of color recent presets so that it can be picked later. Recent presets are the colors that were picked recently, a new preset is automatically created and added to recent presets when you pick a new color.
  func add_recent_preset(color: Color) -> void: pass

  ## Removes the given color from the list of color presets of this color picker.
  func erase_preset(color: Color) -> void: pass

  ## Removes the given color from the list of color recent presets of this color picker.
  func erase_recent_preset(color: Color) -> void: pass

  ## Returns the list of colors in the presets of the color picker.
  func get_presets() -> PackedColorArray: pass

  ## Returns the list of colors in the recent presets of the color picker.
  func get_recent_presets() -> PackedColorArray: pass

  ## Emitted when the color is changed.
  signal color_changed(color: Color)

  ## Emitted when a preset is added.
  signal preset_added(color: Color)

  ## Emitted when a preset is removed.
  signal preset_removed(color: Color)

  ## If `true`, it's possible to add presets under Swatches. If `false`, the button to add presets is disabled.
  var can_add_swatches: bool

  ## The currently selected color.
  var color: Color

  ## The currently selected color mode.
  var color_mode: int

  ## If `true`, the color mode buttons are visible.
  var color_modes_visible: bool

  ## If `true`, the color will apply only after the user releases the mouse button, otherwise it will apply immediately even in mouse motion event (which can cause performance issues).
  var deferred_mode: bool

  ## If `true`, shows an alpha channel slider (opacity).
  var edit_alpha: bool

  ## If `true`, shows an intensity slider. The intensity is applied as follows: convert the color to linear encoding, multiply it by `2 ** intensity`, and then convert it back to nonlinear sRGB encoding.
  var edit_intensity: bool

  ## If `true`, the hex color code input field is visible.
  var hex_visible: bool

  ## The shape of the color space view.
  var picker_shape: int

  ## If `true`, the Swatches and Recent Colors presets are visible.
  var presets_visible: bool

  ## If `true`, the color sampler and color preview are visible.
  var sampler_visible: bool

  ## If `true`, the color sliders are visible.
  var sliders_visible: bool

  ## Allows editing the color with Red/Green/Blue sliders in sRGB color space.
  const MODE_RGB = 0

  ## Allows editing the color with Hue/Saturation/Value sliders.
  const MODE_HSV = 1
  ## Select mode raw in `ColorModeType`. Compare against the named constant when interpreting the returned setting.
  const MODE_RAW = 2

  ## Allows editing the color with Red/Green/Blue sliders in linear color space.
  const MODE_LINEAR = 2

  ## Allows editing the color with Hue/Saturation/Lightness sliders.
  const MODE_OKHSL = 3

  ## HSV Color Model rectangle color space.
  const SHAPE_HSV_RECTANGLE = 0

  ## HSV Color Model rectangle color space with a wheel.
  const SHAPE_HSV_WHEEL = 1

  ## HSV Color Model circle color space. Use Saturation as a radius.
  const SHAPE_VHS_CIRCLE = 2

  ## HSL OK Color Model circle color space.
  const SHAPE_OKHSL_CIRCLE = 3

  ## The color space shape and the shape select button are hidden. Can't be selected from the shapes popup.
  const SHAPE_NONE = 4

  ## OKHSL Color Model rectangle with constant lightness.
  const SHAPE_OK_HS_RECTANGLE = 5

  ## OKHSL Color Model rectangle with constant saturation.
  const SHAPE_OK_HL_RECTANGLE = 6
