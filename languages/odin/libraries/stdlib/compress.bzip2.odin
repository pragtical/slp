import "core:compress/bzip2"

// Use `import "core:compress/bzip2"` for bzip2 support. The module provides `compress_bound`, `compress_to_dynamic`, `compress_to_slice` and `decompress_from_bytes`.
package compress_bzip2

  // Returns the most bytes a bzip2 stream can take for an input size, or -1 if it's out of range
  compress_bound :: proc(length: int) -> int

  // Compresses a byte slice to a bzip2 stream into a dynamic array
  compress_to_dynamic :: proc(output: ^[dynamic]u8, input: []u8, level := Level.Default, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Compresses a byte slice to a bzip2 stream into a slice, using the caller's state
  compress_to_slice :: proc(s: ^BZip2, output, input: []u8, level := Level.Default, options: compress.Options = {}) -> (written: int, err: Error)

  // Decompresses a bzip2 stream from a byte slice into a dynamic array
  decompress_from_bytes :: proc(output: ^[dynamic]u8, input: []u8, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a bzip2 stream from a `compress.Context` into its `output` array
  decompress_from_context :: proc(z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a bzip2 stream from a `compress.Context` to an `io.Writer`
  decompress_to_writer :: proc(w: io.Writer, z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Frees a `Reader`'s decoder, blocks and window, unless the window is `options.buffer`; its `compress.Context` is left alone
  reader_destroy :: proc(r: ^Reader)

  // Sets up a `Reader` that decompresses a bzip2 stream from a `compress.Context`
  reader_init :: proc(r: ^Reader, z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Reads decompressed data from a `Reader`, decoding more as needed
  reader_read :: proc(r: ^Reader, p: []u8) -> (n: int, err: Error)

  // Wraps a `Reader` as an `io.Stream` that reads and destroys it; errors that aren't `io.Error`s read as `.Unknown`
  reader_to_stream :: proc(r: ^Reader) -> (s: io.Stream)

  // Returns the bytes `options.buffer` needs for a `Writer` at a level, or -1 if it's out of range
  writer_buffer_size :: proc(level := Level.Default) -> int

  // Frees a `Writer`'s state and block buffer, unless the buffer is `options.buffer`, without finishing it; the `io.Writer` is left open
  writer_destroy :: proc(bw: ^Writer)

  // Compresses what a `Writer` still holds and ends the stream
  writer_finish :: proc(bw: ^Writer) -> (err: Error)

  // Sets up a `Writer` that compresses to a bzip2 stream on an `io.Writer`
  writer_init :: proc(bw: ^Writer, w: io.Writer, level := Level.Default, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Wraps a `Writer` as an `io.Stream`: closing it finishes the writer, destroying it destroys it; errors that aren't `io.Error`s read as `.Unknown`
  writer_to_stream :: proc(bw: ^Writer) -> (s: io.Stream)

  // Compresses data into a `Writer`, writing each block out as it fills
  writer_write :: proc(bw: ^Writer, p: []u8) -> (n: int, err: Error)
