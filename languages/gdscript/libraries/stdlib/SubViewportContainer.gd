## A container used for displaying the contents of a `SubViewport`.
class SubViewportContainer extends Container:

  ## Virtual method to be implemented by the user. If it returns `true`, the `event` is propagated to `SubViewport` children. Propagation doesn't happen if it returns `false`. If the function is not implemented, all events are propagated to SubViewports.
  func _propagate_input_event(event: InputEvent) -> bool: pass

  ## Overrides `Control.focus_mode` on `SubViewportContainer`. Defaults to `1`.
  var focus_mode: int

  ## Configure, if either the `SubViewportContainer` or alternatively the `Control` nodes of its `SubViewport` children should be available as targets of mouse-related functionalities, like identifying the drop target in drag-and-drop operations or cursor shape of hovered `Control` node.
  var mouse_target: bool

  ## If `true`, the sub-viewport will be automatically resized to the control's size.
  var stretch: bool

  ## Divides the sub-viewport's effective resolution by this value while preserving its scale. This can be used to speed up rendering.
  var stretch_shrink: int
