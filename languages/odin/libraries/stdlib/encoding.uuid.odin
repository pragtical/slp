import "core:encoding/uuid"


// Universally Unique Identifiers (`UUID`) according to [[ RFC 4122 ; https://tools.ietf.org/html/rfc4122.html ]], with additions from [[ RFC 9562 ; https://tools.ietf.org/html/rfc9562.html ]].
package uuid

  // Get the clock sequence of a version 1 or version 6 UUID.
  clock_seq :: proc(id: Identifier) -> (clock_seq: u16)

  // Get the 12-bit counter value of a version 7 UUID.
  counter_v7 :: proc(id: Identifier) -> (counter: u16)

  // Generate a version 1 UUID.
  generate_v1 :: proc(clock_seq: u16, node: Maybe([6]u8) = nil, timestamp: Maybe(time.Time) = nil) -> (result: Identifier)

  // Generate a version 4 UUID.
  generate_v4 :: proc() -> (result: Identifier)

  // Generate a version 6 UUID.
  generate_v6 :: proc(clock_seq: Maybe(u16) = nil, node: Maybe([6]u8) = nil, timestamp: Maybe(time.Time) = nil) -> (result: Identifier)

  // Generate a version 7 UUID.
  generate_v7_basic :: proc(timestamp: Maybe(time.Time) = nil) -> (result: Identifier)

  // Generate a version 7 UUID that has an incremented counter.
  generate_v7_with_counter :: proc(counter: u16, timestamp: Maybe(time.Time) = nil) -> (result: Identifier)

  // Get the node of a version 1 or version 6 UUID.
  node :: proc(id: Identifier) -> (node: [6]u8)

  // Get the raw timestamp of a version 1 UUID.
  raw_time_v1 :: proc(id: Identifier) -> (timestamp: u64)

  // Get the raw timestamp of a version 6 UUID.
  raw_time_v6 :: proc(id: Identifier) -> (timestamp: u64)

  // Get the raw timestamp of a version 7 UUID.
  raw_time_v7 :: proc(id: Identifier) -> (timestamp: u64)

  // Convert a string to a UUID.
  read :: proc(str: string) -> (id: Identifier, error: Read_Error)

  // Stamp an array of 16 bytes as being a valid version 8 UUID.
  stamp_v8_array :: proc(array: [16]u8) -> (result: Identifier)

  // Stamp a 128-bit integer as being a valid version 8 UUID.
  stamp_v8_int :: proc(#any_int integer: u128) -> (result: Identifier)

  // Stamp a slice of bytes as being a valid version 8 UUID.
  stamp_v8_slice :: proc(slice: []u8) -> (result: Identifier)

  // Get the timestamp of a version 1 UUID.
  time_v1 :: proc(id: Identifier) -> (timestamp: time.Time, ok: bool)

  // Get the timestamp of a version 6 UUID.
  time_v6 :: proc(id: Identifier) -> (timestamp: time.Time, ok: bool)

  // Get the timestamp of a version 7 UUID.
  time_v7 :: proc(id: Identifier) -> (timestamp: time.Time, ok: bool)

  // Write a UUID in the 8-4-4-4-12 format.
  unsafe_write :: proc(w: io.Writer, id: Identifier)

  // Get the variant of a UUID.
  variant :: proc(id: Identifier) -> (variant: Variant_Type)

  // Get the version of a UUID.
  version :: proc(id: Identifier) -> (number: int)

  // Write a UUID in the 8-4-4-4-12 format.
  write :: proc(w: io.Writer, id: Identifier) -> (error: io.Error)
