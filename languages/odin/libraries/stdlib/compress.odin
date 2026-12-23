import "core:compress"

// Use `import "core:compress"` for compress support. The module provides `destroy_context`, `init_context_from_slice`, `init_context_from_stream` and `peek_data_at_cursor`.
package compress

  // Frees a `Context`'s read buffer, unless the caller supplied it
  destroy_context :: proc(z: ^Context)

  // Sets up a `Context` that reads a byte slice in place
  init_context_from_slice :: proc(data: ^[]byte, output: ^[dynamic]byte = nil) -> (ctx: Context)

  // Sets up a `Context` that reads an `io.Stream` in blocks
  init_context_from_stream :: proc(stream: io.Stream, output: ^[dynamic]byte = nil, buffer: []byte = nil, allocator := context.allocator) -> (ctx: Context, err: runtime.Allocator_Error)

  // Reads a `T` like `read_data`, without consuming it
  peek_data_at_cursor :: proc(z: ^Context, $T: typeid) -> (res: T, err: io.Error)

  // Reads a `T` `offset` bytes ahead, without consuming anything
  peek_data_at_offset :: proc(z: ^Context, $T: typeid, #any_int offset: i64) -> (res: T, err: io.Error)

  // Reads a stream's bytes at an offset from the cursor, then seeks back
  peek_input_at :: proc(z: ^Context, buf: []byte, offset: i64) -> (err: io.Error)

  // Reads a `T`, unaligned and in native byte order; errors as `refill_window`
  read_data :: proc(z: ^Context, $T: typeid) -> (res: T, err: io.Error)

  // Reads `size_of(T)` bytes into `ptr^`, like `read_slice`
  read_ptr :: proc(z: ^Context, ptr: ^$T) -> (err: io.Error)

  // Reads the rest of the input into a new array
  read_remaining :: proc(z: ^Context, allocator := context.allocator) -> (data: [dynamic]byte, err: io.Error)

  // Fills a slice from the input
  read_slice :: proc(z: ^Context, buf: []byte) -> (err: io.Error)

  // Reads one byte; errors as `refill_window`
  read_u8 :: proc(z: ^Context) -> (res: byte, err: io.Error)

  // Makes at least `need` bytes available in `z.window`, reading more from a stream
  refill_window :: proc(z: ^Context, need: int) -> (err: io.Error)

  // Calls `options.progress`, if set, for work outside an archive
  report_progress :: proc(options: Options, bytes_in, bytes_out, total_in, total_out: i64) -> (err: Error)

  // Steps back over bytes already read
  rewind :: proc(z: ^Context, n: int) -> (ok: bool)

  // Returns how much input is left to read
  size :: proc(z: ^Context) -> (res: i64, err: io.Error)

  // Skips over input, seeking the stream when it can
  skip :: proc(z: ^Context, offset: i64) -> (err: io.Error)

  // Detects a compressed stream's format from its first bytes
  which :: proc(data: []u8) -> (format: Stream_Format)
