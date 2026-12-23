## GraphFrame is a special `GraphElement` that can be used to organize other `GraphElement`s inside a `GraphEdit`.
class GraphFrame extends GraphElement:

  ## Returns the `HBoxContainer` used for the title bar, only containing a `Label` for displaying the title by default.
  func get_titlebar_hbox() -> HBoxContainer: pass

  ## Emitted when `autoshrink_enabled` or `autoshrink_margin` changes.
  signal autoshrink_changed()

  ## If `true`, the frame's rect will be adjusted automatically to enclose all attached `GraphElement`s.
  var autoshrink_enabled: bool

  ## The margin around the attached nodes that is used to calculate the size of the frame when `autoshrink_enabled` is `true`.
  var autoshrink_margin: int

  ## The margin inside the frame that can be used to drag the frame.
  var drag_margin: int

  ## Overrides `Control.mouse_filter` on `GraphFrame`. Defaults to `0`.
  var mouse_filter: int

  ## The color of the frame when `tint_color_enabled` is `true`.
  var tint_color: Color

  ## If `true`, the tint color will be used to tint the frame.
  var tint_color_enabled: bool

  ## Title of the frame.
  var title: String
