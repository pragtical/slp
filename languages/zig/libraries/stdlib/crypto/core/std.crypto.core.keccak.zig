const std = @import("std");

/// Access `std.crypto.core.keccak` after `const std = @import("std");`.
pub const keccak = struct {

  /// The Keccak-f permutation.
  pub fn KeccakF(comptime f: u11) type { unreachable; }

  /// A generic Keccak-P state.
  pub fn State(comptime f: u11, comptime capacity: u11, comptime rounds: u5) type { unreachable; }
};
