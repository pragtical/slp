import "core:crypto/siphash"

// Use `import "core:crypto/siphash"` for siphash support. The module provides `final`, `init`, `reset` and `sum_bytes_1_3`.
package siphash
  // Finish processing the accumulated input and return the digest. Initialize a new state before processing another message.
  final :: proc(ctx: ^Context, dst: ^u64)
  // Initialize the streaming context with the supplied key and round counts before feeding input data.
  init :: proc(ctx: ^Context, key: []byte, c_rounds, d_rounds: int)
  // Reset for `crypto.siphash`. Updates `ctx.c_rounds`, `ctx.d_rounds` and `ctx.is_initialized`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/siphash/siphash.odin#L286)
  reset :: proc(ctx: ^Context)

  // sum_bytes_1_3 will hash the given message with the key and return the computed hash as a u64
  sum_bytes_1_3 :: proc(msg, key: []byte) -> u64

  // sum_bytes_2_4 will hash the given message with the key and return the computed hash as a u64
  sum_bytes_2_4 :: proc(msg, key: []byte) -> u64

  // sum_bytes_4_8 will hash the given message with the key and return the computed hash as a u64
  sum_bytes_4_8 :: proc(msg, key: []byte) -> u64

  // sum_bytes_to_buffer_1_3 will hash the given message with the key and write the computed hash into the provided destination buffer
  sum_bytes_to_buffer_1_3 :: proc(msg, key, dst: []byte)

  // sum_bytes_to_buffer_2_4 will hash the given message with the key and write the computed hash into the provided destination buffer
  sum_bytes_to_buffer_2_4 :: proc(msg, key, dst: []byte)

  // sum_bytes_to_buffer_4_8 will hash the given message with the key and write the computed hash into the provided destination buffer
  sum_bytes_to_buffer_4_8 :: proc(msg, key, dst: []byte)

  // sum_string_1_3 will hash the given message with the key and return the computed hash as a u64
  sum_string_1_3 :: proc(msg, key: string) -> u64

  // sum_string_2_4 will hash the given message with the key and return the computed hash as a u64
  sum_string_2_4 :: proc(msg, key: string) -> u64

  // sum_string_4_8 will hash the given message with the key and return the computed hash as a u64
  sum_string_4_8 :: proc(msg, key: string) -> u64

  // sum_string_to_buffer_1_3 will hash the given message with the key and write the computed hash into the provided destination buffer
  sum_string_to_buffer_1_3 :: proc(msg, key: string, dst: []byte)

  // sum_string_to_buffer_2_4 will hash the given message with the key and write the computed hash into the provided destination buffer
  sum_string_to_buffer_2_4 :: proc(msg, key: string, dst: []byte)

  // sum_string_to_buffer_4_8 will hash the given message with the key and write the computed hash into the provided destination buffer
  sum_string_to_buffer_4_8 :: proc(msg, key: string, dst: []byte)
  // Incorporate the next chunk of input into the running state before finalization.
  update :: proc(ctx: ^Context, data: []byte)

  // verify_bytes will check if the supplied tag matches with the output you will get from the provided message and key
  verify_bytes_1_3 :: proc(tag, msg, key: []byte) -> bool

  // verify_bytes will check if the supplied tag matches with the output you will get from the provided message and key
  verify_bytes_2_4 :: proc(tag, msg, key: []byte) -> bool

  // verify_bytes will check if the supplied tag matches with the output you will get from the provided message and key
  verify_bytes_4_8 :: proc(tag, msg, key: []byte) -> bool

  // verify_u64_1_3 will check if the supplied tag matches with the output you will get from the provided message and key
  verify_u64_1_3 :: proc(tag: u64, msg, key: []byte) -> bool

  // verify_u64_2_4 will check if the supplied tag matches with the output you will get from the provided message and key
  verify_u64_2_4 :: proc(tag: u64, msg, key: []byte) -> bool

  // verify_u64_4_8 will check if the supplied tag matches with the output you will get from the provided message and key
  verify_u64_4_8 :: proc(tag: u64, msg, key: []byte) -> bool
