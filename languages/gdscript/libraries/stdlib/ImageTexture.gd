## A `Texture2D` based on an `Image`.
class ImageTexture extends Texture2D:

  ## Creates a new `ImageTexture` and initializes it by allocating and setting the data from an `Image`.
  static func create_from_image(image: Image) -> ImageTexture: pass

  ## Replaces the texture's data with a new `Image`. This will re-allocate new memory for the texture.
  func set_image(image: Image) -> void: pass

  ## Resizes the texture to the specified dimensions.
  func set_size_override(size: Vector2i) -> void: pass

  ## Replaces the texture's data with a new `Image`.
  func update(image: Image) -> void: pass

  ## Overrides `Resource.resource_local_to_scene` on `ImageTexture`. Defaults to `false`.
  var resource_local_to_scene: bool
