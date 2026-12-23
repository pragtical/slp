## Image datatype.
class Image extends Resource:

  ## Adjusts this image's `brightness`, `contrast`, and `saturation` by the given values. Does not work if the image is compressed (see `is_compressed`).
  func adjust_bcs(brightness: float, contrast: float, saturation: float) -> void: pass

  ## Alpha-blends `src_rect` from `src` image to this image at coordinates `dst`, clipped accordingly to both image bounds. This image and `src` image must have the same format. `src_rect` with non-positive size is treated as empty.
  func blend_rect(src: Image, src_rect: Rect2i, dst: Vector2i) -> void: pass

  ## Alpha-blends `src_rect` from `src` image to this image using `mask` image at coordinates `dst`, clipped accordingly to both image bounds. Alpha channels are required for both `src` and `mask`. `dst` pixels and `src` pixels will blend if the corresponding mask pixel's alpha value is not 0. This image and `src` image must have the same format. `src` image and `mask` image must have the same size (width and height) but they can have different formats. `src_rect` with non-positive size is treated as empty.
  func blend_rect_mask(src: Image, mask: Image, src_rect: Rect2i, dst: Vector2i) -> void: pass

  ## Copies `src_rect` from `src` image to this image at coordinates `dst`, clipped accordingly to both image bounds. This image and `src` image must have the same format. `src_rect` with non-positive size is treated as empty.
  func blit_rect(src: Image, src_rect: Rect2i, dst: Vector2i) -> void: pass

  ## Blits `src_rect` area from `src` image to this image at the coordinates given by `dst`, clipped accordingly to both image bounds. `src` pixel is copied onto `dst` if the corresponding `mask` pixel's alpha value is not 0. This image and `src` image must have the same format. `src` image and `mask` image must have the same size (width and height) but they can have different formats. `src_rect` with non-positive size is treated as empty.
  func blit_rect_mask(src: Image, mask: Image, src_rect: Rect2i, dst: Vector2i) -> void: pass

  ## Converts a bump map to a normal map. A bump map provides a height offset per-pixel, while a normal map provides a normal direction per pixel.
  func bump_map_to_normal_map(bump_scale: float = 1.0) -> void: pass

  ## Removes the image's mipmaps.
  func clear_mipmaps() -> void: pass

  ## Compresses the image with a VRAM-compressed format to use less memory. Can not directly access pixel data while the image is compressed. Returns error if the chosen compression mode is not available.
  func compress(mode: int, source: int = 0, profile: int = 0) -> int: pass

  ## Compresses the image with a VRAM-compressed format to use less memory. Can not directly access pixel data while the image is compressed. Returns error if the chosen compression mode is not available.
  func compress_from_channels(mode: int, channels: int, profile: int = 0) -> int: pass

  ## Compute image metrics on the current image and the compared image. This can be used to calculate the similarity between two images.
  func compute_image_metrics(compared_image: Image, use_luma: bool) -> Dictionary: pass

  ## Converts this image's format to the given `format`.
  func convert(format: int) -> void: pass

  ## Copies `src` image to this image.
  func copy_from(src: Image) -> void: pass

  ## Creates an empty image of the given size and format. If `use_mipmaps` is `true`, generates mipmaps for this image (see `generate_mipmaps`).
  static func create(width: int, height: int, use_mipmaps: bool, format: int) -> Image: pass

  ## Creates an empty image of the given size and format. If `use_mipmaps` is `true`, generates mipmaps for this image (see `generate_mipmaps`).
  static func create_empty(width: int, height: int, use_mipmaps: bool, format: int) -> Image: pass

  ## Creates a new image of the given size and format. Fills the image with the given raw data. If `use_mipmaps` is `true`, loads the mipmaps for this image from `data`. See `generate_mipmaps`.
  static func create_from_data(width: int, height: int, use_mipmaps: bool, format: int, data: PackedByteArray) -> Image: pass

  ## Crops the image to the given `width` and `height`. If the specified size is larger than the current size, the extra area is filled with black pixels.
  func crop(width: int, height: int) -> void: pass

  ## Decompresses the image if it is VRAM-compressed in a supported format. This increases memory utilization, but allows modifying the image. Returns `OK` if the format is supported, otherwise `ERR_UNAVAILABLE`. All VRAM-compressed formats supported by Godot can be decompressed with this method, except `FORMAT_ETC2_R11S`, `FORMAT_ETC2_RG11S`, and `FORMAT_ETC2_RGB8A1`.
  func decompress() -> int: pass

  ## Returns `ALPHA_BLEND` if the image has data for alpha values. Returns `ALPHA_BIT` if all the alpha values are stored in a single bit. Returns `ALPHA_NONE` if no data for alpha values is found.
  func detect_alpha() -> int: pass

  ## Returns the color channels used by this image. If the image is compressed, the original `source` must be specified.
  func detect_used_channels(source: int = 0) -> int: pass

  ## Fills the image with `color`.
  func fill(color: Color) -> void: pass

  ## Fills `rect` with `color`.
  func fill_rect(rect: Rect2i, color: Color) -> void: pass

  ## Blends low-alpha pixels with nearby pixels.
  func fix_alpha_edges() -> void: pass

  ## Flips the image horizontally.
  func flip_x() -> void: pass

  ## Flips the image vertically.
  func flip_y() -> void: pass

  ## Generates mipmaps for the image. Mipmaps are precalculated lower-resolution copies of the image that are automatically used if the image needs to be scaled down when rendered. They help improve image quality and performance when rendering. This method returns an error if the image is compressed, in a custom format, or if the image's width/height is `0`. Enabling `renormalize` when generating mipmaps for normal map textures will make sure all resulting vector values are normalized.
  func generate_mipmaps(renormalize: bool = false, preserve_alpha_test_coverage: bool = false, alpha_test_threshold: float = 0.5) -> int: pass

  ## Returns a copy of the image's raw data.
  func get_data() -> PackedByteArray: pass

  ## Returns size (in bytes) of the image's raw data.
  func get_data_size() -> int: pass

  ## Returns this image's format.
  func get_format() -> int: pass

  ## Returns the image's height.
  func get_height() -> int: pass

  ## Returns the number of mipmap levels or 0 if the image has no mipmaps. The largest main level image is not counted as a mipmap level by this method, so if you want to include it you can add 1 to this count.
  func get_mipmap_count() -> int: pass

  ## Returns the offset where the image's mipmap with index `mipmap` is stored in the `data` dictionary.
  func get_mipmap_offset(mipmap: int) -> int: pass

  ## Returns the color of the pixel at `(x, y)`.
  func get_pixel(x: int, y: int) -> Color: pass

  ## Returns the color of the pixel at `point`.
  func get_pixelv(point: Vector2i) -> Color: pass

  ## Returns a new `Image` that is a copy of this `Image`'s area specified with `region`.
  func get_region(region: Rect2i) -> Image: pass

  ## Returns the image's size (width and height).
  func get_size() -> Vector2i: pass

  ## Returns a `Rect2i` enclosing the visible portion of the image, considering each pixel with a non-zero alpha channel as visible.
  func get_used_rect() -> Rect2i: pass

  ## Returns the image's width.
  func get_width() -> int: pass

  ## Returns `true` if the image has generated mipmaps.
  func has_mipmaps() -> bool: pass

  ## Returns `true` if the image is compressed.
  func is_compressed() -> bool: pass

  ## Returns `true` if the image has no data.
  func is_empty() -> bool: pass

  ## Returns `true` if all the image's pixels have an alpha value of 0. Returns `false` if any pixel has an alpha value higher than 0.
  func is_invisible() -> bool: pass

  ## Converts the entire image from linear encoding to nonlinear sRGB encoding. Only works on images with `FORMAT_RGB8`, `FORMAT_RGBA8`, `FORMAT_RGBH`, or `FORMAT_RGBAH` format.
  func linear_to_srgb() -> void: pass

  ## Loads an image from file `path`. See [url=$DOCS_URL/tutorials/assets_pipeline/importing_images.html#supported-image-formats]Supported image formats[/url] for a list of supported image formats and limitations.
  func load(path: String) -> int: pass

  ## Loads an image from the binary contents of a BMP file.
  func load_bmp_from_buffer(buffer: PackedByteArray) -> int: pass

  ## Loads an image from the binary contents of a DDS file.
  func load_dds_from_buffer(buffer: PackedByteArray) -> int: pass

  ## Loads an image from the binary contents of an OpenEXR file.
  func load_exr_from_buffer(buffer: PackedByteArray) -> int: pass

  ## Creates a new `Image` and loads data from the specified file.
  static func load_from_file(path: String) -> Image: pass

  ## Loads an image from the binary contents of a JPEG file.
  func load_jpg_from_buffer(buffer: PackedByteArray) -> int: pass

  ## Loads an image from the binary contents of a [url=https://github.com/KhronosGroup/KTX-Software]KTX[/url] file. Unlike most image formats, KTX can store VRAM-compressed data and embed mipmaps.
  func load_ktx_from_buffer(buffer: PackedByteArray) -> int: pass

  ## Loads an image from the binary contents of a PNG file.
  func load_png_from_buffer(buffer: PackedByteArray) -> int: pass

  ## Loads an image from the UTF-8 binary contents of an uncompressed SVG file (.svg).
  func load_svg_from_buffer(buffer: PackedByteArray, scale: float = 1.0) -> int: pass

  ## Loads an image from the string contents of an SVG file (.svg).
  func load_svg_from_string(svg_str: String, scale: float = 1.0) -> int: pass

  ## Loads an image from the binary contents of a TGA file.
  func load_tga_from_buffer(buffer: PackedByteArray) -> int: pass

  ## Loads an image from the binary contents of a WebP file.
  func load_webp_from_buffer(buffer: PackedByteArray) -> int: pass

  ## Converts the image's data to represent coordinates on a 3D plane. This is used when the image represents a normal map. A normal map can add lots of detail to a 3D surface without increasing the polygon count.
  func normal_map_to_xy() -> void: pass

  ## Multiplies color values with alpha values. Resulting color values for a pixel are `(color * alpha)/256`. See also `CanvasItemMaterial.blend_mode`.
  func premultiply_alpha() -> void: pass

  ## Resizes the image to the given `width` and `height`. New pixels are calculated using the `interpolation` mode defined via `Interpolation` constants.
  func resize(width: int, height: int, interpolation: int = 1) -> void: pass

  ## Resizes the image to the nearest power of 2 for the width and height. If `square` is `true`, sets width and height to be the same. New pixels are calculated using the `interpolation` mode defined via `Interpolation` constants.
  func resize_to_po2(square: bool = false, interpolation: int = 1) -> void: pass

  ## Converts a standard linear RGBE (Red Green Blue Exponent) image to an image that uses nonlinear sRGB encoding.
  func rgbe_to_srgb() -> Image: pass

  ## Rotates the image in the specified `direction` by `90` degrees. The width and height of the image must be greater than `1`. If the width and height are not equal, the image will be resized.
  func rotate_90(direction: int) -> void: pass

  ## Rotates the image by `180` degrees. The width and height of the image must be greater than `1`.
  func rotate_180() -> void: pass

  ## Saves the image as a DDS (DirectDraw Surface) file to `path`. DDS is a container format that can store textures in various compression formats, such as DXT1, DXT5, or BC7. This function will return `ERR_UNAVAILABLE` if Godot was compiled without the DDS module.
  func save_dds(path: String) -> int: pass

  ## Saves the image as a DDS (DirectDraw Surface) file to a byte array. DDS is a container format that can store textures in various compression formats, such as DXT1, DXT5, or BC7. This function will return an empty byte array if Godot was compiled without the DDS module.
  func save_dds_to_buffer() -> PackedByteArray: pass

  ## Saves the image as an EXR file to `path`. If `grayscale` is `true` and the image has only one channel, it will be saved explicitly as monochrome rather than one red channel. Set `color_image` to `true` when saving a color image, such as a screenshot. Negative values will be included when `color_image` is `false`, which may be useful for saving raw floating point data such as a lightmap that includes negative light information. Color component values in the resulting EXR file will not exceed `max_linear_value` if `max_linear_value` is not negative. This function will return `ERR_UNAVAILABLE` if Godot was compiled without the TinyEXR module.
  func save_exr(path: String, grayscale: bool = false, color_image: bool = false, max_linear_value: float = -1.0) -> int: pass

  ## Saves the image as an EXR file to a byte array. If `grayscale` is `true` and the image has only one channel, it will be saved explicitly as monochrome rather than one red channel. Set `color_image` to `true` when saving a color image, such as a screenshot. Negative values will be included when `color_image` is `false`, which may be useful for saving raw floating point data such as a lightmap that includes negative light information. Color component values in the resulting EXR file will not exceed `max_linear_value` if `max_linear_value` is not negative. This function will return an empty byte array if Godot was compiled without the TinyEXR module.
  func save_exr_to_buffer(grayscale: bool = false, color_image: bool = false, max_linear_value: float = -1.0) -> PackedByteArray: pass

  ## Saves the image as a JPEG file to `path` with the specified `quality` between `0.01` and `1.0` (inclusive). Higher `quality` values result in better-looking output at the cost of larger file sizes. Recommended `quality` values are between `0.75` and `0.90`. Even at quality `1.00`, JPEG compression remains lossy.
  func save_jpg(path: String, quality: float = 0.75) -> int: pass

  ## Saves the image as a JPEG file to a byte array with the specified `quality` between `0.01` and `1.0` (inclusive). Higher `quality` values result in better-looking output at the cost of larger byte array sizes (and therefore memory usage). Recommended `quality` values are between `0.75` and `0.90`. Even at quality `1.00`, JPEG compression remains lossy.
  func save_jpg_to_buffer(quality: float = 0.75) -> PackedByteArray: pass

  ## Saves the image as a PNG file to the file at `path`.
  func save_png(path: String) -> int: pass

  ## Saves the image as a PNG file to a byte array.
  func save_png_to_buffer() -> PackedByteArray: pass

  ## Saves the image as a WebP (Web Picture) file to the file at `path`. By default it will save lossless. If `lossy` is `true`, the image will be saved lossy, using the `quality` setting between `0.0` and `1.0` (inclusive). Lossless WebP offers more efficient compression than PNG.
  func save_webp(path: String, lossy: bool = false, quality: float = 0.75) -> int: pass

  ## Saves the image as a WebP (Web Picture) file to a byte array. By default it will save lossless. If `lossy` is `true`, the image will be saved lossy, using the `quality` setting between `0.0` and `1.0` (inclusive). Lossless WebP offers more efficient compression than PNG.
  func save_webp_to_buffer(lossy: bool = false, quality: float = 0.75) -> PackedByteArray: pass

  ## Overwrites data of an existing `Image`. Non-static equivalent of `create_from_data`.
  func set_data(width: int, height: int, use_mipmaps: bool, format: int, data: PackedByteArray) -> void: pass

  ## Sets the `Color` of the pixel at `(x, y)` to `color`.
  func set_pixel(x: int, y: int, color: Color) -> void: pass

  ## Sets the `Color` of the pixel at `point` to `color`.
  func set_pixelv(point: Vector2i, color: Color) -> void: pass

  ## Shrinks the image by a factor of 2 on each axis (this divides the pixel count by 4).
  func shrink_x2() -> void: pass

  ## Converts the raw data from nonlinear sRGB encoding to linear encoding. Only works on images with `FORMAT_RGB8`, `FORMAT_RGBA8`, `FORMAT_RGBH`, or `FORMAT_RGBAH` format.
  func srgb_to_linear() -> void: pass

  ## Holds all the image's color data in a given format. See `Format` constants.
  var data: Dictionary

  ## The maximal width allowed for `Image` resources.
  const MAX_WIDTH = 16777216

  ## The maximal height allowed for `Image` resources.
  const MAX_HEIGHT = 16777216

  ## Texture format with a single 8-bit depth representing luminance.
  const FORMAT_L8 = 0

  ## OpenGL texture format with two values, luminance and alpha each stored with 8 bits.
  const FORMAT_LA8 = 1

  ## OpenGL texture format `RED` with a single component and a bitdepth of 8.
  const FORMAT_R8 = 2

  ## OpenGL texture format `RG` with two components and a bitdepth of 8 for each.
  const FORMAT_RG8 = 3

  ## OpenGL texture format `RGB` with three components, each with a bitdepth of 8.
  const FORMAT_RGB8 = 4

  ## OpenGL texture format `RGBA` with four components, each with a bitdepth of 8.
  const FORMAT_RGBA8 = 5

  ## OpenGL texture format `RGBA` with four components, each with a bitdepth of 4.
  const FORMAT_RGBA4444 = 6

  ## OpenGL texture format `RGB` with three components. Red and blue have a bitdepth of 5, and green has a bitdepth of 6.
  const FORMAT_RGB565 = 7

  ## OpenGL texture format `GL_R32F` where there's one component, a 32-bit floating-point value.
  const FORMAT_RF = 8

  ## OpenGL texture format `GL_RG32F` where there are two components, each a 32-bit floating-point values.
  const FORMAT_RGF = 9

  ## OpenGL texture format `GL_RGB32F` where there are three components, each a 32-bit floating-point values.
  const FORMAT_RGBF = 10

  ## OpenGL texture format `GL_RGBA32F` where there are four components, each a 32-bit floating-point values.
  const FORMAT_RGBAF = 11

  ## OpenGL texture format `GL_R16F` where there's one component, a 16-bit "half-precision" floating-point value.
  const FORMAT_RH = 12

  ## OpenGL texture format `GL_RG16F` where there are two components, each a 16-bit "half-precision" floating-point value.
  const FORMAT_RGH = 13

  ## OpenGL texture format `GL_RGB16F` where there are three components, each a 16-bit "half-precision" floating-point value.
  const FORMAT_RGBH = 14

  ## OpenGL texture format `GL_RGBA16F` where there are four components, each a 16-bit "half-precision" floating-point value.
  const FORMAT_RGBAH = 15

  ## A special OpenGL texture format where the three color components have 9 bits of precision and all three share a single 5-bit exponent.
  const FORMAT_RGBE9995 = 16

  ## The [url=https://en.wikipedia.org/wiki/S3_Texture_Compression]S3TC[/url] texture format that uses Block Compression 1, and is the smallest variation of S3TC, only providing 1 bit of alpha and color data being premultiplied with alpha.
  const FORMAT_DXT1 = 17

  ## The [url=https://en.wikipedia.org/wiki/S3_Texture_Compression]S3TC[/url] texture format that uses Block Compression 2, and color data is interpreted as not having been premultiplied by alpha. Well suited for images with sharp alpha transitions between translucent and opaque areas.
  const FORMAT_DXT3 = 18

  ## The [url=https://en.wikipedia.org/wiki/S3_Texture_Compression]S3TC[/url] texture format also known as Block Compression 3 or BC3 that contains 64 bits of alpha channel data followed by 64 bits of DXT1-encoded color data. Color data is not premultiplied by alpha, same as DXT3. DXT5 generally produces superior results for transparent gradients compared to DXT3.
  const FORMAT_DXT5 = 19

  ## Texture format that uses [url=https://www.khronos.org/opengl/wiki/Red_Green_Texture_Compression]Red Green Texture Compression[/url], normalizing the red channel data using the same compression algorithm that DXT5 uses for the alpha channel.
  const FORMAT_RGTC_R = 20

  ## Texture format that uses [url=https://www.khronos.org/opengl/wiki/Red_Green_Texture_Compression]Red Green Texture Compression[/url], normalizing the red and green channel data using the same compression algorithm that DXT5 uses for the alpha channel.
  const FORMAT_RGTC_RG = 21

  ## Texture format that uses [url=https://www.khronos.org/opengl/wiki/BPTC_Texture_Compression]BPTC[/url] compression with unsigned normalized RGBA components.
  const FORMAT_BPTC_RGBA = 22

  ## Texture format that uses [url=https://www.khronos.org/opengl/wiki/BPTC_Texture_Compression]BPTC[/url] compression with signed floating-point RGB components.
  const FORMAT_BPTC_RGBF = 23

  ## Texture format that uses [url=https://www.khronos.org/opengl/wiki/BPTC_Texture_Compression]BPTC[/url] compression with unsigned floating-point RGB components.
  const FORMAT_BPTC_RGBFU = 24

  ## [url=https://en.wikipedia.org/wiki/Ericsson_Texture_Compression#ETC1]Ericsson Texture Compression format 1[/url], also referred to as "ETC1", and is part of the OpenGL ES graphics standard. This format cannot store an alpha channel.
  const FORMAT_ETC = 25

  ## [url=https://en.wikipedia.org/wiki/Ericsson_Texture_Compression#ETC2_and_EAC]Ericsson Texture Compression format 2[/url] (`R11_EAC` variant), which provides one channel of unsigned data.
  const FORMAT_ETC2_R11 = 26

  ## [url=https://en.wikipedia.org/wiki/Ericsson_Texture_Compression#ETC2_and_EAC]Ericsson Texture Compression format 2[/url] (`SIGNED_R11_EAC` variant), which provides one channel of signed data.
  const FORMAT_ETC2_R11S = 27

  ## [url=https://en.wikipedia.org/wiki/Ericsson_Texture_Compression#ETC2_and_EAC]Ericsson Texture Compression format 2[/url] (`RG11_EAC` variant), which provides two channels of unsigned data.
  const FORMAT_ETC2_RG11 = 28

  ## [url=https://en.wikipedia.org/wiki/Ericsson_Texture_Compression#ETC2_and_EAC]Ericsson Texture Compression format 2[/url] (`SIGNED_RG11_EAC` variant), which provides two channels of signed data.
  const FORMAT_ETC2_RG11S = 29

  ## [url=https://en.wikipedia.org/wiki/Ericsson_Texture_Compression#ETC2_and_EAC]Ericsson Texture Compression format 2[/url] (`RGB8` variant), which is a follow-up of ETC1 and compresses RGB888 data.
  const FORMAT_ETC2_RGB8 = 30

  ## [url=https://en.wikipedia.org/wiki/Ericsson_Texture_Compression#ETC2_and_EAC]Ericsson Texture Compression format 2[/url] (`RGBA8`variant), which compresses RGBA8888 data with full alpha support.
  const FORMAT_ETC2_RGBA8 = 31

  ## [url=https://en.wikipedia.org/wiki/Ericsson_Texture_Compression#ETC2_and_EAC]Ericsson Texture Compression format 2[/url] (`RGB8_PUNCHTHROUGH_ALPHA1` variant), which compresses RGBA data to make alpha either fully transparent or fully opaque.
  const FORMAT_ETC2_RGB8A1 = 32

  ## [url=https://en.wikipedia.org/wiki/Ericsson_Texture_Compression#ETC2_and_EAC]Ericsson Texture Compression format 2[/url] (`RGBA8` variant), which compresses RA data and interprets it as two channels (red and green). See also `FORMAT_ETC2_RGBA8`.
  const FORMAT_ETC2_RA_AS_RG = 33

  ## The [url=https://en.wikipedia.org/wiki/S3_Texture_Compression]S3TC[/url] texture format also known as Block Compression 3 or BC3, which compresses RA data and interprets it as two channels (red and green). See also `FORMAT_DXT5`.
  const FORMAT_DXT5_RA_AS_RG = 34

  ## [url=https://en.wikipedia.org/wiki/Adaptive_scalable_texture_compression]Adaptive Scalable Texture Compression[/url]. This implements the 4×4 (high quality) mode.
  const FORMAT_ASTC_4x4 = 35

  ## Same format as `FORMAT_ASTC_4x4`, but with the hint to let the GPU know it is used for HDR.
  const FORMAT_ASTC_4x4_HDR = 36

  ## [url=https://en.wikipedia.org/wiki/Adaptive_scalable_texture_compression]Adaptive Scalable Texture Compression[/url]. This implements the 8×8 (low quality) mode.
  const FORMAT_ASTC_8x8 = 37

  ## Same format as `FORMAT_ASTC_8x8`, but with the hint to let the GPU know it is used for HDR.
  const FORMAT_ASTC_8x8_HDR = 38

  ## OpenGL texture format `GL_R16` where there's one component, a 16-bit unsigned normalized integer value. Since the value is normalized, each component is clamped between `0.0` and `1.0` (inclusive).
  const FORMAT_R16 = 39

  ## OpenGL texture format `GL_RG16` where there are two components, each a 16-bit unsigned normalized integer value. Since the value is normalized, each component is clamped between `0.0` and `1.0` (inclusive).
  const FORMAT_RG16 = 40

  ## OpenGL texture format `GL_RGB16` where there are three components, each a 16-bit unsigned normalized integer value. Since the value is normalized, each component is clamped between `0.0` and `1.0` (inclusive).
  const FORMAT_RGB16 = 41

  ## OpenGL texture format `GL_RGBA16` where there are four components, each a 16-bit unsigned normalized integer value. Since the value is normalized, each component is clamped between `0.0` and `1.0` (inclusive).
  const FORMAT_RGBA16 = 42

  ## OpenGL texture format `GL_R16UI` where there's one component, a 16-bit unsigned integer value. Each component is clamped between `0` and `65535` (inclusive).
  const FORMAT_R16I = 43

  ## OpenGL texture format `GL_RG16UI` where there are two components, each a 16-bit unsigned integer value. Each component is clamped between `0` and `65535` (inclusive).
  const FORMAT_RG16I = 44

  ## OpenGL texture format `GL_RGB16UI` where there are three components, each a 16-bit unsigned integer value. Each component is clamped between `0` and `65535` (inclusive).
  const FORMAT_RGB16I = 45

  ## OpenGL texture format `GL_RGBA16UI` where there are four components, each a 16-bit unsigned integer value. Each component is clamped between `0` and `65535` (inclusive).
  const FORMAT_RGBA16I = 46

  ## [url=https://en.wikipedia.org/wiki/Adaptive_scalable_texture_compression]Adaptive Scalable Texture Compression[/url]. This implements the 6×6 (medium quality) mode.
  const FORMAT_ASTC_6x6 = 47

  ## Same format as `FORMAT_ASTC_6x6`, but with the hint to let the GPU know it is used for HDR.
  const FORMAT_ASTC_6x6_HDR = 48

  ## Represents the size of the `Format` enum.
  const FORMAT_MAX = 49

  ## Performs nearest-neighbor interpolation. If the image is resized, it will be pixelated.
  const INTERPOLATE_NEAREST = 0

  ## Performs bilinear interpolation. If the image is resized, it will be blurry. This mode is faster than `INTERPOLATE_CUBIC`, but it results in lower quality.
  const INTERPOLATE_BILINEAR = 1

  ## Performs cubic interpolation. If the image is resized, it will be blurry. This mode often gives better results compared to `INTERPOLATE_BILINEAR`, at the cost of being slower.
  const INTERPOLATE_CUBIC = 2

  ## Performs bilinear separately on the two most-suited mipmap levels, then linearly interpolates between them.
  const INTERPOLATE_TRILINEAR = 3

  ## Performs Lanczos interpolation. This is the slowest image resizing mode, but it typically gives the best results, especially when downscaling images.
  const INTERPOLATE_LANCZOS = 4

  ## Image is fully opaque. It does not store alpha data.
  const ALPHA_NONE = 0

  ## Image stores either fully opaque or fully transparent pixels. Also known as punchthrough alpha.
  const ALPHA_BIT = 1

  ## Image stores alpha data with values varying between `0.0` and `1.0`.
  const ALPHA_BLEND = 2

  ## Use S3TC compression.
  const COMPRESS_S3TC = 0

  ## Use ETC compression.
  const COMPRESS_ETC = 1

  ## Use ETC2 compression.
  const COMPRESS_ETC2 = 2

  ## Use BPTC compression.
  const COMPRESS_BPTC = 3

  ## Use ASTC compression.
  const COMPRESS_ASTC = 4

  ## Represents the size of the `CompressMode` enum.
  const COMPRESS_MAX = 5

  ## The image only uses one channel for luminance (grayscale).
  const USED_CHANNELS_L = 0

  ## The image uses two channels for luminance and alpha, respectively.
  const USED_CHANNELS_LA = 1

  ## The image only uses the red channel.
  const USED_CHANNELS_R = 2

  ## The image uses two channels for red and green.
  const USED_CHANNELS_RG = 3

  ## The image uses three channels for red, green, and blue.
  const USED_CHANNELS_RGB = 4

  ## The image uses four channels for red, green, blue, and alpha.
  const USED_CHANNELS_RGBA = 5

  ## Source texture (before compression) is a regular texture. Default for all textures.
  const COMPRESS_SOURCE_GENERIC = 0

  ## Source texture (before compression) uses nonlinear sRGB encoding.
  const COMPRESS_SOURCE_SRGB = 1

  ## Source texture (before compression) is a normal texture (e.g. it can be compressed into two channels).
  const COMPRESS_SOURCE_NORMAL = 2

  ## Automatically adjusts the quality level based on the number of unique color channels present in the image. For ASTC, this corresponds to picking 8×8 when only one channel is detected (R, L), 6×6 when two channels are detected (RG, LA), and 4×4 in all other cases.
  const COMPRESS_PROFILE_AUTOMATIC = 0

  ## Prioritizes highest quality over compression. For ASTC, this corresponds to using a 4×4 block size.
  const COMPRESS_PROFILE_MAX_QUALITY = 1

  ## Prioritizes some compression over quality. For ASTC, this corresponds to using a 6×6 block size.
  const COMPRESS_PROFILE_COMPRESSED = 2

  ## Prioritizes highest compression over quality. For ASTC, this corresponds to using an 8×8 block size.
  const COMPRESS_PROFILE_MAX_COMPRESSION = 3

  ## Represents the size of the `CompressProfile` enum.
  const COMPRESS_PROFILE_MAX = 4

  ## Hint to indicate that the high quality 4×4 ASTC compression format should be used.
  const ASTC_FORMAT_4x4 = 0

  ## Hint to indicate that the low quality 8×8 ASTC compression format should be used.
  const ASTC_FORMAT_8x8 = 1
