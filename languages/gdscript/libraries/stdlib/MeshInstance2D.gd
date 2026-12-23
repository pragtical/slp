## Node used for displaying a `Mesh` in 2D.
class MeshInstance2D extends Node2D:

  ## Emitted when the `texture` is changed.
  signal texture_changed()

  ## The `Mesh` that will be drawn by the `MeshInstance2D`.
  var mesh: Mesh

  ## The `Texture2D` that will be used if using the default `CanvasItemMaterial`. Can be accessed as `TEXTURE` in CanvasItem shader.
  var texture: Texture2D
