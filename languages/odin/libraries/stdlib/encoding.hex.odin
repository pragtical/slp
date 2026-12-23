import "core:encoding/hex"

// Use `import "core:encoding/hex"` for hex support. The module provides `decode`, `decode_into_buffer`, `decode_sequence` and `encode`.
package encoding_hex

  // Decodes a hex sequence into a byte slice
  decode :: proc(src: []byte, allocator := context.allocator, loc := #caller_location) -> (dst: []byte, err: Error)

  // Decodes a hex sequence into a byte slice
  decode_into_buffer :: proc(src: []byte, buf: []byte) -> (dst: []byte, ok: bool)

  // Decodes two hex digits, optionally prefixed with `0x` or `0X`, to a byte
  decode_sequence :: proc(str: string) -> (res: byte, ok: bool)

  // Encodes a byte slice into a lowercase hex sequence
  encode :: proc(src: []byte, allocator := context.allocator, loc := #caller_location) -> (res: []byte, err: runtime.Allocator_Error)

  // Encodes a byte slice as a lowercase hex sequence into an `io.Writer`
  encode_into_writer :: proc(dst: io.Writer, src: []byte) -> (err: io.Error)

  // Encodes a byte slice into an uppercase hex sequence
  encode_upper :: proc(src: []byte, allocator := context.allocator, loc := #caller_location) -> (res: []byte, err: runtime.Allocator_Error)

  // Encodes a byte slice as an uppercase hex sequence into an `io.Writer`
  encode_upper_into_writer :: proc(dst: io.Writer, src: []byte) -> (err: io.Error)
