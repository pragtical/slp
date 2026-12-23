import "core:compress/pkzip-legacy"

// Use `import "core:compress/pkzip-legacy"` for pkzip-legacy support. The module provides `expand_from_bytes`, `expand_from_context`, `expand_to_writer` and `explode_from_bytes`.
package compress_pkzip_legacy

  // Decompresses Reduce (zip methods 2 to 5) from a byte slice into a dynamic array
  expand_from_bytes :: proc(output: ^[dynamic]u8, input: []u8, factor: int, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses Reduce (zip methods 2 to 5) from a `compress.Context` into its output
  expand_from_context :: proc(z: ^compress.Context, factor: int, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses Reduce (zip methods 2 to 5) to a writer, a step at a time
  expand_to_writer :: proc(w: io.Writer, z: ^compress.Context, factor: int, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses Implode (zip method 6) from a byte slice into a dynamic array
  explode_from_bytes :: proc(output: ^[dynamic]u8, input: []u8, implode_options: Implode_Options, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses Implode (zip method 6) from a `compress.Context` into its output
  explode_from_context :: proc(z: ^compress.Context, implode_options: Implode_Options, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses Implode (zip method 6) to a writer, a step at a time
  explode_to_writer :: proc(w: io.Writer, z: ^compress.Context, implode_options: Implode_Options, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Frees a `Reader`'s decoder state, its window unless it is `options.buffer`, and a stream's read buffer; its `compress.Context` is left alone
  reader_destroy :: proc(r: ^Reader)

  // Sets up a `Reader` that decompresses Reduce (zip methods 2 to 5) as it is read
  reader_init_expand :: proc(r: ^Reader, z: ^compress.Context, factor: int, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Sets up a `Reader` that decompresses Implode (zip method 6) as it is read
  reader_init_explode :: proc(r: ^Reader, z: ^compress.Context, implode_options: Implode_Options, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Sets up a `Reader` that decompresses Shrink (zip method 1) as it is read
  reader_init_unshrink :: proc(r: ^Reader, z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses into a buffer
  reader_read :: proc(r: ^Reader, p: []u8) -> (n: int, err: Error)

  // Wraps a `Reader` as an `io.Stream` that reads and destroys it; errors that aren't `io.Error`s read as `.Unknown`
  reader_to_stream :: proc(r: ^Reader) -> (s: io.Stream)

  // Decompresses Shrink (zip method 1) from a byte slice into a dynamic array
  unshrink_from_bytes :: proc(output: ^[dynamic]u8, input: []u8, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses Shrink (zip method 1) from a `compress.Context` into its output
  unshrink_from_context :: proc(z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Decompresses Shrink (zip method 1) to a writer, a step at a time
  unshrink_to_writer :: proc(w: io.Writer, z: ^compress.Context, expected_output_size := -1, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)
