// `debug.pe` reads the COFF machine identifier and section headers of Windows Portable Executable (PE) images on any host platform. It accepts PE32 and PE32+ images with DOS and PE signatures; standalone COFF object files are not supported.
module pe

  // Machine types.
  pub const image_file_machine_amd64
  // Image file machine arm64 in `debug.pe`, defined as `u16(0xaa64)`.
  pub const image_file_machine_arm64
  // Image file machine i386 in `debug.pe`, defined as `u16(0x014c)`.
  pub const image_file_machine_i386

  // section_by_name returns the section with the given name, if any.
  pub fn (s File) section_by_name(name string) ?Section

  // new_file parses the machine and section headers of a PE image from `data`.
  // It rejects invalid signatures and truncated headers. The optional header and
  // section contents are not decoded or validated.
  pub fn new_file(data []u8) !File

  // File represents a parsed PE (Portable Executable) file.
  pub struct File {
  pub:
    // Machine of `File`. Returned by `pe.new_file()`.
    machine u16
    // Sections of `File`. Used by `section_by_name()`.
    sections []Section
  }

  // Section represents a PE section.
  pub struct Section {
  pub:
    // Characteristics of `Section`. Returned by `pe.File.section_by_name()`.
    characteristics u32
    // Name identifying the `Section` entry in `debug.pe`. Returned by `pe.File.section_by_name()`.
    name string
    // Pointer to raw data of `Section`. Returned by `pe.File.section_by_name()`.
    pointer_to_raw_data u32
    // Size of raw data of `Section`. Returned by `pe.File.section_by_name()`.
    size_of_raw_data u32
    // Virtual address of `Section`. Returned by `pe.File.section_by_name()`.
    virtual_address u32
    // Virtual size of `Section`. Returned by `pe.File.section_by_name()`.
    virtual_size u32
  }
