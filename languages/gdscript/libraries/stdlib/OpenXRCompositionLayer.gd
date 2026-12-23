## The parent class of all OpenXR composition layer nodes.
class OpenXRCompositionLayer extends Node3D:

  ## Returns a `JavaObject` representing an `android.view.Surface` if `use_android_surface` is enabled and OpenXR has created the surface. Otherwise, this will return `null`.
  func get_android_surface() -> JavaObject: pass

  ## Returns UV coordinates where the given ray intersects with the composition layer. `origin` and `direction` must be in global space.
  func intersects_ray(origin: Vector3, direction: Vector3) -> Vector2: pass

  ## Returns `true` if the OpenXR runtime natively supports this composition layer type.
  func is_natively_supported() -> bool: pass

  ## Enables the blending the layer using its alpha channel.
  var alpha_blend: bool

  ## The size of the Android surface to create if `use_android_surface` is enabled.
  var android_surface_size: Vector2i

  ## Enables a technique called "hole punching", which allows putting the composition layer behind the main projection layer (i.e. setting `sort_order` to a negative value) while "punching a hole" through everything rendered by Godot so that the layer is still visible.
  var enable_hole_punch: bool

  ## The eye(s) the composition layer is visible to.
  var eye_visibility: int

  ## The `SubViewport` to render on the composition layer.
  var layer_viewport: SubViewport

  ## If enabled, the OpenXR swapchain will be created with the `XR_SWAPCHAIN_CREATE_PROTECTED_CONTENT_BIT` flag, which will protect its contents from CPU access.
  var protected_content: bool

  ## The sort order for this composition layer. Higher numbers will be shown in front of lower numbers.
  var sort_order: int

  ## The swizzle value for the alpha channel of the swapchain state.
  var swapchain_state_alpha_swizzle: int

  ## The swizzle value for the blue channel of the swapchain state.
  var swapchain_state_blue_swizzle: int

  ## The border color of the swapchain state that is used when the wrap mode clamps to the border.
  var swapchain_state_border_color: Color

  ## The swizzle value for the green channel of the swapchain state.
  var swapchain_state_green_swizzle: int

  ## The horizontal wrap mode of the swapchain state.
  var swapchain_state_horizontal_wrap: int

  ## The magnification filter of the swapchain state.
  var swapchain_state_mag_filter: int

  ## The max anisotropy of the swapchain state.
  var swapchain_state_max_anisotropy: float

  ## The minification filter of the swapchain state.
  var swapchain_state_min_filter: int

  ## The mipmap mode of the swapchain state.
  var swapchain_state_mipmap_mode: int

  ## The swizzle value for the red channel of the swapchain state.
  var swapchain_state_red_swizzle: int

  ## The vertical wrap mode of the swapchain state.
  var swapchain_state_vertical_wrap: int

  ## If enabled, an Android surface will be created (with the dimensions from `android_surface_size`) which will provide the 2D content for the composition layer, rather than using `layer_viewport`.
  var use_android_surface: bool

  ## Perform nearest-neighbor filtering when sampling the texture.
  const FILTER_NEAREST = 0

  ## Perform linear filtering when sampling the texture.
  const FILTER_LINEAR = 1

  ## Perform cubic filtering when sampling the texture.
  const FILTER_CUBIC = 2

  ## Disable mipmapping.
  const MIPMAP_MODE_DISABLED = 0

  ## Use the mipmap of the nearest resolution.
  const MIPMAP_MODE_NEAREST = 1

  ## Use linear interpolation of the two mipmaps of the nearest resolution.
  const MIPMAP_MODE_LINEAR = 2

  ## Clamp the texture to its specified border color.
  const WRAP_CLAMP_TO_BORDER = 0

  ## Clamp the texture to its edge color.
  const WRAP_CLAMP_TO_EDGE = 1

  ## Repeat the texture infinitely.
  const WRAP_REPEAT = 2

  ## Repeat the texture infinitely, mirroring it on each repeat.
  const WRAP_MIRRORED_REPEAT = 3

  ## Mirror the texture once and then clamp the texture to its edge color.
  const WRAP_MIRROR_CLAMP_TO_EDGE = 4

  ## Maps a color channel to the value of the red channel.
  const SWIZZLE_RED = 0

  ## Maps a color channel to the value of the green channel.
  const SWIZZLE_GREEN = 1

  ## Maps a color channel to the value of the blue channel.
  const SWIZZLE_BLUE = 2

  ## Maps a color channel to the value of the alpha channel.
  const SWIZZLE_ALPHA = 3

  ## Maps a color channel to the value of zero.
  const SWIZZLE_ZERO = 4

  ## Maps a color channel to the value of one.
  const SWIZZLE_ONE = 5

  ## The layer is visible to both the left and right eyes.
  const EYE_VISIBILITY_BOTH = 0

  ## The layer is visible only to the left eye.
  const EYE_VISIBILITY_LEFT = 1

  ## The layer is visible only to the right eye.
  const EYE_VISIBILITY_RIGHT = 2
