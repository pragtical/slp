import "core:encoding/base64"

// Use `import "core:encoding/base64"` for base64 support. The module provides `decode`, `decode_into`, `decode_into_buf` and `decoded_len`.
package encoding_base64
  // Decode the encoding.base64 input. The allocator determines the lifetime of the returned storage.
  decode :: proc(data: string, DEC_TBL := DEC_TABLE, allocator := context.allocator, options := Decode_Options{}) -> (decoded: []byte, err: Error)
  // Decode the encoding.base64 input.
  decode_into :: proc(w: io.Writer, data: string, DEC_TBL := DEC_TABLE, options := Decode_Options{}) -> Error
  // Decode the encoding.base64 input. Inspect `err` before consuming the other returned values.
  decode_into_buf :: proc(dst: []byte, data: string, DEC_TBL := DEC_TABLE, options := Decode_Options{}) -> (decoded: []byte, err: Error)

  // The length `decode` returns for `data` with the same table and options. Not every character is checked, so it can succeed where `decode` fails: "!!!!" gives 3.
  decoded_len :: proc(data: string, DEC_TBL := DEC_TABLE, options: Decode_Options = {}) -> (n: int, err: Decode_Error)
  // Encode the supplied data as encoding.base64. The allocator determines the lifetime of the returned storage.
  encode :: proc(data: []byte, ENC_TBL := ENC_TABLE, allocator := context.allocator, options := Encode_Options{}) -> (encoded: string, err: runtime.Allocator_Error)
  // Encode the supplied data as encoding.base64.
  encode_into :: proc(w: io.Writer, data: []byte, ENC_TBL := ENC_TABLE, options := Encode_Options{}) -> io.Error
  // Encode the supplied data as encoding.base64. Inspect `err` before consuming the other returned values.
  encode_into_buf :: proc(dst, data: []byte, ENC_TBL := ENC_TABLE, options := Encode_Options{}) -> (encoded: []byte, err: Error)
  // Encode the supplied data as encoding.base64.
  encoded_len :: proc(data: []byte, options := Encode_Options{}) -> int
