import "core:compress/ppmd"

// Use `import "core:compress/ppmd"` for ppmd support. The module provides `compress_to_dynamic`, `compress_to_slice`, `decode_properties_7z` and `decode_properties_zip`.
package compress_ppmd

  // Compresses a byte slice into a dynamic array
  compress_to_dynamic :: proc(output: ^[dynamic]u8, input: []u8, props: Properties, end_marker := false, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Compresses a byte slice into a slice
  compress_to_slice :: proc(output, input: []u8, props: Properties, end_marker := false, options: compress.Options = {}, allocator := context.allocator) -> (written: int, err: Error)

  // Reads 7z's PPMd properties
  decode_properties_7z :: proc(data: []u8) -> (props: Properties, err: Error)

  // Reads zip's PPMd properties, the first two bytes of a method 98 entry's data
  decode_properties_zip :: proc(data: []u8) -> (props: Properties, err: Error)

  // Decompresses a raw PPMd stream from a byte slice into a dynamic array
  decompress_from_bytes :: proc(output: ^[dynamic]u8, input: []u8, props: Properties, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a raw PPMd stream from a `compress.Context` into its output
  decompress_from_context :: proc(z: ^compress.Context, props: Properties, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses a raw PPMd stream to a writer, a chunk at a time
  decompress_to_writer :: proc(w: io.Writer, z: ^compress.Context, props: Properties, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Writes PPMd properties as 7z stores them
  encode_properties_7z :: proc(props: Properties) -> (data: [PROPERTIES_7Z_SIZE]u8, err: Error)

  // Writes PPMd properties as zip stores them, ahead of the compressed data
  encode_properties_zip :: proc(props: Properties) -> (data: [PROPERTIES_ZIP_SIZE]u8, err: Error)

  // Returns the properties for a compression level
  level_properties :: proc(variant: Variant, level := Level.Default, input_size := -1) -> (props: Properties)

  // Frees a `Reader`'s model; its `compress.Context` is left alone
  reader_destroy :: proc(r: ^Reader)

  // Sets up a `Reader` that decompresses a raw PPMd stream as it is read
  reader_init :: proc(r: ^Reader, z: ^compress.Context, props: Properties, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses into a buffer
  reader_read :: proc(r: ^Reader, p: []u8) -> (n: int, err: Error)

  // Wraps a `Reader` as an `io.Stream` that reads and destroys it; errors that aren't `io.Error`s read as `.Unknown`
  reader_to_stream :: proc(r: ^Reader) -> (s: io.Stream)

  // Frees a `Writer`'s model and its buffer, unless it is `options.buffer`, without finishing it
  writer_destroy :: proc(pw: ^Writer)

  // Ends the stream, writing the end marker if asked for and flushing the buffer to `w`
  writer_finish :: proc(pw: ^Writer) -> (err: Error)

  // Sets up a `Writer` that compresses to `w`
  writer_init :: proc(pw: ^Writer, w: io.Writer, props: Properties, end_marker := false, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Wraps a `Writer` as an `io.Stream` whose close finishes it and whose destroy destroys it; errors that aren't `io.Error`s read as `.Unknown`
  writer_to_stream :: proc(pw: ^Writer) -> (s: io.Stream)

  // Compresses more data
  writer_write :: proc(pw: ^Writer, p: []u8) -> (n: int, err: Error)
