const std = @import("std");

/// Access `std.crypto.pwhash.phc_format` after `const std = @import("std");`.
pub const phc_format = struct {

  /// Use `std.crypto.pwhash.phc_format.Error` from `std.crypto.pwhash.phc_format`. Defined as `std.crypto.errors.EncodingError || error{NoSpaceLeft}`.
  pub const Error = std.crypto.errors.EncodingError || error{NoSpaceLeft};

  /// A wrapped binary value whose maximum size is `max_len`.
  ///
  /// This type must be used whenever a binary value is encoded in a PHC-formatted string.
  /// This includes `salt`, `hash`, and any other binary parameters such as keys.
  ///
  /// Once initialized, the actual value can be read with the `constSlice()` function.
  pub fn BinValue(comptime max_len: usize) type { unreachable; }

  /// Deserialize a PHC-formatted string into a structure `HashResult`.
  ///
  /// Required field in the `HashResult` structure:
  ///   - `alg_id`: algorithm identifier
  /// Optional, special fields:
  ///   - `alg_version`: algorithm version (unsigned integer)
  ///   - `salt`: salt
  ///   - `hash`: output of the hash function
  ///
  /// Other fields will also be deserialized from the function parameters section.
  pub fn deserialize(comptime HashResult: type, str: []const u8) Error!HashResult { unreachable; }

  /// Serialize parameters into a PHC string.
  ///
  /// Required field for `params`:
  ///   - `alg_id`: algorithm identifier
  /// Optional, special fields:
  ///   - `alg_version`: algorithm version (unsigned integer)
  ///   - `salt`: salt
  ///   - `hash`: output of the hash function
  ///
  /// `params` can also include any additional parameters.
  pub fn serialize(params: anytype, str: []u8) Error![]const u8 { unreachable; }

  /// Compute the number of bytes required to serialize `params`
  pub fn calcSize(params: anytype) usize { unreachable; }
};
