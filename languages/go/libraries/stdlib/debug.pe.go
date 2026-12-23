// Package pe implements access to PE (Microsoft Windows Portable Executable) files.
package pe // import "debug/pe"

// A File represents an open PE file.
type File struct{}

  // Embedded field `FileHeader`. Access it with `v.FileHeader` to select this component explicitly.
  FileHeader FileHeader

  // of type *OptionalHeader32 or *OptionalHeader64
  OptionalHeader any

  // Section headers and their contents in file order. Use `Section` to look up a section by name.
  Sections []*Section

  // COFF symbols with auxiliary symbol records removed
  Symbols []*Symbol

  // all COFF symbols (including auxiliary symbol records)
  COFFSymbols []COFFSymbol

  // String data referenced by offsets in the symbol table.
  StringTable StringTable

  // Close closes the [File]. If the [File] was created using [NewFile] directly instead of [Open], Close has no effect.
  func (v File) Close() error

  // Section returns the first section with the given name, or nil if no such section exists.
  func (v File) Section(name string) *Section

  // Read the embedded DWARF debugging sections and return data suitable for source-level inspection.
  func (v File) DWARF() (*dwarf.Data, error)

  // ImportedSymbols returns the names of all symbols referred to by the binary f that are expected to be satisfied by other libraries at dynamic load time. It does not return weak symbols.
  func (v File) ImportedSymbols() ([]string, error)

  // ImportedLibraries returns the names of all libraries referred to by the binary f that are expected to be linked with the binary at dynamic link time.
  func (v File) ImportedLibraries() ([]string, error)

  // COFFSymbolReadSectionDefAux returns a blob of auxiliary information (including COMDAT info) for a section definition symbol. Here 'idx' is the index of a section symbol in the main [COFFSymbol] array for the File. Return value is a pointer to the appropriate aux symbol struct. For more info, see:
  func (v File) COFFSymbolReadSectionDefAux(idx int) (*COFFSymbolAuxFormat5, error)

// Open opens the named file using [os.Open] and prepares it for use as a PE binary.
func Open(name string) (*File, error)

// NewFile creates a new [File] for accessing a PE binary in an underlying reader.
func NewFile(r io.ReaderAt) (*File, error)

// Import directory representation used by `debug/pe`. Inspect `OriginalFirstThunk`, `TimeDateStamp`, `ForwarderChain` and `Name` on the resulting value.
type ImportDirectory struct{}

  // Original first thunk in the PE `ImportDirectory` record. Stored in a 32-bit unsigned field.
  OriginalFirstThunk uint32

  // Timestamp recorded in the PE header. Reproducible builds may use a non-time value.
  TimeDateStamp uint32

  // Forwarder chain in the PE `ImportDirectory` record. Stored in a 32-bit unsigned field.
  ForwarderChain uint32

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name uint32

  // First thunk in the PE `ImportDirectory` record. Stored in a 32-bit unsigned field.
  FirstThunk uint32

// FormatError is unused. The type is retained for compatibility.
type FormatError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v FormatError) Error() string

// Header fields describing the target platform and layout of this executable file.
type FileHeader struct{}

  // Target machine architecture encoded in the COFF file header.
  Machine uint16

  // Number of section headers following the file and optional headers.
  NumberOfSections uint16

  // Timestamp recorded in the PE header. Reproducible builds may use a non-time value.
  TimeDateStamp uint32

  // Byte offset from the start of the file to the COFF symbol table.
  PointerToSymbolTable uint32

  // Number of COFF symbol records, including auxiliary records.
  NumberOfSymbols uint32

  // Size of optional header in the PE `FileHeader` record. Stored in a 16-bit unsigned field.
  SizeOfOptionalHeader uint16

  // Characteristics in the PE `FileHeader` record. Stored in a 16-bit unsigned field.
  Characteristics uint16

// Data directory representation used by `debug/pe`. Inspect `VirtualAddress` and `Size` on the resulting value.
type DataDirectory struct{}

  // Address of the section relative to the image base in memory.
  VirtualAddress uint32

  // Size in the PE `DataDirectory` record. Stored in a 32-bit unsigned field.
  Size uint32

// Optional header32 representation used by `debug/pe`. Inspect `Magic`, `MajorLinkerVersion`, `MinorLinkerVersion` and `SizeOfCode` on the resulting value.
type OptionalHeader32 struct{}

  // File signature identifying the format variant. Inspect the magic before interpreting subsequent header fields.
  Magic uint16

  // Major linker version in the PE `OptionalHeader32` record. Stored in a 8-bit unsigned field.
  MajorLinkerVersion uint8

  // Minor linker version in the PE `OptionalHeader32` record. Stored in a 8-bit unsigned field.
  MinorLinkerVersion uint8

  // Size of code in the PE `OptionalHeader32` record. Stored in a 32-bit unsigned field.
  SizeOfCode uint32

  // Size of initialized data in the PE `OptionalHeader32` record. Stored in a 32-bit unsigned field.
  SizeOfInitializedData uint32

  // Size of uninitialized data in the PE `OptionalHeader32` record. Stored in a 32-bit unsigned field.
  SizeOfUninitializedData uint32

  // Relative virtual address where execution starts when the image is loaded.
  AddressOfEntryPoint uint32

  // Base of code in the PE `OptionalHeader32` record. Stored in a 32-bit unsigned field.
  BaseOfCode uint32

  // Base of data in the PE `OptionalHeader32` record. Stored in a 32-bit unsigned field.
  BaseOfData uint32

  // Preferred virtual address at which the executable image should be loaded.
  ImageBase uint32

  // Section alignment in the PE `OptionalHeader32` record. Stored in a 32-bit unsigned field.
  SectionAlignment uint32

  // File alignment in the PE `OptionalHeader32` record. Stored in a 32-bit unsigned field.
  FileAlignment uint32

  // Major operating system version in the PE `OptionalHeader32` record. Stored in a 16-bit unsigned field.
  MajorOperatingSystemVersion uint16

  // Minor operating system version in the PE `OptionalHeader32` record. Stored in a 16-bit unsigned field.
  MinorOperatingSystemVersion uint16

  // Major image version in the PE `OptionalHeader32` record. Stored in a 16-bit unsigned field.
  MajorImageVersion uint16

  // Minor image version in the PE `OptionalHeader32` record. Stored in a 16-bit unsigned field.
  MinorImageVersion uint16

  // Major subsystem version in the PE `OptionalHeader32` record. Stored in a 16-bit unsigned field.
  MajorSubsystemVersion uint16

  // Minor subsystem version in the PE `OptionalHeader32` record. Stored in a 16-bit unsigned field.
  MinorSubsystemVersion uint16

  // Win 32 version value in the PE `OptionalHeader32` record. Stored in a 32-bit unsigned field.
  Win32VersionValue uint32

  // In-memory size of the image in bytes, including headers and section alignment.
  SizeOfImage uint32

  // Size of headers in the PE `OptionalHeader32` record. Stored in a 32-bit unsigned field.
  SizeOfHeaders uint32

  // Check sum in the PE `OptionalHeader32` record. Stored in a 32-bit unsigned field.
  CheckSum uint32

  // Subsystem in the PE `OptionalHeader32` record. Stored in a 16-bit unsigned field.
  Subsystem uint16

  // Dll characteristics in the PE `OptionalHeader32` record. Stored in a 16-bit unsigned field.
  DllCharacteristics uint16

  // Size of stack reserve in the PE `OptionalHeader32` record. Stored in a 32-bit unsigned field.
  SizeOfStackReserve uint32

  // Size of stack commit in the PE `OptionalHeader32` record. Stored in a 32-bit unsigned field.
  SizeOfStackCommit uint32

  // Size of heap reserve in the PE `OptionalHeader32` record. Stored in a 32-bit unsigned field.
  SizeOfHeapReserve uint32

  // Size of heap commit in the PE `OptionalHeader32` record. Stored in a 32-bit unsigned field.
  SizeOfHeapCommit uint32

  // Loader flags in the PE `OptionalHeader32` record. Stored in a 32-bit unsigned field.
  LoaderFlags uint32

  // Number of rva and sizes in the PE `OptionalHeader32` record. Stored in a 32-bit unsigned field.
  NumberOfRvaAndSizes uint32

  // Data directory in the PE `OptionalHeader32` record. Inspect this field after decoding the corresponding file entry.
  DataDirectory [16]DataDirectory

// Optional header64 representation used by `debug/pe`. Inspect `Magic`, `MajorLinkerVersion`, `MinorLinkerVersion` and `SizeOfCode` on the resulting value.
type OptionalHeader64 struct{}

  // File signature identifying the format variant. Inspect the magic before interpreting subsequent header fields.
  Magic uint16

  // Major linker version in the PE `OptionalHeader64` record. Stored in a 8-bit unsigned field.
  MajorLinkerVersion uint8

  // Minor linker version in the PE `OptionalHeader64` record. Stored in a 8-bit unsigned field.
  MinorLinkerVersion uint8

  // Size of code in the PE `OptionalHeader64` record. Stored in a 32-bit unsigned field.
  SizeOfCode uint32

  // Size of initialized data in the PE `OptionalHeader64` record. Stored in a 32-bit unsigned field.
  SizeOfInitializedData uint32

  // Size of uninitialized data in the PE `OptionalHeader64` record. Stored in a 32-bit unsigned field.
  SizeOfUninitializedData uint32

  // Relative virtual address where execution starts when the image is loaded.
  AddressOfEntryPoint uint32

  // Base of code in the PE `OptionalHeader64` record. Stored in a 32-bit unsigned field.
  BaseOfCode uint32

  // Preferred virtual address at which the executable image should be loaded.
  ImageBase uint64

  // Section alignment in the PE `OptionalHeader64` record. Stored in a 32-bit unsigned field.
  SectionAlignment uint32

  // File alignment in the PE `OptionalHeader64` record. Stored in a 32-bit unsigned field.
  FileAlignment uint32

  // Major operating system version in the PE `OptionalHeader64` record. Stored in a 16-bit unsigned field.
  MajorOperatingSystemVersion uint16

  // Minor operating system version in the PE `OptionalHeader64` record. Stored in a 16-bit unsigned field.
  MinorOperatingSystemVersion uint16

  // Major image version in the PE `OptionalHeader64` record. Stored in a 16-bit unsigned field.
  MajorImageVersion uint16

  // Minor image version in the PE `OptionalHeader64` record. Stored in a 16-bit unsigned field.
  MinorImageVersion uint16

  // Major subsystem version in the PE `OptionalHeader64` record. Stored in a 16-bit unsigned field.
  MajorSubsystemVersion uint16

  // Minor subsystem version in the PE `OptionalHeader64` record. Stored in a 16-bit unsigned field.
  MinorSubsystemVersion uint16

  // Win 32 version value in the PE `OptionalHeader64` record. Stored in a 32-bit unsigned field.
  Win32VersionValue uint32

  // In-memory size of the image in bytes, including headers and section alignment.
  SizeOfImage uint32

  // Size of headers in the PE `OptionalHeader64` record. Stored in a 32-bit unsigned field.
  SizeOfHeaders uint32

  // Check sum in the PE `OptionalHeader64` record. Stored in a 32-bit unsigned field.
  CheckSum uint32

  // Subsystem in the PE `OptionalHeader64` record. Stored in a 16-bit unsigned field.
  Subsystem uint16

  // Dll characteristics in the PE `OptionalHeader64` record. Stored in a 16-bit unsigned field.
  DllCharacteristics uint16

  // Size of stack reserve in the PE `OptionalHeader64` record. Stored in a 64-bit unsigned field.
  SizeOfStackReserve uint64

  // Size of stack commit in the PE `OptionalHeader64` record. Stored in a 64-bit unsigned field.
  SizeOfStackCommit uint64

  // Size of heap reserve in the PE `OptionalHeader64` record. Stored in a 64-bit unsigned field.
  SizeOfHeapReserve uint64

  // Size of heap commit in the PE `OptionalHeader64` record. Stored in a 64-bit unsigned field.
  SizeOfHeapCommit uint64

  // Loader flags in the PE `OptionalHeader64` record. Stored in a 32-bit unsigned field.
  LoaderFlags uint32

  // Number of rva and sizes in the PE `OptionalHeader64` record. Stored in a 32-bit unsigned field.
  NumberOfRvaAndSizes uint32

  // Data directory in the PE `OptionalHeader64` record. Inspect this field after decoding the corresponding file entry.
  DataDirectory [16]DataDirectory

// Image file machine unknown identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_UNKNOWN` in comparisons.
const IMAGE_FILE_MACHINE_UNKNOWN

// Image file machine am33 identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_AM33` in comparisons.
const IMAGE_FILE_MACHINE_AM33

// Image file machine amd64 identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_AMD64` in comparisons.
const IMAGE_FILE_MACHINE_AMD64

// Image file machine arm identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_ARM` in comparisons.
const IMAGE_FILE_MACHINE_ARM

// Image file machine armnt identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_ARMNT` in comparisons.
const IMAGE_FILE_MACHINE_ARMNT

// Image file machine arm64 identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_ARM64` in comparisons.
const IMAGE_FILE_MACHINE_ARM64

// Image file machine ebc identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_EBC` in comparisons.
const IMAGE_FILE_MACHINE_EBC

// Image file machine i386 identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_I386` in comparisons.
const IMAGE_FILE_MACHINE_I386

// Image file machine ia64 identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_IA64` in comparisons.
const IMAGE_FILE_MACHINE_IA64

// Image file machine loongarch32 identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_LOONGARCH32` in comparisons.
const IMAGE_FILE_MACHINE_LOONGARCH32

// Image file machine loongarch64 identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_LOONGARCH64` in comparisons.
const IMAGE_FILE_MACHINE_LOONGARCH64

// Image file machine m32 r identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_M32R` in comparisons.
const IMAGE_FILE_MACHINE_M32R

// Image file machine mips16 identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_MIPS16` in comparisons.
const IMAGE_FILE_MACHINE_MIPS16

// Image file machine mipsfpu identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_MIPSFPU` in comparisons.
const IMAGE_FILE_MACHINE_MIPSFPU

// Image file machine mipsfpu16 identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_MIPSFPU16` in comparisons.
const IMAGE_FILE_MACHINE_MIPSFPU16

// Image file machine powerpc identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_POWERPC` in comparisons.
const IMAGE_FILE_MACHINE_POWERPC

// Image file machine powerpcfp identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_POWERPCFP` in comparisons.
const IMAGE_FILE_MACHINE_POWERPCFP

// Image file machine r4000 identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_R4000` in comparisons.
const IMAGE_FILE_MACHINE_R4000

// Image file machine sh3 identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_SH3` in comparisons.
const IMAGE_FILE_MACHINE_SH3

// Image file machine sh3 dsp identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_SH3DSP` in comparisons.
const IMAGE_FILE_MACHINE_SH3DSP

// Image file machine sh4 identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_SH4` in comparisons.
const IMAGE_FILE_MACHINE_SH4

// Image file machine sh5 identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_SH5` in comparisons.
const IMAGE_FILE_MACHINE_SH5

// Image file machine thumb identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_THUMB` in comparisons.
const IMAGE_FILE_MACHINE_THUMB

// Image file machine wcemipsv2 identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_WCEMIPSV2` in comparisons.
const IMAGE_FILE_MACHINE_WCEMIPSV2

// Image file machine riscv32 identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_RISCV32` in comparisons.
const IMAGE_FILE_MACHINE_RISCV32

// Image file machine riscv64 identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_RISCV64` in comparisons.
const IMAGE_FILE_MACHINE_RISCV64

// Image file machine riscv128 identifier in `debug/pe`. Refer to it as `pe.IMAGE_FILE_MACHINE_RISCV128` in comparisons.
const IMAGE_FILE_MACHINE_RISCV128

// IMAGE_DIRECTORY_ENTRY constants
const IMAGE_DIRECTORY_ENTRY_EXPORT

// IMAGE_DIRECTORY_ENTRY constants
const IMAGE_DIRECTORY_ENTRY_IMPORT

// IMAGE_DIRECTORY_ENTRY constants
const IMAGE_DIRECTORY_ENTRY_RESOURCE

// IMAGE_DIRECTORY_ENTRY constants
const IMAGE_DIRECTORY_ENTRY_EXCEPTION

// IMAGE_DIRECTORY_ENTRY constants
const IMAGE_DIRECTORY_ENTRY_SECURITY

// IMAGE_DIRECTORY_ENTRY constants
const IMAGE_DIRECTORY_ENTRY_BASERELOC

// IMAGE_DIRECTORY_ENTRY constants
const IMAGE_DIRECTORY_ENTRY_DEBUG

// IMAGE_DIRECTORY_ENTRY constants
const IMAGE_DIRECTORY_ENTRY_ARCHITECTURE

// IMAGE_DIRECTORY_ENTRY constants
const IMAGE_DIRECTORY_ENTRY_GLOBALPTR

// IMAGE_DIRECTORY_ENTRY constants
const IMAGE_DIRECTORY_ENTRY_TLS

// IMAGE_DIRECTORY_ENTRY constants
const IMAGE_DIRECTORY_ENTRY_LOAD_CONFIG

// IMAGE_DIRECTORY_ENTRY constants
const IMAGE_DIRECTORY_ENTRY_BOUND_IMPORT

// IMAGE_DIRECTORY_ENTRY constants
const IMAGE_DIRECTORY_ENTRY_IAT

// IMAGE_DIRECTORY_ENTRY constants
const IMAGE_DIRECTORY_ENTRY_DELAY_IMPORT

// IMAGE_DIRECTORY_ENTRY constants
const IMAGE_DIRECTORY_ENTRY_COM_DESCRIPTOR

// Values of IMAGE_FILE_HEADER.Characteristics. These can be combined together.
const IMAGE_FILE_RELOCS_STRIPPED

// Values of IMAGE_FILE_HEADER.Characteristics. These can be combined together.
const IMAGE_FILE_EXECUTABLE_IMAGE

// Values of IMAGE_FILE_HEADER.Characteristics. These can be combined together.
const IMAGE_FILE_LINE_NUMS_STRIPPED

// Values of IMAGE_FILE_HEADER.Characteristics. These can be combined together.
const IMAGE_FILE_LOCAL_SYMS_STRIPPED

// Values of IMAGE_FILE_HEADER.Characteristics. These can be combined together.
const IMAGE_FILE_AGGRESIVE_WS_TRIM

// Values of IMAGE_FILE_HEADER.Characteristics. These can be combined together.
const IMAGE_FILE_LARGE_ADDRESS_AWARE

// Values of IMAGE_FILE_HEADER.Characteristics. These can be combined together.
const IMAGE_FILE_BYTES_REVERSED_LO

// Values of IMAGE_FILE_HEADER.Characteristics. These can be combined together.
const IMAGE_FILE_32BIT_MACHINE

// Values of IMAGE_FILE_HEADER.Characteristics. These can be combined together.
const IMAGE_FILE_DEBUG_STRIPPED

// Values of IMAGE_FILE_HEADER.Characteristics. These can be combined together.
const IMAGE_FILE_REMOVABLE_RUN_FROM_SWAP

// Values of IMAGE_FILE_HEADER.Characteristics. These can be combined together.
const IMAGE_FILE_NET_RUN_FROM_SWAP

// Values of IMAGE_FILE_HEADER.Characteristics. These can be combined together.
const IMAGE_FILE_SYSTEM

// Values of IMAGE_FILE_HEADER.Characteristics. These can be combined together.
const IMAGE_FILE_DLL

// Values of IMAGE_FILE_HEADER.Characteristics. These can be combined together.
const IMAGE_FILE_UP_SYSTEM_ONLY

// Values of IMAGE_FILE_HEADER.Characteristics. These can be combined together.
const IMAGE_FILE_BYTES_REVERSED_HI

// OptionalHeader64.Subsystem and OptionalHeader32.Subsystem values.
const IMAGE_SUBSYSTEM_UNKNOWN

// OptionalHeader64.Subsystem and OptionalHeader32.Subsystem values.
const IMAGE_SUBSYSTEM_NATIVE

// OptionalHeader64.Subsystem and OptionalHeader32.Subsystem values.
const IMAGE_SUBSYSTEM_WINDOWS_GUI

// OptionalHeader64.Subsystem and OptionalHeader32.Subsystem values.
const IMAGE_SUBSYSTEM_WINDOWS_CUI

// OptionalHeader64.Subsystem and OptionalHeader32.Subsystem values.
const IMAGE_SUBSYSTEM_OS2_CUI

// OptionalHeader64.Subsystem and OptionalHeader32.Subsystem values.
const IMAGE_SUBSYSTEM_POSIX_CUI

// OptionalHeader64.Subsystem and OptionalHeader32.Subsystem values.
const IMAGE_SUBSYSTEM_NATIVE_WINDOWS

// OptionalHeader64.Subsystem and OptionalHeader32.Subsystem values.
const IMAGE_SUBSYSTEM_WINDOWS_CE_GUI

// OptionalHeader64.Subsystem and OptionalHeader32.Subsystem values.
const IMAGE_SUBSYSTEM_EFI_APPLICATION

// OptionalHeader64.Subsystem and OptionalHeader32.Subsystem values.
const IMAGE_SUBSYSTEM_EFI_BOOT_SERVICE_DRIVER

// OptionalHeader64.Subsystem and OptionalHeader32.Subsystem values.
const IMAGE_SUBSYSTEM_EFI_RUNTIME_DRIVER

// OptionalHeader64.Subsystem and OptionalHeader32.Subsystem values.
const IMAGE_SUBSYSTEM_EFI_ROM

// OptionalHeader64.Subsystem and OptionalHeader32.Subsystem values.
const IMAGE_SUBSYSTEM_XBOX

// OptionalHeader64.Subsystem and OptionalHeader32.Subsystem values.
const IMAGE_SUBSYSTEM_WINDOWS_BOOT_APPLICATION

// OptionalHeader64.DllCharacteristics and OptionalHeader32.DllCharacteristics values. These can be combined together.
const IMAGE_DLLCHARACTERISTICS_HIGH_ENTROPY_VA

// OptionalHeader64.DllCharacteristics and OptionalHeader32.DllCharacteristics values. These can be combined together.
const IMAGE_DLLCHARACTERISTICS_DYNAMIC_BASE

// OptionalHeader64.DllCharacteristics and OptionalHeader32.DllCharacteristics values. These can be combined together.
const IMAGE_DLLCHARACTERISTICS_FORCE_INTEGRITY

// OptionalHeader64.DllCharacteristics and OptionalHeader32.DllCharacteristics values. These can be combined together.
const IMAGE_DLLCHARACTERISTICS_NX_COMPAT

// OptionalHeader64.DllCharacteristics and OptionalHeader32.DllCharacteristics values. These can be combined together.
const IMAGE_DLLCHARACTERISTICS_NO_ISOLATION

// OptionalHeader64.DllCharacteristics and OptionalHeader32.DllCharacteristics values. These can be combined together.
const IMAGE_DLLCHARACTERISTICS_NO_SEH

// OptionalHeader64.DllCharacteristics and OptionalHeader32.DllCharacteristics values. These can be combined together.
const IMAGE_DLLCHARACTERISTICS_NO_BIND

// OptionalHeader64.DllCharacteristics and OptionalHeader32.DllCharacteristics values. These can be combined together.
const IMAGE_DLLCHARACTERISTICS_APPCONTAINER

// OptionalHeader64.DllCharacteristics and OptionalHeader32.DllCharacteristics values. These can be combined together.
const IMAGE_DLLCHARACTERISTICS_WDM_DRIVER

// OptionalHeader64.DllCharacteristics and OptionalHeader32.DllCharacteristics values. These can be combined together.
const IMAGE_DLLCHARACTERISTICS_GUARD_CF

// OptionalHeader64.DllCharacteristics and OptionalHeader32.DllCharacteristics values. These can be combined together.
const IMAGE_DLLCHARACTERISTICS_TERMINAL_SERVER_AWARE

// SectionHeader32 represents real PE COFF section header.
type SectionHeader32 struct{}

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name [8]uint8

  // Virtual size in the PE `SectionHeader32` record. Stored in a 32-bit unsigned field.
  VirtualSize uint32

  // Address of the section relative to the image base in memory.
  VirtualAddress uint32

  // File-backed size of the section, including padding for file alignment.
  SizeOfRawData uint32

  // File offset of the first byte of the section’s stored data.
  PointerToRawData uint32

  // Pointer to relocations in the PE `SectionHeader32` record. Stored in a 32-bit unsigned field.
  PointerToRelocations uint32

  // Pointer to line numbers in the PE `SectionHeader32` record. Stored in a 32-bit unsigned field.
  PointerToLineNumbers uint32

  // Number of relocations in the PE `SectionHeader32` record. Stored in a 16-bit unsigned field.
  NumberOfRelocations uint16

  // Number of line numbers in the PE `SectionHeader32` record. Stored in a 16-bit unsigned field.
  NumberOfLineNumbers uint16

  // Characteristics in the PE `SectionHeader32` record. Stored in a 32-bit unsigned field.
  Characteristics uint32

// Reloc represents a PE COFF relocation. Each section contains its own relocation list.
type Reloc struct{}

  // Address of the section relative to the image base in memory.
  VirtualAddress uint32

  // Symbol table index in the PE `Reloc` record. Stored in a 32-bit unsigned field.
  SymbolTableIndex uint32

  // Type in the PE `Reloc` record. Stored in a 16-bit unsigned field.
  Type uint16

// SectionHeader is similar to [SectionHeader32] with Name field replaced by Go string.
type SectionHeader struct{}

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name string

  // Virtual size in the PE `SectionHeader` record. Stored in a 32-bit unsigned field.
  VirtualSize uint32

  // Address of the section relative to the image base in memory.
  VirtualAddress uint32

  // Size in the PE `SectionHeader` record. Stored in a 32-bit unsigned field.
  Size uint32

  // Byte offset of this record or its contents within the enclosing file.
  Offset uint32

  // Pointer to relocations in the PE `SectionHeader` record. Stored in a 32-bit unsigned field.
  PointerToRelocations uint32

  // Pointer to line numbers in the PE `SectionHeader` record. Stored in a 32-bit unsigned field.
  PointerToLineNumbers uint32

  // Number of relocations in the PE `SectionHeader` record. Stored in a 16-bit unsigned field.
  NumberOfRelocations uint16

  // Number of line numbers in the PE `SectionHeader` record. Stored in a 16-bit unsigned field.
  NumberOfLineNumbers uint16

  // Characteristics in the PE `SectionHeader` record. Stored in a 32-bit unsigned field.
  Characteristics uint32

// Section provides access to PE COFF section.
type Section struct{}

  // Embedded field `SectionHeader`. Access it with `v.SectionHeader` to select this component explicitly.
  SectionHeader SectionHeader

  // Relocs in the PE `Section` record. Inspect this field after decoding the corresponding file entry.
  Relocs []Reloc

  // Embed ReaderAt for ReadAt method. Do not embed SectionReader directly to avoid having Read and Seek. If a client wants Read and Seek it must use Open() to avoid fighting over the seek offset with other clients.
  ReaderAt io.ReaderAt

  // Data reads and returns the contents of the PE section s.
  func (v Section) Data() ([]byte, error)

  // Open returns a new ReadSeeker reading the PE section s.
  func (v Section) Open() io.ReadSeeker

// Section characteristics flags.
const IMAGE_SCN_CNT_CODE

// Section characteristics flags.
const IMAGE_SCN_CNT_INITIALIZED_DATA

// Section characteristics flags.
const IMAGE_SCN_CNT_UNINITIALIZED_DATA

// Section characteristics flags.
const IMAGE_SCN_LNK_COMDAT

// Section characteristics flags.
const IMAGE_SCN_MEM_DISCARDABLE

// Section characteristics flags.
const IMAGE_SCN_MEM_EXECUTE

// Section characteristics flags.
const IMAGE_SCN_MEM_READ

// Section characteristics flags.
const IMAGE_SCN_MEM_WRITE

// StringTable is a COFF string table.
type StringTable struct{}

  // String extracts string from COFF string table st at offset start.
  func (v StringTable) String(start uint32) (string, error)

// Coff symbol size identifier in `debug/pe`. Refer to it as `pe.COFFSymbolSize` in comparisons.
const COFFSymbolSize

// COFFSymbol represents single COFF symbol table record.
type COFFSymbol struct{}

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name [8]uint8

  // Value in the PE `COFFSymbol` record. Stored in a 32-bit unsigned field.
  Value uint32

  // Section number in the PE `COFFSymbol` record. Inspect this field after decoding the corresponding file entry.
  SectionNumber int16

  // Type in the PE `COFFSymbol` record. Stored in a 16-bit unsigned field.
  Type uint16

  // Storage class in the PE `COFFSymbol` record. Stored in a 8-bit unsigned field.
  StorageClass uint8

  // Number of aux symbols in the PE `COFFSymbol` record. Stored in a 8-bit unsigned field.
  NumberOfAuxSymbols uint8

  // FullName finds real name of symbol sym. Normally name is stored in sym.Name, but if it is longer then 8 characters, it is stored in COFF string table st instead.
  func (v COFFSymbol) FullName(st StringTable) (string, error)

// Symbol is similar to [COFFSymbol] with Name field replaced by Go string. Symbol also does not have NumberOfAuxSymbols.
type Symbol struct{}

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name string

  // Value in the PE `Symbol` record. Stored in a 32-bit unsigned field.
  Value uint32

  // Section number in the PE `Symbol` record. Inspect this field after decoding the corresponding file entry.
  SectionNumber int16

  // Type in the PE `Symbol` record. Stored in a 16-bit unsigned field.
  Type uint16

  // Storage class in the PE `Symbol` record. Stored in a 8-bit unsigned field.
  StorageClass uint8

// COFFSymbolAuxFormat5 describes the expected form of an aux symbol attached to a section definition symbol. The PE format defines a number of different aux symbol formats: format 1 for function definitions, format 2 for .be and .ef symbols, and so on. Format 5 holds extra info associated with a section definition, including number of relocations + line numbers, as well as COMDAT info. See https://docs.microsoft.com/en-us/windows/win32/debug/pe-format#auxiliary-format-5-section-definitions for more on what's going on here.
type COFFSymbolAuxFormat5 struct{}

  // Size in the PE `COFFSymbolAuxFormat5` record. Stored in a 32-bit unsigned field.
  Size uint32

  // Number of relocs in the PE `COFFSymbolAuxFormat5` record. Stored in a 16-bit unsigned field.
  NumRelocs uint16

  // Number of line numbers in the PE `COFFSymbolAuxFormat5` record. Stored in a 16-bit unsigned field.
  NumLineNumbers uint16

  // Checksum in the PE `COFFSymbolAuxFormat5` record. Stored in a 32-bit unsigned field.
  Checksum uint32

  // Sec number of in the PE `COFFSymbolAuxFormat5` record. Stored in a 16-bit unsigned field.
  SecNum uint16

  // Selection in the PE `COFFSymbolAuxFormat5` record. Stored in a 8-bit unsigned field.
  Selection uint8

// These constants make up the possible values for the 'Selection' field in an AuxFormat5.
const IMAGE_COMDAT_SELECT_NODUPLICATES

// These constants make up the possible values for the 'Selection' field in an AuxFormat5.
const IMAGE_COMDAT_SELECT_ANY

// These constants make up the possible values for the 'Selection' field in an AuxFormat5.
const IMAGE_COMDAT_SELECT_SAME_SIZE

// These constants make up the possible values for the 'Selection' field in an AuxFormat5.
const IMAGE_COMDAT_SELECT_EXACT_MATCH

// These constants make up the possible values for the 'Selection' field in an AuxFormat5.
const IMAGE_COMDAT_SELECT_ASSOCIATIVE

// These constants make up the possible values for the 'Selection' field in an AuxFormat5.
const IMAGE_COMDAT_SELECT_LARGEST
