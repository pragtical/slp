const std = @import("std");

/// Contains state relevant to stack unwinding through the DWARF `.debug_frame` section, or the
/// `.eh_frame` section which is an extension of the former specified by Linux Standard Base Core.
/// Like `Dwarf`, no assumptions are made about the host's relationship to the target of the unwind
/// information -- unwind data for any target can be read by any host.
///
/// `Unwind` specifically deals with loading the data from CIEs and FDEs in the section, and with
/// performing fast lookups of a program counter's corresponding FDE. The CFI instructions in the
/// CIEs and FDEs can be interpreted by `VirtualMachine`.
///
/// The typical usage of `Unwind` is as follows:
///
/// * Initialize with `initEhFrameHdr` or `initSection`, depending on the available data
/// * Call `prepare` to scan CIEs and, if necessary, construct a search table
/// * Call `lookupPc` to find the section offset of the FDE corresponding to a PC
/// * Call `getFde` to load the corresponding FDE and CIE
/// * Check that the PC does indeed fall in that range (`lookupPc` may return a false positive)
/// * Interpret the embedded CFI instructions using `VirtualMachine`
///
/// In some cases, such as when using the "compact unwind" data in Mach-O binaries, the FDE offsets
/// may already be known. In that case, no call to `lookupPc` is necessary, which means the call to
/// `prepare` can be optimized to only scan CIEs.
pub const Unwind = struct {

  /// Use `std.debug.Dwarf.Unwind.Section` from `std.debug.Dwarf.Unwind`. Defined as `enum { debug_frame, eh_frame }`.
  pub const Section = enum { debug_frame, eh_frame };

  /// Initialize with unwind information from a header loaded from an `.eh_frame_hdr` section, and a
  /// pointer to the contents of the `.eh_frame` section.
  ///
  /// `.eh_frame_hdr` may embed a binary search table of FDEs. If it does, we will use that table for
  /// PC lookups rather than spending time constructing our own search table.
  pub fn initEhFrameHdr(header: EhFrameHeader, section_vaddr: u64, section_bytes_ptr: [*]const u8) Unwind { unreachable; }

  /// Initialize with unwind information from the contents of a `.debug_frame` or `.eh_frame` section.
  ///
  /// If the `.eh_frame_hdr` section is available, consider instead using `initEhFrameHdr`, which
  /// allows the implementation to use a search table embedded in that section if it is available.
  pub fn initSection(section: Section, section_vaddr: u64, section_bytes: []const u8) Unwind { unreachable; }

  /// Call `std.debug.Dwarf.Unwind.deinit(unwind: *Unwind, gpa: Allocator)`. The result type is `void`.
  pub fn deinit(unwind: *Unwind, gpa: Allocator) void { unreachable; }

  /// Decoded version of the `.eh_frame_hdr` section.
  pub const EhFrameHeader = struct {

    /// The virtual address (i.e. as given in the binary, before relocations) of the `.eh_frame`
    /// section. This value is important when using `.eh_frame_hdr` to find debug information for
    /// the current binary, because it allows locating where the `.eh_frame` section is loaded in
    /// memory (by adding it to the ELF module's base address).
    eh_frame_vaddr: u64,

    /// Field of `std.debug.Dwarf.Unwind.EhFrameHeader` with type `?SearchTable`.
    search_table: ?SearchTable,

    /// The `std.debug.Dwarf.Unwind.EhFrameHeader.SearchTable` struct in `std.debug.Dwarf.Unwind.EhFrameHeader`.
    pub const SearchTable = struct {

      /// The byte offset of the search table into the `.eh_frame_hdr` section.
      offset: u8,

      /// Field of `std.debug.Dwarf.Unwind.EhFrameHeader.SearchTable` with type `EH.PE`.
      encoding: EH.PE,

      /// Field of `std.debug.Dwarf.Unwind.EhFrameHeader.SearchTable` with type `usize`.
      fde_count: usize,

      /// The actual table entries are viewed as a plain byte slice because `encoding` causes the
      /// size of entries in the table to vary.
      entries: []const u8,
    };

    /// Call `std.debug.Dwarf.Unwind.EhFrameHeader.parse(eh_frame_hdr_vaddr: u64, eh_frame_hdr_bytes: []const u8, addr_size_bytes: u8, endian: Endian)`. The result type is `!EhFrameHeader`.
    pub fn parse(eh_frame_hdr_vaddr: u64, eh_frame_hdr_bytes: []const u8, addr_size_bytes: u8, endian: Endian) !EhFrameHeader { unreachable; }
  };

  /// The `std.debug.Dwarf.Unwind.CommonInformationEntry` struct in `std.debug.Dwarf.Unwind`.
  pub const CommonInformationEntry = struct {

    /// Field of `std.debug.Dwarf.Unwind.CommonInformationEntry` with type `u8`.
    version: u8,

    /// Field of `std.debug.Dwarf.Unwind.CommonInformationEntry` with type `Format`.
    format: Format,

    /// In version 4, CIEs can specify the address size used in the CIE and associated FDEs.
    /// This value must be used *only* to parse associated FDEs in `FrameDescriptionEntry.parse`.
    addr_size_bytes: u8,

    /// Always 0 for versions which do not specify this (currently all versions other than 4).
    segment_selector_size: u8,

    /// Field of `std.debug.Dwarf.Unwind.CommonInformationEntry` with type `u32`.
    code_alignment_factor: u32,

    /// Field of `std.debug.Dwarf.Unwind.CommonInformationEntry` with type `i32`.
    data_alignment_factor: i32,

    /// Field of `std.debug.Dwarf.Unwind.CommonInformationEntry` with type `u8`.
    return_address_register: u8,

    /// Field of `std.debug.Dwarf.Unwind.CommonInformationEntry` with type `EH.PE`.
    fde_pointer_enc: EH.PE,

    /// Field of `std.debug.Dwarf.Unwind.CommonInformationEntry` with type `bool`.
    is_signal_frame: bool,

    /// Field of `std.debug.Dwarf.Unwind.CommonInformationEntry` with type `AugmentationKind`.
    augmentation_kind: AugmentationKind,

    /// Field of `std.debug.Dwarf.Unwind.CommonInformationEntry` with type `[]const u8`.
    initial_instructions: []const u8,

    /// Use `std.debug.Dwarf.Unwind.CommonInformationEntry.AugmentationKind` from `std.debug.Dwarf.Unwind.CommonInformationEntry`. Defined as `enum { none, gcc_eh, lsb_z }`.
    pub const AugmentationKind = enum { none, gcc_eh, lsb_z };
  };

  /// The `std.debug.Dwarf.Unwind.FrameDescriptionEntry` struct in `std.debug.Dwarf.Unwind`.
  pub const FrameDescriptionEntry = struct {

    /// Field of `std.debug.Dwarf.Unwind.FrameDescriptionEntry` with type `u64`.
    pc_begin: u64,

    /// Field of `std.debug.Dwarf.Unwind.FrameDescriptionEntry` with type `u64`.
    pc_range: u64,

    /// Field of `std.debug.Dwarf.Unwind.FrameDescriptionEntry` with type `[]const u8`.
    instructions: []const u8,
  };

  /// Builds the CIE list and FDE lookup table if they are not already built. It is required to call
  /// this function at least once before calling `lookupPc` or `getFde`. If only `getFde` is needed,
  /// then `need_lookup` can be set to `false` to make this function more efficient.
  pub fn prepare(unwind: *Unwind, gpa: Allocator, addr_size_bytes: u8, endian: Endian, need_lookup: bool, is_macho: bool) !void { unreachable; }

  /// Given a program counter value, returns the offset of the corresponding FDE, or `null` if no
  /// matching FDE was found. The returned offset can be passed to `getFde` to load the data
  /// associated with the FDE.
  ///
  /// Before calling this function, `prepare` must return successfully at least once, to ensure that
  /// `unwind.lookup` is populated.
  ///
  /// The return value may be a false positive. After loading the FDE with `loadFde`, the caller must
  /// validate that `pc` is indeed in its range -- if it is not, then no FDE matches `pc`.
  pub fn lookupPc(unwind: *const Unwind, pc: u64, addr_size_bytes: u8, endian: Endian) !?u64 { unreachable; }

  /// Get the FDE at a given offset, as well as its associated CIE. This offset typically comes from
  /// `lookupPc`. The CFI instructions within can be evaluated with `VirtualMachine`.
  pub fn getFde(unwind: *const Unwind, fde_offset: u64, endian: Endian) !struct { *const CommonInformationEntry, FrameDescriptionEntry } { unreachable; }
};
