const std = @import("std");

/// Access `std.os.uefi.hii` after `const std = @import("std");`.
pub const hii = struct {

  /// Use `std.os.uefi.hii.Handle` from `std.os.uefi.hii`. Defined as `*opaque {}`.
  pub const Handle = *opaque {};

  /// The header found at the start of each package.
  pub const PackageHeader = struct {

    /// Field of `std.os.uefi.hii.PackageHeader` with type `u24`.
    length: u24,

    /// Field of `std.os.uefi.hii.PackageHeader` with type `u8`.
    type: u8,

    /// Use `std.os.uefi.hii.PackageHeader.type_all` from `std.os.uefi.hii.PackageHeader`. Defined as `0x0`.
    pub const type_all: u8 = 0x0;

    /// Use `std.os.uefi.hii.PackageHeader.type_guid` from `std.os.uefi.hii.PackageHeader`. Defined as `0x1`.
    pub const type_guid: u8 = 0x1;

    /// Use `std.os.uefi.hii.PackageHeader.forms` from `std.os.uefi.hii.PackageHeader`. Defined as `0x2`.
    pub const forms: u8 = 0x2;

    /// Use `std.os.uefi.hii.PackageHeader.strings` from `std.os.uefi.hii.PackageHeader`. Defined as `0x4`.
    pub const strings: u8 = 0x4;

    /// Use `std.os.uefi.hii.PackageHeader.fonts` from `std.os.uefi.hii.PackageHeader`. Defined as `0x5`.
    pub const fonts: u8 = 0x5;

    /// Use `std.os.uefi.hii.PackageHeader.images` from `std.os.uefi.hii.PackageHeader`. Defined as `0x6`.
    pub const images: u8 = 0x6;

    /// Use `std.os.uefi.hii.PackageHeader.simple_fonsts` from `std.os.uefi.hii.PackageHeader`. Defined as `0x7`.
    pub const simple_fonsts: u8 = 0x7;

    /// Use `std.os.uefi.hii.PackageHeader.device_path` from `std.os.uefi.hii.PackageHeader`. Defined as `0x8`.
    pub const device_path: u8 = 0x8;

    /// Use `std.os.uefi.hii.PackageHeader.keyboard_layout` from `std.os.uefi.hii.PackageHeader`. Defined as `0x9`.
    pub const keyboard_layout: u8 = 0x9;

    /// Use `std.os.uefi.hii.PackageHeader.animations` from `std.os.uefi.hii.PackageHeader`. Defined as `0xa`.
    pub const animations: u8 = 0xa;

    /// Use `std.os.uefi.hii.PackageHeader.end` from `std.os.uefi.hii.PackageHeader`. Defined as `0xdf`.
    pub const end: u8 = 0xdf;

    /// Use `std.os.uefi.hii.PackageHeader.type_system_begin` from `std.os.uefi.hii.PackageHeader`. Defined as `0xe0`.
    pub const type_system_begin: u8 = 0xe0;

    /// Use `std.os.uefi.hii.PackageHeader.type_system_end` from `std.os.uefi.hii.PackageHeader`. Defined as `0xff`.
    pub const type_system_end: u8 = 0xff;
  };

  /// The header found at the start of each package list.
  pub const PackageList = struct {

    /// Field of `std.os.uefi.hii.PackageList` with type `Guid`.
    package_list_guid: Guid,

    /// The size of the package list (in bytes), including the header.
    package_list_length: u32,
  };

  /// The `std.os.uefi.hii.SimplifiedFontPackage` struct in `std.os.uefi.hii`.
  pub const SimplifiedFontPackage = struct {

    /// Field of `std.os.uefi.hii.SimplifiedFontPackage` with type `PackageHeader`.
    header: PackageHeader,

    /// Field of `std.os.uefi.hii.SimplifiedFontPackage` with type `u16`.
    number_of_narrow_glyphs: u16,

    /// Field of `std.os.uefi.hii.SimplifiedFontPackage` with type `u16`.
    number_of_wide_glyphs: u16,

    /// Call `std.os.uefi.hii.SimplifiedFontPackage.getNarrowGlyphs(self: *SimplifiedFontPackage)`. The result type is `[]NarrowGlyph`.
    pub fn getNarrowGlyphs(self: *SimplifiedFontPackage) []NarrowGlyph { unreachable; }
  };

  /// The `std.os.uefi.hii.NarrowGlyphAttributes` struct in `std.os.uefi.hii`.
  pub const NarrowGlyphAttributes = struct {

    /// Field of `std.os.uefi.hii.NarrowGlyphAttributes` with type `bool`.
    non_spacing: bool,

    /// Field of `std.os.uefi.hii.NarrowGlyphAttributes` with type `bool`.
    wide: bool,

    /// Field of `std.os.uefi.hii.NarrowGlyphAttributes` with type `u6`. Defaults to `0`.
    _pad: u6,
  };

  /// The `std.os.uefi.hii.NarrowGlyph` struct in `std.os.uefi.hii`.
  pub const NarrowGlyph = struct {

    /// Field of `std.os.uefi.hii.NarrowGlyph` with type `u16`.
    unicode_weight: u16,

    /// Field of `std.os.uefi.hii.NarrowGlyph` with type `NarrowGlyphAttributes`.
    attributes: NarrowGlyphAttributes,

    /// Field of `std.os.uefi.hii.NarrowGlyph` with type `[19]u8`.
    glyph_col_1: [19]u8,
  };

  /// The `std.os.uefi.hii.WideGlyphAttributes` struct in `std.os.uefi.hii`.
  pub const WideGlyphAttributes = struct {

    /// Field of `std.os.uefi.hii.WideGlyphAttributes` with type `bool`.
    non_spacing: bool,

    /// Field of `std.os.uefi.hii.WideGlyphAttributes` with type `bool`.
    wide: bool,

    /// Field of `std.os.uefi.hii.WideGlyphAttributes` with type `u6`. Defaults to `0`.
    _pad: u6,
  };

  /// The `std.os.uefi.hii.WideGlyph` struct in `std.os.uefi.hii`.
  pub const WideGlyph = struct {

    /// Field of `std.os.uefi.hii.WideGlyph` with type `u16`.
    unicode_weight: u16,

    /// Field of `std.os.uefi.hii.WideGlyph` with type `WideGlyphAttributes`.
    attributes: WideGlyphAttributes,

    /// Field of `std.os.uefi.hii.WideGlyph` with type `[19]u8`.
    glyph_col_1: [19]u8,

    /// Field of `std.os.uefi.hii.WideGlyph` with type `[19]u8`.
    glyph_col_2: [19]u8,

    /// Field of `std.os.uefi.hii.WideGlyph` with type `[3]u8`. Defaults to `@splat(0)`.
    _pad: [3]u8,
  };

  /// The `std.os.uefi.hii.StringPackage` struct in `std.os.uefi.hii`.
  pub const StringPackage = struct {

    /// Field of `std.os.uefi.hii.StringPackage` with type `PackageHeader`.
    header: PackageHeader,

    /// Field of `std.os.uefi.hii.StringPackage` with type `u32`.
    hdr_size: u32,

    /// Field of `std.os.uefi.hii.StringPackage` with type `u32`.
    string_info_offset: u32,

    /// Field of `std.os.uefi.hii.StringPackage` with type `[16]u16`.
    language_window: [16]u16,

    /// Field of `std.os.uefi.hii.StringPackage` with type `u16`.
    language_name: u16,

    /// Field of `std.os.uefi.hii.StringPackage` with type `[3]u8`.
    language: [3]u8,
  };
};
