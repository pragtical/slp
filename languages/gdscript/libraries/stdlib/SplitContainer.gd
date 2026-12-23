## A container that arranges child controls horizontally or vertically and provides grabbers for adjusting the split ratios between them.
class SplitContainer extends Container:

  ## Clamps the `split_offsets` values to ensure they are within valid ranges and do not overlap with each other. When overlaps occur, this method prioritizes one split offset (at index `priority_index`) by clamping any overlapping split offsets to it.
  func clamp_split_offset(priority_index: int = 0) -> void: pass

  ## Returns the drag area `Control`. For example, you can move a pre-configured button into the drag area `Control` so that it rides along with the split bar. Try setting the `Button` anchors to `center` prior to the `reparent()` call.
  func get_drag_area_control() -> Control: pass

  ## Returns an `Array` of the drag area `Control`s. These are the interactable `Control` nodes between each child. For example, this can be used to add a pre-configured button to a drag area `Control` so that it rides along with the split bar. Try setting the `Button` anchors to `center` prior to the `Node.reparent` call.
  func get_drag_area_controls() -> Control[]: pass

  ## Emitted when the user ends dragging.
  signal drag_ended()

  ## Emitted when the user starts dragging.
  signal drag_started()

  ## Emitted when any dragger is dragged by user.
  signal dragged(offset: int)

  ## If `true`, the draggers will be disabled and the children will be sized as if all `split_offsets` were `0`.
  var collapsed: bool

  ## Highlights the drag area `Rect2` so you can see where it is during development. The drag area is gold if `dragging_enabled` is `true`, and red if `false`.
  var drag_area_highlight_in_editor: bool

  ## Reduces the size of the drag area and split bar [theme_item split_bar_background] at the beginning of the container.
  var drag_area_margin_begin: int

  ## Reduces the size of the drag area and split bar [theme_item split_bar_background] at the end of the container.
  var drag_area_margin_end: int

  ## Shifts the drag area in the axis of the container to prevent the drag area from overlapping the `ScrollBar` or other selectable `Control` of a child node.
  var drag_area_offset: int

  ## Adds extra draggers at the intersection of the draggers of two SplitContainers to allow dragging both at once. This must be set to `true` for both SplitContainers, and one needs to be a descendant of the other. They also must be orthogonal (their `vertical` are different) and the descendant must be next to at least one of the ancestor's draggers (within [theme_item minimum_grab_thickness]).
  var drag_nested_intersections: bool

  ## Determines the dragger's visibility. This property does not determine whether dragging is enabled or not. Use `dragging_enabled` for that.
  var dragger_visibility: int

  ## Enables or disables split dragging.
  var dragging_enabled: bool

  ## The first element of `split_offsets`.
  var split_offset: int

  ## Offsets for each dragger in pixels. Each one is the offset of the split between the `Control` nodes before and after the dragger, with `0` being the default position. The default position is based on the `Control` nodes expand flags and minimum sizes. See `Control.size_flags_horizontal`, `Control.size_flags_vertical`, and `Control.size_flags_stretch_ratio`.
  var split_offsets: PackedInt32Array

  ## If `true`, a touch-friendly drag handle will be enabled for better usability on smaller screens. Unlike the standard grabber, this drag handle overlaps the `SplitContainer`'s children and does not affect their minimum separation. The standard grabber will no longer be drawn when this option is enabled.
  var touch_dragger_enabled: bool

  ## If `true`, the `SplitContainer` will arrange its children vertically, rather than horizontally.
  var vertical: bool

  ## The split dragger icon is always visible when [theme_item autohide] is `false`, otherwise visible only when the cursor hovers it.
  const DRAGGER_VISIBLE = 0

  ## The split dragger icon is never visible regardless of the value of [theme_item autohide].
  const DRAGGER_HIDDEN = 1

  ## The split dragger icon is not visible, and the split bar is collapsed to zero thickness.
  const DRAGGER_HIDDEN_COLLAPSED = 2
