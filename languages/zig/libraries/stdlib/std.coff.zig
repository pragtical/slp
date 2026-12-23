const std = @import("std");

/// Access `std.coff` after `const std = @import("std");`.
pub const coff = struct {

  /// Use `std.coff.archive_signature` from `std.coff`. Defined as `"!<arch>\n"`.
  pub const archive_signature = "!<arch>\n";

  /// Use `std.coff.archive_end_of_header` from `std.coff`. Defined as `"`\n"`.
  pub const archive_end_of_header = "`\n";

  /// Use `std.coff.pe_signature` from `std.coff`. Defined as `"PE\x00\x00"`.
  pub const pe_signature = "PE\x00\x00";

  /// Use `std.coff.pe_pointer_offset` from `std.coff`. Defined as `0x3C`.
  pub const pe_pointer_offset = 0x3C;

  /// The `std.coff.Header` struct in `std.coff`.
  pub const Header = struct {

    /// The number that identifies the type of target machine.
    machine: IMAGE.FILE.MACHINE,

    /// The number of sections. This indicates the size of the section table, which immediately follows the headers.
    number_of_sections: u16,

    /// The low 32 bits of the number of seconds since 00:00 January 1, 1970 (a C run-time time_t value),
    /// which indicates when the file was created.
    time_date_stamp: u32,

    /// The file offset of the COFF symbol table, or zero if no COFF symbol table is present.
    /// This value should be zero for an image because COFF debugging information is deprecated.
    pointer_to_symbol_table: u32,

    /// The number of entries in the symbol table.
    /// This data can be used to locate the string table, which immediately follows the symbol table.
    /// This value should be zero for an image because COFF debugging information is deprecated.
    number_of_symbols: u32,

    /// The size of the optional header, which is required for executable files but not for object files.
    /// This value should be zero for an object file. For a description of the header format, see Optional Header (Image Only).
    size_of_optional_header: u16,

    /// The flags that indicate the attributes of the file.
    flags: Header.Flags,

    /// The `std.coff.Header.Flags` struct in `std.coff.Header`.
    pub const Flags = struct {

      /// Image only, Windows CE, and Microsoft Windows NT and later.
      /// This indicates that the file does not contain base relocations
      /// and must therefore be loaded at its preferred base address.
      /// If the base address is not available, the loader reports an error.
      /// The default behavior of the linker is to strip base relocations
      /// from executable (EXE) files.
      RELOCS_STRIPPED: bool,

      /// Image only. This indicates that the image file is valid and can be run.
      /// If this flag is not set, it indicates a linker error.
      EXECUTABLE_IMAGE: bool,

      /// COFF line numbers have been removed. This flag is deprecated and should be zero.
      LINE_NUMS_STRIPPED: bool,

      /// COFF symbol table entries for local symbols have been removed.
      /// This flag is deprecated and should be zero.
      LOCAL_SYMS_STRIPPED: bool,

      /// Obsolete. Aggressively trim working set.
      /// This flag is deprecated for Windows 2000 and later and must be zero.
      AGGRESSIVE_WS_TRIM: bool,

      /// Application can handle > 2-GB addresses.
      LARGE_ADDRESS_AWARE: bool,

      /// This flag is reserved for future use.
      RESERVED: bool,

      /// Little endian: the least significant bit (LSB) precedes the
      /// most significant bit (MSB) in memory. This flag is deprecated and should be zero.
      BYTES_REVERSED_LO: bool,

      /// Debugging information is removed from the image file.
      DEBUG_STRIPPED: bool,

      /// If the image is on removable media, fully load it and copy it to the swap file.
      REMOVABLE_RUN_FROM_SWAP: bool,

      /// If the image is on network media, fully load it and copy it to the swap file.
      NET_RUN_FROM_SWAP: bool,

      /// The image file is a system file, not a user program.
      SYSTEM: bool,

      /// The image file is a dynamic-link library (DLL).
      /// Such files are considered executable files for almost all purposes,
      /// although they cannot be directly run.
      DLL: bool,

      /// The file should be run only on a uniprocessor machine.
      UP_SYSTEM_ONLY: bool,

      /// Big endian: the MSB precedes the LSB in memory. This flag is deprecated and should be zero.
      BYTES_REVERSED_HI: bool,
    };
  };

  /// Use `std.coff.IMAGE_NT_OPTIONAL_HDR32_MAGIC` from `std.coff`. Defined as `@backingInt(OptionalHeader.Magic.PE32)`.
  pub const IMAGE_NT_OPTIONAL_HDR32_MAGIC = @backingInt(OptionalHeader.Magic.PE32);

  /// Use `std.coff.IMAGE_NT_OPTIONAL_HDR64_MAGIC` from `std.coff`. Defined as `@backingInt(OptionalHeader.Magic.@"PE32+")`.
  pub const IMAGE_NT_OPTIONAL_HDR64_MAGIC = @backingInt(OptionalHeader.Magic.@"PE32+");

  /// The `std.coff.DllFlags` struct in `std.coff`.
  pub const DllFlags = struct {

    /// Field of `std.coff.DllFlags` with type `u5`. Defaults to `0`.
    _reserved_0: u5,

    /// Image can handle a high entropy 64-bit virtual address space.
    HIGH_ENTROPY_VA: bool,

    /// DLL can be relocated at load time.
    DYNAMIC_BASE: bool,

    /// Code Integrity checks are enforced.
    FORCE_INTEGRITY: bool,

    /// Image is NX compatible.
    NX_COMPAT: bool,

    /// Isolation aware, but do not isolate the image.
    NO_ISOLATION: bool,

    /// Does not use structured exception (SE) handling. No SE handler may be called in this image.
    NO_SEH: bool,

    /// Do not bind the image.
    NO_BIND: bool,

    /// Image must execute in an AppContainer.
    APPCONTAINER: bool,

    /// A WDM driver.
    WDM_DRIVER: bool,

    /// Image supports Control Flow Guard.
    GUARD_CF: bool,

    /// Terminal Server aware.
    TERMINAL_SERVER_AWARE: bool,
  };

  /// The `std.coff.Subsystem` enum in `std.coff`.
  pub const Subsystem = enum {

    /// An unknown subsystem
    UNKNOWN,

    /// Device drivers and native Windows processes
    NATIVE,

    /// The Windows graphical user interface (GUI) subsystem
    WINDOWS_GUI,

    /// The Windows character subsystem
    WINDOWS_CUI,

    /// The OS/2 character subsystem
    OS2_CUI,

    /// The Posix character subsystem
    POSIX_CUI,

    /// Native Win9x driver
    NATIVE_WINDOWS,

    /// Windows CE
    WINDOWS_CE_GUI,

    /// An Extensible Firmware Interface (EFI) application
    EFI_APPLICATION,

    /// An EFI driver with boot services
    EFI_BOOT_SERVICE_DRIVER,

    /// An EFI driver with run-time services
    EFI_RUNTIME_DRIVER,

    /// An EFI ROM image
    EFI_ROM,

    /// XBOX
    XBOX,

    /// Windows boot application
    WINDOWS_BOOT_APPLICATION,
  };

  /// The `std.coff.OptionalHeader` struct in `std.coff`.
  pub const OptionalHeader = struct {

    /// Field of `std.coff.OptionalHeader` with type `OptionalHeader.Magic`.
    magic: OptionalHeader.Magic,

    /// Field of `std.coff.OptionalHeader` with type `u8`.
    major_linker_version: u8,

    /// Field of `std.coff.OptionalHeader` with type `u8`.
    minor_linker_version: u8,

    /// Field of `std.coff.OptionalHeader` with type `u32`.
    size_of_code: u32,

    /// Field of `std.coff.OptionalHeader` with type `u32`.
    size_of_initialized_data: u32,

    /// Field of `std.coff.OptionalHeader` with type `u32`.
    size_of_uninitialized_data: u32,

    /// Field of `std.coff.OptionalHeader` with type `u32`.
    address_of_entry_point: u32,

    /// Field of `std.coff.OptionalHeader` with type `u32`.
    base_of_code: u32,

    /// The `std.coff.OptionalHeader.Magic` enum in `std.coff.OptionalHeader`.
    pub const Magic = enum {

      /// Use `.PE32` when a `std.coff.OptionalHeader.Magic` value is expected.
      PE32,
    };

    /// The `std.coff.OptionalHeader.PE32` struct in `std.coff.OptionalHeader`.
    pub const PE32 = struct {

      /// Field of `std.coff.OptionalHeader.PE32` with type `OptionalHeader`.
      standard: OptionalHeader,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u32`.
      base_of_data: u32,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u32`.
      image_base: u32,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u32`.
      section_alignment: u32,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u32`.
      file_alignment: u32,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u16`.
      major_operating_system_version: u16,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u16`.
      minor_operating_system_version: u16,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u16`.
      major_image_version: u16,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u16`.
      minor_image_version: u16,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u16`.
      major_subsystem_version: u16,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u16`.
      minor_subsystem_version: u16,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u32`.
      win32_version_value: u32,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u32`.
      size_of_image: u32,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u32`.
      size_of_headers: u32,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u32`.
      checksum: u32,

      /// Field of `std.coff.OptionalHeader.PE32` with type `Subsystem`.
      subsystem: Subsystem,

      /// Field of `std.coff.OptionalHeader.PE32` with type `DllFlags`.
      dll_flags: DllFlags,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u32`.
      size_of_stack_reserve: u32,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u32`.
      size_of_stack_commit: u32,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u32`.
      size_of_heap_reserve: u32,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u32`.
      size_of_heap_commit: u32,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u32`.
      loader_flags: u32,

      /// Field of `std.coff.OptionalHeader.PE32` with type `u32`.
      number_of_rva_and_sizes: u32,
    };
  };

  /// Use `std.coff.IMAGE_NUMBEROF_DIRECTORY_ENTRIES` from `std.coff`. Defined as `16`.
  pub const IMAGE_NUMBEROF_DIRECTORY_ENTRIES = 16;

  /// The `std.coff.ImageDataDirectory` struct in `std.coff`.
  pub const ImageDataDirectory = struct {

    /// Field of `std.coff.ImageDataDirectory` with type `u32`.
    virtual_address: u32,

    /// Field of `std.coff.ImageDataDirectory` with type `u32`.
    size: u32,
  };

  /// The `std.coff.BaseRelocationDirectoryEntry` struct in `std.coff`.
  pub const BaseRelocationDirectoryEntry = struct {

    /// The image base plus the page RVA is added to each offset to create the VA where the base relocation must be applied.
    page_rva: u32,

    /// The total number of bytes in the base relocation block, including the Page RVA and Block Size fields and the Type/Offset fields that follow.
    block_size: u32,
  };

  /// The `std.coff.BaseRelocation` struct in `std.coff`.
  pub const BaseRelocation = struct {

    /// Stored in the remaining 12 bits of the WORD, an offset from the starting address that was specified in the Page RVA field for the block.
    /// This offset specifies where the base relocation is to be applied.
    offset: u12,

    /// Stored in the high 4 bits of the WORD, a value that indicates the type of base relocation to be applied.
    type: BaseRelocationType,
  };

  /// The `std.coff.BaseRelocationType` enum in `std.coff`.
  pub const BaseRelocationType = enum {

    /// The base relocation is skipped. This type can be used to pad a block.
    ABSOLUTE,

    /// The base relocation adds the high 16 bits of the difference to the 16-bit field at offset. The 16-bit field represents the high value of a 32-bit word.
    HIGH,

    /// The base relocation adds the low 16 bits of the difference to the 16-bit field at offset. The 16-bit field represents the low half of a 32-bit word.
    LOW,

    /// The base relocation applies all 32 bits of the difference to the 32-bit field at offset.
    HIGHLOW,

    /// The base relocation adds the high 16 bits of the difference to the 16-bit field at offset.
    /// The 16-bit field represents the high value of a 32-bit word.
    /// The low 16 bits of the 32-bit value are stored in the 16-bit word that follows this base relocation.
    /// This means that this base relocation occupies two slots.
    HIGHADJ,

    /// When the machine type is MIPS, the base relocation applies to a MIPS jump instruction.
    MIPS_JMPADDR,

    /// Reserved, must be zero.
    RESERVED,

    /// This relocation is meaningful only when the machine type is Thumb.
    /// The base relocation applies the 32-bit address of a symbol to a consecutive MOVW/MOVT instruction pair.
    THUMB_MOV32,

    /// This relocation is only meaningful when the machine type is RISC-V.
    /// The base relocation applies to the low 12 bits of a 32-bit absolute address formed in RISC-V S-type instruction format.
    RISCV_LOW12S,

    /// The relocation is only meaningful when the machine type is MIPS.
    /// The base relocation applies to a MIPS16 jump instruction.
    MIPS_JMPADDR16,

    /// The base relocation applies the difference to the 64-bit field at offset.
    DIR64,
  };

  /// The `std.coff.DebugDirectoryEntry` struct in `std.coff`.
  pub const DebugDirectoryEntry = struct {

    /// Field of `std.coff.DebugDirectoryEntry` with type `u32`.
    characteristics: u32,

    /// Field of `std.coff.DebugDirectoryEntry` with type `u32`.
    time_date_stamp: u32,

    /// Field of `std.coff.DebugDirectoryEntry` with type `u16`.
    major_version: u16,

    /// Field of `std.coff.DebugDirectoryEntry` with type `u16`.
    minor_version: u16,

    /// Field of `std.coff.DebugDirectoryEntry` with type `DebugType`.
    type: DebugType,

    /// Field of `std.coff.DebugDirectoryEntry` with type `u32`.
    size_of_data: u32,

    /// Field of `std.coff.DebugDirectoryEntry` with type `u32`.
    address_of_raw_data: u32,

    /// Field of `std.coff.DebugDirectoryEntry` with type `u32`.
    pointer_to_raw_data: u32,
  };

  /// The `std.coff.DebugType` enum in `std.coff`.
  pub const DebugType = enum {

    /// Use `.UNKNOWN` when a `std.coff.DebugType` value is expected.
    UNKNOWN,

    /// Use `.COFF` when a `std.coff.DebugType` value is expected.
    COFF,

    /// Use `.CODEVIEW` when a `std.coff.DebugType` value is expected.
    CODEVIEW,

    /// Use `.FPO` when a `std.coff.DebugType` value is expected.
    FPO,

    /// Use `.MISC` when a `std.coff.DebugType` value is expected.
    MISC,

    /// Use `.EXCEPTION` when a `std.coff.DebugType` value is expected.
    EXCEPTION,

    /// Use `.FIXUP` when a `std.coff.DebugType` value is expected.
    FIXUP,

    /// Use `.OMAP_TO_SRC` when a `std.coff.DebugType` value is expected.
    OMAP_TO_SRC,

    /// Use `.OMAP_FROM_SRC` when a `std.coff.DebugType` value is expected.
    OMAP_FROM_SRC,

    /// Use `.BORLAND` when a `std.coff.DebugType` value is expected.
    BORLAND,

    /// Use `.RESERVED10` when a `std.coff.DebugType` value is expected.
    RESERVED10,

    /// Use `.VC_FEATURE` when a `std.coff.DebugType` value is expected.
    VC_FEATURE,

    /// Use `.POGO` when a `std.coff.DebugType` value is expected.
    POGO,

    /// Use `.ILTCG` when a `std.coff.DebugType` value is expected.
    ILTCG,

    /// Use `.MPX` when a `std.coff.DebugType` value is expected.
    MPX,

    /// Use `.REPRO` when a `std.coff.DebugType` value is expected.
    REPRO,

    /// Use `.EX_DLLCHARACTERISTICS` when a `std.coff.DebugType` value is expected.
    EX_DLLCHARACTERISTICS,
  };

  /// Call `std.coff.TlsDirectoryEntry(comptime magic: std.coff.OptionalHeader.Magic)`. The result type is `type`.
  pub fn TlsDirectoryEntry(comptime magic: std.coff.OptionalHeader.Magic) type { unreachable; }

  /// The `std.coff.ImportDirectoryEntry` struct in `std.coff`.
  pub const ImportDirectoryEntry = struct {

    /// The RVA of the import lookup table.
    /// This table contains a name or ordinal for each import.
    /// (The name "Characteristics" is used in Winnt.h, but no longer describes this field.)
    import_lookup_table_rva: u32,

    /// The stamp that is set to zero until the image is bound.
    /// After the image is bound, this field is set to the time/data stamp of the DLL.
    time_date_stamp: u32,

    /// The index of the first forwarder reference.
    forwarder_chain: u32,

    /// The address of an ASCII string that contains the name of the DLL.
    /// This address is relative to the image base.
    name_rva: u32,

    /// The RVA of the import address table.
    /// The contents of this table are identical to the contents of the import lookup table until the image is bound.
    import_address_table_rva: u32,
  };

  /// Call `std.coff.ImportLookupTableEntry(comptime magic: std.coff.OptionalHeader.Magic)`. The result type is `type`.
  pub fn ImportLookupTableEntry(comptime magic: std.coff.OptionalHeader.Magic) type { unreachable; }

  /// Every name ends with a NULL byte. IF the NULL byte does not fall on
  /// 2byte boundary, the entry structure is padded to ensure 2byte alignment.
  pub const ImportHintNameEntry = struct {

    /// An index into the export name pointer table.
    /// A match is attempted first with this value. If it fails, a binary search is performed on the DLL's export name pointer table.
    hint: u16,

    /// Pointer to NULL terminated ASCII name.
    /// Variable length...
    name: [1]u8,
  };

  /// The `std.coff.ExportDirectoryTable` struct in `std.coff`.
  pub const ExportDirectoryTable = struct {

    /// Reserved
    flags: u32,

    /// Creation time of this table
    time_date_stamp: u32,

    /// Field of `std.coff.ExportDirectoryTable` with type `u16`.
    major_version: u16,

    /// Field of `std.coff.ExportDirectoryTable` with type `u16`.
    minor_version: u16,

    /// The address of an ASCII string that contains the name of the DLL.
    /// This address is relative to the image base.
    name_rva: u32,

    /// The ordinal of the first export in this image
    ordinal_base: u32,

    /// Number of entries in the export address table
    number_of_entries: u32,

    /// Number of entries in the name pointer table and ordinal table
    number_of_names: u32,

    /// Field of `std.coff.ExportDirectoryTable` with type `u32`.
    export_address_table_rva: u32,

    /// Field of `std.coff.ExportDirectoryTable` with type `u32`.
    name_pointer_table_rva: u32,

    /// Field of `std.coff.ExportDirectoryTable` with type `u32`.
    ordinal_table_rva: u32,
  };

  /// The `std.coff.ExportAddressTableEntry` struct in `std.coff`.
  pub const ExportAddressTableEntry = struct {

    /// If this address is within the export section, then this is the address of the export
    /// Otherwise, this is the address of a string that specfies a symbol in another DLL:
    ///   <dll name>.<export name>
    ///   <dll name>.#<export ordinal>
    export_or_forwarder_rva: u32,
  };

  /// The `std.coff.ExportNamePointerTableEntry` struct in `std.coff`.
  pub const ExportNamePointerTableEntry = struct {

    /// Field of `std.coff.ExportNamePointerTableEntry` with type `u32`.
    name_rva: u32,
  };

  /// The `std.coff.ExportOrdinalTableEntry` struct in `std.coff`.
  pub const ExportOrdinalTableEntry = struct {

    /// Field of `std.coff.ExportOrdinalTableEntry` with type `u16`.
    unbiased_ordinal: u16,
  };

  /// The `std.coff.SectionHeader` struct in `std.coff`.
  pub const SectionHeader = struct {

    /// Field of `std.coff.SectionHeader` with type `[8]u8`.
    name: [8]u8,

    /// Field of `std.coff.SectionHeader` with type `u32`.
    virtual_size: u32,

    /// Field of `std.coff.SectionHeader` with type `u32`.
    virtual_address: u32,

    /// Field of `std.coff.SectionHeader` with type `u32`.
    size_of_raw_data: u32,

    /// Field of `std.coff.SectionHeader` with type `u32`.
    pointer_to_raw_data: u32,

    /// Field of `std.coff.SectionHeader` with type `u32`.
    pointer_to_relocations: u32,

    /// Field of `std.coff.SectionHeader` with type `u32`.
    pointer_to_linenumbers: u32,

    /// Field of `std.coff.SectionHeader` with type `u16`.
    number_of_relocations: u16,

    /// Field of `std.coff.SectionHeader` with type `u16`.
    number_of_linenumbers: u16,

    /// Field of `std.coff.SectionHeader` with type `SectionHeader.Flags`.
    flags: SectionHeader.Flags,

    /// Call `std.coff.SectionHeader.getName(self: *align(1) const SectionHeader)`. The result type is `?[]const u8`.
    pub fn getName(self: *align(1) const SectionHeader) ?[]const u8 { unreachable; }

    /// Call `std.coff.SectionHeader.getNameOffset(self: SectionHeader)`. The result type is `?u32`.
    pub fn getNameOffset(self: SectionHeader) ?u32 { unreachable; }

    /// Applicable only to section headers in COFF objects.
    pub fn getAlignment(self: SectionHeader) ?u16 { unreachable; }

    /// Call `std.coff.SectionHeader.setAlignment(self: *SectionHeader, new_alignment: u16)`. The result type is `void`.
    pub fn setAlignment(self: *SectionHeader, new_alignment: u16) void { unreachable; }

    /// Call `std.coff.SectionHeader.isCode(self: SectionHeader)`. The result type is `bool`.
    pub fn isCode(self: SectionHeader) bool { unreachable; }

    /// Call `std.coff.SectionHeader.isComdat(self: SectionHeader)`. The result type is `bool`.
    pub fn isComdat(self: SectionHeader) bool { unreachable; }

    /// The `std.coff.SectionHeader.Flags` struct in `std.coff.SectionHeader`.
    pub const Flags = struct {

      /// Field of `std.coff.SectionHeader.Flags` with type `bool`. Defaults to `false`.
      SCALE_INDEX: bool,

      /// Field of `std.coff.SectionHeader.Flags` with type `u2`. Defaults to `0`.
      unused1: u2,

      /// The section should not be padded to the next boundary.
      /// This flag is obsolete and is replaced by `.ALIGN = .@"1BYTES"`.
      /// This is valid only for object files.
      TYPE_NO_PAD: bool,

      /// Field of `std.coff.SectionHeader.Flags` with type `u1`. Defaults to `0`.
      unused4: u1,

      /// The section contains executable code.
      CNT_CODE: bool,

      /// The section contains initialized data.
      CNT_INITIALIZED_DATA: bool,

      /// The section contains uninitialized data.
      CNT_UNINITIALIZED_DATA: bool,

      /// Reserved for future use.
      LNK_OTHER: bool,

      /// The section contains comments or other information.
      /// The .drectve section has this type.
      /// This is valid for object files only.
      LNK_INFO: bool,

      /// Field of `std.coff.SectionHeader.Flags` with type `u1`. Defaults to `0`.
      unused10: u1,

      /// The section will not become part of the image.
      /// This is valid only for object files.
      LNK_REMOVE: bool,

      /// The section contains COMDAT data.
      /// For more information, see COMDAT Sections (Object Only).
      /// This is valid only for object files.
      LNK_COMDAT: bool,

      /// Field of `std.coff.SectionHeader.Flags` with type `u2`. Defaults to `0`.
      unused13: u2,

      /// Field of `std.coff.SectionHeader.Flags` with type `u1`. Defaults to `0`.
      unused15: u1,

      /// Reserved for future use.
      MEM_LOCKED: bool,

      /// Reserved for future use.
      MEM_PRELOAD: bool,

      /// Field of `std.coff.SectionHeader.Flags` with type `SectionHeader.Flags.Align`. Defaults to `.NONE`.
      ALIGN: SectionHeader.Flags.Align,

      /// The section contains extended relocations.
      LNK_NRELOC_OVFL: bool,

      /// The section can be discarded as needed.
      MEM_DISCARDABLE: bool,

      /// The section cannot be cached.
      MEM_NOT_CACHED: bool,

      /// The section is not pageable.
      MEM_NOT_PAGED: bool,

      /// The section can be shared in memory.
      MEM_SHARED: bool,

      /// The section can be executed as code.
      MEM_EXECUTE: bool,

      /// The section can be read.
      MEM_READ: bool,

      /// The section can be written to.
      MEM_WRITE: bool,

      /// The `std.coff.SectionHeader.Flags.Align` enum in `std.coff.SectionHeader.Flags`.
      pub const Align = enum {

        /// Use `.NONE` when a `std.coff.SectionHeader.Flags.Align` value is expected.
        NONE,

        /// Call `std.coff.SectionHeader.Flags.Align.toByteUnits(a: Align)`. The result type is `?u16`.
        pub fn toByteUnits(a: Align) ?u16 { unreachable; }

        /// Call `std.coff.SectionHeader.Flags.Align.fromByteUnits(n: u16)`. The result type is `Align`.
        pub fn fromByteUnits(n: u16) Align { unreachable; }

        /// Call `std.coff.SectionHeader.Flags.Align.alignment(a: Align)`. The result type is `?std.mem.Alignment`.
        pub fn alignment(a: Align) ?std.mem.Alignment { unreachable; }
      };
    };
  };

  /// The `std.coff.Symbol` struct in `std.coff`.
  pub const Symbol = struct {

    /// Field of `std.coff.Symbol` with type `[8]u8`.
    name: [8]u8,

    /// Field of `std.coff.Symbol` with type `u32`.
    value: u32,

    /// Field of `std.coff.Symbol` with type `SectionNumber`.
    section_number: SectionNumber,

    /// Field of `std.coff.Symbol` with type `SymType`.
    type: SymType,

    /// Field of `std.coff.Symbol` with type `StorageClass`.
    storage_class: StorageClass,

    /// Field of `std.coff.Symbol` with type `u8`.
    number_of_aux_symbols: u8,

    /// Call `std.coff.Symbol.sizeOf()`. The result type is `comptime_int`.
    pub fn sizeOf() comptime_int { unreachable; }

    /// Call `std.coff.Symbol.getName(self: *const Symbol)`. The result type is `?[]const u8`.
    pub fn getName(self: *const Symbol) ?[]const u8 { unreachable; }

    /// Call `std.coff.Symbol.getNameOffset(self: Symbol)`. The result type is `?u32`.
    pub fn getNameOffset(self: Symbol) ?u32 { unreachable; }
  };

  /// The `std.coff.SectionNumber` enum in `std.coff`.
  pub const SectionNumber = enum {

    /// The symbol record is not yet assigned a section.
    /// A value of zero indicates that a reference to an external symbol is defined elsewhere.
    /// A value of non-zero is a common symbol with a size that is specified by the value.
    UNDEFINED,

    /// The symbol has an absolute (non-relocatable) value and is not an address.
    ABSOLUTE,

    /// The symbol provides general type or debugging information but does not correspond to a section.
    /// Microsoft tools use this setting along with .file records (storage class FILE).
    DEBUG,
  };

  /// The `std.coff.SymType` struct in `std.coff`.
  pub const SymType = struct {

    /// Field of `std.coff.SymType` with type `ComplexType`.
    complex_type: ComplexType,

    /// Field of `std.coff.SymType` with type `BaseType`.
    base_type: BaseType,
  };

  /// The `std.coff.BaseType` enum in `std.coff`.
  pub const BaseType = enum {

    /// No type information or unknown base type. Microsoft tools use this setting
    NULL,

    /// No valid type; used with void pointers and functions
    VOID,

    /// A character (signed byte)
    CHAR,

    /// A 2-byte signed integer
    SHORT,

    /// A natural integer type (normally 4 bytes in Windows)
    INT,

    /// A 4-byte signed integer
    LONG,

    /// A 4-byte floating-point number
    FLOAT,

    /// An 8-byte floating-point number
    DOUBLE,

    /// A structure
    STRUCT,

    /// A union
    UNION,

    /// An enumerated type
    ENUM,

    /// A member of enumeration (a specified value)
    MOE,

    /// A byte; unsigned 1-byte integer
    BYTE,

    /// A word; unsigned 2-byte integer
    WORD,

    /// An unsigned integer of natural size (normally, 4 bytes)
    UINT,

    /// An unsigned 4-byte integer
    DWORD,
  };

  /// The `std.coff.ComplexType` enum in `std.coff`.
  pub const ComplexType = enum {

    /// No derived type; the symbol is a simple scalar variable.
    NULL,

    /// The symbol is a pointer to base type.
    POINTER,

    /// The symbol is a function that returns a base type.
    FUNCTION,

    /// The symbol is an array of base type.
    ARRAY,
  };

  /// The `std.coff.StorageClass` enum in `std.coff`.
  pub const StorageClass = enum {

    /// A special symbol that represents the end of function, for debugging purposes.
    END_OF_FUNCTION,

    /// No assigned storage class.
    NULL,

    /// The automatic (stack) variable. The Value field specifies the stack frame offset.
    AUTOMATIC,

    /// A value that Microsoft tools use for external symbols.
    /// The Value field indicates the size if the section number is IMAGE_SYM_UNDEFINED (0).
    /// If the section number is not zero, then the Value field specifies the offset within the section.
    EXTERNAL,

    /// The offset of the symbol within the section.
    /// If the Value field is zero, then the symbol represents a section name.
    STATIC,

    /// A register variable.
    /// The Value field specifies the register number.
    REGISTER,

    /// A symbol that is defined externally.
    EXTERNAL_DEF,

    /// A code label that is defined within the module.
    /// The Value field specifies the offset of the symbol within the section.
    LABEL,

    /// A reference to a code label that is not defined.
    UNDEFINED_LABEL,

    /// The structure member. The Value field specifies the n th member.
    MEMBER_OF_STRUCT,

    /// A formal argument (parameter) of a function. The Value field specifies the n th argument.
    ARGUMENT,

    /// The structure tag-name entry.
    STRUCT_TAG,

    /// A union member. The Value field specifies the n th member.
    MEMBER_OF_UNION,

    /// The Union tag-name entry.
    UNION_TAG,

    /// A Typedef entry.
    TYPE_DEFINITION,

    /// A static data declaration.
    UNDEFINED_STATIC,

    /// An enumerated type tagname entry.
    ENUM_TAG,

    /// A member of an enumeration. The Value field specifies the n th member.
    MEMBER_OF_ENUM,

    /// A register parameter.
    REGISTER_PARAM,

    /// A bit-field reference. The Value field specifies the n th bit in the bit field.
    BIT_FIELD,

    /// A .bb (beginning of block) or .eb (end of block) record.
    /// The Value field is the relocatable address of the code location.
    BLOCK,

    /// A value that Microsoft tools use for symbol records that define the extent of a function: begin function (.bf ), end function ( .ef ), and lines in function ( .lf ).
    /// For .lf records, the Value field gives the number of source lines in the function.
    /// For .ef records, the Value field gives the size of the function code.
    FUNCTION,

    /// An end-of-structure entry.
    END_OF_STRUCT,

    /// A value that Microsoft tools, as well as traditional COFF format, use for the source-file symbol record.
    /// The symbol is followed by auxiliary records that name the file.
    FILE,

    /// A definition of a section (Microsoft tools use STATIC storage class instead).
    SECTION,

    /// A weak external. For more information, see Auxiliary Format 3: Weak Externals.
    WEAK_EXTERNAL,

    /// A CLR token symbol. The name is an ASCII string that consists of the hexadecimal value of the token.
    /// For more information, see CLR Token Definition (Object Only).
    CLR_TOKEN,
  };

  /// The `std.coff.FunctionDefinition` struct in `std.coff`.
  pub const FunctionDefinition = struct {

    /// The symbol-table index of the corresponding .bf (begin function) symbol record.
    tag_index: u32,

    /// The size of the executable code for the function itself.
    /// If the function is in its own section, the SizeOfRawData in the section header is greater or equal to this field,
    /// depending on alignment considerations.
    total_size: u32,

    /// The file offset of the first COFF line-number entry for the function, or zero if none exists.
    pointer_to_linenumber: u32,

    /// The symbol-table index of the record for the next function.
    /// If the function is the last in the symbol table, this field is set to zero.
    pointer_to_next_function: u32,

    /// Field of `std.coff.FunctionDefinition` with type `[2]u8`.
    unused: [2]u8,
  };

  /// The `std.coff.SectionDefinition` struct in `std.coff`.
  pub const SectionDefinition = struct {

    /// The size of section data; the same as SizeOfRawData in the section header.
    length: u32,

    /// The number of relocation entries for the section.
    number_of_relocations: u16,

    /// The number of line-number entries for the section.
    number_of_linenumbers: u16,

    /// The checksum for communal data. It is applicable if the IMAGE_SCN_LNK_COMDAT flag is set in the section header.
    checksum: u32,

    /// One-based index into the section table for the associated section. This is used when the COMDAT selection setting is 5.
    number: u16,

    /// The COMDAT selection number. This is applicable if the section is a COMDAT section.
    selection: ComdatSelection,

    /// Field of `std.coff.SectionDefinition` with type `[3]u8`.
    unused: [3]u8,
  };

  /// The `std.coff.FileDefinition` struct in `std.coff`.
  pub const FileDefinition = struct {

    /// An ANSI string that gives the name of the source file.
    /// This is padded with nulls if it is less than the maximum length.
    file_name: [18]u8,

    /// Call `std.coff.FileDefinition.getFileName(self: *const FileDefinition)`. The result type is `[]const u8`.
    pub fn getFileName(self: *const FileDefinition) []const u8 { unreachable; }
  };

  /// The `std.coff.WeakExternalDefinition` struct in `std.coff`.
  pub const WeakExternalDefinition = struct {

    /// The symbol-table index of sym2, the symbol to be linked if sym1 is not found.
    tag_index: u32,

    /// A value of IMAGE_WEAK_EXTERN_SEARCH_NOLIBRARY indicates that no library search for sym1 should be performed.
    /// A value of IMAGE_WEAK_EXTERN_SEARCH_LIBRARY indicates that a library search for sym1 should be performed.
    /// A value of IMAGE_WEAK_EXTERN_SEARCH_ALIAS indicates that sym1 is an alias for sym2.
    flag: WeakExternalFlag,

    /// Field of `std.coff.WeakExternalDefinition` with type `[10]u8`.
    unused: [10]u8,

    /// Call `std.coff.WeakExternalDefinition.sizeOf()`. The result type is `comptime_int`.
    pub fn sizeOf() comptime_int { unreachable; }
  };

  /// The `std.coff.WeakExternalFlag` enum in `std.coff`.
  pub const WeakExternalFlag = enum {

    /// Use `.SEARCH_NOLIBRARY` when a `std.coff.WeakExternalFlag` value is expected.
    SEARCH_NOLIBRARY,

    /// Use `.SEARCH_LIBRARY` when a `std.coff.WeakExternalFlag` value is expected.
    SEARCH_LIBRARY,

    /// Use `.SEARCH_ALIAS` when a `std.coff.WeakExternalFlag` value is expected.
    SEARCH_ALIAS,

    /// Use `.ANTI_DEPENDENCY` when a `std.coff.WeakExternalFlag` value is expected.
    ANTI_DEPENDENCY,
  };

  /// The `std.coff.ComdatSelection` enum in `std.coff`.
  pub const ComdatSelection = enum {

    /// Not a COMDAT section.
    NONE,

    /// If this symbol is already defined, the linker issues a "multiply defined symbol" error.
    NODUPLICATES,

    /// Any section that defines the same COMDAT symbol can be linked; the rest are removed.
    ANY,

    /// The linker chooses an arbitrary section among the definitions for this symbol.
    /// If all definitions are not the same size, a "multiply defined symbol" error is issued.
    SAME_SIZE,

    /// The linker chooses an arbitrary section among the definitions for this symbol.
    /// If all definitions do not match exactly, a "multiply defined symbol" error is issued.
    EXACT_MATCH,

    /// The section is linked if a certain other COMDAT section is linked.
    /// This other section is indicated by the Number field of the auxiliary symbol record for the section definition.
    /// This setting is useful for definitions that have components in multiple sections
    /// (for example, code in one and data in another), but where all must be linked or discarded as a set.
    /// The other section this section is associated with must be a COMDAT section, which can be another
    /// associative COMDAT section. An associative COMDAT section's section association chain can't form a loop.
    /// The section association chain must eventually come to a COMDAT section that doesn't have IMAGE_COMDAT_SELECT_ASSOCIATIVE set.
    ASSOCIATIVE,

    /// The linker chooses the largest definition from among all of the definitions for this symbol.
    /// If multiple definitions have this size, the choice between them is arbitrary.
    LARGEST,
  };

  /// The `std.coff.DebugInfoDefinition` struct in `std.coff`.
  pub const DebugInfoDefinition = struct {

    /// Field of `std.coff.DebugInfoDefinition` with type `[4]u8`.
    unused_1: [4]u8,

    /// The actual ordinal line number (1, 2, 3, and so on) within the source file, corresponding to the .bf or .ef record.
    linenumber: u16,

    /// Field of `std.coff.DebugInfoDefinition` with type `[6]u8`.
    unused_2: [6]u8,

    /// The symbol-table index of the next .bf symbol record.
    /// If the function is the last in the symbol table, this field is set to zero.
    /// It is not used for .ef records.
    pointer_to_next_function: u32,

    /// Field of `std.coff.DebugInfoDefinition` with type `[2]u8`.
    unused_3: [2]u8,
  };

  /// Use `std.coff.Error` from `std.coff`. See `coff.zig` for the target-specific definition.
  pub const Error = undefined;

  /// The `std.coff.Coff` struct in `std.coff`.
  pub const Coff = struct {

    /// Field of `std.coff.Coff` with type `[]const u8`.
    data: []const u8,

    /// Field of `std.coff.Coff` with type `bool`.
    is_loaded: bool,

    /// Field of `std.coff.Coff` with type `bool`.
    is_image: bool,

    /// Field of `std.coff.Coff` with type `usize`.
    coff_header_offset: usize,

    /// Field of `std.coff.Coff` with type `[16]u8`. Defaults to `undefined`.
    guid: [16]u8,

    /// Field of `std.coff.Coff` with type `u32`. Defaults to `undefined`.
    age: u32,

    /// Call `std.coff.Coff.init(data: []const u8, is_loaded: bool)`. The result type is `error{ EndOfStream, MissingPEHeader }!Coff`.
    pub fn init(data: []const u8, is_loaded: bool) error{ EndOfStream, MissingPEHeader }!Coff { unreachable; }

    /// Call `std.coff.Coff.getPdbPath(self: *Coff)`. The result type is `!?[]const u8`.
    pub fn getPdbPath(self: *Coff) !?[]const u8 { unreachable; }

    /// Call `std.coff.Coff.getHeader(self: Coff)`. The result type is `Header`.
    pub fn getHeader(self: Coff) Header { unreachable; }

    /// Call `std.coff.Coff.getOptionalHeader(self: Coff)`. The result type is `OptionalHeader`.
    pub fn getOptionalHeader(self: Coff) OptionalHeader { unreachable; }

    /// Call `std.coff.Coff.getOptionalHeader32(self: Coff)`. The result type is `OptionalHeader.PE32`.
    pub fn getOptionalHeader32(self: Coff) OptionalHeader.PE32 { unreachable; }

    /// Call `std.coff.Coff.getOptionalHeader64(self: Coff)`. The result type is `OptionalHeader.@"PE32+"`.
    pub fn getOptionalHeader64(self: Coff) OptionalHeader.@"PE32+" { unreachable; }

    /// Call `std.coff.Coff.getImageBase(self: Coff)`. The result type is `u64`.
    pub fn getImageBase(self: Coff) u64 { unreachable; }

    /// Call `std.coff.Coff.getNumberOfDataDirectories(self: Coff)`. The result type is `u32`.
    pub fn getNumberOfDataDirectories(self: Coff) u32 { unreachable; }

    /// Call `std.coff.Coff.getDataDirectories(self: *const Coff)`. The result type is `[]align(1) const ImageDataDirectory`.
    pub fn getDataDirectories(self: *const Coff) []align(1) const ImageDataDirectory { unreachable; }

    /// Call `std.coff.Coff.getSymtab(self: *const Coff)`. The result type is `?Symtab`.
    pub fn getSymtab(self: *const Coff) ?Symtab { unreachable; }

    /// Call `std.coff.Coff.getStrtab(self: *const Coff)`. The result type is `error{InvalidStrtabSize}!?Strtab`.
    pub fn getStrtab(self: *const Coff) error{InvalidStrtabSize}!?Strtab { unreachable; }

    /// Call `std.coff.Coff.strtabRequired(self: *const Coff)`. The result type is `bool`.
    pub fn strtabRequired(self: *const Coff) bool { unreachable; }

    /// Call `std.coff.Coff.getSectionHeaders(self: *const Coff)`. The result type is `[]align(1) const SectionHeader`.
    pub fn getSectionHeaders(self: *const Coff) []align(1) const SectionHeader { unreachable; }

    /// Call `std.coff.Coff.getSectionHeadersAlloc(self: *const Coff, allocator: mem.Allocator)`. The result type is `![]SectionHeader`.
    pub fn getSectionHeadersAlloc(self: *const Coff, allocator: mem.Allocator) ![]SectionHeader { unreachable; }

    /// Call `std.coff.Coff.getSectionName(self: *const Coff, sect_hdr: *align(1) const SectionHeader)`. The result type is `error{InvalidStrtabSize}![]const u8`.
    pub fn getSectionName(self: *const Coff, sect_hdr: *align(1) const SectionHeader) error{InvalidStrtabSize}![]const u8 { unreachable; }

    /// Call `std.coff.Coff.getSectionByName(self: *const Coff, comptime name: []const u8)`. The result type is `?*align(1) const SectionHeader`.
    pub fn getSectionByName(self: *const Coff, comptime name: []const u8) ?*align(1) const SectionHeader { unreachable; }

    /// Call `std.coff.Coff.getSectionData(self: *const Coff, sec: *align(1) const SectionHeader)`. The result type is `[]const u8`.
    pub fn getSectionData(self: *const Coff, sec: *align(1) const SectionHeader) []const u8 { unreachable; }

    /// Call `std.coff.Coff.getSectionDataAlloc(self: *const Coff, sec: *align(1) const SectionHeader, allocator: mem.Allocator)`. The result type is `![]u8`.
    pub fn getSectionDataAlloc(self: *const Coff, sec: *align(1) const SectionHeader, allocator: mem.Allocator) ![]u8 { unreachable; }
  };

  /// The `std.coff.Symtab` struct in `std.coff`.
  pub const Symtab = struct {

    /// Field of `std.coff.Symtab` with type `[]const u8`.
    buffer: []const u8,

    /// Call `std.coff.Symtab.len(self: Symtab)`. The result type is `usize`.
    pub fn len(self: Symtab) usize { unreachable; }

    /// The `std.coff.Symtab.Tag` enum in `std.coff.Symtab`.
    pub const Tag = enum {

      /// Use `.symbol` when a `std.coff.Symtab.Tag` value is expected.
      symbol,

      /// Use `.debug_info` when a `std.coff.Symtab.Tag` value is expected.
      debug_info,

      /// Use `.func_def` when a `std.coff.Symtab.Tag` value is expected.
      func_def,

      /// Use `.weak_ext` when a `std.coff.Symtab.Tag` value is expected.
      weak_ext,

      /// Use `.file_def` when a `std.coff.Symtab.Tag` value is expected.
      file_def,

      /// Use `.sect_def` when a `std.coff.Symtab.Tag` value is expected.
      sect_def,
    };

    /// The `std.coff.Symtab.Record` union in `std.coff.Symtab`.
    pub const Record = union {

      /// Use `.symbol` when a `std.coff.Symtab.Record` value is expected.
      symbol,

      /// Use `.debug_info` when a `std.coff.Symtab.Record` value is expected.
      debug_info,

      /// Use `.func_def` when a `std.coff.Symtab.Record` value is expected.
      func_def,

      /// Use `.weak_ext` when a `std.coff.Symtab.Record` value is expected.
      weak_ext,

      /// Use `.file_def` when a `std.coff.Symtab.Record` value is expected.
      file_def,

      /// Use `.sect_def` when a `std.coff.Symtab.Record` value is expected.
      sect_def,
    };

    /// Lives as long as Symtab instance.
    pub fn at(self: Symtab, index: usize, tag: Tag) Record { unreachable; }

    /// The `std.coff.Symtab.Slice` struct in `std.coff.Symtab`.
    pub const Slice = struct {

      /// Field of `std.coff.Symtab.Slice` with type `[]const u8`.
      buffer: []const u8,

      /// Field of `std.coff.Symtab.Slice` with type `usize`.
      num: usize,

      /// Field of `std.coff.Symtab.Slice` with type `usize`. Defaults to `0`.
      count: usize,

      /// Lives as long as Symtab instance.
      pub fn next(self: *Slice) ?Symbol { unreachable; }
    };

    /// Call `std.coff.Symtab.slice(self: Symtab, start: usize, end: ?usize)`. The result type is `Slice`.
    pub fn slice(self: Symtab, start: usize, end: ?usize) Slice { unreachable; }
  };

  /// The `std.coff.Strtab` struct in `std.coff`.
  pub const Strtab = struct {

    /// Field of `std.coff.Strtab` with type `[]const u8`.
    buffer: []const u8,

    /// Call `std.coff.Strtab.get(self: Strtab, off: u32)`. The result type is `[]const u8`.
    pub fn get(self: Strtab, off: u32) []const u8 { unreachable; }
  };

  /// The `std.coff.ImportHeader` struct in `std.coff`.
  pub const ImportHeader = struct {

    /// Must be IMAGE_FILE_MACHINE_UNKNOWN
    sig1: IMAGE.FILE.MACHINE,

    /// Must be 0xFFFF
    sig2: u16,

    /// Field of `std.coff.ImportHeader` with type `u16`.
    version: u16,

    /// Field of `std.coff.ImportHeader` with type `IMAGE.FILE.MACHINE`.
    machine: IMAGE.FILE.MACHINE,

    /// Field of `std.coff.ImportHeader` with type `u32`.
    time_date_stamp: u32,

    /// Field of `std.coff.ImportHeader` with type `u32`.
    size_of_data: u32,

    /// Field of `std.coff.ImportHeader` with type `u16`.
    hint: u16,
  };

  /// The `std.coff.ImportType` enum in `std.coff`.
  pub const ImportType = enum {

    /// Executable code.
    CODE,

    /// Data.
    DATA,

    /// Specified as CONST in .def file.
    CONST,
  };

  /// The `std.coff.ImportNameType` enum in `std.coff`.
  pub const ImportNameType = enum {

    /// The import is by ordinal. This indicates that the value in the Ordinal/Hint
    /// field of the import header is the import's ordinal. If this constant is not
    /// specified, then the Ordinal/Hint field should always be interpreted as the import's hint.
    ORDINAL,

    /// The import name is identical to the public symbol name.
    NAME,

    /// The import name is the public symbol name, but skipping the leading ?, @, or optionally _.
    NAME_NOPREFIX,

    /// The import name is the public symbol name, but skipping the leading ?, @, or optionally _,
    /// and truncating at the first @.
    NAME_UNDECORATE,

    /// https://github.com/llvm/llvm-project/pull/83211
    NAME_EXPORTAS,
  };

  /// The `std.coff.Relocation` struct in `std.coff`.
  pub const Relocation = struct {

    /// Field of `std.coff.Relocation` with type `u32`.
    virtual_address: u32,

    /// Field of `std.coff.Relocation` with type `u32`.
    symbol_table_index: u32,

    /// Field of `std.coff.Relocation` with type `u16`.
    type: u16,

    /// Call `std.coff.Relocation.sizeOf()`. The result type is `comptime_int`.
    pub fn sizeOf() comptime_int { unreachable; }
  };

  /// The `std.coff.IMAGE` struct in `std.coff`.
  pub const IMAGE = struct {

    /// The `std.coff.IMAGE.DIRECTORY_ENTRY` enum in `std.coff.IMAGE`.
    pub const DIRECTORY_ENTRY = enum {

      /// Export Directory
      EXPORT,

      /// Import Directory
      IMPORT,

      /// Resource Directory
      RESOURCE,

      /// Exception Directory
      EXCEPTION,

      /// Security Directory
      SECURITY,

      /// Base Relocation Table
      BASERELOC,

      /// Debug Directory
      DEBUG,

      /// Architecture Specific Data
      ARCHITECTURE,

      /// RVA of GP
      GLOBALPTR,

      /// TLS Directory
      TLS,

      /// Load Configuration Directory
      LOAD_CONFIG,

      /// Bound Import Directory in headers
      BOUND_IMPORT,

      /// Import Address Table
      IAT,

      /// Delay Load Import Descriptors
      DELAY_IMPORT,

      /// COM Runtime descriptor
      COM_DESCRIPTOR,

      /// must be zero
      RESERVED,

      /// Use `std.coff.IMAGE.DIRECTORY_ENTRY.len` from `std.coff.IMAGE.DIRECTORY_ENTRY`. Defined as `@typeInfo(IMAGE.DIRECTORY_ENTRY).@"enum".field_names.len`.
      pub const len = @typeInfo(IMAGE.DIRECTORY_ENTRY).@"enum".field_names.len;
    };

    /// The `std.coff.IMAGE.FILE` struct in `std.coff.IMAGE`.
    pub const FILE = struct {

      /// Machine Types
      /// The Machine field has one of the following values, which specify the CPU type.
      /// An image file can be run only on the specified machine or on a system that emulates the specified machine.
      pub const MACHINE = enum {

        /// The content of this field is assumed to be applicable to any machine type
        UNKNOWN,

        /// Alpha AXP, 32-bit address space
        ALPHA,

        /// Alpha 64, 64-bit address space
        ALPHA64,

        /// Matsushita AM33
        AM33,

        /// x64
        AMD64,

        /// ARM little endian
        ARM,

        /// ARM64 little endian
        ARM64,

        /// ABI that enables interoperability between native ARM64 and emulated x64 code.
        ARM64EC,

        /// Binary format that allows both native ARM64 and ARM64EC code to coexist in the same file.
        ARM64X,

        /// ARM Thumb-2 little endian
        ARMNT,

        /// EFI byte code
        EBC,

        /// Intel 386 or later processors and compatible processors
        I386,

        /// Intel Itanium processor family
        IA64,

        /// LoongArch 32-bit processor family
        LOONGARCH32,

        /// LoongArch 64-bit processor family
        LOONGARCH64,

        /// Mitsubishi M32R little endian
        M32R,

        /// MIPS16
        MIPS16,

        /// MIPS with FPU
        MIPSFPU,

        /// MIPS16 with FPU
        MIPSFPU16,

        /// Power PC little endian
        POWERPC,

        /// Power PC with floating point support
        POWERPCFP,

        /// MIPS I compatible 32-bit big endian
        R3000BE,

        /// MIPS I compatible 32-bit little endian
        R3000,

        /// MIPS III compatible 64-bit little endian
        R4000,

        /// MIPS IV compatible 64-bit little endian
        R10000,

        /// RISC-V 32-bit address space
        RISCV32,

        /// RISC-V 64-bit address space
        RISCV64,

        /// RISC-V 128-bit address space
        RISCV128,

        /// Hitachi SH3
        SH3,

        /// Hitachi SH3 DSP
        SH3DSP,

        /// Hitachi SH4
        SH4,

        /// Hitachi SH5
        SH5,

        /// Thumb
        THUMB,

        /// MIPS little-endian WCE v2
        WCEMIPSV2,

        /// AXP 64 (Same as Alpha 64)
        pub const AXP64: IMAGE.FILE.MACHINE = .ALPHA64;

        /// Call `std.coff.IMAGE.FILE.MACHINE.RelocationType(comptime machine: IMAGE.FILE.MACHINE)`. The result type is `type`.
        pub fn RelocationType(comptime machine: IMAGE.FILE.MACHINE) type { unreachable; }
      };
    };

    /// The `std.coff.IMAGE.REL` struct in `std.coff.IMAGE`.
    pub const REL = struct {

      /// x64 Processors
      /// The following relocation type indicators are defined for x64 and compatible processors.
      pub const AMD64 = enum {

        /// The relocation is ignored.
        ABSOLUTE,

        /// The 64-bit VA of the relocation target.
        ADDR64,

        /// The 32-bit VA of the relocation target.
        ADDR32,

        /// The 32-bit address without an image base (RVA).
        ADDR32NB,

        /// The 32-bit relative address from the byte following the relocation.
        REL32,

        /// The 32-bit address relative to byte distance 1 from the relocation.
        REL32_1,

        /// The 32-bit address relative to byte distance 2 from the relocation.
        REL32_2,

        /// The 32-bit address relative to byte distance 3 from the relocation.
        REL32_3,

        /// The 32-bit address relative to byte distance 4 from the relocation.
        REL32_4,

        /// The 32-bit address relative to byte distance 5 from the relocation.
        REL32_5,

        /// The 16-bit section index of the section that contains the target.
        /// This is used to support debugging information.
        SECTION,

        /// The 32-bit offset of the target from the beginning of its section.
        /// This is used to support debugging information and static thread local storage.
        SECREL,

        /// A 7-bit unsigned offset from the base of the section that contains the target.
        SECREL7,

        /// CLR tokens.
        TOKEN,

        /// A 32-bit signed span-dependent value emitted into the object.
        SREL32,

        /// A pair that must immediately follow every span-dependent value.
        PAIR,

        /// A 32-bit signed span-dependent value that is applied at link time.
        SSPAN32,
      };

      /// ARM Processors
      /// The following relocation type indicators are defined for ARM processors.
      pub const ARM = enum {

        /// The relocation is ignored.
        ABSOLUTE,

        /// The 32-bit VA of the target.
        ADDR32,

        /// The 32-bit RVA of the target.
        ADDR32NB,

        /// The 24-bit relative displacement to the target.
        BRANCH24,

        /// The reference to a subroutine call.
        /// The reference consists of two 16-bit instructions with 11-bit offsets.
        BRANCH11,

        /// The 32-bit relative address from the byte following the relocation.
        REL32,

        /// The 16-bit section index of the section that contains the target.
        /// This is used to support debugging information.
        SECTION,

        /// The 32-bit offset of the target from the beginning of its section.
        /// This is used to support debugging information and static thread local storage.
        SECREL,

        /// The 32-bit VA of the target.
        /// This relocation is applied using a MOVW instruction for the low 16 bits followed by a MOVT for the high 16 bits.
        MOV32,

        /// The 32-bit VA of the target.
        /// This relocation is applied using a MOVW instruction for the low 16 bits followed by a MOVT for the high 16 bits.
        THUMB_MOV32,

        /// The instruction is fixed up with the 21-bit relative displacement to the 2-byte aligned target.
        /// The least significant bit of the displacement is always zero and is not stored.
        /// This relocation corresponds to a Thumb-2 32-bit conditional B instruction.
        THUMB_BRANCH20,

        /// Use `.Unused` when a `std.coff.IMAGE.REL.ARM` value is expected.
        Unused,

        /// The instruction is fixed up with the 25-bit relative displacement to the 2-byte aligned target.
        /// The least significant bit of the displacement is zero and is not stored.This relocation corresponds to a Thumb-2 B instruction.
        THUMB_BRANCH24,

        /// The instruction is fixed up with the 25-bit relative displacement to the 4-byte aligned target.
        /// The low 2 bits of the displacement are zero and are not stored.
        /// This relocation corresponds to a Thumb-2 BLX instruction.
        THUMB_BLX23,

        /// The relocation is valid only when it immediately follows a ARM_REFHI or THUMB_REFHI.
        /// Its SymbolTableIndex contains a displacement and not an index into the symbol table.
        PAIR,
      };

      /// ARM64 Processors
      /// The following relocation type indicators are defined for ARM64 processors.
      pub const ARM64 = enum {

        /// The relocation is ignored.
        ABSOLUTE,

        /// The 32-bit VA of the target.
        ADDR32,

        /// The 32-bit RVA of the target.
        ADDR32NB,

        /// The 26-bit relative displacement to the target, for B and BL instructions.
        BRANCH26,

        /// The page base of the target, for ADRP instruction.
        PAGEBASE_REL21,

        /// The 12-bit relative displacement to the target, for instruction ADR
        REL21,

        /// The 12-bit page offset of the target, for instructions ADD/ADDS (immediate) with zero shift.
        PAGEOFFSET_12A,

        /// The 12-bit page offset of the target, for instruction LDR (indexed, unsigned immediate).
        PAGEOFFSET_12L,

        /// The 32-bit offset of the target from the beginning of its section.
        /// This is used to support debugging information and static thread local storage.
        SECREL,

        /// Bit 0:11 of section offset of the target, for instructions ADD/ADDS (immediate) with zero shift.
        SECREL_LOW12A,

        /// Bit 12:23 of section offset of the target, for instructions ADD/ADDS (immediate) with zero shift.
        SECREL_HIGH12A,

        /// Bit 0:11 of section offset of the target, for instruction LDR (indexed, unsigned immediate).
        SECREL_LOW12L,

        /// CLR token.
        TOKEN,

        /// The 16-bit section index of the section that contains the target.
        /// This is used to support debugging information.
        SECTION,

        /// The 64-bit VA of the relocation target.
        ADDR64,

        /// The 19-bit offset to the relocation target, for conditional B instruction.
        BRANCH19,

        /// The 14-bit offset to the relocation target, for instructions TBZ and TBNZ.
        BRANCH14,

        /// The 32-bit relative address from the byte following the relocation.
        REL32,
      };

      /// Hitachi SuperH Processors
      /// The following relocation type indicators are defined for SH3 and SH4 processors.
      /// SH5-specific relocations are noted as SHM (SH Media).
      pub const SH = enum {

        /// The offset from the current instruction in longwords.
        /// If the NOMODE bit is not set, insert the inverse of the low bit at bit 32 to select PTA or PTB.
        M_PCRELPT,

        /// The low 16 bits of the 32-bit address.
        M_REFLO,

        /// The high 16 bits of the 32-bit address.
        M_REFHALF,

        /// The low 16 bits of the relative address.
        M_RELLO,

        /// The high 16 bits of the relative address.
        M_RELHALF,

        /// The relocation is valid only when it immediately follows a REFHALF, RELHALF, or RELLO relocation.
        /// The SymbolTableIndex field of the relocation contains a displacement and not an index into the symbol table.
        M_PAIR,

        /// The relocation ignores section mode.
        M_NOMODE,
      };

      /// IBM PowerPC Processors
      /// The following relocation type indicators are defined for PowerPC processors.
      pub const PPC = enum {

        /// The relocation is ignored.
        ABSOLUTE,

        /// The 64-bit VA of the target.
        ADDR64,

        /// The 32-bit VA of the target.
        ADDR32,

        /// The low 24 bits of the VA of the target.
        /// This is valid only when the target symbol is absolute and can be sign-extended to its original value.
        ADDR24,

        /// The low 16 bits of the target's VA.
        ADDR16,

        /// The low 14 bits of the target's VA.
        /// This is valid only when the target symbol is absolute and can be sign-extended to its original value.
        ADDR14,

        /// A 24-bit PC-relative offset to the symbol's location.
        REL24,

        /// A 14-bit PC-relative offset to the symbol's location.
        REL14,

        /// The 32-bit RVA of the target.
        ADDR32NB,

        /// The 32-bit offset of the target from the beginning of its section.
        /// This is used to support debugging information and static thread local storage.
        SECREL,

        /// The 16-bit section index of the section that contains the target.
        /// This is used to support debugging information.
        SECTION,

        /// The 16-bit offset of the target from the beginning of its section.
        /// This is used to support debugging information and static thread local storage.
        SECREL16,

        /// The high 16 bits of the target's 32-bit VA.
        /// This is used for the first instruction in a two-instruction sequence that loads a full address.
        /// This relocation must be immediately followed by a PAIR relocation whose SymbolTableIndex contains a signed 16-bit displacement that is added to the upper 16 bits that was taken from the location that is being relocated.
        REFHI,

        /// The low 16 bits of the target's VA.
        REFLO,

        /// A relocation that is valid only when it immediately follows a REFHI or SECRELHI relocation.
        /// Its SymbolTableIndex contains a displacement and not an index into the symbol table.
        PAIR,

        /// The low 16 bits of the 32-bit offset of the target from the beginning of its section.
        SECRELLO,

        /// The 16-bit signed displacement of the target relative to the GP register.
        GPREL,

        /// The CLR token.
        TOKEN,
      };

      /// Intel 386 Processors
      /// The following relocation type indicators are defined for Intel 386 and compatible processors.
      pub const I386 = enum {

        /// The relocation is ignored.
        ABSOLUTE,

        /// Not supported.
        DIR16,

        /// Not supported.
        REL16,

        /// The target's 32-bit VA.
        DIR32,

        /// The target's 32-bit RVA.
        DIR32NB,

        /// Not supported.
        SEG12,

        /// The 16-bit section index of the section that contains the target.
        /// This is used to support debugging information.
        SECTION,

        /// The 32-bit offset of the target from the beginning of its section.
        /// This is used to support debugging information and static thread local storage.
        SECREL,

        /// The CLR token.
        TOKEN,

        /// A 7-bit offset from the base of the section that contains the target.
        SECREL7,

        /// The 32-bit relative displacement to the target.
        /// This supports the x86 relative branch and call instructions.
        REL32,
      };

      /// Intel Itanium Processor Family (IPF)
      /// The following relocation type indicators are defined for the Intel Itanium processor family and compatible processors.
      /// Note that relocations on instructions use the bundle's offset and slot number for the relocation offset.
      pub const IA64 = enum {

        /// The relocation is ignored.
        ABSOLUTE,

        /// The instruction relocation can be followed by an ADDEND relocation whose value is added to the target address before it is inserted into the specified slot in the IMM14 bundle.
        /// The relocation target must be absolute or the image must be fixed.
        IMM14,

        /// The instruction relocation can be followed by an ADDEND relocation whose value is added to the target address before it is inserted into the specified slot in the IMM22 bundle.
        /// The relocation target must be absolute or the image must be fixed.
        IMM22,

        /// The slot number of this relocation must be one (1).
        /// The relocation can be followed by an ADDEND relocation whose value is added to the target address before it is stored in all three slots of the IMM64 bundle.
        IMM64,

        /// The target's 32-bit VA.
        /// This is supported only for /LARGEADDRESSAWARE:NO images.
        DIR32,

        /// The target's 64-bit VA.
        DIR64,

        /// The instruction is fixed up with the 25-bit relative displacement to the 16-bit aligned target.
        /// The low 4 bits of the displacement are zero and are not stored.
        PCREL21B,

        /// The instruction is fixed up with the 25-bit relative displacement to the 16-bit aligned target.
        /// The low 4 bits of the displacement, which are zero, are not stored.
        PCREL21M,

        /// The LSBs of this relocation's offset must contain the slot number whereas the rest is the bundle address.
        /// The bundle is fixed up with the 25-bit relative displacement to the 16-bit aligned target.
        /// The low 4 bits of the displacement are zero and are not stored.
        PCREL21F,

        /// The instruction relocation can be followed by an ADDEND relocation whose value is added to the target address and then a 22-bit GP-relative offset that is calculated and applied to the GPREL22 bundle.
        GPREL22,

        /// The instruction is fixed up with the 22-bit GP-relative offset to the target symbol's literal table entry.
        /// The linker creates this literal table entry based on this relocation and the ADDEND relocation that might follow.
        LTOFF22,

        /// The 16-bit section index of the section contains the target.
        /// This is used to support debugging information.
        SECTION,

        /// The instruction is fixed up with the 22-bit offset of the target from the beginning of its section.
        /// This relocation can be followed immediately by an ADDEND relocation, whose Value field contains the 32-bit unsigned offset of the target from the beginning of the section.
        SECREL22,

        /// The slot number for this relocation must be one (1).
        /// The instruction is fixed up with the 64-bit offset of the target from the beginning of its section.
        /// This relocation can be followed immediately by an ADDEND relocation whose Value field contains the 32-bit unsigned offset of the target from the beginning of the section.
        SECREL64I,

        /// The address of data to be fixed up with the 32-bit offset of the target from the beginning of its section.
        SECREL32,

        /// The target's 32-bit RVA.
        DIR32NB,

        /// This is applied to a signed 14-bit immediate that contains the difference between two relocatable targets.
        /// This is a declarative field for the linker that indicates that the compiler has already emitted this value.
        SREL14,

        /// This is applied to a signed 22-bit immediate that contains the difference between two relocatable targets.
        /// This is a declarative field for the linker that indicates that the compiler has already emitted this value.
        SREL22,

        /// This is applied to a signed 32-bit immediate that contains the difference between two relocatable values.
        /// This is a declarative field for the linker that indicates that the compiler has already emitted this value.
        SREL32,

        /// This is applied to an unsigned 32-bit immediate that contains the difference between two relocatable values.
        /// This is a declarative field for the linker that indicates that the compiler has already emitted this value.
        UREL32,

        /// A 60-bit PC-relative fixup that always stays as a BRL instruction of an MLX bundle.
        PCREL60X,

        /// A 60-bit PC-relative fixup.
        /// If the target displacement fits in a signed 25-bit field, convert the entire bundle to an MBB bundle with NOP.B in slot 1 and a 25-bit BR instruction (with the 4 lowest bits all zero and dropped) in slot 2.
        PCREL60B,

        /// A 60-bit PC-relative fixup.
        /// If the target displacement fits in a signed 25-bit field, convert the entire bundle to an MFB bundle with NOP.F in slot 1 and a 25-bit (4 lowest bits all zero and dropped) BR instruction in slot 2.
        PCREL60F,

        /// A 60-bit PC-relative fixup.
        /// If the target displacement fits in a signed 25-bit field, convert the entire bundle to an MIB bundle with NOP.I in slot 1 and a 25-bit (4 lowest bits all zero and dropped) BR instruction in slot 2.
        PCREL60I,

        /// A 60-bit PC-relative fixup.
        /// If the target displacement fits in a signed 25-bit field, convert the entire bundle to an MMB bundle with NOP.M in slot 1 and a 25-bit (4 lowest bits all zero and dropped) BR instruction in slot 2.
        PCREL60M,

        /// A 64-bit GP-relative fixup.
        IMMGPREL64,

        /// A CLR token.
        TOKEN,

        /// A 32-bit GP-relative fixup.
        GPREL32,

        /// The relocation is valid only when it immediately follows one of the following relocations: IMM14, IMM22, IMM64, GPREL22, LTOFF22, LTOFF64, SECREL22, SECREL64I, or SECREL32.
        /// Its value contains the addend to apply to instructions within a bundle, not for data.
        ADDEND,
      };

      /// MIPS Processors
      /// The following relocation type indicators are defined for MIPS processors.
      pub const MIPS = enum {

        /// The relocation is ignored.
        ABSOLUTE,

        /// The high 16 bits of the target's 32-bit VA.
        REFHALF,

        /// The target's 32-bit VA.
        REFWORD,

        /// The low 26 bits of the target's VA.
        /// This supports the MIPS J and JAL instructions.
        JMPADDR,

        /// The high 16 bits of the target's 32-bit VA.
        /// This is used for the first instruction in a two-instruction sequence that loads a full address.
        /// This relocation must be immediately followed by a PAIR relocation whose SymbolTableIndex contains a signed 16-bit displacement that is added to the upper 16 bits that are taken from the location that is being relocated.
        REFHI,

        /// The low 16 bits of the target's VA.
        REFLO,

        /// A 16-bit signed displacement of the target relative to the GP register.
        GPREL,

        /// The same as IMAGE_REL_MIPS_GPREL.
        LITERAL,

        /// The 16-bit section index of the section contains the target.
        /// This is used to support debugging information.
        SECTION,

        /// The 32-bit offset of the target from the beginning of its section.
        /// This is used to support debugging information and static thread local storage.
        SECREL,

        /// The low 16 bits of the 32-bit offset of the target from the beginning of its section.
        SECRELLO,

        /// The high 16 bits of the 32-bit offset of the target from the beginning of its section.
        /// An IMAGE_REL_MIPS_PAIR relocation must immediately follow this one.
        /// The SymbolTableIndex of the PAIR relocation contains a signed 16-bit displacement that is added to the upper 16 bits that are taken from the location that is being relocated.
        SECRELHI,

        /// The low 26 bits of the target's VA.
        /// This supports the MIPS16 JAL instruction.
        JMPADDR16,

        /// The target's 32-bit RVA.
        REFWORDNB,

        /// The relocation is valid only when it immediately follows a REFHI or SECRELHI relocation.
        /// Its SymbolTableIndex contains a displacement and not an index into the symbol table.
        PAIR,
      };

      /// Mitsubishi M32R
      /// The following relocation type indicators are defined for the Mitsubishi M32R processors.
      pub const M32R = enum {

        /// The relocation is ignored.
        ABSOLUTE,

        /// The target's 32-bit VA.
        ADDR32,

        /// The target's 32-bit RVA.
        ADDR32NB,

        /// The target's 24-bit VA.
        ADDR24,

        /// The target's 16-bit offset from the GP register.
        GPREL16,

        /// The target's 24-bit offset from the program counter (PC), shifted left by 2 bits and sign-extended
        PCREL24,

        /// The target's 16-bit offset from the PC, shifted left by 2 bits and sign-extended
        PCREL16,

        /// The target's 8-bit offset from the PC, shifted left by 2 bits and sign-extended
        PCREL8,

        /// The 16 MSBs of the target VA.
        REFHALF,

        /// The 16 MSBs of the target VA, adjusted for LSB sign extension.
        /// This is used for the first instruction in a two-instruction sequence that loads a full 32-bit address.
        /// This relocation must be immediately followed by a PAIR relocation whose SymbolTableIndex contains a signed 16-bit displacement that is added to the upper 16 bits that are taken from the location that is being relocated.
        REFHI,

        /// The 16 LSBs of the target VA.
        REFLO,

        /// The relocation must follow the REFHI relocation.
        /// Its SymbolTableIndex contains a displacement and not an index into the symbol table.
        PAIR,

        /// The 16-bit section index of the section that contains the target.
        /// This is used to support debugging information.
        SECTION,

        /// The 32-bit offset of the target from the beginning of its section.
        /// This is used to support debugging information and static thread local storage.
        SECREL,

        /// The CLR token.
        TOKEN,
      };
    };
  };

  /// The `std.coff.ArchiveMemberHeader` struct in `std.coff`.
  pub const ArchiveMemberHeader = struct {

    /// Left-justified '/' terminated member name
    name: [16]u8,

    /// Left-justified ASCII decimal: seconds since January 1st, 1970
    date: [12]u8,

    /// Left-justified ASCII decimal: user id
    user_id: [6]u8,

    /// Left-justified ASCII decimal: group id
    group_id: [6]u8,

    /// Left-justified ASCII octal: file mode
    file_mode: [8]u8,

    /// Left-justified ASCII decimal: size of the member following this header,
    /// not including the size of this header.
    size: [10]u8,

    /// The literal string '`\n'
    end_of_header: [2]u8,

    /// Extracts the name of the member by either reading it directly from
    /// the header, or by finding it inside the longnames member, if provided.
    pub fn parseName(self: *const ArchiveMemberHeader, opt_longnames: ?[]const u8) ![]const u8 { unreachable; }

    /// Call `std.coff.ArchiveMemberHeader.parseDate(self: *const ArchiveMemberHeader)`. The result type is `!u40`.
    pub fn parseDate(self: *const ArchiveMemberHeader) !u40 { unreachable; }

    /// Call `std.coff.ArchiveMemberHeader.parseUserId(self: *const ArchiveMemberHeader)`. The result type is `!u20`.
    pub fn parseUserId(self: *const ArchiveMemberHeader) !u20 { unreachable; }

    /// Call `std.coff.ArchiveMemberHeader.parseGroupId(self: *const ArchiveMemberHeader)`. The result type is `!u20`.
    pub fn parseGroupId(self: *const ArchiveMemberHeader) !u20 { unreachable; }

    /// Call `std.coff.ArchiveMemberHeader.parseFileMode(self: *const ArchiveMemberHeader)`. The result type is `!u20`.
    pub fn parseFileMode(self: *const ArchiveMemberHeader) !u20 { unreachable; }

    /// Call `std.coff.ArchiveMemberHeader.parseSize(self: *const ArchiveMemberHeader)`. The result type is `!u34`.
    pub fn parseSize(self: *const ArchiveMemberHeader) !u34 { unreachable; }

    /// The `std.coff.ArchiveMemberHeader.Kind` enum in `std.coff.ArchiveMemberHeader`.
    pub const Kind = enum {

      /// Use `.first_linker` when a `std.coff.ArchiveMemberHeader.Kind` value is expected.
      first_linker,

      /// Use `.second_linker` when a `std.coff.ArchiveMemberHeader.Kind` value is expected.
      second_linker,

      /// Use `.longnames` when a `std.coff.ArchiveMemberHeader.Kind` value is expected.
      longnames,

      /// Use `.coff` when a `std.coff.ArchiveMemberHeader.Kind` value is expected.
      coff,

      /// Use `.import` when a `std.coff.ArchiveMemberHeader.Kind` value is expected.
      import,
    };
  };

  /// The `std.coff.LineNumber` struct in `std.coff`.
  pub const LineNumber = struct {

    /// Field of `std.coff.LineNumber` with type `u16`.
    line_number: u16,

    /// Call `std.coff.LineNumber.sizeOf()`. The result type is `comptime_int`.
    pub fn sizeOf() comptime_int { unreachable; }
  };
};
