const std = @import("std");

/// Program Data Base debugging information format.
///
/// This namespace contains unopinionated types and data definitions only. For
/// an implementation of parsing and caching PDB information, see
/// `std.debug.Pdb`.
///
/// Most of this is based on information gathered from LLVM source code,
/// documentation and/or contributors.
pub const pdb = struct {

  /// https://llvm.org/docs/PDB/DbiStream.html#stream-header
  pub const DbiStreamHeader = struct {

    /// Field of `std.pdb.DbiStreamHeader` with type `i32`.
    version_signature: i32,

    /// Field of `std.pdb.DbiStreamHeader` with type `u32`.
    version_header: u32,

    /// Field of `std.pdb.DbiStreamHeader` with type `u32`.
    age: u32,

    /// Field of `std.pdb.DbiStreamHeader` with type `u16`.
    global_stream_index: u16,

    /// Field of `std.pdb.DbiStreamHeader` with type `u16`.
    build_number: u16,

    /// Field of `std.pdb.DbiStreamHeader` with type `u16`.
    public_stream_index: u16,

    /// Field of `std.pdb.DbiStreamHeader` with type `u16`.
    pdb_dll_version: u16,

    /// Field of `std.pdb.DbiStreamHeader` with type `u16`.
    sym_record_stream: u16,

    /// Field of `std.pdb.DbiStreamHeader` with type `u16`.
    pdb_dll_rbld: u16,

    /// Field of `std.pdb.DbiStreamHeader` with type `u32`.
    mod_info_size: u32,

    /// Field of `std.pdb.DbiStreamHeader` with type `u32`.
    section_contribution_size: u32,

    /// Field of `std.pdb.DbiStreamHeader` with type `u32`.
    section_map_size: u32,

    /// Field of `std.pdb.DbiStreamHeader` with type `i32`.
    source_info_size: i32,

    /// Field of `std.pdb.DbiStreamHeader` with type `i32`.
    type_server_size: i32,

    /// Field of `std.pdb.DbiStreamHeader` with type `u32`.
    mfc_type_server_index: u32,

    /// Field of `std.pdb.DbiStreamHeader` with type `i32`.
    optional_dbg_header_size: i32,

    /// Field of `std.pdb.DbiStreamHeader` with type `i32`.
    ec_substream_size: i32,

    /// Field of `std.pdb.DbiStreamHeader` with type `u16`.
    flags: u16,

    /// Field of `std.pdb.DbiStreamHeader` with type `u16`.
    machine: u16,

    /// Field of `std.pdb.DbiStreamHeader` with type `u32`.
    padding: u32,
  };

  /// The `std.pdb.SectionContribEntry` struct in `std.pdb`.
  pub const SectionContribEntry = struct {

    /// COFF Section index, 1-based
    section: u16,

    /// Field of `std.pdb.SectionContribEntry` with type `[2]u8`.
    padding1: [2]u8,

    /// Field of `std.pdb.SectionContribEntry` with type `u32`.
    offset: u32,

    /// Field of `std.pdb.SectionContribEntry` with type `u32`.
    size: u32,

    /// Field of `std.pdb.SectionContribEntry` with type `u32`.
    characteristics: u32,

    /// Field of `std.pdb.SectionContribEntry` with type `u16`.
    module_index: u16,

    /// Field of `std.pdb.SectionContribEntry` with type `[2]u8`.
    padding2: [2]u8,

    /// Field of `std.pdb.SectionContribEntry` with type `u32`.
    data_crc: u32,

    /// Field of `std.pdb.SectionContribEntry` with type `u32`.
    reloc_crc: u32,
  };

  /// The `std.pdb.ModInfo` struct in `std.pdb`.
  pub const ModInfo = struct {

    /// Field of `std.pdb.ModInfo` with type `u32`.
    unused1: u32,

    /// Field of `std.pdb.ModInfo` with type `SectionContribEntry`.
    section_contr: SectionContribEntry,

    /// Field of `std.pdb.ModInfo` with type `u16`.
    flags: u16,

    /// Field of `std.pdb.ModInfo` with type `u16`.
    module_sym_stream: u16,

    /// Field of `std.pdb.ModInfo` with type `u32`.
    sym_byte_size: u32,

    /// Field of `std.pdb.ModInfo` with type `u32`.
    c11_byte_size: u32,

    /// Field of `std.pdb.ModInfo` with type `u32`.
    c13_byte_size: u32,

    /// Field of `std.pdb.ModInfo` with type `u16`.
    source_file_count: u16,

    /// Field of `std.pdb.ModInfo` with type `[2]u8`.
    padding: [2]u8,

    /// Field of `std.pdb.ModInfo` with type `u32`.
    unused2: u32,

    /// Field of `std.pdb.ModInfo` with type `u32`.
    source_file_name_index: u32,

    /// Field of `std.pdb.ModInfo` with type `u32`.
    pdb_file_path_name_index: u32,
  };

  /// The `std.pdb.SectionMapHeader` struct in `std.pdb`.
  pub const SectionMapHeader = struct {

    /// Number of segment descriptors
    count: u16,

    /// Number of logical segment descriptors
    log_count: u16,
  };

  /// The `std.pdb.SectionMapEntry` struct in `std.pdb`.
  pub const SectionMapEntry = struct {

    /// See the SectionMapEntryFlags enum below.
    flags: u16,

    /// Logical overlay number
    ovl: u16,

    /// Group index into descriptor array.
    group: u16,

    /// Field of `std.pdb.SectionMapEntry` with type `u16`.
    frame: u16,

    /// Byte index of segment / group name in string table, or 0xFFFF.
    section_name: u16,

    /// Byte index of class in string table, or 0xFFFF.
    class_name: u16,

    /// Byte offset of the logical segment within physical segment.  If group is set in flags, this is the offset of the group.
    offset: u32,

    /// Byte count of the segment or group.
    section_length: u32,
  };

  /// The `std.pdb.StreamType` enum in `std.pdb`.
  pub const StreamType = enum {

    /// Use `.pdb` when a `std.pdb.StreamType` value is expected.
    pdb,

    /// Use `.tpi` when a `std.pdb.StreamType` value is expected.
    tpi,

    /// Use `.dbi` when a `std.pdb.StreamType` value is expected.
    dbi,

    /// Use `.ipi` when a `std.pdb.StreamType` value is expected.
    ipi,
  };

  /// Duplicate copy of SymbolRecordKind, but using the official CV names. Useful
  /// for reference purposes and when dealing with unknown record types.
  pub const SymbolKind = enum {

    /// Use `.compile` when a `std.pdb.SymbolKind` value is expected.
    compile,

    /// Use `.register_16t` when a `std.pdb.SymbolKind` value is expected.
    register_16t,

    /// Use `.constant_16t` when a `std.pdb.SymbolKind` value is expected.
    constant_16t,

    /// Use `.udt_16t` when a `std.pdb.SymbolKind` value is expected.
    udt_16t,

    /// Use `.ssearch` when a `std.pdb.SymbolKind` value is expected.
    ssearch,

    /// Use `.skip` when a `std.pdb.SymbolKind` value is expected.
    skip,

    /// Use `.cvreserve` when a `std.pdb.SymbolKind` value is expected.
    cvreserve,

    /// Use `.objname_st` when a `std.pdb.SymbolKind` value is expected.
    objname_st,

    /// Use `.endarg` when a `std.pdb.SymbolKind` value is expected.
    endarg,

    /// Use `.coboludt_16t` when a `std.pdb.SymbolKind` value is expected.
    coboludt_16t,

    /// Use `.manyreg_16t` when a `std.pdb.SymbolKind` value is expected.
    manyreg_16t,

    /// Use `.entrythis` when a `std.pdb.SymbolKind` value is expected.
    entrythis,

    /// Use `.bprel16` when a `std.pdb.SymbolKind` value is expected.
    bprel16,

    /// Use `.ldata16` when a `std.pdb.SymbolKind` value is expected.
    ldata16,

    /// Use `.gdata16` when a `std.pdb.SymbolKind` value is expected.
    gdata16,

    /// Use `.pub16` when a `std.pdb.SymbolKind` value is expected.
    pub16,

    /// Use `.lproc16` when a `std.pdb.SymbolKind` value is expected.
    lproc16,

    /// Use `.gproc16` when a `std.pdb.SymbolKind` value is expected.
    gproc16,

    /// Use `.thunk16` when a `std.pdb.SymbolKind` value is expected.
    thunk16,

    /// Use `.block16` when a `std.pdb.SymbolKind` value is expected.
    block16,

    /// Use `.with16` when a `std.pdb.SymbolKind` value is expected.
    with16,

    /// Use `.label16` when a `std.pdb.SymbolKind` value is expected.
    label16,

    /// Use `.cexmodel16` when a `std.pdb.SymbolKind` value is expected.
    cexmodel16,

    /// Use `.vftable16` when a `std.pdb.SymbolKind` value is expected.
    vftable16,

    /// Use `.regrel16` when a `std.pdb.SymbolKind` value is expected.
    regrel16,

    /// Use `.bprel32_16t` when a `std.pdb.SymbolKind` value is expected.
    bprel32_16t,

    /// Use `.ldata32_16t` when a `std.pdb.SymbolKind` value is expected.
    ldata32_16t,

    /// Use `.gdata32_16t` when a `std.pdb.SymbolKind` value is expected.
    gdata32_16t,

    /// Use `.pub32_16t` when a `std.pdb.SymbolKind` value is expected.
    pub32_16t,

    /// Use `.lproc32_16t` when a `std.pdb.SymbolKind` value is expected.
    lproc32_16t,

    /// Use `.gproc32_16t` when a `std.pdb.SymbolKind` value is expected.
    gproc32_16t,

    /// Use `.thunk32_st` when a `std.pdb.SymbolKind` value is expected.
    thunk32_st,

    /// Use `.block32_st` when a `std.pdb.SymbolKind` value is expected.
    block32_st,

    /// Use `.with32_st` when a `std.pdb.SymbolKind` value is expected.
    with32_st,

    /// Use `.label32_st` when a `std.pdb.SymbolKind` value is expected.
    label32_st,

    /// Use `.cexmodel32` when a `std.pdb.SymbolKind` value is expected.
    cexmodel32,

    /// Use `.vftable32_16t` when a `std.pdb.SymbolKind` value is expected.
    vftable32_16t,

    /// Use `.regrel32_16t` when a `std.pdb.SymbolKind` value is expected.
    regrel32_16t,

    /// Use `.lthread32_16t` when a `std.pdb.SymbolKind` value is expected.
    lthread32_16t,

    /// Use `.gthread32_16t` when a `std.pdb.SymbolKind` value is expected.
    gthread32_16t,

    /// Use `.slink32` when a `std.pdb.SymbolKind` value is expected.
    slink32,

    /// Use `.lprocmips_16t` when a `std.pdb.SymbolKind` value is expected.
    lprocmips_16t,

    /// Use `.gprocmips_16t` when a `std.pdb.SymbolKind` value is expected.
    gprocmips_16t,

    /// Use `.procref_st` when a `std.pdb.SymbolKind` value is expected.
    procref_st,

    /// Use `.dataref_st` when a `std.pdb.SymbolKind` value is expected.
    dataref_st,

    /// Use `.lprocref_st` when a `std.pdb.SymbolKind` value is expected.
    lprocref_st,

    /// Use `.oem` when a `std.pdb.SymbolKind` value is expected.
    oem,

    /// Use `.ti16_max` when a `std.pdb.SymbolKind` value is expected.
    ti16_max,

    /// Use `.register_st` when a `std.pdb.SymbolKind` value is expected.
    register_st,

    /// Use `.constant_st` when a `std.pdb.SymbolKind` value is expected.
    constant_st,

    /// Use `.udt_st` when a `std.pdb.SymbolKind` value is expected.
    udt_st,

    /// Use `.coboludt_st` when a `std.pdb.SymbolKind` value is expected.
    coboludt_st,

    /// Use `.manyreg_st` when a `std.pdb.SymbolKind` value is expected.
    manyreg_st,

    /// Use `.bprel32_st` when a `std.pdb.SymbolKind` value is expected.
    bprel32_st,

    /// Use `.ldata32_st` when a `std.pdb.SymbolKind` value is expected.
    ldata32_st,

    /// Use `.gdata32_st` when a `std.pdb.SymbolKind` value is expected.
    gdata32_st,

    /// Use `.pub32_st` when a `std.pdb.SymbolKind` value is expected.
    pub32_st,

    /// Use `.lproc32_st` when a `std.pdb.SymbolKind` value is expected.
    lproc32_st,

    /// Use `.gproc32_st` when a `std.pdb.SymbolKind` value is expected.
    gproc32_st,

    /// Use `.vftable32` when a `std.pdb.SymbolKind` value is expected.
    vftable32,

    /// Use `.regrel32_st` when a `std.pdb.SymbolKind` value is expected.
    regrel32_st,

    /// Use `.lthread32_st` when a `std.pdb.SymbolKind` value is expected.
    lthread32_st,

    /// Use `.gthread32_st` when a `std.pdb.SymbolKind` value is expected.
    gthread32_st,

    /// Use `.lprocmips_st` when a `std.pdb.SymbolKind` value is expected.
    lprocmips_st,

    /// Use `.gprocmips_st` when a `std.pdb.SymbolKind` value is expected.
    gprocmips_st,

    /// Use `.compile2_st` when a `std.pdb.SymbolKind` value is expected.
    compile2_st,

    /// Use `.manyreg2_st` when a `std.pdb.SymbolKind` value is expected.
    manyreg2_st,

    /// Use `.lprocia64_st` when a `std.pdb.SymbolKind` value is expected.
    lprocia64_st,

    /// Use `.gprocia64_st` when a `std.pdb.SymbolKind` value is expected.
    gprocia64_st,

    /// Use `.localslot_st` when a `std.pdb.SymbolKind` value is expected.
    localslot_st,

    /// Use `.paramslot_st` when a `std.pdb.SymbolKind` value is expected.
    paramslot_st,

    /// Use `.annotation` when a `std.pdb.SymbolKind` value is expected.
    annotation,

    /// Use `.gmanproc_st` when a `std.pdb.SymbolKind` value is expected.
    gmanproc_st,

    /// Use `.lmanproc_st` when a `std.pdb.SymbolKind` value is expected.
    lmanproc_st,

    /// Use `.reserved1` when a `std.pdb.SymbolKind` value is expected.
    reserved1,

    /// Use `.reserved2` when a `std.pdb.SymbolKind` value is expected.
    reserved2,

    /// Use `.reserved3` when a `std.pdb.SymbolKind` value is expected.
    reserved3,

    /// Use `.reserved4` when a `std.pdb.SymbolKind` value is expected.
    reserved4,

    /// Use `.lmandata_st` when a `std.pdb.SymbolKind` value is expected.
    lmandata_st,

    /// Use `.gmandata_st` when a `std.pdb.SymbolKind` value is expected.
    gmandata_st,

    /// Use `.manframerel_st` when a `std.pdb.SymbolKind` value is expected.
    manframerel_st,

    /// Use `.manregister_st` when a `std.pdb.SymbolKind` value is expected.
    manregister_st,

    /// Use `.manslot_st` when a `std.pdb.SymbolKind` value is expected.
    manslot_st,

    /// Use `.manmanyreg_st` when a `std.pdb.SymbolKind` value is expected.
    manmanyreg_st,

    /// Use `.manregrel_st` when a `std.pdb.SymbolKind` value is expected.
    manregrel_st,

    /// Use `.manmanyreg2_st` when a `std.pdb.SymbolKind` value is expected.
    manmanyreg2_st,

    /// Use `.mantypref` when a `std.pdb.SymbolKind` value is expected.
    mantypref,

    /// Use `.unamespace_st` when a `std.pdb.SymbolKind` value is expected.
    unamespace_st,

    /// Use `.st_max` when a `std.pdb.SymbolKind` value is expected.
    st_max,

    /// Use `.with32` when a `std.pdb.SymbolKind` value is expected.
    with32,

    /// Use `.manyreg` when a `std.pdb.SymbolKind` value is expected.
    manyreg,

    /// Use `.lprocmips` when a `std.pdb.SymbolKind` value is expected.
    lprocmips,

    /// Use `.gprocmips` when a `std.pdb.SymbolKind` value is expected.
    gprocmips,

    /// Use `.manyreg2` when a `std.pdb.SymbolKind` value is expected.
    manyreg2,

    /// Use `.lprocia64` when a `std.pdb.SymbolKind` value is expected.
    lprocia64,

    /// Use `.gprocia64` when a `std.pdb.SymbolKind` value is expected.
    gprocia64,

    /// Use `.localslot` when a `std.pdb.SymbolKind` value is expected.
    localslot,

    /// Use `.paramslot` when a `std.pdb.SymbolKind` value is expected.
    paramslot,

    /// Use `.manframerel` when a `std.pdb.SymbolKind` value is expected.
    manframerel,

    /// Use `.manregister` when a `std.pdb.SymbolKind` value is expected.
    manregister,

    /// Use `.manslot` when a `std.pdb.SymbolKind` value is expected.
    manslot,

    /// Use `.manmanyreg` when a `std.pdb.SymbolKind` value is expected.
    manmanyreg,

    /// Use `.manregrel` when a `std.pdb.SymbolKind` value is expected.
    manregrel,

    /// Use `.manmanyreg2` when a `std.pdb.SymbolKind` value is expected.
    manmanyreg2,

    /// Use `.unamespace` when a `std.pdb.SymbolKind` value is expected.
    unamespace,

    /// Use `.dataref` when a `std.pdb.SymbolKind` value is expected.
    dataref,

    /// Use `.annotationref` when a `std.pdb.SymbolKind` value is expected.
    annotationref,

    /// Use `.tokenref` when a `std.pdb.SymbolKind` value is expected.
    tokenref,

    /// Use `.gmanproc` when a `std.pdb.SymbolKind` value is expected.
    gmanproc,

    /// Use `.lmanproc` when a `std.pdb.SymbolKind` value is expected.
    lmanproc,

    /// Use `.attr_framerel` when a `std.pdb.SymbolKind` value is expected.
    attr_framerel,

    /// Use `.attr_register` when a `std.pdb.SymbolKind` value is expected.
    attr_register,

    /// Use `.attr_regrel` when a `std.pdb.SymbolKind` value is expected.
    attr_regrel,

    /// Use `.attr_manyreg` when a `std.pdb.SymbolKind` value is expected.
    attr_manyreg,

    /// Use `.sepcode` when a `std.pdb.SymbolKind` value is expected.
    sepcode,

    /// Use `.local_2005` when a `std.pdb.SymbolKind` value is expected.
    local_2005,

    /// Use `.defrange_2005` when a `std.pdb.SymbolKind` value is expected.
    defrange_2005,

    /// Use `.defrange2_2005` when a `std.pdb.SymbolKind` value is expected.
    defrange2_2005,

    /// Use `.discarded` when a `std.pdb.SymbolKind` value is expected.
    discarded,

    /// Use `.lprocmips_id` when a `std.pdb.SymbolKind` value is expected.
    lprocmips_id,

    /// Use `.gprocmips_id` when a `std.pdb.SymbolKind` value is expected.
    gprocmips_id,

    /// Use `.lprocia64_id` when a `std.pdb.SymbolKind` value is expected.
    lprocia64_id,

    /// Use `.gprocia64_id` when a `std.pdb.SymbolKind` value is expected.
    gprocia64_id,

    /// Use `.defrange_hlsl` when a `std.pdb.SymbolKind` value is expected.
    defrange_hlsl,

    /// Use `.gdata_hlsl` when a `std.pdb.SymbolKind` value is expected.
    gdata_hlsl,

    /// Use `.ldata_hlsl` when a `std.pdb.SymbolKind` value is expected.
    ldata_hlsl,

    /// Use `.local_dpc_groupshared` when a `std.pdb.SymbolKind` value is expected.
    local_dpc_groupshared,

    /// Use `.defrange_dpc_ptr_tag` when a `std.pdb.SymbolKind` value is expected.
    defrange_dpc_ptr_tag,

    /// Use `.dpc_sym_tag_map` when a `std.pdb.SymbolKind` value is expected.
    dpc_sym_tag_map,

    /// Use `.armswitchtable` when a `std.pdb.SymbolKind` value is expected.
    armswitchtable,

    /// Use `.pogodata` when a `std.pdb.SymbolKind` value is expected.
    pogodata,

    /// Use `.inlinesite2` when a `std.pdb.SymbolKind` value is expected.
    inlinesite2,

    /// Use `.mod_typeref` when a `std.pdb.SymbolKind` value is expected.
    mod_typeref,

    /// Use `.ref_minipdb` when a `std.pdb.SymbolKind` value is expected.
    ref_minipdb,

    /// Use `.pdbmap` when a `std.pdb.SymbolKind` value is expected.
    pdbmap,

    /// Use `.gdata_hlsl32` when a `std.pdb.SymbolKind` value is expected.
    gdata_hlsl32,

    /// Use `.ldata_hlsl32` when a `std.pdb.SymbolKind` value is expected.
    ldata_hlsl32,

    /// Use `.gdata_hlsl32_ex` when a `std.pdb.SymbolKind` value is expected.
    gdata_hlsl32_ex,

    /// Use `.ldata_hlsl32_ex` when a `std.pdb.SymbolKind` value is expected.
    ldata_hlsl32_ex,

    /// Use `.fastlink` when a `std.pdb.SymbolKind` value is expected.
    fastlink,

    /// Use `.inlinees` when a `std.pdb.SymbolKind` value is expected.
    inlinees,

    /// Use `.end` when a `std.pdb.SymbolKind` value is expected.
    end,

    /// Use `.inlinesite_end` when a `std.pdb.SymbolKind` value is expected.
    inlinesite_end,

    /// Use `.proc_id_end` when a `std.pdb.SymbolKind` value is expected.
    proc_id_end,

    /// Use `.thunk32` when a `std.pdb.SymbolKind` value is expected.
    thunk32,

    /// Use `.trampoline` when a `std.pdb.SymbolKind` value is expected.
    trampoline,

    /// Use `.section` when a `std.pdb.SymbolKind` value is expected.
    section,

    /// Use `.coffgroup` when a `std.pdb.SymbolKind` value is expected.
    coffgroup,

    /// Use `.lproc32` when a `std.pdb.SymbolKind` value is expected.
    lproc32,

    /// Use `.gproc32` when a `std.pdb.SymbolKind` value is expected.
    gproc32,

    /// Use `.lproc32_id` when a `std.pdb.SymbolKind` value is expected.
    lproc32_id,

    /// Use `.gproc32_id` when a `std.pdb.SymbolKind` value is expected.
    gproc32_id,

    /// Use `.lproc32_dpc` when a `std.pdb.SymbolKind` value is expected.
    lproc32_dpc,

    /// Use `.lproc32_dpc_id` when a `std.pdb.SymbolKind` value is expected.
    lproc32_dpc_id,

    /// Use `.register` when a `std.pdb.SymbolKind` value is expected.
    register,

    /// Use `.pub32` when a `std.pdb.SymbolKind` value is expected.
    pub32,

    /// Use `.procref` when a `std.pdb.SymbolKind` value is expected.
    procref,

    /// Use `.lprocref` when a `std.pdb.SymbolKind` value is expected.
    lprocref,

    /// Use `.envblock` when a `std.pdb.SymbolKind` value is expected.
    envblock,

    /// Use `.inlinesite` when a `std.pdb.SymbolKind` value is expected.
    inlinesite,

    /// Use `.local` when a `std.pdb.SymbolKind` value is expected.
    local,

    /// Use `.defrange` when a `std.pdb.SymbolKind` value is expected.
    defrange,

    /// Use `.defrange_subfield` when a `std.pdb.SymbolKind` value is expected.
    defrange_subfield,

    /// Use `.defrange_register` when a `std.pdb.SymbolKind` value is expected.
    defrange_register,

    /// Use `.defrange_framepointer_rel` when a `std.pdb.SymbolKind` value is expected.
    defrange_framepointer_rel,

    /// Use `.defrange_subfield_register` when a `std.pdb.SymbolKind` value is expected.
    defrange_subfield_register,

    /// Use `.defrange_framepointer_rel_full_scope` when a `std.pdb.SymbolKind` value is expected.
    defrange_framepointer_rel_full_scope,

    /// Use `.defrange_register_rel` when a `std.pdb.SymbolKind` value is expected.
    defrange_register_rel,

    /// Use `.block32` when a `std.pdb.SymbolKind` value is expected.
    block32,

    /// Use `.label32` when a `std.pdb.SymbolKind` value is expected.
    label32,

    /// Use `.objname` when a `std.pdb.SymbolKind` value is expected.
    objname,

    /// Use `.compile2` when a `std.pdb.SymbolKind` value is expected.
    compile2,

    /// Use `.compile3` when a `std.pdb.SymbolKind` value is expected.
    compile3,

    /// Use `.frameproc` when a `std.pdb.SymbolKind` value is expected.
    frameproc,

    /// Use `.callsiteinfo` when a `std.pdb.SymbolKind` value is expected.
    callsiteinfo,

    /// Use `.filestatic` when a `std.pdb.SymbolKind` value is expected.
    filestatic,

    /// Use `.heapallocsite` when a `std.pdb.SymbolKind` value is expected.
    heapallocsite,

    /// Use `.framecookie` when a `std.pdb.SymbolKind` value is expected.
    framecookie,

    /// Use `.callees` when a `std.pdb.SymbolKind` value is expected.
    callees,

    /// Use `.callers` when a `std.pdb.SymbolKind` value is expected.
    callers,

    /// Use `.udt` when a `std.pdb.SymbolKind` value is expected.
    udt,

    /// Use `.coboludt` when a `std.pdb.SymbolKind` value is expected.
    coboludt,

    /// Use `.buildinfo` when a `std.pdb.SymbolKind` value is expected.
    buildinfo,

    /// Use `.bprel32` when a `std.pdb.SymbolKind` value is expected.
    bprel32,

    /// Use `.regrel32` when a `std.pdb.SymbolKind` value is expected.
    regrel32,

    /// Use `.constant` when a `std.pdb.SymbolKind` value is expected.
    constant,

    /// Use `.manconstant` when a `std.pdb.SymbolKind` value is expected.
    manconstant,

    /// Use `.ldata32` when a `std.pdb.SymbolKind` value is expected.
    ldata32,

    /// Use `.gdata32` when a `std.pdb.SymbolKind` value is expected.
    gdata32,

    /// Use `.lmandata` when a `std.pdb.SymbolKind` value is expected.
    lmandata,

    /// Use `.gmandata` when a `std.pdb.SymbolKind` value is expected.
    gmandata,

    /// Use `.lthread32` when a `std.pdb.SymbolKind` value is expected.
    lthread32,

    /// Use `.gthread32` when a `std.pdb.SymbolKind` value is expected.
    gthread32,
  };

  /// Use `std.pdb.TypeIndex` from `std.pdb`. Defined as `u32`.
  pub const TypeIndex = u32;

  /// The `std.pdb.ProcSym` struct in `std.pdb`.
  pub const ProcSym = struct {

    /// Field of `std.pdb.ProcSym` with type `u16`.
    record_len: u16,

    /// Field of `std.pdb.ProcSym` with type `SymbolKind`.
    record_kind: SymbolKind,

    /// Field of `std.pdb.ProcSym` with type `u32`.
    parent: u32,

    /// Field of `std.pdb.ProcSym` with type `u32`.
    end: u32,

    /// Field of `std.pdb.ProcSym` with type `u32`.
    next: u32,

    /// Field of `std.pdb.ProcSym` with type `u32`.
    code_size: u32,

    /// Field of `std.pdb.ProcSym` with type `u32`.
    dbg_start: u32,

    /// Field of `std.pdb.ProcSym` with type `u32`.
    dbg_end: u32,

    /// Field of `std.pdb.ProcSym` with type `TypeIndex`.
    function_type: TypeIndex,

    /// Field of `std.pdb.ProcSym` with type `u32`.
    code_offset: u32,

    /// Field of `std.pdb.ProcSym` with type `u16`.
    segment: u16,

    /// Field of `std.pdb.ProcSym` with type `ProcSymFlags`.
    flags: ProcSymFlags,
  };

  /// The `std.pdb.ProcSymFlags` struct in `std.pdb`.
  pub const ProcSymFlags = struct {

    /// Field of `std.pdb.ProcSymFlags` with type `bool`.
    has_fp: bool,

    /// Field of `std.pdb.ProcSymFlags` with type `bool`.
    has_iret: bool,

    /// Field of `std.pdb.ProcSymFlags` with type `bool`.
    has_fret: bool,

    /// Field of `std.pdb.ProcSymFlags` with type `bool`.
    is_no_return: bool,

    /// Field of `std.pdb.ProcSymFlags` with type `bool`.
    is_unreachable: bool,

    /// Field of `std.pdb.ProcSymFlags` with type `bool`.
    has_custom_calling_conv: bool,

    /// Field of `std.pdb.ProcSymFlags` with type `bool`.
    is_no_inline: bool,

    /// Field of `std.pdb.ProcSymFlags` with type `bool`.
    has_optimized_debug_info: bool,
  };

  /// The `std.pdb.SectionContrSubstreamVersion` enum in `std.pdb`.
  pub const SectionContrSubstreamVersion = enum {

    /// Use `.Ver60` when a `std.pdb.SectionContrSubstreamVersion` value is expected.
    Ver60,

    /// Use `.V2` when a `std.pdb.SectionContrSubstreamVersion` value is expected.
    V2,
  };

  /// The `std.pdb.RecordPrefix` struct in `std.pdb`.
  pub const RecordPrefix = struct {

    /// Record length, starting from &record_kind.
    record_len: u16,

    /// Record kind enum (SymRecordKind or TypeRecordKind)
    record_kind: SymbolKind,
  };

  /// The following variable length array appears immediately after the header.
  /// The structure definition follows.
  /// LineBlockFragmentHeader Blocks[]
  /// Each `LineBlockFragmentHeader` as specified below.
  pub const LineFragmentHeader = struct {

    /// Code offset of line contribution.
    reloc_offset: u32,

    /// Code segment of line contribution.
    reloc_segment: u16,

    /// Field of `std.pdb.LineFragmentHeader` with type `LineFlags`.
    flags: LineFlags,

    /// Code size of this line contribution.
    code_size: u32,
  };

  /// The `std.pdb.LineFlags` struct in `std.pdb`.
  pub const LineFlags = struct {

    /// CV_LINES_HAVE_COLUMNS
    have_columns: bool,

    /// Field of `std.pdb.LineFlags` with type `u15`.
    unused: u15,
  };

  /// The following two variable length arrays appear immediately after the
  /// header.  The structure definitions follow.
  /// LineNumberEntry   Lines[NumLines];
  /// ColumnNumberEntry Columns[NumLines];
  pub const LineBlockFragmentHeader = struct {

    /// Offset of FileChecksum entry in File
    /// checksums buffer.  The checksum entry then
    /// contains another offset into the string
    /// table of the actual name.
    name_index: u32,

    /// Field of `std.pdb.LineBlockFragmentHeader` with type `u32`.
    num_lines: u32,

    /// code size of block, in bytes
    block_size: u32,
  };

  /// The `std.pdb.LineNumberEntry` struct in `std.pdb`.
  pub const LineNumberEntry = struct {

    /// Offset to start of code bytes for line number
    offset: u32,

    /// Field of `std.pdb.LineNumberEntry` with type `Flags`.
    flags: Flags,

    /// The `std.pdb.LineNumberEntry.Flags` struct in `std.pdb.LineNumberEntry`.
    pub const Flags = struct {

      /// Start line number
      start: u24,

      /// Field of `std.pdb.LineNumberEntry.Flags` with type `u7`.
      end: u7,

      /// Field of `std.pdb.LineNumberEntry.Flags` with type `bool`.
      is_statement: bool,
    };
  };

  /// The `std.pdb.ColumnNumberEntry` struct in `std.pdb`.
  pub const ColumnNumberEntry = struct {

    /// Field of `std.pdb.ColumnNumberEntry` with type `u16`.
    start_column: u16,

    /// Field of `std.pdb.ColumnNumberEntry` with type `u16`.
    end_column: u16,
  };

  /// Checksum bytes follow.
  pub const FileChecksumEntryHeader = struct {

    /// Byte offset of filename in global string table.
    file_name_offset: u32,

    /// Number of bytes of checksum.
    checksum_size: u8,

    /// FileChecksumKind
    checksum_kind: u8,
  };

  /// The `std.pdb.DebugSubsectionKind` enum in `std.pdb`.
  pub const DebugSubsectionKind = enum {

    /// Use `.none` when a `std.pdb.DebugSubsectionKind` value is expected.
    none,

    /// Use `.symbols` when a `std.pdb.DebugSubsectionKind` value is expected.
    symbols,

    /// Use `.lines` when a `std.pdb.DebugSubsectionKind` value is expected.
    lines,

    /// Use `.string_table` when a `std.pdb.DebugSubsectionKind` value is expected.
    string_table,

    /// Use `.file_checksums` when a `std.pdb.DebugSubsectionKind` value is expected.
    file_checksums,

    /// Use `.frame_data` when a `std.pdb.DebugSubsectionKind` value is expected.
    frame_data,

    /// Use `.inlinee_lines` when a `std.pdb.DebugSubsectionKind` value is expected.
    inlinee_lines,

    /// Use `.cross_scope_imports` when a `std.pdb.DebugSubsectionKind` value is expected.
    cross_scope_imports,

    /// Use `.cross_scope_exports` when a `std.pdb.DebugSubsectionKind` value is expected.
    cross_scope_exports,

    /// Use `.il_lines` when a `std.pdb.DebugSubsectionKind` value is expected.
    il_lines,

    /// Use `.func_md_token_map` when a `std.pdb.DebugSubsectionKind` value is expected.
    func_md_token_map,

    /// Use `.type_md_token_map` when a `std.pdb.DebugSubsectionKind` value is expected.
    type_md_token_map,

    /// Use `.merged_assembly_input` when a `std.pdb.DebugSubsectionKind` value is expected.
    merged_assembly_input,

    /// Use `.coff_symbol_rva` when a `std.pdb.DebugSubsectionKind` value is expected.
    coff_symbol_rva,
  };

  /// The `std.pdb.DebugSubsectionHeader` struct in `std.pdb`.
  pub const DebugSubsectionHeader = struct {

    /// codeview::DebugSubsectionKind enum
    kind: DebugSubsectionKind,

    /// number of bytes occupied by this record.
    length: u32,
  };

  /// The `std.pdb.StringTableHeader` struct in `std.pdb`.
  pub const StringTableHeader = struct {

    /// PDBStringTableSignature
    signature: u32,

    /// 1 or 2
    hash_version: u32,

    /// Number of bytes of names buffer.
    byte_size: u32,
  };

  /// The `std.pdb.SuperBlock` struct in `std.pdb`.
  pub const SuperBlock = struct {

    /// The LLVM docs list a space between C / C++ but empirically this is not the case.
    pub const expect_magic = "Microsoft C/C++ MSF 7.00\r\n\x1a\x44\x53\x00\x00\x00";

    /// Field of `std.pdb.SuperBlock` with type `[expect_magic.len]u8`.
    file_magic: [expect_magic.len]u8,

    /// The block size of the internal file system. Valid values are 512, 1024,
    /// 2048, and 4096 bytes. Certain aspects of the MSF file layout vary depending
    /// on the block sizes. For the purposes of LLVM, we handle only block sizes of
    /// 4KiB, and all further discussion assumes a block size of 4KiB.
    block_size: u32,

    /// The index of a block within the file, at which begins a bitfield representing
    /// the set of all blocks within the file which are “free” (i.e. the data within
    /// that block is not used). See The Free Block Map for more information. Important:
    /// FreeBlockMapBlock can only be 1 or 2!
    free_block_map_block: u32,

    /// The total number of blocks in the file. NumBlocks * BlockSize should equal the
    /// size of the file on disk.
    num_blocks: u32,

    /// The size of the stream directory, in bytes. The stream directory contains
    /// information about each stream’s size and the set of blocks that it occupies.
    /// It will be described in more detail later.
    num_directory_bytes: u32,

    /// Field of `std.pdb.SuperBlock` with type `u32`.
    unknown: u32,

    /// Field of `std.pdb.SuperBlock` with type `u32`.
    block_map_addr: u32,
  };

  /// The `std.pdb.IpiStreamVersion` enum in `std.pdb`.
  pub const IpiStreamVersion = enum {

    /// Use `.v40` when a `std.pdb.IpiStreamVersion` value is expected.
    v40,

    /// Use `.v41` when a `std.pdb.IpiStreamVersion` value is expected.
    v41,

    /// Use `.v50` when a `std.pdb.IpiStreamVersion` value is expected.
    v50,

    /// Use `.v70` when a `std.pdb.IpiStreamVersion` value is expected.
    v70,

    /// Use `.v80` when a `std.pdb.IpiStreamVersion` value is expected.
    v80,
  };

  /// The `std.pdb.IpiStreamHeader` struct in `std.pdb`.
  pub const IpiStreamHeader = struct {

    /// Field of `std.pdb.IpiStreamHeader` with type `IpiStreamVersion`.
    version: IpiStreamVersion,

    /// Field of `std.pdb.IpiStreamHeader` with type `u32`.
    header_size: u32,

    /// Field of `std.pdb.IpiStreamHeader` with type `u32`.
    type_index_begin: u32,

    /// Field of `std.pdb.IpiStreamHeader` with type `u32`.
    type_index_end: u32,

    /// Field of `std.pdb.IpiStreamHeader` with type `u32`.
    type_record_bytes: u32,

    /// Field of `std.pdb.IpiStreamHeader` with type `u16`.
    hash_stream_index: u16,

    /// Field of `std.pdb.IpiStreamHeader` with type `u16`.
    hash_aux_stream_index: u16,

    /// Field of `std.pdb.IpiStreamHeader` with type `u32`.
    hash_key_size: u32,

    /// Field of `std.pdb.IpiStreamHeader` with type `u32`.
    num_hash_buckets: u32,

    /// Field of `std.pdb.IpiStreamHeader` with type `i32`.
    hash_value_buffer_offset: i32,

    /// Field of `std.pdb.IpiStreamHeader` with type `u32`.
    hash_value_buffer_length: u32,

    /// Field of `std.pdb.IpiStreamHeader` with type `i32`.
    index_offset_buffer_offset: i32,

    /// Field of `std.pdb.IpiStreamHeader` with type `u32`.
    index_offset_buffer_length: u32,

    /// Field of `std.pdb.IpiStreamHeader` with type `i32`.
    hash_adj_buffer_offset: i32,

    /// Field of `std.pdb.IpiStreamHeader` with type `u32`.
    hash_adj_buffer_length: u32,
  };

  /// The `std.pdb.LfRecordPrefix` struct in `std.pdb`.
  pub const LfRecordPrefix = struct {

    /// Field of `std.pdb.LfRecordPrefix` with type `u16`.
    len: u16,

    /// Field of `std.pdb.LfRecordPrefix` with type `LfRecordKind`.
    kind: LfRecordKind,
  };

  /// The `std.pdb.LfRecordKind` enum in `std.pdb`.
  pub const LfRecordKind = enum {

    /// Use `.pointer` when a `std.pdb.LfRecordKind` value is expected.
    pointer,

    /// Use `.modifier` when a `std.pdb.LfRecordKind` value is expected.
    modifier,

    /// Use `.procedure` when a `std.pdb.LfRecordKind` value is expected.
    procedure,

    /// Use `.mfunction` when a `std.pdb.LfRecordKind` value is expected.
    mfunction,

    /// Use `.label` when a `std.pdb.LfRecordKind` value is expected.
    label,

    /// Use `.arglist` when a `std.pdb.LfRecordKind` value is expected.
    arglist,

    /// Use `.fieldlist` when a `std.pdb.LfRecordKind` value is expected.
    fieldlist,

    /// Use `.array` when a `std.pdb.LfRecordKind` value is expected.
    array,

    /// Use `.class` when a `std.pdb.LfRecordKind` value is expected.
    class,

    /// Use `.structure` when a `std.pdb.LfRecordKind` value is expected.
    structure,

    /// Use `.interface` when a `std.pdb.LfRecordKind` value is expected.
    interface,

    /// Use `.typeserver2` when a `std.pdb.LfRecordKind` value is expected.
    typeserver2,

    /// Use `.vftable` when a `std.pdb.LfRecordKind` value is expected.
    vftable,

    /// Use `.vtshape` when a `std.pdb.LfRecordKind` value is expected.
    vtshape,

    /// Use `.bitfield` when a `std.pdb.LfRecordKind` value is expected.
    bitfield,

    /// Use `.func_id` when a `std.pdb.LfRecordKind` value is expected.
    func_id,

    /// Use `.mfunc_id` when a `std.pdb.LfRecordKind` value is expected.
    mfunc_id,

    /// Use `.buildinfo` when a `std.pdb.LfRecordKind` value is expected.
    buildinfo,

    /// Use `.substr_list` when a `std.pdb.LfRecordKind` value is expected.
    substr_list,

    /// Use `.string_id` when a `std.pdb.LfRecordKind` value is expected.
    string_id,

    /// Use `.udt_src_line` when a `std.pdb.LfRecordKind` value is expected.
    udt_src_line,

    /// Use `.udt_mod_src_line` when a `std.pdb.LfRecordKind` value is expected.
    udt_mod_src_line,

    /// Use `.methodlist` when a `std.pdb.LfRecordKind` value is expected.
    methodlist,

    /// Use `.precomp` when a `std.pdb.LfRecordKind` value is expected.
    precomp,

    /// Use `.endprecomp` when a `std.pdb.LfRecordKind` value is expected.
    endprecomp,

    /// Use `.bclass` when a `std.pdb.LfRecordKind` value is expected.
    bclass,

    /// Use `.binterface` when a `std.pdb.LfRecordKind` value is expected.
    binterface,

    /// Use `.vbclass` when a `std.pdb.LfRecordKind` value is expected.
    vbclass,

    /// Use `.ivbclass` when a `std.pdb.LfRecordKind` value is expected.
    ivbclass,

    /// Use `.vfunctab` when a `std.pdb.LfRecordKind` value is expected.
    vfunctab,

    /// Use `.stmember` when a `std.pdb.LfRecordKind` value is expected.
    stmember,

    /// Use `.method` when a `std.pdb.LfRecordKind` value is expected.
    method,

    /// Use `.member` when a `std.pdb.LfRecordKind` value is expected.
    member,

    /// Use `.nesttype` when a `std.pdb.LfRecordKind` value is expected.
    nesttype,

    /// Use `.onemethod` when a `std.pdb.LfRecordKind` value is expected.
    onemethod,

    /// Use `.enumerate` when a `std.pdb.LfRecordKind` value is expected.
    enumerate,

    /// Use `.index` when a `std.pdb.LfRecordKind` value is expected.
    index,

    /// Use `.pad0` when a `std.pdb.LfRecordKind` value is expected.
    pad0,
  };

  /// The `std.pdb.LfFuncId` struct in `std.pdb`.
  pub const LfFuncId = struct {

    /// Field of `std.pdb.LfFuncId` with type `u16`.
    len: u16,

    /// Field of `std.pdb.LfFuncId` with type `LfRecordKind`.
    kind: LfRecordKind,

    /// Field of `std.pdb.LfFuncId` with type `u32`.
    scope_id: u32,

    /// Field of `std.pdb.LfFuncId` with type `u32`.
    type: u32,
  };

  /// The `std.pdb.LfMFuncId` struct in `std.pdb`.
  pub const LfMFuncId = struct {

    /// Field of `std.pdb.LfMFuncId` with type `u16`.
    len: u16,

    /// Field of `std.pdb.LfMFuncId` with type `LfRecordKind`.
    kind: LfRecordKind,

    /// Field of `std.pdb.LfMFuncId` with type `u32`.
    parent_type: u32,

    /// Field of `std.pdb.LfMFuncId` with type `u32`.
    type: u32,
  };

  /// The `std.pdb.InlineSiteSym` struct in `std.pdb`.
  pub const InlineSiteSym = struct {

    /// Field of `std.pdb.InlineSiteSym` with type `u16`.
    record_len: u16,

    /// Field of `std.pdb.InlineSiteSym` with type `SymbolKind`.
    record_kind: SymbolKind,

    /// Field of `std.pdb.InlineSiteSym` with type `u32`.
    parent: u32,

    /// Field of `std.pdb.InlineSiteSym` with type `u32`.
    end: u32,

    /// Field of `std.pdb.InlineSiteSym` with type `u32`.
    inlinee: u32,
  };

  /// The `std.pdb.InlineSiteSym2` struct in `std.pdb`.
  pub const InlineSiteSym2 = struct {

    /// Field of `std.pdb.InlineSiteSym2` with type `u16`.
    record_len: u16,

    /// Field of `std.pdb.InlineSiteSym2` with type `SymbolKind`.
    record_kind: SymbolKind,

    /// Field of `std.pdb.InlineSiteSym2` with type `u32`.
    parent: u32,

    /// Field of `std.pdb.InlineSiteSym2` with type `u32`.
    end: u32,

    /// Field of `std.pdb.InlineSiteSym2` with type `u32`.
    inlinee: u32,

    /// Field of `std.pdb.InlineSiteSym2` with type `u32`.
    invocations: u32,
  };

  /// Use `std.pdb.InlineeSourceLineSignature` from `std.pdb`. Defined as `enum(u32) { normal = 0, ex = 1, _ }`.
  pub const InlineeSourceLineSignature = enum(u32) { normal = 0, ex = 1, _ };

  /// The `std.pdb.InlineeSourceLine` struct in `std.pdb`.
  pub const InlineeSourceLine = struct {

    /// Field of `std.pdb.InlineeSourceLine` with type `u32`.
    inlinee: u32,

    /// Field of `std.pdb.InlineeSourceLine` with type `u32`.
    file_id: u32,

    /// Field of `std.pdb.InlineeSourceLine` with type `u32`.
    source_line_num: u32,
  };

  /// The `std.pdb.InlineeSourceLineEx` struct in `std.pdb`.
  pub const InlineeSourceLineEx = struct {

    /// Field of `std.pdb.InlineeSourceLineEx` with type `u32`.
    inlinee: u32,

    /// Field of `std.pdb.InlineeSourceLineEx` with type `u32`.
    file_id: u32,

    /// Field of `std.pdb.InlineeSourceLineEx` with type `u32`.
    source_line_num: u32,

    /// Field of `std.pdb.InlineeSourceLineEx` with type `u32`.
    count_of_extra_files: u32,
  };

  /// The `std.pdb.BinaryAnnotationOpcode` enum in `std.pdb`.
  pub const BinaryAnnotationOpcode = enum {

    /// Use `.invalid` when a `std.pdb.BinaryAnnotationOpcode` value is expected.
    invalid,

    /// Use `.code_offset` when a `std.pdb.BinaryAnnotationOpcode` value is expected.
    code_offset,

    /// Use `.change_code_offset_base` when a `std.pdb.BinaryAnnotationOpcode` value is expected.
    change_code_offset_base,

    /// Use `.change_code_offset` when a `std.pdb.BinaryAnnotationOpcode` value is expected.
    change_code_offset,

    /// Use `.change_code_length` when a `std.pdb.BinaryAnnotationOpcode` value is expected.
    change_code_length,

    /// Use `.change_file` when a `std.pdb.BinaryAnnotationOpcode` value is expected.
    change_file,

    /// Use `.change_line_offset` when a `std.pdb.BinaryAnnotationOpcode` value is expected.
    change_line_offset,

    /// Use `.change_line_end_delta` when a `std.pdb.BinaryAnnotationOpcode` value is expected.
    change_line_end_delta,

    /// Use `.change_range_kind` when a `std.pdb.BinaryAnnotationOpcode` value is expected.
    change_range_kind,

    /// Use `.change_column_start` when a `std.pdb.BinaryAnnotationOpcode` value is expected.
    change_column_start,

    /// Use `.change_column_end_delta` when a `std.pdb.BinaryAnnotationOpcode` value is expected.
    change_column_end_delta,

    /// Use `.change_code_offset_and_line_offset` when a `std.pdb.BinaryAnnotationOpcode` value is expected.
    change_code_offset_and_line_offset,

    /// Use `.change_code_length_and_code_offset` when a `std.pdb.BinaryAnnotationOpcode` value is expected.
    change_code_length_and_code_offset,

    /// Use `.change_column_end` when a `std.pdb.BinaryAnnotationOpcode` value is expected.
    change_column_end,
  };
};
