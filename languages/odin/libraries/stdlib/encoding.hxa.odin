import "core:encoding/hxa"


// Eskil Steenberg's `HxA` 3D asset interchange format.
package encoding_hxa
  // File destroy for `encoding.hxa`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/hxa/hxa.odin#L202)
  file_destroy :: proc(file: File, loc := #caller_location)
  // Release the allocations held by this metadata value. Supply the allocator that owns the storage.
  meta_destroy :: proc(meta: Meta, allocator := context.allocator, loc := #caller_location)
  // Nodes destroy for `encoding.hxa`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/hxa/hxa.odin#L182)
  nodes_destroy :: proc(nodes: []Node, allocator := context.allocator, loc := #caller_location)

  // Reads the HxA file in `data`.
  read :: proc(data: []byte, filename := "<input>", print_error := false, allocator := context.allocator, loc := #caller_location) -> (file: File, err: Error)
  // Read from file from the input. Check for end of input or a read error before consuming the result. The allocator determines the lifetime of the returned storage.
  read_from_file :: proc(filename: string, print_error := false, allocator := context.allocator, loc := #caller_location) -> (file: File, err: Error)
  // Required write size for `encoding.hxa`. Usage: `encoding_hxa.required_write_size(file)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/hxa/write.odin#L28)
  required_write_size :: proc(file: File) -> (n: int)

  // Writes `file` to `buf` and returns the number of bytes written, or `.Buffer_Too_Small` if `buf` is shorter than `required_write_size(file)`.
  write :: proc(buf: []byte, file: File) -> (n: int, err: Write_Error)
  // Convert write to file. The allocator determines the lifetime of the returned storage.
  write_to_file :: proc(filepath: string, file: File, allocator := context.allocator) -> Error
