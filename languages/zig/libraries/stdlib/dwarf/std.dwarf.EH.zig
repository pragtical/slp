const std = @import("std");

/// Access `std.dwarf.EH` after `const std = @import("std");`.
pub const EH = struct {

  /// The `std.dwarf.EH.PE` struct in `std.dwarf.EH`.
  pub const PE = struct {

    /// Field of `std.dwarf.EH.PE` with type `Type`.
    type: Type,

    /// Field of `std.dwarf.EH.PE` with type `Rel`.
    rel: Rel,

    /// Undocumented GCC extension
    indirect: bool,

    /// This is a special encoding which does not correspond to named `type`/`rel` values.
    pub const omit: PE = @bitCast(@as(u8, 0xFF));

    /// The `std.dwarf.EH.PE.Type` enum in `std.dwarf.EH.PE`.
    pub const Type = enum {

      /// Use `.absptr` when a `std.dwarf.EH.PE.Type` value is expected.
      absptr,

      /// Use `.uleb128` when a `std.dwarf.EH.PE.Type` value is expected.
      uleb128,

      /// Use `.udata2` when a `std.dwarf.EH.PE.Type` value is expected.
      udata2,

      /// Use `.udata4` when a `std.dwarf.EH.PE.Type` value is expected.
      udata4,

      /// Use `.udata8` when a `std.dwarf.EH.PE.Type` value is expected.
      udata8,

      /// Use `.sleb128` when a `std.dwarf.EH.PE.Type` value is expected.
      sleb128,

      /// Use `.sdata2` when a `std.dwarf.EH.PE.Type` value is expected.
      sdata2,

      /// Use `.sdata4` when a `std.dwarf.EH.PE.Type` value is expected.
      sdata4,

      /// Use `.sdata8` when a `std.dwarf.EH.PE.Type` value is expected.
      sdata8,
    };

    /// The specification considers this a `u4`, but the GCC `indirect` field extension conflicts
    /// with that, so we consider it a `u3` instead.
    pub const Rel = enum {

      /// Use `.abs` when a `std.dwarf.EH.PE.Rel` value is expected.
      abs,

      /// Use `.pcrel` when a `std.dwarf.EH.PE.Rel` value is expected.
      pcrel,

      /// Use `.textrel` when a `std.dwarf.EH.PE.Rel` value is expected.
      textrel,

      /// Use `.datarel` when a `std.dwarf.EH.PE.Rel` value is expected.
      datarel,

      /// Use `.funcrel` when a `std.dwarf.EH.PE.Rel` value is expected.
      funcrel,

      /// Use `.aligned` when a `std.dwarf.EH.PE.Rel` value is expected.
      aligned,
    };
  };
};
