import "core:image/bmp"

// Use `import "core:image/bmp"` for bmp support. The module provides `align2`, `align4`, `decode_rgb` and `decode_rle`.
package core_image_bmp
  // Align2 for `image.bmp`. Usage: `core_image_bmp.align2(width)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/bmp/bmp.odin#L815)
  align2 :: proc(width: int) -> (stride: int)
  // Align4 for `image.bmp`. Usage: `core_image_bmp.align4(width)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/bmp/bmp.odin#L823)
  align4 :: proc(width: int) -> (stride: int)
  // Decode RGB for `image.bmp`. Possible results include `.Unsupported_BPP`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/bmp/bmp.odin#L447)
  decode_rgb :: proc(ctx: ^compress.Context, img: ^Image, info: image.BMP_Header, bm: Bitmask, bm_read: int, keep_indexed: bool, allocator := context.allocator) -> (err: Error)
  // Decode rle for `image.bmp`. When `info.size < info.pixel_offset`, returns `.Corrupt`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/bmp/bmp.odin#L636)
  decode_rle :: proc(ctx: ^compress.Context, img: ^Image, info: image.BMP_Header, keep_indexed: bool, allocator := context.allocator) -> (err: Error)

  // Cleanup of image-specific data.
  destroy :: proc(img: ^Image)
  // Test whether the input is os2 under the rules of `image.bmp`.
  is_os2 :: proc(version: image.BMP_Version) -> (res: bool)
  // Load from bytes for `image.bmp`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/bmp/bmp.odin#L126)
  load_from_bytes :: proc(data: []byte, options := Options{}, allocator := context.allocator) -> (img: ^Image, err: Error)
  // Load from context for `image.bmp`. When `stub_info.magic == v`, returns `nil, .Unsupported_OS2_File`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/bmp/bmp.odin#L133)
  load_from_context :: proc(ctx: ^compress.Context, options := Options{}, allocator := context.allocator) -> (img: ^Image, err: Error)

  // If `vfs` is set, `filename` is resolved inside that directory or VFS root.
  load_from_file :: proc(filename: string, options := Options{}, allocator := context.allocator, vfs: ^os.File = nil) -> (img: ^Image, err: Error)
  // Make output for `image.bmp`. Requires `img != nil`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/bmp/bmp.odin#L305)
  make_output :: proc(img: ^Image, allocator := context.allocator, zeroed := true) -> (err: Error)
  // Read or make bit masks from the input. Check for end of input or a read error before consuming the result.
  read_or_make_bit_masks :: proc(ctx: ^compress.Context, info: image.BMP_Header) -> (res: Bitmask, read: int, err: Error)
  // Convert save to buffer. The allocator determines the lifetime of the returned storage.
  save_to_buffer :: proc(output: ^[dynamic]byte, img: ^Image, options := Options{}, allocator := context.allocator) -> (err: Error)

  // If `vfs` is set, `output` is resolved inside that directory or VFS root.
  save_to_file :: proc(output: string, img: ^Image, options := Options{}, allocator := context.allocator, vfs: ^os.File = nil) -> (err: Error)
  // Apply a scale factor along each coordinate axis.
  scale :: proc(val: $T, mask, shift, bits: u32le) -> (res: u8)
  // Skip space for `image.bmp`. When `bytes_to_skip < 0`, returns `.Corrupt`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/image/bmp/bmp.odin#L831)
  skip_space :: proc(ctx: ^compress.Context, bytes_to_skip: int) -> (err: Error)
  // Send data to the destination. Check for a short write or error before discarding the source.
  write :: proc(img: ^Image, x, y: int, pix: RGB_Pixel) -> (err: Error)
