const std = @import("std");

/// Access `std.Io.Reader.Limited` after `const std = @import("std");`.
pub const Limited = struct {

  /// Call `std.Io.Reader.Limited.init(reader: *Reader, limit: Limit, buffer: []u8)`. The result type is `Limited`.
  pub fn init(reader: *Reader, limit: Limit, buffer: []u8) Limited { unreachable; }
};
