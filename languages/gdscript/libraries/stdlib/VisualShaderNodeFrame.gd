## A frame other visual shader nodes can be attached to for better organization.
class VisualShaderNodeFrame extends VisualShaderNodeResizableBase:

  ## Adds a node to the list of nodes attached to the frame. Should not be called directly, use the `VisualShader.attach_node_to_frame` method instead.
  func add_attached_node(node: int) -> void: pass

  ## Removes a node from the list of nodes attached to the frame. Should not be called directly, use the `VisualShader.detach_node_from_frame` method instead.
  func remove_attached_node(node: int) -> void: pass

  ## The list of nodes attached to the frame.
  var attached_nodes: PackedInt32Array

  ## If `true`, the frame will automatically resize to enclose all attached nodes.
  var autoshrink: bool

  ## The color of the frame when `tint_color_enabled` is `true`.
  var tint_color: Color

  ## If `true`, the frame will be tinted with the color specified in `tint_color`.
  var tint_color_enabled: bool

  ## The title of the node.
  var title: String
