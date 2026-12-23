## Base class for creating `ImageFormatLoader` extensions (adding support for extra image formats).
class ImageFormatLoaderExtension extends ImageFormatLoader:

  ## Returns the list of file extensions for this image format. Files with the given extensions will be treated as image file and loaded using this class.
  func _get_recognized_extensions() -> PackedStringArray: pass

  ## Loads the content of `fileaccess` into the provided `image`.
  func _load_image(image: Image, fileaccess: FileAccess, flags: int, scale: float) -> int: pass

  ## Add this format loader to the engine, allowing it to recognize the file extensions returned by `_get_recognized_extensions`.
  func add_format_loader() -> void: pass

  ## Remove this format loader from the engine.
  func remove_format_loader() -> void: pass
