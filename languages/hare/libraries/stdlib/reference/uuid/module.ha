use uuid;

// Import `uuid` to use these exported functions.
export namespace uuid {

  // Generates a new version 4 UUID.
  export fn generate() uuid;

  // Returns true if two UUIDs are equal.
  export fn compare(a: uuid, b: uuid) bool;

  // Encodes a UUID as a string and writes it to an I/O handle.
  export fn encode(out: io::handle, in: uuid) (size | io::error);

  // Encodes a UUID as a URI and writes it to an I/O handle.
  export fn uri(out: io::handle, in: uuid) (size | io::error);

  // Encodes a UUID as a string. The return value is statically allocated, the
  // caller must use `strings::dup` to extend its lifetime.
  export fn encodestr(in: uuid) str;

  // Encodes a UUID as a string. The return value is statically allocated, the
  // caller must use `strings::dup` to extend its lifetime.
  export fn encodeuri(in: uuid) str;

  // Decodes a UUID as a string from an `io::handle`.
  export fn decode(in: io::handle) (uuid | invalid | io::error);

  // Decodes a UUID from a string.
  export fn decodestr(in: str) (uuid | invalid);

}
