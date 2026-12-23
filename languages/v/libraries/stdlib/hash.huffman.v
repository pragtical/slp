// Use `import hash.huffman` for huffman support. The module provides `BitOrder`, `build`, `flat_table` and `Config`.
module huffman

  // flat_invalid_entry marks a flat_table() slot that no code maps to.
  pub const flat_invalid_entry

  // flat_length_bits is how many low bits of a flat_table() entry hold the
  // code length; the symbol is stored in the remaining high bits. 5 bits hold
  // lengths up to 31, covering every max_bits <= max_flat_bits.
  pub const flat_length_bits

  // max_flat_bits is the largest max_bits for which flat_table() will
  // allocate a table (2^max_bits entries). DEFLATE's 15 fits; HPACK's 30 does
  // not and must use decode_map() / a bit-at-a-time decoder instead.
  pub const max_flat_bits

  // BitOrder selects how a code's bits are laid out in the returned `u32`.
  pub enum BitOrder

  // decode_map builds a map from a packed (length, code) key to its symbol, for
  // codecs whose max_bits is too large for a flat table (HPACK's 30 bits). The
  // key is `(u64(length) << 32) | code`; a decoder accumulates bits MSB-first and
  // looks up after each bit. Only defined for .msb_first tables, where the
  // accumulated value matches the stored code; it returns an error otherwise.
  pub fn (s Table) decode_map() !map[u64]int

  // build assigns a canonical Huffman code to every symbol from its bit length.
  // Symbols with length 0 are unused and get code 0. It returns the codes plus
  // the metadata for a decode structure; use it when you need the per-symbol
  // codes (e.g. HPACK encoding) and/or decode_map(). Callers that only want a
  // flat decode table should use flat_table(), which avoids materializing the
  // codes array. See next_codes() for the validation rules.
  pub fn build(cfg Config) !Table

  // flat_table builds a 2^max_bits lookup table for fast decode of short codes
  // (the DEFLATE strategy), directly from the lengths. Each entry is
  // `(symbol << flat_length_bits) | length`, or flat_invalid_entry for indices no
  // code reaches. The table is indexed by the next max_bits bits read from the
  // stream in `bit_order`. It returns an error if max_bits > max_flat_bits, since
  // the table would be prohibitively large (use build() + decode_map() instead).
  //
  // Unlike build(), this allocates no per-symbol codes array and does not copy
  // the lengths: it assigns each code inline while filling the table, so a hot
  // caller rebuilding a tree per block (compress.deflate) pays no extra
  // allocation over hand-rolling the loop.
  pub fn flat_table(cfg Config) ![]u32

  // Config parameterizes build(). All fields are required and have no defaults:
  // the two callers have intentionally different requirements (15 vs 30 bits,
  // LSB vs MSB), so an implicit default would silently fit only one of them.
  pub struct Config {
  pub:

    // .msb_first (HPACK) or .lsb_first (DEFLATE)
    bit_order BitOrder

    // per-symbol code length in bits; 0 marks an unused symbol
    lengths []int

    // maximum allowed code length; must be >= every nonzero length
    max_bits int
  }

  // Table is the result of build(): the canonical code for every symbol, plus the
  // metadata a caller needs to drive its own bit I/O and to build a decode
  // structure (flat_table() for small max_bits, decode_map() otherwise).
  pub struct Table {
  pub:
    // Bit order of `Table`. Used by `decode_map()`.
    bit_order BitOrder

    // per-symbol code, right-aligned in a u32, in `bit_order`
    codes []u32

    // per-symbol bit length (a copy of the input)
    lengths []int
    // Maximum bits tracked by `Table`. Returned by `huffman.build()`.
    max_bits int
  }
