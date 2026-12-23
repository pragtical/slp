// `encoding.binary` contains utility functions for converting between an array of bytes (`[]u8`) and unsigned integers of various widths (`u16`, `u32`, and `u64`).
module binary
  // Big endian constant used by `encoding.binary`. Refer to the named constant so the value follows the selected target.
  pub const big_endian
  // Little endian constant used by `encoding.binary`. Refer to the named constant so the value follows the selected target.
  pub const little_endian

  // put_u16 encodes value into b using big-endian byte order.
  pub fn (s BigEndian) put_u16(mut b []u8, value u16)

  // put_u32 encodes value into b using big-endian byte order.
  pub fn (s BigEndian) put_u32(mut b []u8, value u32)

  // put_u64 encodes value into b using big-endian byte order.
  pub fn (s BigEndian) put_u64(mut b []u8, value u64)

  // u16 decodes a 16-bit unsigned integer from b using big-endian byte order.
  pub fn (s BigEndian) u16(b []u8) u16

  // u32 decodes a 32-bit unsigned integer from b using big-endian byte order.
  pub fn (s BigEndian) u32(b []u8) u32

  // u64 decodes a 64-bit unsigned integer from b using big-endian byte order.
  pub fn (s BigEndian) u64(b []u8) u64

  // put_u16 encodes value into b using little-endian byte order.
  pub fn (s LittleEndian) put_u16(mut b []u8, value u16)

  // put_u32 encodes value into b using little-endian byte order.
  pub fn (s LittleEndian) put_u32(mut b []u8, value u32)

  // put_u64 encodes value into b using little-endian byte order.
  pub fn (s LittleEndian) put_u64(mut b []u8, value u64)

  // u16 decodes a 16-bit unsigned integer from b using little-endian byte order.
  pub fn (s LittleEndian) u16(b []u8) u16

  // u32 decodes a 32-bit unsigned integer from b using little-endian byte order.
  pub fn (s LittleEndian) u32(b []u8) u32

  // u64 decodes a 64-bit unsigned integer from b using little-endian byte order.
  pub fn (s LittleEndian) u64(b []u8) u64

  // big_endian_f32_at reads an IEEE 754 f32 from four bytes at offset o in big endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn big_endian_f32_at(b []u8, o int) f32

  // big_endian_f64_at reads an IEEE 754 f64 from eight bytes at offset o in big endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn big_endian_f64_at(b []u8, o int) f64

  // big_endian_get_u16 creates u8 array from the unsigned 16-bit integer v in big endian order.
  pub fn big_endian_get_u16(v u16) []u8

  // big_endian_get_u32 creates u8 array from the unsigned 32-bit integer v in big endian order.
  pub fn big_endian_get_u32(v u32) []u8

  // big_endian_get_u64 creates u8 array from the unsigned 64-bit integer v in big endian order.
  pub fn big_endian_get_u64(v u64) []u8

  // big_endian_put_f32_at writes an IEEE 754 f32 to four bytes at offset o in big endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn big_endian_put_f32_at(mut b []u8, v f32, o int)

  // big_endian_put_f64_at writes an IEEE 754 f64 to eight bytes at offset o in big endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn big_endian_put_f64_at(mut b []u8, v f64, o int)

  // big_endian_put_u16 writes a u16 to the first two bytes in the array b in big endian order.
  // Panics if b is shorter than the value width.
  pub fn big_endian_put_u16(mut b []u8, v u16)

  // big_endian_put_u16_at writes a u16 to the two bytes in the array b at the specified offset in big endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn big_endian_put_u16_at(mut b []u8, v u16, o int)

  // big_endian_put_u16_end writes a u16 to the last two bytes in the array b in big endian order.
  pub fn big_endian_put_u16_end(mut b []u8, v u16)

  // big_endian_put_u16_fixed writes a u16 to the fixed array b in big endian order.
  pub fn big_endian_put_u16_fixed(mut b [2]u8, v u16)

  // big_endian_put_u32 writes a u32 to the first four bytes in the array b in big endian order.
  // Panics if b is shorter than the value width.
  pub fn big_endian_put_u32(mut b []u8, v u32)

  // big_endian_put_u32_at writes a u32 to four bytes in the array b at the specified offset in big endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn big_endian_put_u32_at(mut b []u8, v u32, o int)

  // big_endian_put_u32_end writes a u32 to the last four bytes in the array b in big endian order.
  pub fn big_endian_put_u32_end(mut b []u8, v u32)

  // big_endian_put_u32_fixed writes a u32 to the fixed array b in big endian order.
  pub fn big_endian_put_u32_fixed(mut b [4]u8, v u32)

  // big_endian_put_u64 writes a u64 to the first eight bytes in the array b in big endian order.
  // Panics if b is shorter than the value width.
  pub fn big_endian_put_u64(mut b []u8, v u64)

  // big_endian_put_u64_at writes a u64 to eight bytes in the array b at the specified offset in big endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn big_endian_put_u64_at(mut b []u8, v u64, o int)

  // big_endian_put_u64_end writes a u64 to the last eight bytes in the array b at the specified offset in big endian order.
  pub fn big_endian_put_u64_end(mut b []u8, v u64)

  // big_endian_put_u64_fixed writes a u64 to the fixed array b in big endian order.
  pub fn big_endian_put_u64_fixed(mut b [8]u8, v u64)

  // big_endian_u16 creates a u16 from the first two bytes in the array b in big endian order.
  // Panics if b is shorter than the value width.
  pub fn big_endian_u16(b []u8) u16

  // big_endian_u16_at creates a u16 from two bytes in the array b at the specified offset in big endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn big_endian_u16_at(b []u8, o int) u16

  // big_endian_u16_end creates a u16 from two bytes in the array b at the specified offset in big endian order.
  pub fn big_endian_u16_end(b []u8) u16

  // big_endian_u16_fixed creates a u16 from the first two bytes in the fixed array b in big endian order.
  pub fn big_endian_u16_fixed(b [2]u8) u16

  // big_endian_u32 creates a u32 from four bytes in the array b in big endian order.
  // Panics if b is shorter than the value width.
  pub fn big_endian_u32(b []u8) u32

  // big_endian_u32_at creates a u32 from four bytes in the array b at the specified offset in big endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn big_endian_u32_at(b []u8, o int) u32

  // big_endian_u32_end creates a u32 from the last four bytes in the array b in big endian order.
  pub fn big_endian_u32_end(b []u8) u32

  // big_endian_u32_fixed creates a u32 from four bytes in the fixed array b in big endian order.
  pub fn big_endian_u32_fixed(b [4]u8) u32

  // big_endian_u64 creates a u64 from the first eight bytes in the array b in big endian order.
  // Panics if b is shorter than the value width.
  pub fn big_endian_u64(b []u8) u64

  // big_endian_u64_at creates a u64 from eight bytes in the array b at the specified offset in big endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn big_endian_u64_at(b []u8, o int) u64

  // big_endian_u64_end creates a u64 from the last eight bytes in the array b in big endian order.
  pub fn big_endian_u64_end(b []u8) u64

  // big_endian_u64_fixed creates a u64 from the fixed array b in big endian order.
  pub fn big_endian_u64_fixed(b [8]u8) u64

  // decode_binary decode a u8 array into T type data.
  // for decoding struct, you can use `@[serialize: '-']` to skip field.
  // Note: `shared` fields in struct will be skipped.
  pub fn decode_binary(b []u8, config DecodeConfig) !T

  // encode_binary encode a T type data into u8 array.
  // for encoding struct, you can use `@[serialize: '-']` to skip field.
  // Note: `shared` fields in struct will be skipped.
  pub fn encode_binary(obj T, config EncodeConfig) ![]u8

  // little_endian_f32_at creates an f32 from four bytes at offset o in little endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn little_endian_f32_at(b []u8, o int) f32

  // little_endian_f64_at reads an IEEE 754 f64 from eight bytes at offset o in little endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn little_endian_f64_at(b []u8, o int) f64

  // little_endian_get_u16 creates u8 array from the unsigned 16-bit integer v in little endian order.
  pub fn little_endian_get_u16(v u16) []u8

  // little_endian_get_u32 creates u8 array from the unsigned 32-bit integer v in little endian order.
  pub fn little_endian_get_u32(v u32) []u8

  // little_endian_get_u64 creates u8 array from the unsigned 64-bit integer v in little endian order.
  pub fn little_endian_get_u64(v u64) []u8

  // little_endian_put_f32_at writes an IEEE 754 f32 to four bytes at offset o in little endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn little_endian_put_f32_at(mut b []u8, v f32, o int)

  // little_endian_put_f64_at writes an IEEE 754 f64 to eight bytes at offset o in little endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn little_endian_put_f64_at(mut b []u8, v f64, o int)

  // little_endian_put_u16 writes a u16 to the first two bytes in the array b in little endian order.
  // Panics if b is shorter than the value width.
  pub fn little_endian_put_u16(mut b []u8, v u16)

  // little_endian_put_u16_at writes a u16 to the two bytes in the array b at the specified offset in little endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn little_endian_put_u16_at(mut b []u8, v u16, o int)

  // little_endian_put_u16_end writes a u16 to the last two bytes of the array b in little endian order.
  pub fn little_endian_put_u16_end(mut b []u8, v u16)

  // little_endian_put_u16_fixed writes a u16 to the fixed array b in little endian order.
  pub fn little_endian_put_u16_fixed(mut b [2]u8, v u16)

  // little_endian_put_u32 writes a u32 to the first four bytes in the array b in little endian order.
  // Panics if b is shorter than the value width.
  pub fn little_endian_put_u32(mut b []u8, v u32)

  // little_endian_put_u32_at writes a u32 to the four bytes in the array b at the specified offset in little endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn little_endian_put_u32_at(mut b []u8, v u32, o int)

  // little_endian_put_u32_end writes a u32 to the last four bytes in the array b in little endian order.
  pub fn little_endian_put_u32_end(mut b []u8, v u32)

  // little_endian_put_u32_fixed writes a u32 to the fixed array b in little endian order.
  pub fn little_endian_put_u32_fixed(mut b [4]u8, v u32)

  // little_endian_put_u64 writes a u64 to the first eight bytes in the array b in little endian order.
  // Panics if b is shorter than the value width.
  pub fn little_endian_put_u64(mut b []u8, v u64)

  // little_endian_put_u64_at writes a u64 to the eight bytes in the array b at the specified offset in little endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn little_endian_put_u64_at(mut b []u8, v u64, o int)

  // little_endian_put_u64_end writes a u64 to the last eight bytes in the array b at in little endian order.
  pub fn little_endian_put_u64_end(mut b []u8, v u64)

  // little_endian_put_u64_fixed writes a u64 to the fixed array b in little endian order.
  pub fn little_endian_put_u64_fixed(mut b [8]u8, v u64)

  // little_endian_u16 creates a u16 from the first two bytes in the array b in little endian order.
  // Panics if b is shorter than the value width.
  pub fn little_endian_u16(b []u8) u16

  // little_endian_u16_at creates a u16 from two bytes in the array b at the specified offset in little endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn little_endian_u16_at(b []u8, o int) u16

  // little_endian_u16_end creates a u16 from the last two bytes of the array b in little endian order.
  pub fn little_endian_u16_end(b []u8) u16

  // little_endian_u16_fixed creates a u16 from the fixed array b in little endian order.
  pub fn little_endian_u16_fixed(b [2]u8) u16

  // little_endian_u32 creates a u32 from the first four bytes in the array b in little endian order.
  // Panics if b is shorter than the value width.
  pub fn little_endian_u32(b []u8) u32

  // little_endian_u32_at creates a u32 from four bytes in the array b at the specified offset in little endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn little_endian_u32_at(b []u8, o int) u32

  // little_endian_u32_end creates a u32 from the last four bytes in the array b in little endian order.
  pub fn little_endian_u32_end(b []u8) u32

  // little_endian_u32_fixed creates a u32 from the fixed array b in little endian order.
  pub fn little_endian_u32_fixed(b [4]u8) u32

  // little_endian_u64 creates a u64 from the first eight bytes in the array b in little endian order.
  // Panics if b is shorter than the value width.
  pub fn little_endian_u64(b []u8) u64

  // little_endian_u64_at creates a u64 from eight bytes in the array b at the specified offset in little endian order.
  // Panics if o is negative or the value extends past the end of b.
  pub fn little_endian_u64_at(b []u8, o int) u64

  // little_endian_u64_end creates a u64 from the last eight bytes in the array b in little endian order.
  pub fn little_endian_u64_end(b []u8) u64

  // little_endian_u64_fixed creates a u64 from the fixed array b in little endian order.
  pub fn little_endian_u64_fixed(b [8]u8) u64

  // read decodes fixed-size values from reader using order.
  pub fn read(mut reader io.Reader, order ByteOrder, mut data T) !

  // size returns the number of bytes needed to encode data, or `-1` for unsupported types.
  pub fn size(data T) int

  // write encodes fixed-size values to writer using order.
  pub fn write(mut writer io.Writer, order ByteOrder, data T) !

  // ByteOrder decodes and encodes fixed-size integers using a specific byte order.
  pub interface ByteOrder

  // BigEndian implements ByteOrder using big-endian encoding.
  pub struct BigEndian {
  }
  // Options for decode in `encoding.binary`. Pass to `binary.decode_binary()`.
  pub struct DecodeConfig {
  pub:

    // use big endian decode the data
    big_endian bool

    // Defaults to `1024` when omitted from the `DecodeConfig` initializer.
    buffer_len int
  }
  // Options for encode in `encoding.binary`. Pass to `binary.encode_binary()`.
  pub struct EncodeConfig {
  pub:

    // use big endian encoding the data
    big_endian bool

    // Defaults to `1024` when omitted from the `EncodeConfig` initializer.
    buffer_len int
  }

  // LittleEndian implements ByteOrder using little-endian encoding.
  pub struct LittleEndian {
  }
