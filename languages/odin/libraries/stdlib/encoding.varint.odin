import "core:encoding/varint"


// `LEB128` variable integer encoding and decoding, as used by `DWARF` & `DEX` files.
package encoding_varint

  // Decode a slice of bytes encoding a signed LEB128 integer into value and number of bytes used. Bytes after the varint are ignored. An empty slice, or one that ends before the varint does, returns `0, 0, .Buffer_Too_Small`. A varint longer than `LEB128_MAX_BYTES`, or a value that doesn't fit an `i128`, returns `0, 0, .Value_Too_Large`.
  decode_ileb128_buffer :: proc(buf: []u8) -> (val: i128, size: int, err: Error)

  // Decodes a signed LEB128 integer one byte at a time: pass `offset` and `accumulator` 0 for the first byte, then the `size` and `val` returned for the previous one. Returns `.None` when decoded and `.Buffer_Too_Small` while more bytes are needed. A value that doesn't fit an `i128`, or a varint longer than `LEB128_MAX_BYTES`, returns `0, 0, .Value_Too_Large`.
  decode_ileb128_byte :: proc(input: u8, offset: int, accumulator: i128) -> (val: i128, size: int, err: Error)

  // Decode a slice of bytes encoding an unsigned LEB128 integer into value and number of bytes used. Bytes after the varint are ignored. An empty slice, or one that ends before the varint does, returns `0, 0, .Buffer_Too_Small`. A varint longer than `LEB128_MAX_BYTES`, or a value that doesn't fit a `u128`, returns `0, 0, .Value_Too_Large`.
  decode_uleb128_buffer :: proc(buf: []u8) -> (val: u128, size: int, err: Error)

  // Decodes an unsigned LEB128 integer one byte at a time: pass `offset` and `accumulator` 0 for the first byte, then the `size` and `val` returned for the previous one. Returns `.None` when decoded and `.Buffer_Too_Small` while more bytes are needed. A value that doesn't fit a `u128`, or a varint longer than `LEB128_MAX_BYTES`, returns `0, 0, .Value_Too_Large`.
  decode_uleb128_byte :: proc(input: u8, offset: int, accumulator: u128) -> (val: u128, size: int, err: Error)

  // Encode `val` into `buf` as a signed LEB128 encoded series of bytes, and return the number of bytes written. A `buf` of `LEB128_MAX_BYTES` always suffices. A shorter one that can't hold the encoding returns `0, .Buffer_Too_Small`, with all of `buf` overwritten.
  encode_ileb128 :: proc(buf: []u8, val: i128) -> (size: int, err: Error)

  // Encode `val` into `buf` as an unsigned LEB128 encoded series of bytes, and return the number of bytes written. A `buf` of `LEB128_MAX_BYTES` always suffices. A shorter one that can't hold the encoding returns `0, .Buffer_Too_Small`, with all of `buf` overwritten.
  encode_uleb128 :: proc(buf: []u8, val: u128) -> (size: int, err: Error)
