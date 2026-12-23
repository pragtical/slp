// `debug.macho` reads 64-bit Mach-O headers and `LC_SEGMENT_64` section metadata on any host platform. Both little-endian and big-endian files are supported.
module macho
  // Magic 32 in `debug.macho`, defined as `u32(0xFEEDFACE)`.
  pub const magic_32

  // Magic numbers.
  pub const magic_64
  // Magic fat in `debug.macho`, defined as `u32(0xCAFEBABE)`.
  pub const magic_fat

  // new_file parses a 64-bit Mach-O file in either byte order from `data`.
  // Invalid or truncated load commands return an error. Section contents are not
  // decoded or validated. Fat binaries and 32-bit Mach-O files are not supported.
  pub fn new_file(data []u8) !File

  // File contains the header and section metadata of a 64-bit Mach-O file.
  pub struct File {
  pub:
    // Header of `File`. Returned by `macho.new_file()`.
    header Header
    // Sections of `File`. Iterate over `obj.sections` or inspect `obj.sections.len` before indexing.
    sections []Section
  }

  // Header contains the fields of a 64-bit Mach-O header, in host byte order.
  pub struct Header {
  pub:
    // CPU subtype of `Header`. Header contains the fields of a 64-bit Mach-O header, in host byte order.
    cpu_subtype i32
    // CPU type of `Header`. Header contains the fields of a 64-bit Mach-O header, in host byte order.
    cpu_type i32
    // File type of `Header`. Header contains the fields of a 64-bit Mach-O header, in host byte order.
    file_type u32
    // Flags of `Header`. Header contains the fields of a 64-bit Mach-O header, in host byte order.
    flags u32
    // Magic of `Header`. Header contains the fields of a 64-bit Mach-O header, in host byte order.
    magic u32
    // Number of cmds tracked by `Header`. Header contains the fields of a 64-bit Mach-O header, in host byte order.
    num_cmds u32
    // Size cmds of `Header`. Header contains the fields of a 64-bit Mach-O header, in host byte order.
    size_cmds u32
  }

  // Section describes a section from an LC_SEGMENT_64 command.
  pub struct Section {
  pub:
    // Address of `Section`. Section describes a section from an LC_SEGMENT_64 command.
    addr u64
    // Name identifying the `Section` entry in `debug.macho`. Section describes a section from an LC_SEGMENT_64 command.
    name string
    // Starting offset within the data described by `Section`. Section describes a section from an LC_SEGMENT_64 command.
    offset u32
    // Segname of `Section`. Section describes a section from an LC_SEGMENT_64 command.
    segname string
    // Size of `Section`. Section describes a section from an LC_SEGMENT_64 command.
    size u64
  }
