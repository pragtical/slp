import "core:compress/xz"

// Use `import "core:compress/xz"` for xz support. The module provides `compress_bound`, `compress_to_dynamic`, `compress_to_slice` and `decompress_block_from_bytes`.
package compress_xz

  // Returns the most bytes `compress` can produce for an input
  compress_bound :: proc(length: int, level := Level.Default, xz_options := Options{}) -> int

  // Compresses a buffer as a .xz file into a dynamic array
  compress_to_dynamic :: proc(output: ^[dynamic]u8, input: []u8, level := Level.Default, xz_options := Options{}, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Compresses a buffer as a .xz file into a slice
  compress_to_slice :: proc(output, input: []u8, level := Level.Default, xz_options := Options{}, options: compress.Options = {}, allocator := context.allocator) -> (written: int, err: Error)

  // Decompresses one block of a .xz file held in memory
  decompress_block_from_bytes :: proc(output: ^[dynamic]u8, input: []u8, index: ^Index, block: int, flags := Decode_Flags{}, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses one block of a .xz file from a stream
  decompress_block_from_stream :: proc(output: ^[dynamic]u8, input: io.Stream, index: ^Index, block: int, flags := Decode_Flags{}, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a .xz file held in memory into a dynamic array
  decompress_from_bytes :: proc(output: ^[dynamic]u8, input: []u8, flags := Decode_Flags{}, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a .xz file from a `compress.Context` into its output array
  decompress_from_context :: proc(z: ^compress.Context, flags := Decode_Flags{}, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a .xz file from a `compress.Context` to a writer as it reads it
  decompress_to_writer :: proc(w: io.Writer, z: ^compress.Context, flags := Decode_Flags{}, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Finds the block that holds an uncompressed offset
  find_block :: proc(index: ^Index, uncompressed_offset: i64) -> (block: int, ok: bool)

  // Frees an `Index` and zeroes it
  index_destroy :: proc(index: ^Index)

  // Returns a level's encoder settings, with a CRC64 check, no filters and the default block size
  level_options :: proc(level := Level.Default) -> (options: Options)

  // Reads the index of a .xz file held in memory, from its end, without decoding any block
  read_index_from_bytes :: proc(input: []u8, allocator := context.allocator) -> (index: Index, err: Error)

  // Reads the index of a .xz file from a stream, from its end, without decoding any block
  read_index_from_stream :: proc(input: io.Stream, allocator := context.allocator) -> (index: Index, err: Error)

  // Frees a `Reader`'s decoder state; its `compress.Context` is left open
  reader_destroy :: proc(r: ^Reader)

  // Sets up a `Reader` that decodes a .xz file from a `compress.Context`, and reads its stream header
  reader_init :: proc(r: ^Reader, z: ^compress.Context, flags := Decode_Flags{}, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Reads decompressed bytes into `p`
  reader_read :: proc(r: ^Reader, p: []u8) -> (n: int, err: Error)

  // Wraps a `Reader` in an `io.Stream` that supports read and destroy
  reader_to_stream :: proc(r: ^Reader) -> (s: io.Stream)

  // Frees a `Writer`'s encoder state without finishing the file; call `writer_finish` first
  writer_destroy :: proc(xw: ^Writer)

  // Ends the last block and writes the index and stream footer; later calls do nothing
  writer_finish :: proc(xw: ^Writer) -> (err: Error)

  // Sets up a `Writer` that encodes what is written to it as a .xz file, and writes the stream header
  writer_init :: proc(xw: ^Writer, w: io.Writer, level := Level.Default, xz_options := Options{}, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Wraps a `Writer` in an `io.Stream` that supports write, destroy, and close as `writer_finish`
  writer_to_stream :: proc(xw: ^Writer) -> (s: io.Stream)

  // Compresses `p`, ending a block and starting the next each `block_size` bytes
  writer_write :: proc(xw: ^Writer, p: []u8) -> (n: int, err: Error)
