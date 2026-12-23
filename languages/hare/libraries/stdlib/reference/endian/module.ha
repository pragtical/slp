use endian;

// Import `endian` to use these exported functions.
export namespace endian {

  // Reads a u16 from a buffer in big-endian order.
  export fn begetu16(buf: []u8) u16;

  // Writes a u16 into a buffer in big-endian order.
  export fn beputu16(buf: []u8, in: u16) void;

  // Reads a u32 from a buffer in big-endian order.
  export fn begetu32(buf: []u8) u32;

  // Writes a u32 into a buffer in big-endian order.
  export fn beputu32(buf: []u8, in: u32) void;

  // Reads a u64 from a buffer in big-endian order.
  export fn begetu64(buf: []u8) u64;

  // Writes a u64 into a buffer in big-endian order.
  export fn beputu64(buf: []u8, in: u64) void;

  // Reads a u16 from a buffer in little-endian order.
  export fn legetu16(buf: []u8) u16;

  // Writes a u16 into a buffer in little-endian order.
  export fn leputu16(buf: []u8, in: u16) void;

  // Reads a u32 from a buffer in little-endian order.
  export fn legetu32(buf: []u8) u32;

  // Writes a u32 into a buffer in little-endian order.
  export fn leputu32(buf: []u8, in: u32) void;

  // Reads a u64 from a buffer in little-endian order.
  export fn legetu64(buf: []u8) u64;

  // Writes a u64 into a buffer in little-endian order.
  export fn leputu64(buf: []u8, in: u64) void;

  // Converts a u16 from host order to network order.
  export fn htonu16(in: u16) u16;

  // Converts a u32 from host order to network order.
  export fn htonu32(in: u32) u32;

  // Converts a u64 from host order to network order.
  export fn htonu64(in: u64) u64;

  // Converts a u16 from network order to host order.
  export fn ntohu16(in: u16) u16;

  // Converts a u32 from network order to host order.
  export fn ntohu32(in: u32) u32;

  // Converts a u64 from network order to host order.
  export fn ntohu64(in: u64) u64;

}
