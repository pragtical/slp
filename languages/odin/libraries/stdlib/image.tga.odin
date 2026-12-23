import "core:image/tga"

// Use `import "core:image/tga"` for tga support. The module provides `destroy`, `load_from_bytes`, `load_from_context` and `load_from_file`.
package tga
  // Release the resources held by this instance. Outstanding references to its internal storage become invalid.
  destroy :: proc(img: ^Image)
  // Load from bytes for `image.tga`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/tga/tga.odin#L381)
  load_from_bytes :: proc(data: []byte, options := Options{}, allocator := context.allocator) -> (img: ^Image, err: Error)
  // Load from context for `image.tga`. The allocator determines the lifetime of the returned storage.
  load_from_context :: proc(ctx: ^compress.Context, options := Options{}, allocator := context.allocator) -> (img: ^Image, err: Error)

  // If `vfs` is set, `filename` is resolved inside that directory or VFS root.
  load_from_file :: proc(filename: string, options := Options{}, allocator := context.allocator, vfs: ^os.File = nil) -> (img: ^Image, err: Error)
  // Convert save to buffer. The allocator determines the lifetime of the returned storage.
  save_to_buffer :: proc(output: ^[dynamic]byte, img: ^Image, options := Options{}, allocator := context.allocator) -> (err: Error)

  // If `vfs` is set, `output` is resolved inside that directory or VFS root.
  save_to_file :: proc(output: string, img: ^Image, options := Options{}, allocator := context.allocator, vfs: ^os.File = nil) -> (err: Error)
