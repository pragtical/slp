## Texture which displays the content of an external buffer.
class ExternalTexture extends Texture2D:

  ## Returns the external texture ID.
  func get_external_texture_id() -> int: pass

  ## Sets the external buffer ID.
  func set_external_buffer_id(external_buffer_id: int) -> void: pass

  ## Overrides `Resource.resource_local_to_scene` on `ExternalTexture`. Defaults to `false`.
  var resource_local_to_scene: bool

  ## External texture size.
  var size: Vector2
