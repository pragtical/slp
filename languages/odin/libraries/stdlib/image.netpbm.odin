import "core:image/netpbm"


// Readers and writers for `PBM`, `PGM`, `PPM`, `PAM` and `PFM` images.
package netpbm

  // Automatically try to select an appropriate format to save to based on `img.channel` and `img.depth`
  autoselect_pbm_format_from_image :: proc(img: ^Image, prefer_binary := true, force_black_and_white := false, pfm_scale := f32(1.0)) -> (res: Info, ok: bool)
  // Decode image for `image.netpbm`. When `len(data) < ((img.width + 7) / 8) * img.height`, returns `.Buffer_Too_Small`. Requires `img != nil`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/netpbm/netpbm.odin#L641)
  decode_image :: proc(img: ^Image, header: Header, data: []byte, allocator := context.allocator) -> (err: Error)
  // Release the resources held by this instance. Outstanding references to its internal storage become invalid.
  destroy :: proc(img: ^image.Image) -> bool
  // Header destroy for `image.netpbm`. Updates `header.tupltype`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/netpbm/helpers.odin#L23)
  header_destroy :: proc(header: ^Header, allocator := context.allocator)
  // Load from bytes for `image.netpbm`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/netpbm/netpbm.odin#L30)
  load_from_bytes :: proc(data: []byte, options := Options{}, allocator := context.allocator) -> (img: ^Image, err: Error)
  // Load from context for `image.netpbm`. Updates `context.allocator` and `ctx.window`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/netpbm/netpbm.odin#L132)
  load_from_context :: proc(ctx: ^compress.Context, options := Options{}, allocator := context.allocator) -> (img: ^Image, err: Error)

  // If `vfs` is set, `filename` is resolved inside that directory or VFS root.
  load_from_file :: proc(filename: string, options := Options{}, allocator := context.allocator, vfs: ^os.File = nil) -> (img: ^Image, err: Error)
  // Consume header from the `image.netpbm` input. Check the parse error before using the result. The allocator determines the lifetime of the returned storage.
  parse_header :: proc(data: []byte, allocator := context.allocator) -> (header: Header, length: int, err: Error)
  // Convert save to buffer. The allocator determines the lifetime of the returned storage.
  save_to_buffer :: proc(img: ^Image, custom_info: Info = {}, allocator := context.allocator) -> (buffer: []byte, err: Error)

  // If `vfs` is set, `filename` is resolved inside that directory or VFS root.
  save_to_file :: proc(filename: string, img: ^Image, custom_info: Info = {}, allocator := context.allocator, vfs: ^os.File = nil) -> (err: Error)
