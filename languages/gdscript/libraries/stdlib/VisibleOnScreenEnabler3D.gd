## A box-shaped region of 3D space that, when visible on screen, enables a target node.
class VisibleOnScreenEnabler3D extends VisibleOnScreenNotifier3D:

  ## Determines how the target node is enabled. Corresponds to `Node.ProcessMode`. When the node is disabled, it always uses `Node.PROCESS_MODE_DISABLED`.
  var enable_mode: int

  ## The path to the target node, relative to the `VisibleOnScreenEnabler3D`. The target node is cached; it's only assigned when setting this property (if the `VisibleOnScreenEnabler3D` is inside the scene tree) and every time the `VisibleOnScreenEnabler3D` enters the scene tree. If the path is empty, no node will be affected. If the path is invalid, an error is also generated.
  var enable_node_path: NodePath

  ## Corresponds to `Node.PROCESS_MODE_INHERIT`.
  const ENABLE_MODE_INHERIT = 0

  ## Corresponds to `Node.PROCESS_MODE_ALWAYS`.
  const ENABLE_MODE_ALWAYS = 1

  ## Corresponds to `Node.PROCESS_MODE_WHEN_PAUSED`.
  const ENABLE_MODE_WHEN_PAUSED = 2
