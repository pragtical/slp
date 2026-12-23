use crypto::aes::xts;

// Import `crypto::aes::xts` to use these exported functions.
export namespace xts {

  // Creates a AES-XTS instance. Must be initialized with `init` and always be
  // finished using `finish` to erase sensitive state from memory.
  export fn xts() block;

  // Initializes the AES-XTS instance. The key length must be 64, 48, or 32 bytes
  // (the size of two valid AES keys).
  export fn init(b: *block, key: []u8) void;

  // Encrypts a block given its 'sector' number. The block must be a multiple of
  // `crypto::aes::BLOCKSZ` (16 bytes) in length.
  export fn encrypt(b: *block, dest: []u8, src: []u8, sector: u64) void;

  // Decrypts a block given its 'sector' number.
  export fn decrypt(b: *block, dest: []u8, src: []u8, sector: u64) void;

  // Clears the sensible data of AES-XTS instance off the memory.
  export fn finish(b: *block) void;

}
