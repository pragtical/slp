## A container that represents a basic element that can be placed inside a `GraphEdit` control.
class GraphElement extends Container:

  ## Emitted when removing the GraphElement is requested.
  signal delete_request()

  ## Emitted when the GraphElement is dragged.
  signal dragged(from: Vector2, to: Vector2)

  ## Emitted when the GraphElement is deselected.
  signal node_deselected()

  ## Emitted when the GraphElement is selected.
  signal node_selected()

  ## Emitted when the GraphElement is moved.
  signal position_offset_changed()

  ## Emitted when displaying the GraphElement over other ones is requested. Happens on focusing (clicking into) the GraphElement.
  signal raise_request()

  ## Emitted when releasing the mouse button after dragging the resizer handle (see `resizable`).
  signal resize_end(new_size: Vector2)

  ## Emitted when resizing the GraphElement is requested. Happens on dragging the resizer handle (see `resizable`).
  signal resize_request(new_size: Vector2)

  ## If `true`, the user can drag the GraphElement.
  var draggable: bool

  ## The offset of the GraphElement, relative to the scroll offset of the `GraphEdit`.
  var position_offset: Vector2

  ## If `true`, the user can resize the GraphElement.
  var resizable: bool

  ## If `true`, `PopupMenu`s that are descendants of the GraphElement are scaled with the `GraphEdit` zoom.
  var scaling_menus: bool

  ## If `true`, the user can select the GraphElement.
  var selectable: bool

  ## If `true`, the GraphElement is selected.
  var selected: bool
