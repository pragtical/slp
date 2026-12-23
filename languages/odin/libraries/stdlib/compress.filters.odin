import "core:compress/filters"

// Use `import "core:compress/filters"` for filters support. The module provides `bcj2_decode_to_dynamic`, `bcj2_decode_to_slice`, `bcj2_encode` and `bcj2_reader_destroy`.
package compress_filters

  // Decodes BCJ2's four streams into a dynamic array
  bcj2_decode_to_dynamic :: proc(output: ^[dynamic]u8, main, call, jump, rc: []u8, allocator := context.allocator) -> (err: Error)

  // Decodes BCJ2's four streams into a slice
  bcj2_decode_to_slice :: proc(output: []u8, main, call, jump, rc: []u8) -> (err: Error)

  // Splits x86 code into BCJ2's four streams
  bcj2_encode :: proc(streams: ^Bcj2_Streams, input: []u8, relat_limit := BCJ2_RELAT_LIMIT_DEFAULT, file_size := i64(-1), allocator := context.allocator) -> (err: Error)

  // Frees a `Bcj2_Reader`'s buffers, unless the caller supplied them; the streams are left open
  bcj2_reader_destroy :: proc(r: ^Bcj2_Reader)

  // Sets up a `Bcj2_Reader` that decodes BCJ2's four streams as it reads them
  bcj2_reader_init :: proc(r: ^Bcj2_Reader, main, call, jump, rc: io.Reader, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Reads decoded bytes into `p`
  bcj2_reader_read :: proc(r: ^Bcj2_Reader, p: []u8) -> (n: int, err: Error)

  // Wraps a `Bcj2_Reader` in an `io.Stream` that supports read and destroy
  bcj2_reader_to_stream :: proc(r: ^Bcj2_Reader) -> (s: io.Stream)

  // Frees a `Bcj2_Writer`'s buffers, unless the caller supplied them, without writing what they hold; call `bcj2_writer_finish` first
  bcj2_writer_destroy :: proc(bw: ^Bcj2_Writer)

  // Encodes what is still buffered, ends the rc stream and flushes all four outputs; later calls do nothing
  bcj2_writer_finish :: proc(bw: ^Bcj2_Writer) -> (err: Error)

  // Sets up a `Bcj2_Writer` that splits what is written to it into BCJ2's four streams
  bcj2_writer_init :: proc(bw: ^Bcj2_Writer, main, call, jump, rc: io.Writer, relat_limit := BCJ2_RELAT_LIMIT_DEFAULT, file_size := i64(-1), options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Wraps a `Bcj2_Writer` in an `io.Stream` that supports write, destroy, and close as `bcj2_writer_finish`
  bcj2_writer_to_stream :: proc(bw: ^Bcj2_Writer) -> (s: io.Stream)

  // Encodes `p`, writing to the four outputs as their buffers fill
  bcj2_writer_write :: proc(bw: ^Bcj2_Writer, p: []u8) -> (n: int, err: Error)

  // Converts the branch targets in `data` back from absolute to relative addresses, in place
  branch_decode :: proc(state: ^Branch_State, data: []u8) -> (processed: int)

  // Converts the branch targets in `data` from relative to absolute addresses, in place
  branch_encode :: proc(state: ^Branch_State, data: []u8) -> (processed: int)

  // Sets up a branch converter's state
  branch_init :: proc(state: ^Branch_State, arch: Branch_Arch, start_offset: u32 = 0) -> bool

  // Undoes `delta_encode` in place; it does nothing to a state not set up with `delta_init`
  delta_decode :: proc(state: ^Delta_State, data: []u8)

  // Replaces each byte with its difference from the byte `distance` before it, in place; it does nothing to a state not set up with `delta_init`
  delta_encode :: proc(state: ^Delta_State, data: []u8)

  // Sets up a Delta filter's state
  delta_init :: proc(state: ^Delta_State, distance: int) -> bool

  // Frees a `Reader`'s buffer, unless the caller supplied it; the source is left open
  reader_destroy :: proc(r: ^Reader)

  // Sets up a `Reader` that runs a filter over what it reads from `source`
  reader_init :: proc(r: ^Reader, source: io.Reader, filter: Filter, direction := Direction.Decode, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Reads filtered bytes into `p`
  reader_read :: proc(r: ^Reader, p: []u8) -> (n: int, err: Error)

  // Wraps a `Reader` in an `io.Stream` that supports read and destroy
  reader_to_stream :: proc(r: ^Reader) -> (s: io.Stream)

  // Swaps the bytes of each 2-byte word in place, and returns how many bytes it swapped; an odd last byte is left as is
  swap2 :: proc(data: []u8) -> (processed: int)

  // Reverses the bytes of each 4-byte word in place, and returns how many bytes it swapped; the last `len(data) % 4` bytes are left as is
  swap4 :: proc(data: []u8) -> (processed: int)

  // Frees a `Writer`'s buffer, unless the caller supplied it, without writing what it holds; call `writer_finish` first
  writer_destroy :: proc(fw: ^Writer)

  // Filters and writes what is still buffered; later calls do nothing
  writer_finish :: proc(fw: ^Writer) -> (err: Error)

  // Sets up a `Writer` that runs a filter over what is written to it and writes the result to `w`
  writer_init :: proc(fw: ^Writer, w: io.Writer, filter: Filter, direction := Direction.Encode, options: compress.Options = {}, allocator := context.allocator) -> (err: Error)

  // Wraps a `Writer` in an `io.Stream` that supports write, destroy, and close as `writer_finish`
  writer_to_stream :: proc(fw: ^Writer) -> (s: io.Stream)

  // Filters `p` and writes the result once the buffer fills
  writer_write :: proc(fw: ^Writer, p: []u8) -> (n: int, err: Error)
