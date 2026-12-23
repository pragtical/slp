const std = @import("std");

/// Access `std.http.HeaderIterator` after `const std = @import("std");`.
pub const HeaderIterator = struct {

  /// Call `std.http.HeaderIterator.init(bytes: []const u8)`. The result type is `HeaderIterator`.
  pub fn init(bytes: []const u8) HeaderIterator { unreachable; }

  /// Call `std.http.HeaderIterator.next(it: *HeaderIterator)`. The result type is `?std.http.Header`.
  pub fn next(it: *HeaderIterator) ?std.http.Header { unreachable; }
};
