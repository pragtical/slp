import "core:image"


// General 2D image types and procedures to be used with other image related packages.
package image

  // Add alpha channel if missing, in-place.
  alpha_add_if_missing :: proc(img: ^Image, alpha_key := Alpha_Key{}) -> (ok: bool)

  // Drop alpha channel if present, in-place.
  alpha_drop_if_present :: proc(img: ^Image, options := Options{}, alpha_key := Alpha_Key{}) -> (ok: bool)

  // Apply palette to 8-bit single-channel image and return an 8-bit RGB image, in-place. If the image given is not a valid 8-bit single channel image, the procedure will return `false` early.
  apply_palette_rgb :: proc(img: ^Image, palette: [256]RGB_Pixel) -> (ok: bool)

  // Apply palette to 8-bit single-channel image and return an 8-bit RGBA image, in-place. If the image given is not a valid 8-bit single channel image, the procedure will return `false` early.
  apply_palette_rgba :: proc(img: ^Image, palette: [256]RGBA_Pixel) -> (ok: bool)
  // Blend background for `image`. Updates `p.a`, `p.b` and `p.g`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/helpers.odin#L600)
  blend_background :: proc(img: ^Image, alpha_key := Alpha_Key{}) -> (ok: bool)

  // Function to help with image buffer calculations
  compute_buffer_size :: proc(width, height, channels, depth: int, extra_row_bytes := int(0)) -> (size: int)
  // Release the resources held by this instance. Outstanding references to its internal storage become invalid. The allocator determines the lifetime of the returned storage.
  destroy :: proc(img: ^Image, allocator := context.allocator)
  // Dimensions too large for `image`. Usage: `image.dimensions_too_large(width, height)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/helpers.odin#L42)
  dimensions_too_large :: proc(width, height: int) -> bool

  // Replicates grayscale values into RGB(A) 8- or 16-bit images as appropriate. Returns early with `false` if already an RGB(A) image.
  expand_grayscale :: proc(img: ^Image) -> (ok: bool)

  // Does the image have 3 or 4 channels, a valid bit depth (8 or 16), Is the pointer valid, are the dimensions valid?
  is_valid_color_image :: proc(img: ^Image) -> (ok: bool)

  // Does the image have 1 or 2 channels, a valid bit depth (8 or 16), Is the pointer valid, are the dimensions valid?
  is_valid_grayscale_image :: proc(img: ^Image) -> (ok: bool)

  // Does the image have 1..=4 channels, a valid bit depth (8 or 16), Is the pointer valid, are the dimensions valid?
  is_valid_image :: proc(img: ^Image) -> (ok: bool)
  // Load from bytes for `image`. When `loader == nil`, returns `nil, _check_loaders_registered()`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/general.odin#L38)
  load_from_bytes :: proc(data: []byte, options := Options{}, allocator := context.allocator) -> (img: ^Image, err: Error)
  // Load from context for `image`. When `_internal_loaders[kind] == nil`, returns `nil, _check_loaders_registered()`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/general.odin#L46)
  load_from_context :: proc(ctx: ^compress.Context, options := Options{}, allocator := context.allocator) -> (img: ^Image, err: Error)

  // If `vfs` is set, `filename` is resolved inside that directory or VFS root.
  load_from_file :: proc(filename: string, options := Options{}, allocator := context.allocator, vfs: ^os.File = nil) -> (img: ^Image, err: Error)
  // Normalize options for `image`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/helpers.odin#L17)
  normalize_options :: proc(options: Options) -> (normalized: Options, err: Error)

  // Take a slice of pixels (`[]RGBA_Pixel`, etc), and return an `Image` Don't call `destroy` on the resulting `Image`. Instead, delete the original `pixels` slice.
  pixels_to_image :: proc(pixels: [][$N]$E, width: int, height: int) -> (img: Image, ok: bool) where E == u8 || E == u16, N >= 1, N <= 4

  // For all pixels of the image, multiplies R, G and B by Alpha. This is useful mainly for games rendering anti-aliased transparent sprites. Grayscale with alpha images are supported as well. Note that some image formats like QOI explicitly do NOT support premultiplied alpha, so you will end up with a non-standard file.
  premultiply_alpha :: proc(img: ^Image) -> (ok: bool)
  // Register for `image`. Usage: `image.register(kind, loader, destroyer, context_loader)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/general.odin#L16)
  register :: proc(kind: Which_File_Type, loader: Loader_Proc, destroyer: Destroy_Proc, context_loader: Context_Loader_Proc = nil)

  // When you have an RGB(A) image, but want a particular channel.
  return_single_channel :: proc(img: ^Image, channel: Channel) -> (res: ^Image, ok: bool)
  // Convert the input to ga. Check the success flag before using the converted value.
  to_ga :: proc(img: ^Image) -> (pixels: []GA_Pixel, ok: bool)
  // Convert the input to ga16. Check the success flag before using the converted value.
  to_ga16 :: proc(img: ^Image) -> (pixels: []GA_Pixel_16, ok: bool)
  // Convert the input to gray. Check the success flag before using the converted value.
  to_gray :: proc(img: ^Image) -> (pixels: []G_Pixel, ok: bool)
  // Convert the input to gray16. Check the success flag before using the converted value.
  to_gray16 :: proc(img: ^Image) -> (pixels: []G_Pixel_16, ok: bool)
  // Convert the input to RGB. Check the success flag before using the converted value.
  to_rgb :: proc(img: ^Image) -> (pixels: []RGB_Pixel, ok: bool)
  // Convert the input to rgb16. Check the success flag before using the converted value.
  to_rgb16 :: proc(img: ^Image) -> (pixels: []RGB_Pixel_16, ok: bool)
  // Convert the input to RGBA. Check the success flag before using the converted value.
  to_rgba :: proc(img: ^Image) -> (pixels: []RGBA_Pixel, ok: bool)
  // Convert the input to rgba16. Check the success flag before using the converted value.
  to_rgba16 :: proc(img: ^Image) -> (pixels: []RGBA_Pixel_16, ok: bool)
  // Which bytes for `image`. When `color_type > 1`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/general.odin#L113)
  which_bytes :: proc(data: []byte) -> Which_File_Type

  // If `vfs` is set, `path` is resolved inside that directory or VFS root.
  which_file :: proc(path: string, vfs: ^os.File = nil) -> Which_File_Type
