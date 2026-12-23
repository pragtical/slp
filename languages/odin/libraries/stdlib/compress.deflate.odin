import "core:compress/deflate"

// Use `import "core:compress/deflate"` for deflate support. The module provides `compress_gzip_bound`, `compress_gzip_optimal`, `compress_gzip_to_dynamic` and `compress_gzip_to_slice`.
package compress_deflate

  // Returns the most bytes a gzip file can take for an input size, or -1 if it's out of range
  compress_gzip_bound :: proc(len: int) -> int
  // Compress gzip optimal for `compress.deflate`. Updates `context.allocator`. [Source](https://github.com/odin-lang/Odin/blob/master/core/compress/deflate/optimal.odin#L19)
  compress_gzip_optimal :: proc(output: ^[dynamic]u8, input: []u8, optimal_options := Optimal_Options{}, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Compresses a byte slice to a single-member gzip file into a dynamic array
  compress_gzip_to_dynamic :: proc(output: ^[dynamic]u8, input: []u8, level := Deflate_Level.Default, options: compress.Options = {}, strategy := Strategy.Default, allocator := context.allocator) -> (err: Error)

  // Compresses a byte slice to a single-member gzip file into a slice
  compress_gzip_to_slice :: proc(s: ^Deflate, output, input: []u8, level := Deflate_Level.Default, options: compress.Options = {}, strategy := Strategy.Default) -> (written: int, err: Error)

  // Returns the most bytes raw Deflate64 output can take for an input size, as `compress_raw_bound`
  compress_raw64_bound :: proc(len: int) -> int

  // Compresses a byte slice to raw Deflate64 into a dynamic array
  compress_raw64_to_dynamic :: proc(output: ^[dynamic]u8, input: []u8, level := Deflate_Level.Default, options: compress.Options = {}, strategy := Strategy.Default, allocator := context.allocator) -> (err: Error)

  // Compresses a byte slice to raw Deflate64 into a slice
  compress_raw64_to_slice :: proc(s: ^Deflate64, output, input: []u8, level := Deflate_Level.Default, options: compress.Options = {}, strategy := Strategy.Default) -> (written: int, err: Error)

  // Returns the most bytes raw Deflate output can take for an input size, at any level, or -1 if the size is negative or above `DEFLATE_INPUT_MAX`
  compress_raw_bound :: proc(len: int) -> int
  // Compress raw optimal for `compress.deflate`. Updates `context.allocator`. [Source](https://github.com/odin-lang/Odin/blob/master/core/compress/deflate/optimal.odin#L9)
  compress_raw_optimal :: proc(output: ^[dynamic]u8, input: []u8, optimal_options := Optimal_Options{}, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Compresses a byte slice to raw Deflate into a dynamic array
  compress_raw_to_dynamic :: proc(output: ^[dynamic]u8, input: []u8, level := Deflate_Level.Default, options: compress.Options = {}, strategy := Strategy.Default, allocator := context.allocator) -> (err: Error)

  // Compresses a byte slice to raw Deflate into a slice
  compress_raw_to_slice :: proc(s: ^Deflate, output, input: []u8, level := Deflate_Level.Default, options: compress.Options = {}, strategy := Strategy.Default) -> (written: int, err: Error)

  // Returns the most bytes a zlib stream can take for an input size, as `compress_raw_bound`
  compress_zlib_bound :: proc(len: int) -> int
  // Compress zlib optimal for `compress.deflate`. Updates `context.allocator`. [Source](https://github.com/odin-lang/Odin/blob/master/core/compress/deflate/optimal.odin#L14)
  compress_zlib_optimal :: proc(output: ^[dynamic]u8, input: []u8, optimal_options := Optimal_Options{}, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Compresses a byte slice to a zlib stream into a dynamic array
  compress_zlib_to_dynamic :: proc(output: ^[dynamic]u8, input: []u8, level := Deflate_Level.Default, options: compress.Options = {}, strategy := Strategy.Default, allocator := context.allocator) -> (err: Error)

  // Compresses a byte slice to a zlib stream into a slice
  compress_zlib_to_slice :: proc(s: ^Deflate, output, input: []u8, level := Deflate_Level.Default, options: compress.Options = {}, strategy := Strategy.Default) -> (written: int, err: Error)

  // Decompresses a gzip file from a byte slice into a dynamic array
  decompress_gzip_from_bytes :: proc(output: ^[dynamic]u8, input: []u8, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a gzip file from a `compress.Context` into its `output` array
  decompress_gzip_from_context :: proc(z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a gzip file's members from a `compress.Context` to an `io.Writer`
  decompress_gzip_to_writer :: proc(w: io.Writer, z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses raw Deflate64 from a byte slice into a dynamic array
  decompress_raw64_from_bytes :: proc(output: ^[dynamic]u8, input: []u8, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses raw Deflate64 from a `compress.Context` into its `output` array
  decompress_raw64_from_context :: proc(z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses raw Deflate64 from a `compress.Context` to an `io.Writer`
  decompress_raw64_to_writer :: proc(w: io.Writer, z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses raw Deflate from a byte slice into a dynamic array
  decompress_raw_from_bytes :: proc(output: ^[dynamic]u8, input: []u8, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses raw Deflate from a `compress.Context` into its `output` array
  decompress_raw_from_context :: proc(z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses raw Deflate from a `compress.Context` to an `io.Writer`
  decompress_raw_to_writer :: proc(w: io.Writer, z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a zlib stream from a byte slice into a dynamic array
  decompress_zlib_from_bytes :: proc(output: ^[dynamic]u8, input: []u8, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a zlib stream from a `compress.Context` into its `output` array
  decompress_zlib_from_context :: proc(z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a zlib stream from a `compress.Context` to an `io.Writer`
  decompress_zlib_to_writer :: proc(w: io.Writer, z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Frees a `Reader`'s window, unless it came from `options.buffer`; the context is left alone
  reader_destroy :: proc(r: ^Reader)

  // Sets up a `Reader` that decompresses from a `compress.Context` as it is read
  reader_init :: proc(r: ^Reader, z: ^compress.Context, format: Format, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Reads decompressed data from a `Reader`
  reader_read :: proc(r: ^Reader, p: []u8) -> (n: int, err: Error)

  // Returns an `io.Stream` over a `Reader`: read, and destroy frees it
  reader_to_stream :: proc(r: ^Reader) -> (s: io.Stream)

  // Frees a `Writer`'s state and buffers, but not a buffer from `options.buffer`; it doesn't finish it
  writer_destroy :: proc(dw: ^Writer)

  // Compresses the rest of a `Writer`'s data and writes the final block and the zlib or gzip trailer
  writer_finish :: proc(dw: ^Writer) -> (err: Error)

  // Compresses everything a `Writer` holds and ends it with an empty stored block, so a decoder can produce all of it; flushing often costs compression
  writer_flush :: proc(dw: ^Writer) -> (err: Error)

  // Sets up a `Writer` that compresses to an `io.Writer`
  writer_init :: proc(dw: ^Writer, w: io.Writer, format: Format, level := Deflate_Level.Default, options: compress.Options = {}, strategy := Strategy.Default, allocator := context.allocator) -> (err: Error)

  // Returns an `io.Stream` over a `Writer`: write, flush, close finishes and destroy frees it
  writer_to_stream :: proc(dw: ^Writer) -> (s: io.Stream)

  // Compresses data into a `Writer`, writing whole blocks out as they fill
  writer_write :: proc(dw: ^Writer, data: []u8) -> (n: int, err: Error)
