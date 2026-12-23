import "core:compress/lzma"

// Use `import "core:compress/lzma"` for lzma support. The module provides `compress_bound`, `compress_lzip_bound`, `compress_lzip_to_dynamic` and `compress_lzip_to_slice`.
package compress_lzma

  // Returns the most bytes a `.lzma` file can take for an input size, or -1 if it's out of range
  compress_bound :: proc(length: int) -> int

  // Returns the most bytes a single-member lzip file can take for an input size, or -1 if it's out of range
  compress_lzip_bound :: proc(length: int) -> int

  // Compresses a byte slice to a single-member lzip file into a dynamic array
  compress_lzip_to_dynamic :: proc(output: ^[dynamic]u8, input: []u8, level := Level.Default, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Compresses a byte slice to a single-member lzip file into a slice
  compress_lzip_to_slice :: proc(output, input: []u8, level := Level.Default, options: compress.Options = {}, allocator := context.allocator) -> (written: int, err: Error)

  // Compresses a byte slice to a raw LZMA2 stream appended to a dynamic array
  compress_lzma2_append :: proc(output: ^[dynamic]u8, input: []u8, lzma_options: Options, options: compress.Options = {}, allocator := context.allocator) -> (props: Properties, err: Error)

  // Returns the most bytes a raw LZMA2 stream can take for an input size, or -1 if it's out of range
  compress_lzma2_bound :: proc(length: int) -> int

  // Compresses a byte slice to a raw LZMA2 stream into a dynamic array, as xz and 7z store it
  compress_lzma2_to_dynamic :: proc(output: ^[dynamic]u8, input: []u8, lzma_options: Options, options: compress.Options = {}, allocator := context.allocator) -> (props: Properties, err: Error)

  // Compresses a byte slice to a raw LZMA2 stream into a slice, as xz and 7z store it
  compress_lzma2_to_slice :: proc(output, input: []u8, lzma_options: Options, options: compress.Options = {}, allocator := context.allocator) -> (written: int, props: Properties, err: Error)

  // Returns the most bytes a raw LZMA stream can take for an input size, or -1 if it's out of range
  compress_raw_bound :: proc(length: int) -> int

  // Compresses a byte slice to a raw LZMA stream into a dynamic array, as 7z and zip store it
  compress_raw_to_dynamic :: proc(output: ^[dynamic]u8, input: []u8, lzma_options: Options, options: compress.Options = {}, allocator := context.allocator) -> (props: Properties, err: Error)

  // Compresses a byte slice to a raw LZMA stream into a slice, as 7z and zip store it
  compress_raw_to_slice :: proc(output, input: []u8, lzma_options: Options, options: compress.Options = {}, allocator := context.allocator) -> (written: int, props: Properties, err: Error)

  // Compresses a byte slice to a `.lzma` file into a dynamic array
  compress_to_dynamic :: proc(output: ^[dynamic]u8, input: []u8, level := Level.Default, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Compresses a byte slice to a `.lzma` file into a slice
  compress_to_slice :: proc(output, input: []u8, level := Level.Default, options: compress.Options = {}, allocator := context.allocator) -> (written: int, err: Error)

  // Decodes an LZMA stream's 5 properties bytes, as `.lzma`, 7z and zip store them
  decode_properties :: proc(data: []u8) -> (props: Properties, err: Error)

  // Decompresses a `.lzma` file from a byte slice into a dynamic array
  decompress_from_bytes :: proc(output: ^[dynamic]u8, input: []u8, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a `.lzma` file from a `compress.Context` into its `output` array
  decompress_from_context :: proc(z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses an lzip file from a byte slice into a dynamic array
  decompress_lzip_from_bytes :: proc(output: ^[dynamic]u8, input: []u8, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses an lzip file from a `compress.Context` into its `output` array
  decompress_lzip_from_context :: proc(z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses an lzip file from a `compress.Context` to an `io.Writer`
  decompress_lzip_to_writer :: proc(w: io.Writer, z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a raw LZMA2 stream from the start of a byte slice, appending it to a dynamic array
  decompress_lzma2_append :: proc(dec: ^LZMA2_Decoder, output: ^[dynamic]u8, input: []u8, dict_size: u32, expected_output_size := -1, options: compress.Options = {}) -> (consumed: int, err: Error)

  // Decompresses a raw LZMA2 stream from a byte slice into a dynamic array
  decompress_lzma2_from_bytes :: proc(output: ^[dynamic]u8, input: []u8, dict_size: u32, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a raw LZMA2 stream from a `compress.Context` into its `output` array
  decompress_lzma2_from_context :: proc(z: ^compress.Context, dict_size: u32, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a raw LZMA2 stream from a `compress.Context` to an `io.Writer`
  decompress_lzma2_to_writer :: proc(w: io.Writer, z: ^compress.Context, dict_size: u32, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a raw LZMA stream from a byte slice into a dynamic array
  decompress_raw_from_bytes :: proc(output: ^[dynamic]u8, input: []u8, props: Properties, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a raw LZMA stream from a `compress.Context` into its `output` array
  decompress_raw_from_context :: proc(z: ^compress.Context, props: Properties, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a raw LZMA stream from a `compress.Context` to an `io.Writer`
  decompress_raw_to_writer :: proc(w: io.Writer, z: ^compress.Context, props: Properties, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a `.lzma` file from a `compress.Context` to an `io.Writer`
  decompress_to_writer :: proc(w: io.Writer, z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Encodes properties as an LZMA stream's 5 properties bytes; they must be within the `_MAX` limits
  encode_properties :: proc(props: Properties) -> (data: [PROPERTIES_SIZE]u8)

  // Returns the encoder settings for a level after xz's presets, clamping it to 0 through 9 and leaving out the end marker
  level_options :: proc(level := Level.Default) -> (options: Options)

  // Frees an `LZMA2_Decoder`'s tables and clears it
  lzma2_decoder_destroy :: proc(dec: ^LZMA2_Decoder)

  // Sets up an `LZMA2_Decoder`; the first `decompress_lzma2_append` call allocates its tables with `allocator`
  lzma2_decoder_init :: proc(dec: ^LZMA2_Decoder, allocator := context.allocator)

  // Returns the smallest LZMA2 dictionary byte whose size holds `dict_size`
  lzma2_dict_prop :: proc(dict_size: u32) -> (prop: u8)

  // Decodes an LZMA2 dictionary byte, as 7z and xz store it
  lzma2_dict_size :: proc(prop: u8) -> (dict_size: u32, err: Error)

  // Frees a `Reader`'s decoder and window, unless the window is `options.buffer`; its `compress.Context` is left alone
  reader_destroy :: proc(r: ^Reader)

  // Sets up a `Reader` that decompresses a `.lzma` file from a `compress.Context`
  reader_init :: proc(r: ^Reader, z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Sets up a `Reader` that decompresses an lzip file from a `compress.Context`
  reader_init_lzip :: proc(r: ^Reader, z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Sets up a `Reader` that decompresses a raw LZMA2 stream from a `compress.Context`
  reader_init_lzma2 :: proc(r: ^Reader, z: ^compress.Context, dict_size: u32, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Sets up a `Reader` that decompresses a raw LZMA stream from a `compress.Context`
  reader_init_raw :: proc(r: ^Reader, z: ^compress.Context, props: Properties, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Reads decompressed data from a `Reader`, decoding more as needed
  reader_read :: proc(r: ^Reader, p: []u8) -> (n: int, err: Error)

  // Wraps a `Reader` as an `io.Stream` that reads and destroys it; errors that aren't `io.Error`s read as `.Unknown`
  reader_to_stream :: proc(r: ^Reader) -> (s: io.Stream)

  // Frees a `Writer`'s encoder and window, unless the window is `options.buffer`, without finishing it; the `io.Writer` is left open
  writer_destroy :: proc(lw: ^Writer)

  // Compresses what a `Writer` still holds and ends the stream; an lzip member gets its trailer
  writer_finish :: proc(lw: ^Writer) -> (err: Error)

  // Sets up a `Writer` that compresses to a `.lzma` file on an `io.Writer`
  writer_init :: proc(lw: ^Writer, w: io.Writer, level := Level.Default, input_size: i64 = -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Sets up a `Writer` that compresses to a single-member lzip file on an `io.Writer`
  writer_init_lzip :: proc(lw: ^Writer, w: io.Writer, level := Level.Default, input_size: i64 = -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Sets up a `Writer` that compresses to a raw LZMA2 stream on an `io.Writer`
  writer_init_lzma2 :: proc(lw: ^Writer, w: io.Writer, lzma_options: Options, input_size: i64 = -1, options: compress.Options = {}, allocator := context.allocator) -> (props: Properties, err: Error)

  // Sets up a `Writer` that compresses to a raw LZMA stream on an `io.Writer`
  writer_init_raw :: proc(lw: ^Writer, w: io.Writer, lzma_options: Options, input_size: i64 = -1, options: compress.Options = {}, allocator := context.allocator) -> (props: Properties, err: Error)

  // Wraps a `Writer` as an `io.Stream`: closing it finishes the writer, destroying it destroys it; errors that aren't `io.Error`s read as `.Unknown`
  writer_to_stream :: proc(lw: ^Writer) -> (s: io.Stream)

  // Compresses data into a `Writer`, writing compressed blocks out as they fill
  writer_write :: proc(lw: ^Writer, p: []u8) -> (n: int, err: Error)
