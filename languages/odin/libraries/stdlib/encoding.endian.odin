import "core:encoding/endian"


// A simple translation between bytes and numbers with specific endian encodings.
package encoding_endian
  // Read f16 for `encoding_endian`.
  get_f16 :: proc(b: []byte, order: Byte_Order) -> (f16, bool)
  // Read f32 for `encoding_endian`.
  get_f32 :: proc(b: []byte, order: Byte_Order) -> (f32, bool)
  // Read f64 for `encoding_endian`.
  get_f64 :: proc(b: []byte, order: Byte_Order) -> (f64, bool)
  // Read i16 for `encoding_endian`.
  get_i16 :: proc(b: []byte, order: Byte_Order) -> (i16, bool)
  // Read i32 for `encoding_endian`.
  get_i32 :: proc(b: []byte, order: Byte_Order) -> (i32, bool)
  // Read i64 for `encoding_endian`.
  get_i64 :: proc(b: []byte, order: Byte_Order) -> (i64, bool)
  // Read signed for `encoding_endian`. Check `ok` before reading the other returned values.
  get_signed :: proc(b: []byte, order: Byte_Order, $N: int) -> (v: i64, ok: bool)
  // Read u16 for `encoding_endian`. Check `ok` before reading the other returned values.
  get_u16 :: proc(b: []byte, order: Byte_Order) -> (v: u16, ok: bool)
  // Read u32 for `encoding_endian`. Check `ok` before reading the other returned values.
  get_u32 :: proc(b: []byte, order: Byte_Order) -> (v: u32, ok: bool)
  // Read u64 for `encoding_endian`. Check `ok` before reading the other returned values.
  get_u64 :: proc(b: []byte, order: Byte_Order) -> (v: u64, ok: bool)
  // Read unsigned for `encoding_endian`. Check `ok` before reading the other returned values.
  get_unsigned :: proc(b: []byte, order: Byte_Order, $N: int) -> (v: u64, ok: bool)
  // Returns `put_u16(b, order, transmute(u16)v)`.
  put_f16 :: proc(b: []byte, order: Byte_Order, v: f16) -> bool
  // Returns `put_u32(b, order, transmute(u32)v)`.
  put_f32 :: proc(b: []byte, order: Byte_Order, v: f32) -> bool
  // Returns `put_u64(b, order, transmute(u64)v)`.
  put_f64 :: proc(b: []byte, order: Byte_Order, v: f64) -> bool
  // Returns `put_u16(b, order, u16(v))`.
  put_i16 :: proc(b: []byte, order: Byte_Order, v: i16) -> bool
  // Returns `put_u32(b, order, u32(v))`.
  put_i32 :: proc(b: []byte, order: Byte_Order, v: i32) -> bool
  // Returns `put_u64(b, order, u64(v))`.
  put_i64 :: proc(b: []byte, order: Byte_Order, v: i64) -> bool
  // Put signed for `encoding.endian`. Usage: `encoding_endian.put_signed(b, order, v, N)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/endian/endian.odin#L254)
  put_signed :: proc(b: []byte, order: Byte_Order, v: i64, $N: int) -> bool
  // Put u16 for `encoding.endian`. When `len(b) < 2`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/endian/endian.odin#L111)
  put_u16 :: proc(b: []byte, order: Byte_Order, v: u16) -> bool
  // Put u32 for `encoding.endian`. When `len(b) < 4`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/endian/endian.odin#L122)
  put_u32 :: proc(b: []byte, order: Byte_Order, v: u32) -> bool
  // Put u64 for `encoding.endian`. When `len(b) < 8`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/endian/endian.odin#L133)
  put_u64 :: proc(b: []byte, order: Byte_Order, v: u64) -> bool
  // Put unsigned for `encoding.endian`. When `len(b) < N / 8`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/endian/endian.odin#L241)
  put_unsigned :: proc(b: []byte, order: Byte_Order, v: u64, $N: int) -> bool
