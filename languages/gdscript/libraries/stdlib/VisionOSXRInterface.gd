## visionOS XR implementation for rendering in immersive mode, hand tracking, and controller tracking.
class VisionOSXRInterface extends XRInterface:

  ## Immersion style of the immersive scene. Its initial value comes from the [member EditorExportPlatformVisionOS.application/immersion_style] export setting.
  var immersion_style: int

  ## Visibility of the system overlays, such as the Home indicator. Its initial value comes from the [member ProjectSettings.xr/visionos/persistent_system_overlays] project setting. See [url=https://developer.apple.com/documentation/swiftui/view/persistentsystemoverlays(_:)]persistentSystemOverlays(_:)[/url].
  var persistent_system_overlays: int

  ## Visibility of the user's upper limbs. Its initial value comes from the [member ProjectSettings.xr/visionos/upper_limb_visibility] project setting. See [url=https://developer.apple.com/documentation/swiftui/scene/upperlimbvisibility(_:)]upperLimbVisibility(_:)[/url].
  var upper_limb_visibility: int

  ## Overrides `XRInterface.xr_play_area_mode` on `VisionOSXRInterface`. Defaults to `3`.
  var xr_play_area_mode: int

  ## The rendered content replaces the passthrough view of the real environment.
  const IMMERSION_STYLE_FULL = 0

  ## The rendered content is displayed along with the passthrough view of the real environment.
  const IMMERSION_STYLE_MIXED = 1

  ## The rendered content is displayed in a portal whose immersion level the user controls with the Digital Crown.
  const IMMERSION_STYLE_PROGRESSIVE = 2

  ## The system decides whether the element is visible.
  const VISIBILITY_AUTOMATIC = 0

  ## The element is visible.
  const VISIBILITY_VISIBLE = 1

  ## The element is hidden.
  const VISIBILITY_HIDDEN = 2
