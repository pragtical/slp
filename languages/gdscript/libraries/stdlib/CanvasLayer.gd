## A node used for independent rendering of objects within a 2D scene.
class CanvasLayer extends Node:

  ## Returns the RID of the canvas used by this layer.
  func get_canvas() -> RID: pass

  ## Returns the transform from the `CanvasLayer`'s coordinate system to the `Viewport`'s coordinate system.
  func get_final_transform() -> Transform2D: pass

  ## Hides any `CanvasItem` under this `CanvasLayer`. This is equivalent to setting `visible` to `false`.
  func hide() -> void: pass

  ## Shows any `CanvasItem` under this `CanvasLayer`. This is equivalent to setting `visible` to `true`.
  func show() -> void: pass

  ## Emitted when visibility of the layer is changed. See `visible`.
  signal visibility_changed()

  ## The custom `Viewport` node assigned to the `CanvasLayer`. If `null`, uses the default viewport instead.
  var custom_viewport: Node

  ## If enabled, the `CanvasLayer` maintains its position in world space. If disabled, the `CanvasLayer` stays in a fixed position on the screen.
  var follow_viewport_enabled: bool

  ## Scales the layer when using `follow_viewport_enabled`. Layers moving into the foreground should have increasing scales, while layers moving into the background should have decreasing scales.
  var follow_viewport_scale: float

  ## Layer index for draw order. Lower values are drawn behind higher values.
  var layer: int

  ## The layer's base offset.
  var offset: Vector2

  ## The layer's rotation in radians.
  var rotation: float

  ## The layer's scale.
  var scale: Vector2

  ## The layer's transform.
  var transform: Transform2D

  ## If `false`, any `CanvasItem` under this `CanvasLayer` will be hidden.
  var visible: bool
