import "core:compress/lz4"

// Use `import "core:compress/lz4"` for lz4 support. The module provides `compress_block_bound`, `compress_block_to_dynamic`, `compress_block_to_slice` and `compress_frame_bound`.
package compress_lz4

  // Returns the most bytes a block can take for an input size, or -1 if it's out of range
  compress_block_bound :: proc(length: int) -> int

  // Compresses a byte slice to a raw LZ4 block into a dynamic array
  compress_block_to_dynamic :: proc(output: ^[dynamic]u8, input: []u8, level := Level.Default, options: compress.Options = {}, dictionary: []u8 = nil, allocator := context.allocator) -> (err: Error)

  // Compresses a byte slice to a raw LZ4 block into a slice, using the caller's state
  compress_block_to_slice :: proc(s: ^LZ4, output, input: []u8, level := Level.Default, options: compress.Options = {}, dictionary: []u8 = nil) -> (written: int, err: Error)

  // Returns the most bytes a frame can take for an input size
  compress_frame_bound :: proc(length: int, frame_options := Frame_Options{flags = DEFAULT_FRAME_FLAGS}) -> int

  // Compresses a byte slice to an LZ4 frame into a dynamic array
  compress_frame_to_dynamic :: proc(output: ^[dynamic]u8, input: []u8, level := Level.Default, frame_options := Frame_Options{flags = DEFAULT_FRAME_FLAGS}, options: compress.Options = {}, dictionary: []u8 = nil, allocator := context.allocator) -> (err: Error)

  // Compresses a byte slice to an LZ4 frame into a slice, using the caller's state
  compress_frame_to_slice :: proc(s: ^LZ4, output, input: []u8, level := Level.Default, frame_options := Frame_Options{flags = DEFAULT_FRAME_FLAGS}, options: compress.Options = {}, dictionary: []u8 = nil) -> (written: int, err: Error)

  // Decompresses a raw LZ4 block from a byte slice into a dynamic array
  decompress_block_from_bytes :: proc(output: ^[dynamic]u8, input: []u8, expected_output_size := -1, options: compress.Options = {}, dictionary: []u8 = nil, allocator := context.allocator) -> (err: Error)

  // Decompresses a raw LZ4 block, the rest of a `compress.Context`'s input, into its `output` array
  decompress_block_from_context :: proc(z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, dictionary: []u8 = nil, allocator := context.allocator) -> (err: Error)

  // Decompresses a raw LZ4 block into a slice
  decompress_block_to_slice :: proc(output, input: []u8, options: compress.Options = {}, dictionary: []u8 = nil) -> (written: int, err: Error)

  // Decompresses LZ4 frames from a byte slice into a dynamic array
  decompress_frame_from_bytes :: proc(output: ^[dynamic]u8, input: []u8, expected_output_size := -1, options: compress.Options = {}, dictionary: []u8 = nil, allocator := context.allocator) -> (err: Error)

  // Decompresses LZ4 frames from a `compress.Context` into its `output` array
  decompress_frame_from_context :: proc(z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, dictionary: []u8 = nil, allocator := context.allocator) -> (err: Error)

  // Decompresses LZ4 frames from a `compress.Context` to an `io.Writer`
  decompress_frame_to_writer :: proc(w: io.Writer, z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, dictionary: []u8 = nil, allocator := context.allocator) -> (err: Error)

  // Frees a `Frame_Reader`'s window, unless it is `options.buffer`, and its block buffer; its `compress.Context` is left alone
  frame_reader_destroy :: proc(r: ^Frame_Reader)

  // Sets up a `Frame_Reader` that decompresses LZ4 frames from a `compress.Context`
  frame_reader_init :: proc(r: ^Frame_Reader, z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, dictionary: []u8 = nil, allocator := context.allocator) -> (err: Error)

  // Reads decompressed data from a `Frame_Reader`, decoding more as needed
  frame_reader_read :: proc(r: ^Frame_Reader, p: []u8) -> (n: int, err: Error)

  // Wraps a `Frame_Reader` as an `io.Stream` that reads and destroys it; errors that aren't `io.Error`s read as `.Unknown`
  frame_reader_to_stream :: proc(r: ^Frame_Reader) -> (s: io.Stream)

  // Frees a `Frame_Writer`'s state, output buffer and window, unless the window is `options.buffer`, without finishing it; the `io.Writer` is left open
  frame_writer_destroy :: proc(fw: ^Frame_Writer)

  // Compresses what a `Frame_Writer` still holds and ends the frame
  frame_writer_finish :: proc(fw: ^Frame_Writer) -> (err: Error)

  // Sets up a `Frame_Writer` that compresses to one LZ4 frame on an `io.Writer`
  frame_writer_init :: proc(fw: ^Frame_Writer, w: io.Writer, level := Level.Default, frame_options := Frame_Options{flags = DEFAULT_FRAME_FLAGS}, input_size: i64 = -1, options: compress.Options = {}, dictionary: []u8 = nil, allocator := context.allocator) -> (err: Error)

  // Starts a new frame on a `Frame_Writer`, keeping its buffers, level, frame options and dictionary
  frame_writer_reset :: proc(fw: ^Frame_Writer, w: io.Writer, input_size: i64 = -1) -> (err: Error)

  // Wraps a `Frame_Writer` as an `io.Stream`: closing it finishes the writer, destroying it destroys it; errors that aren't `io.Error`s read as `.Unknown`
  frame_writer_to_stream :: proc(fw: ^Frame_Writer) -> (s: io.Stream)

  // Compresses data into a `Frame_Writer`, writing blocks out as they fill
  frame_writer_write :: proc(fw: ^Frame_Writer, p: []u8) -> (n: int, err: Error)
