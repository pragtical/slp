import "core:image/jpeg"

// Use `import "core:image/jpeg"` for JPEG support. The module provides `destroy`, `destroy_coefficients`, `load_coefficients_from_bytes` and `load_coefficients_from_context`.
package jpeg
  // Release the resources held by this instance. Outstanding references to its internal storage become invalid.
  destroy :: proc(img: ^Image)
  // Destroy coefficients for `image.jpeg`. Usage: `jpeg.destroy_coefficients(dct)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/jpeg/jpeg.odin#L67)
  destroy_coefficients :: proc(dct: ^DCT_Image)
  // Load coefficients from bytes for `image.jpeg`. Usage: `jpeg.load_coefficients_from_bytes(data, allocator)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/jpeg/jpeg.odin#L52)
  load_coefficients_from_bytes :: proc(data: []byte, allocator := context.allocator) -> (dct: DCT_Image, err: Error)
  // Load coefficients from context for `image.jpeg`. Usage: `jpeg.load_coefficients_from_context(ctx, allocator)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/jpeg/jpeg.odin#L58)
  load_coefficients_from_context :: proc(ctx: ^compress.Context, allocator := context.allocator) -> (dct: DCT_Image, err: Error)
  // Copyright 2025 Hisham Aburaqibah. Copyright 2025-2026 Jeroen van Rijn <nom@duclavier.com>. Made available under Odin's license.
  load_from_bytes :: proc(data: []byte, options := Options{}, allocator := context.allocator) -> (img: ^Image, err: Error)
  // Load from context for `image.jpeg`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/jpeg/jpeg.odin#L43)
  load_from_context :: proc(ctx: ^compress.Context, options := Options{}, allocator := context.allocator) -> (img: ^Image, err: Error)

  // If `vfs` is set, `filename` is resolved inside that directory or VFS root.
  load_from_file :: proc(filename: string, options := Options{}, allocator := context.allocator, vfs: ^os.File = nil) -> (img: ^Image, err: Error)
  // Convert save to buffer. The allocator determines the lifetime of the returned storage.
  save_to_buffer :: proc(output: ^[dynamic]byte, img: ^Image, options := Options{}, quality := DEFAULT_QUALITY, subsampling := DEFAULT_SUBSAMPLING, profile := DEFAULT_PROFILE, save_options := Save_Options{}, allocator := context.allocator) -> (err: Error)

  // If `vfs` is set, `output` is resolved inside that directory or VFS root.
  save_to_file :: proc(output: string, img: ^Image, options := Options{}, quality := DEFAULT_QUALITY, subsampling := DEFAULT_SUBSAMPLING, profile := DEFAULT_PROFILE, save_options := Save_Options{}, allocator := context.allocator, vfs: ^os.File = nil) -> (err: Error)
