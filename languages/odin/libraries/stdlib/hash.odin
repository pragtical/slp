import "core:hash"


// `crc32`, `crc64`, `adler32`, `djb`, `fnv`, `jenkins`, `murmur` and other hashes.
package hash
  // Adler32 for `hash`. When `len(data) == 0`, returns `seed`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/hash.odin#L7)
  adler32 :: proc(data: []byte, seed := u32(1)) -> u32

  // Compute CRC-16 in the manner of CCITT (ITU-T V.41), using the 0x1021 polynomial. Generator polynomial: x^16 + x^12 + x^5 + 1
  crc16_ccitt_0x1021 :: proc(data: []u8, seed := u16(0)) -> (result: u16)
  // Compute the crc32 digest of the supplied input.
  crc32 :: proc(data: []byte, seed := u32(0)) -> u32
  // Apply crc32 combine to the running state for `hash`. Keep the same algorithm variant across all chunks.
  crc32_combine :: proc(crc1, crc2: u32, length2: int) -> u32

  // Like the `copy` built-in, but also returns the CRC-32 of the copied bytes. Where the CPU allows, each block is checksummed on its way to `dst`, so `src` is read once instead of twice.
  crc32_copy :: proc(dst, src: []byte, seed := u32(0)) -> u32
  // Apply crc64 ecma 182 to the running state for `hash`. Keep the same algorithm variant across all chunks.
  crc64_ecma_182 :: proc(data: []byte, seed := u64(0)) -> (result: u64)

  // Generator polynomial: x^64 + x^4 + x^3 + x + 1
  crc64_iso_3306 :: proc(data: []byte, seed := u64(0)) -> u64
  // Apply crc64 iso 3306 inverse to the running state for `hash`. Keep the same algorithm variant across all chunks.
  crc64_iso_3306_inverse :: proc(data: []byte, seed := u64(0)) -> u64

  // Compute CRC-64 in the manner of xz, using the ECMA-182 polynomial, bit-reversed, with one's complement pre and post processing. Based on Mark Adler's v1.4 implementation in C under the ZLIB license.
  crc64_xz :: proc(data: []byte, seed := u64(0)) -> u64
  // Djb2 for `hash`. Usage: `hash.djb2(data, seed)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/hash.odin#L57)
  djb2 :: proc(data: []byte, seed := u32(5381)) -> u32
  // Djbx33a for `hash`. Usage: `hash.djbx33a(data, seed)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/hash.odin#L65)
  djbx33a :: proc(data: []byte, seed := u32(5381)) -> (result: [16]byte)

  // If you have a choice, prefer fnv32a
  fnv32_no_a :: proc(data: []byte, seed := u32(0x811c9dc5)) -> u32
  // Fnv32a for `hash`. Usage: `hash.fnv32a(data, seed)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/hash.odin#L105)
  fnv32a :: proc(data: []byte, seed := u32(0x811c9dc5)) -> u32

  // If you have a choice, prefer fnv64a
  fnv64_no_a :: proc(data: []byte, seed := u64(0xcbf29ce484222325)) -> u64
  // Fnv64a for `hash`. Usage: `hash.fnv64a(data, seed)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/hash.odin#L114)
  fnv64a :: proc(data: []byte, seed := u64(0xcbf29ce484222325)) -> u64
  // Ginger16 for `hash`. Usage: `hash.ginger16(data)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/mini.odin#L34)
  ginger16 :: proc(data: []byte) -> u16
  // Ginger8 for `hash`. Usage: `hash.ginger8(data)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/mini.odin#L27)
  ginger8 :: proc(data: []byte) -> u8
  // Ginger hash16 for `hash`. Usage: `hash.ginger_hash16(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/mini.odin#L14)
  ginger_hash16 :: proc(x: u16) -> u16
  // Ginger hash8 for `hash`. Usage: `hash.ginger_hash8(x)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/mini.odin#L3)
  ginger_hash8 :: proc(x: u8) -> u8
  // Jenkins for `hash`. Usage: `hash.jenkins(data, seed)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/hash.odin#L123)
  jenkins :: proc(data: []byte, seed := u32(0)) -> u32
  // Murmur32 for `hash`. Usage: `hash.murmur32(data, seed)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/hash.odin#L137)
  murmur32 :: proc(data: []byte, seed := u32(0x9747b28c)) -> u32

  // See https://github.com/aappleby/smhasher/blob/master/src/MurmurHash3.cpp#L255
  murmur3_x64_128 :: proc(data: []u8, seed: u32 = 0) -> u128

  // See https://github.com/aappleby/smhasher/blob/master/src/MurmurHash3.cpp#L150
  murmur3_x86_128 :: proc(data: []u8, seed: u32 = 0) -> u128

  // See https://github.com/aappleby/smhasher/blob/master/src/MurmurHash3.cpp#L94
  murmur3_x86_32 :: proc(data: []u8, seed: u32 = 0) -> u32

  // See https://github.com/aappleby/smhasher/blob/master/src/MurmurHash2.cpp#L96
  murmur64a :: proc(data: []byte, seed := u64(0x9747b28c)) -> u64

  // See https://github.com/aappleby/smhasher/blob/master/src/MurmurHash2.cpp#L140
  murmur64b :: proc(data: []byte, seed := u64(0x9747b28c)) -> u64
  // Sdbm for `hash`. Usage: `hash.sdbm(data, seed)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/hash.odin#L297)
  sdbm :: proc(data: []byte, seed := u32(0)) -> u32
