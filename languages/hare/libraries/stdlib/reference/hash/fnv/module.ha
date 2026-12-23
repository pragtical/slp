use hash::fnv;

// Import `hash::fnv` to use these exported functions.
export namespace fnv {

  // Hashes a string, returning a size key, for use in a hash map.
  export fn string(s: str) size;

  // Hashes a string, returning a 32-bit key.
  export fn string32(s: str) u32;

  // Hashes a string, returning a 64-bit key.
  export fn string64(s: str) u64;

  // Creates a `hash::hash` which computes the FNV-1 32-bit hash function. This
  // hash does not allocate any state, so you do not need to call `hash::close`
  // when you're done with it.
  //
  // Unless you have a reason to use this, `fnv32a` is recommended instead.
  export fn fnv32(basis: u32 = BASIS32) state32;

  // Creates a `hash::hash` which computes the FNV-1a 32-bit hash function. This
  // hash does not allocate any state, so you do not need to call `hash::close`
  // when you're done with it.
  export fn fnv32a(basis: u32 = BASIS32) state32;

  // Creates a `hash::hash` which computes the FNV-1 64-bit hash function. This
  // hash does not allocate any state, so you do not need to call `hash::close`
  // when you're done with it.
  //
  // Unless you have a reason to use this, `fnv64a` is recommended instead.
  export fn fnv64(basis: u64 = BASIS64) state64;

  // Creates a `hash::hash` which computes the FNV-1a 64-bit hash function. This
  // hash does not allocate any state, so you do not need to call `hash::close`
  // when you're done with it.
  export fn fnv64a(basis: u64 = BASIS64) state64;

  // Returns the sum of a 32-bit FNV hash.
  export fn sum32(h: *hash::hash) u32;

  // Returns the sum of a 64-bit FNV hash.
  export fn sum64(h: *hash::hash) u64;

}
