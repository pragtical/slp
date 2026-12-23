## Node that instances a `MultiMesh` in 2D.
class MultiMeshInstance2D extends Node2D:

  ## Emitted when the `texture` is changed.
  signal texture_changed()

  ## The `MultiMesh` that will be drawn by the `MultiMeshInstance2D`.
  var multimesh: MultiMesh

  ## The `Texture2D` that will be used if using the default `CanvasItemMaterial`. Can be accessed as `TEXTURE` in CanvasItem shader.
  var texture: Texture2D
