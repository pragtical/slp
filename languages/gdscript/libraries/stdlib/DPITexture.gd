## An automatically scalable `Texture2D` based on an SVG image.
class DPITexture extends Texture2D:

  ## Creates a new `DPITexture` and initializes it by allocating and setting the SVG data to `source`.
  static func create_from_string(source: String, scale: float = 1.0, saturation: float = 1.0, color_map: Dictionary = {}) -> DPITexture: pass

  ## Returns the `RID` of the texture rasterized to match the oversampling of the currently drawn canvas item.
  func get_scaled_rid() -> RID: pass

  ## Returns this SVG texture's source code.
  func get_source() -> String: pass

  ## Resizes the texture to the specified dimensions.
  func set_size_override(size: Vector2i) -> void: pass

  ## Sets this SVG texture's source code.
  func set_source(source: String) -> void: pass

  ## Texture scale. `1.0` is the original SVG size. Higher values result in a larger image.
  var base_scale: float

  ## If set, remaps texture colors according to `Color`-`Color` map.
  var color_map: Dictionary

  ## If `true`, puts pixels of the same surrounding color in transition from transparent to opaque areas. For textures displayed with bilinear filtering, this helps to reduce the outline effect when exporting images from an image editor.
  var fix_alpha_border: bool

  ## An alternative to fixing darkened borders with `fix_alpha_border` is to use premultiplied alpha. By enabling this option, the texture will be converted to this format. A premultiplied alpha texture requires specific materials to be displayed correctly:
  var premult_alpha: bool

  ## Overrides `Resource.resource_local_to_scene` on `DPITexture`. Defaults to `false`.
  var resource_local_to_scene: bool

  ## Overrides texture saturation.
  var saturation: float
