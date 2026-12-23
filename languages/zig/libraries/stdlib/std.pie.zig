const std = @import("std");

/// Access `std.pie` after `const std = @import("std");`.
pub const pie = struct {

  /// Call `std.pie.relocate(phdrs: []const elf.ElfN.Phdr)`. The result type is `void`.
  pub fn relocate(phdrs: []const elf.ElfN.Phdr) void { unreachable; }
};
