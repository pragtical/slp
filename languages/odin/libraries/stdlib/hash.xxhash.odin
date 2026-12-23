import "core:hash/xxhash"

// Use `import "core:hash/xxhash"` for xxhash support. The module provides `XXH32`, `XXH32_canonical_from_hash`, `XXH32_copy_state` and `XXH32_create_state`.
package xxhash
  // Xxh32 for `hash.xxhash`. Usage: `xxhash.XXH32(input, seed)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/xxhash_32.odin#L199)
  XXH32 :: proc(input: []u8, seed := XXH32_DEFAULT_SEED) -> (digest: XXH32_hash)

  // ***** Canonical representation ******
  XXH32_canonical_from_hash :: proc(hash: XXH32_hash) -> (canonical: XXH32_canonical)
  // Xxh32 copy state for `hash.xxhash`. Requires `dest != nil && src != nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/xxhash_32.odin#L235)
  XXH32_copy_state :: proc(dest, src: ^XXH32_state)

  // ***** Hash streaming ******
  XXH32_create_state :: proc(allocator := context.allocator) -> (res: ^XXH32_state, err: Error)
  // Xxh32 destroy state for `hash.xxhash`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/xxhash_32.odin#L230)
  XXH32_destroy_state :: proc(state: ^XXH32_state, allocator := context.allocator) -> (err: Error)
  // Xxh32 digest for `hash.xxhash`. Usage: `xxhash.XXH32_digest(state)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/xxhash_32.odin#L300)
  XXH32_digest :: proc(state: ^XXH32_state) -> (res: XXH32_hash)
  // Xxh32 hash from canonical for `hash.xxhash`. Usage: `xxhash.XXH32_hash_from_canonical(canonical)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/xxhash_32.odin#L335)
  XXH32_hash_from_canonical :: proc(canonical: ^XXH32_canonical) -> (hash: XXH32_hash)
  // Initialize the streaming hash state for a fresh input. Update it with each chunk before obtaining the final digest.
  XXH32_reset_state :: proc(state_ptr: ^XXH32_state, seed := XXH32_DEFAULT_SEED) -> (err: Error)
  // Xxh32 update for `hash.xxhash`. Updates `state.memsize`, `state.total_len_32` and `state.v1`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/xxhash_32.odin#L254)
  XXH32_update :: proc(state: ^XXH32_state, input: []u8) -> (err: Error)
  // ====== Canonical representation ======
  XXH3_128_canonical_from_hash :: proc(hash: XXH128_hash_t) -> (canonical: XXH128_canonical)

  // === Public XXH128 API ===
  XXH3_128_default :: proc(input: []u8) -> (hash: XXH3_128_hash)
  // Xxh3 128 digest for `hash.xxhash`. Usage: `xxhash.XXH3_128_digest(state)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/streaming.odin#L60)
  XXH3_128_digest :: proc(state: ^XXH3_state) -> (hash: XXH3_128_hash)
  // Xxh3 128 hash from canonical for `hash.xxhash`. Updates `h.high` and `h.low`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/streaming.odin#L106)
  XXH3_128_hash_from_canonical :: proc(src: ^XXH128_canonical) -> (hash: u128)

  // === XXH3 128-bit streaming ===
  XXH3_128_reset :: proc(state: ^XXH3_state) -> (err: Error)
  // Initialize the streaming hash state for a fresh input. Update it with each chunk before obtaining the final digest.
  XXH3_128_reset_with_secret :: proc(state: ^XXH3_state, secret: []u8) -> (err: Error)
  // Initialize the streaming hash state for a fresh input. Update it with each chunk before obtaining the final digest.
  XXH3_128_reset_with_seed :: proc(state: ^XXH3_state, seed: XXH64_hash) -> (err: Error)
  // Returns `XXH3_update(state, input, XXH3_accumulate_512, XXH3_scramble_accumulator)`.
  XXH3_128_update :: proc(state: ^XXH3_state, input: []u8) -> (err: Error)
  // Returns `XXH3_128bits_internal(input, 0, secret, XXH3_hashLong_128b_withSecret)`.
  XXH3_128_with_secret :: proc(input: []u8, secret: []u8) -> (hash: XXH3_128_hash)
  // Returns `XXH3_128bits_internal(input, seed, XXH3_kSecret[:], XXH3_hashLong_128b_withSeed)`.
  XXH3_128_with_seed :: proc(input: []u8, seed: xxh_u64) -> (hash: XXH3_128_hash)

  // === Public entry point ===
  XXH3_64_default :: proc(input: []u8) -> (hash: xxh_u64)
  // Xxh3 64 digest for `hash.xxhash`. Usage: `xxhash.XXH3_64_digest(state)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/streaming.odin#L312)
  XXH3_64_digest :: proc(state: ^XXH3_state) -> (hash: XXH64_hash)
  // Returns `XXH3_64bits_internal(input, 0, secret, XXH3_hashLong_64b_withSecret)`.
  XXH3_64_with_secret :: proc(input, secret: []u8) -> (hash: xxh_u64)
  // Returns `XXH3_64bits_internal(input, seed, XXH3_kSecret[:], XXH3_hashLong_64b_withSeed)`.
  XXH3_64_with_seed :: proc(input: []u8, seed: xxh_u64) -> (hash: xxh_u64)
  // Xxh3 copy state for `hash.xxhash`. Requires `dest != nil && src != nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/streaming.odin#L137)
  XXH3_copy_state :: proc(dest, src: ^XXH3_state)
  // Xxh3 create state for `hash.xxhash`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/streaming.odin#L123)
  XXH3_create_state :: proc(allocator := context.allocator) -> (res: ^XXH3_state, err: Error)
  // Xxh3 destroy state for `hash.xxhash`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/streaming.odin#L132)
  XXH3_destroy_state :: proc(state: ^XXH3_state, allocator := context.allocator) -> (err: Error)
  // Xxh3 generate secret for `hash.xxhash`. Requires `secret_length >= XXH3_SECRET_SIZE_MIN`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/streaming.odin#L329)
  XXH3_generate_secret :: proc(secret_buffer: []u8, custom_seed: []u8)
  // Xxh3 init state for `hash.xxhash`. Updates `state.seed`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/streaming.odin#L119)
  XXH3_init_state :: proc(state: ^XXH3_state)
  // Xxh3 length 129to240 64b for `hash.xxhash`. Requires `len(secret) >= XXH3_SECRET_SIZE_MIN`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/xxhash_3.odin#L667)
  XXH3_len_129to240_64b :: proc(input: []u8, secret: []u8, seed: xxh_u64) -> (res: xxh_u64)

  // For mid range keys, XXH3 uses a Mum-hash variant.
  XXH3_len_17to128_64b :: proc(input: []u8, secret: []u8, seed: xxh_u64) -> (res: xxh_u64)
  // Initialize the streaming hash state for a fresh input. Update it with each chunk before obtaining the final digest.
  XXH3_reset_internal :: proc(state: ^XXH3_state, seed: XXH64_hash, secret: []u8, secret_size: uint)
  // Xxh64 for `hash.xxhash`. Usage: `xxhash.XXH64(input, seed)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/xxhash_64.odin#L135)
  XXH64 :: proc(input: []u8, seed := XXH64_DEFAULT_SEED) -> (digest: XXH64_hash)
  // Xxh64 avalanche for `hash.xxhash`. Usage: `xxhash.XXH64_avalanche(h64)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/xxhash_64.odin#L62)
  XXH64_avalanche :: proc(h64: xxh_u64) -> (res: xxh_u64)

  // ***** Canonical representation ******
  XXH64_canonical_from_hash :: proc(hash: XXH64_hash) -> (canonical: XXH64_canonical)
  // Xxh64 copy state for `hash.xxhash`. Requires `dest != nil && src != nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/xxhash_64.odin#L176)
  XXH64_copy_state :: proc(dest, src: ^XXH64_state)

  // ***** Hash Streaming ******
  XXH64_create_state :: proc(allocator := context.allocator) -> (res: ^XXH64_state, err: Error)
  // Xxh64 destroy state for `hash.xxhash`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/xxhash_64.odin#L171)
  XXH64_destroy_state :: proc(state: ^XXH64_state, allocator := context.allocator) -> (err: Error)
  // Xxh64 digest for `hash.xxhash`. Usage: `xxhash.XXH64_digest(state)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/xxhash_64.odin#L250)
  XXH64_digest :: proc(state: ^XXH64_state) -> (res: XXH64_hash)
  // Xxh64 endian align for `hash.xxhash`. Usage: `xxhash.XXH64_endian_align(input, seed, alignment)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/xxhash_64.odin#L105)
  XXH64_endian_align :: proc(input: []u8, seed := XXH64_DEFAULT_SEED, alignment := Alignment.Unaligned) -> (res: xxh_u64)
  // Xxh64 finalize for `hash.xxhash`. Usage: `xxhash.XXH64_finalize(h64, buf, alignment)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/xxhash_64.odin#L73)
  XXH64_finalize :: proc(h64: xxh_u64, buf: []u8, alignment: Alignment) -> (res: xxh_u64)
  // Xxh64 hash from canonical for `hash.xxhash`. Usage: `xxhash.XXH64_hash_from_canonical(canonical)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/xxhash_64.odin#L293)
  XXH64_hash_from_canonical :: proc(canonical: ^XXH64_canonical) -> (hash: XXH64_hash)
  // Xxh64 merge round for `hash.xxhash`. Usage: `xxhash.XXH64_mergeRound(acc, val)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/xxhash_64.odin#L55)
  XXH64_mergeRound :: proc(acc, val: xxh_u64) -> (res: xxh_u64)
  // Initialize the streaming hash state for a fresh input. Update it with each chunk before obtaining the final digest.
  XXH64_reset_state :: proc(state_ptr: ^XXH64_state, seed := XXH64_DEFAULT_SEED) -> (err: Error)
  // Xxh64 round for `hash.xxhash`. Usage: `xxhash.XXH64_round(acc, input)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/xxhash_64.odin#L45)
  XXH64_round :: proc(acc, input: xxh_u64) -> (res: xxh_u64)
  // Xxh64 update for `hash.xxhash`. Updates `state.memsize`, `state.total_len` and `state.v1`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/hash/xxhash/xxhash_64.odin#L196)
  XXH64_update :: proc(state: ^XXH64_state, input: []u8) -> (err: Error)
