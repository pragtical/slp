// `parse_file(path)!` or `parse_bytes(data)!` reads ELF64 little-endian header fields, section headers, and symbol tables. Other classes, endianness, extended section numbering, invalid headers, and truncated tables return errors. Files without a section table or section names are supported.
module elf

  // Machine names an ELF e_machine architecture. Unlisted architectures map
  // to .unknown. Discriminants are the raw e_machine numbers.
  pub enum Machine

  // SectionType names an ELF section type. Unlisted types map to .unknown.
  pub enum SectionType

  // sections returns all section headers in file order (index 0 is the null
  // section, per the format).
  pub fn (s File) sections() []SectionHeader

  // symbols reads every symtab/dynsym section, resolving names through each
  // table's linked string table. Files without any symbol table are an error.
  pub fn (s File) symbols() ![]Symbol

  // bind returns the symbol binding (upper nibble of info: 0 local, 1 global..).
  pub fn (s Symbol) bind() u8

  // typ returns the symbol type (lower nibble of info: 0 none, 1 object,
  // 2 func..).
  pub fn (s Symbol) typ() u8

  // parse_bytes parses one in-memory ELF64 image.
  pub fn parse_bytes(data []u8) !&File

  // parse_file reads and parses the ELF file at path.
  pub fn parse_file(path string) !&File

  // File is a parsed ELF64 file: header fields plus section headers. It is the
  // V-idiomatic equivalent of Zig's std.elf / Go's debug/elf readers, starting
  // with 64-bit little-endian objects (32-bit and big-endian are clear errors).
  pub struct File {
  pub:
    // Entry of `File`. Returned by `elf.parse_bytes()` and `elf.parse_file()`.
    entry u64
    // Machine of `File`. Returned by `elf.parse_bytes()` and `elf.parse_file()`.
    machine Machine
  }

  // SectionHeader is one decoded ELF64 section header with its resolved name.
  pub struct SectionHeader {
  pub:
    // Address of `SectionHeader`. Returned by `elf.File.sections()`.
    addr u64
    // Align of `SectionHeader`. Returned by `elf.File.sections()`.
    align u64
    // Entsize of `SectionHeader`. Returned by `elf.File.sections()`.
    entsize u64
    // Flags of `SectionHeader`. Returned by `elf.File.sections()`.
    flags u64
    // Info of `SectionHeader`. Returned by `elf.File.sections()`.
    info u32
    // Link of `SectionHeader`. Returned by `elf.File.sections()`.
    link u32
    // Name identifying the `SectionHeader` entry in `encoding.elf`. Returned by `elf.File.sections()`.
    name string
    // Starting offset within the data described by `SectionHeader`. Returned by `elf.File.sections()`.
    offset u64
    // Size of `SectionHeader`. Returned by `elf.File.sections()`.
    size u64
    // Typ of `SectionHeader`. Returned by `elf.File.sections()`.
    typ SectionType
  }

  // Symbol is one decoded ELF64 symbol table entry with its resolved name.
  pub struct Symbol {
  pub:
    // Info of `Symbol`. Used by `bind()` and `typ()`.
    info u8
    // Name identifying the `Symbol` entry in `encoding.elf`. Returned by `elf.File.symbols()`.
    name string
    // Other of `Symbol`. Returned by `elf.File.symbols()`.
    other u8
    // Shndx of `Symbol`. Returned by `elf.File.symbols()`.
    shndx u16
    // Size of `Symbol`. Returned by `elf.File.symbols()`.
    size u64
    // Value stored in this `Symbol` entry, represented by `u64`. Returned by `elf.File.symbols()`.
    value u64
  }
