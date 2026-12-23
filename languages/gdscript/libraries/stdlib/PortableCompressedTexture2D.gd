## Provides a compressed texture for disk and/or VRAM in a way that is portable.
class PortableCompressedTexture2D extends Texture2D:

  ## Initializes the compressed texture from a base image. The compression mode must be provided.
  func create_from_image(image: Image, compression_mode: int, normal_map: bool = false, lossy_quality: float = 0.8) -> void: pass

  ## Return the compression mode used (valid after initialized).
  func get_compression_mode() -> int: pass

  ## Returns `true` if the flag is overridden for all textures of this type.
  static func is_keeping_all_compressed_buffers() -> bool: pass

  ## Sets the compressor parameters for Basis Universal compression. See also the settings in `ResourceImporterTexture`.
  func set_basisu_compressor_params(uastc_level: int, rdo_quality_loss: float) -> void: pass

  ## If `keep` is `true`, overrides the flag globally for all textures of this type. This is used primarily by the editor.
  static func set_keep_all_compressed_buffers(keep: bool) -> void: pass

  ## If `true`, when running in the editor, this texture will keep the source-compressed data in memory, allowing the data to persist after loading. Otherwise, the source-compressed data is lost after loading and the texture can't be re-saved.
  var keep_compressed_buffer: bool

  ## Overrides `Resource.resource_local_to_scene` on `PortableCompressedTexture2D`. Defaults to `false`.
  var resource_local_to_scene: bool

  ## Allows overriding the texture's size (for 2D only).
  var size_override: Vector2
  ## Store image data using lossless compression when creating a portable compressed texture.
  const COMPRESSION_MODE_LOSSLESS = 0
  ## Store image data using lossy compression when creating a portable compressed texture.
  const COMPRESSION_MODE_LOSSY = 1
  ## Store image data using basis universal compression when creating a portable compressed texture.
  const COMPRESSION_MODE_BASIS_UNIVERSAL = 2
  ## Store image data using s3 tc compression when creating a portable compressed texture.
  const COMPRESSION_MODE_S3TC = 3
  ## Store image data using etc2 compression when creating a portable compressed texture.
  const COMPRESSION_MODE_ETC2 = 4
  ## Store image data using bptc compression when creating a portable compressed texture.
  const COMPRESSION_MODE_BPTC = 5
  ## Store image data using astc compression when creating a portable compressed texture.
  const COMPRESSION_MODE_ASTC = 6
