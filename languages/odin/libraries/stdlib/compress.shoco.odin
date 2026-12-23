import "core:compress/shoco"

// Use `import "core:compress/shoco"` for shoco support. The module provides `compress_bound`, `compress_string`, `compress_string_to_buffer` and `decompress_bound`.
package compress_shoco

  // Returns twice an input size, the most `compress` produces with `DEFAULT_MODEL`: bytes from 128 up take two bytes each
  compress_bound :: proc(uncompressed_size: int) -> (worst_case_compressed_size: int)

  // Compresses a string into a new slice
  compress_string :: proc(input: string, model := DEFAULT_MODEL, allocator := context.allocator) -> (output: []u8, err: compress.Error)

  // Compresses a string into a buffer
  compress_string_to_buffer :: proc(input: string, output: []u8, model := DEFAULT_MODEL, allocator := context.allocator) -> (size: int, err: compress.Error)

  // Returns the most bytes `compressed_size` bytes decompress to, at the best ratio of `model`'s packs
  decompress_bound :: proc(compressed_size: int, model := DEFAULT_MODEL) -> (maximum_decompressed_size: int)

  // Decompresses into a buffer
  decompress_slice_to_output_buffer :: proc(input: []u8, output: []u8, model := DEFAULT_MODEL) -> (size: int, err: compress.Error)

  // Decompresses into a new string
  decompress_slice_to_string :: proc(input: []u8, model := DEFAULT_MODEL, allocator := context.allocator) -> (res: string, err: compress.Error)

  // Picks the pack that encodes a run of characters
  find_best_encoding :: proc(indices: []i16, n_consecutive: i8, model := DEFAULT_MODEL) -> (res: int)

  // Checks a model's table sizes and values
  validate_model :: proc(model: Shoco_Model) -> (err: compress.Error)
