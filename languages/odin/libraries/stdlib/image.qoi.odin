import "core:image/qoi"

// Use `import "core:image/qoi"` for qoi support. The module provides `destroy`, `load_from_bytes`, `load_from_context` and `load_from_file`.
package qoi

  // Cleanup of image-specific data.
  destroy :: proc(img: ^Image)
  // Load from bytes for `image.qoi`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/qoi/qoi.odin#L162)
  load_from_bytes :: proc(data: []byte, options := Options{}, allocator := context.allocator) -> (img: ^Image, err: Error)
  // Load from context for `image.qoi`. When `header.magic != image.QOI_Magic`, returns `nil, .Invalid_Signature`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/qoi/qoi.odin#L171)
  load_from_context :: proc(ctx: ^compress.Context, options := Options{}, allocator := context.allocator) -> (img: ^Image, err: Error)

  // If `vfs` is set, `filename` is resolved inside that directory or VFS root.
  load_from_file :: proc(filename: string, options := Options{}, allocator := context.allocator, vfs: ^os.File = nil) -> (img: ^Image, err: Error)
  // Convert save to buffer. The allocator determines the lifetime of the returned storage.
  save_to_buffer :: proc(output: ^[dynamic]byte, img: ^Image, options := Options{}, allocator := context.allocator) -> (err: Error)

  // If `vfs` is set, `output` is resolved inside that directory or VFS root.
  save_to_file :: proc(output: string, img: ^Image, options := Options{}, allocator := context.allocator, vfs: ^os.File = nil) -> (err: Error)
