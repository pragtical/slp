// Package macho implements access to Mach-O object files.
package macho // import "debug/macho"

// A FatFile is a Mach-O universal binary that contains at least one architecture.
type FatFile struct{}

  // File signature identifying the format variant. Inspect the magic before interpreting subsequent header fields.
  Magic uint32

  // Arches in the MACHO `FatFile` record. Inspect this field after decoding the corresponding file entry.
  Arches []FatArch

  // Release the file or stream held by `FatFile`. Check the returned error before discarding the handle.
  func (v FatFile) Close() error

// A FatArchHeader represents a fat header for a specific image architecture.
type FatArchHeader struct{}

  // Target CPU architecture encoded in the object file header.
  Cpu Cpu

  // CPU subtype refining the target architecture recorded in the header.
  SubCpu uint32

  // Byte offset of this record or its contents within the enclosing file.
  Offset uint32

  // Size in the MACHO `FatArchHeader` record. Stored in a 32-bit unsigned field.
  Size uint32

  // Required alignment expressed as a power of two for this Mach-O entry.
  Align uint32

// A FatArch is a Mach-O File inside a FatFile.
type FatArch struct{}

  // Embedded field `FatArchHeader`. Access it with `v.FatArchHeader` to select this component explicitly.
  FatArchHeader FatArchHeader

  // Embedded field `*File`. Access it with `v.File` to select this component explicitly.
  File *File

// ErrNotFat is returned from [NewFatFile] or [OpenFat] when the file is not a universal binary but may be a thin binary, based on its magic number.
var ErrNotFat

// NewFatFile creates a new [FatFile] for accessing all the Mach-O images in a universal binary. The Mach-O binary is expected to start at position 0 in the ReaderAt.
func NewFatFile(r io.ReaderAt) (*FatFile, error)

// OpenFat opens the named file using [os.Open] and prepares it for use as a Mach-O universal binary.
func OpenFat(name string) (*FatFile, error)

// A File represents an open Mach-O file.
type File struct{}

  // Embedded field `FileHeader`. Access it with `v.FileHeader` to select this component explicitly.
  FileHeader FileHeader

  // Byte order used for multi-byte fields. Use this when decoding section data.
  ByteOrder binary.ByteOrder

  // Loads in the MACHO `File` record. Inspect this field after decoding the corresponding file entry.
  Loads []Load

  // Section headers and their contents in file order. Use `Section` to look up a section by name.
  Sections []*Section

  // Symtab in the MACHO `File` record. Inspect this field after decoding the corresponding file entry.
  Symtab *Symtab

  // Dysymtab in the MACHO `File` record. Inspect this field after decoding the corresponding file entry.
  Dysymtab *Dysymtab

  // Close closes the [File]. If the [File] was created using [NewFile] directly instead of [Open], Close has no effect.
  func (v File) Close() error

  // Segment returns the first Segment with the given name, or nil if no such segment exists.
  func (v File) Segment(name string) *Segment

  // Section returns the first section with the given name, or nil if no such section exists.
  func (v File) Section(name string) *Section

  // DWARF returns the DWARF debug information for the Mach-O file.
  func (v File) DWARF() (*dwarf.Data, error)

  // ImportedSymbols returns the names of all symbols referred to by the binary f that are expected to be satisfied by other libraries at dynamic load time.
  func (v File) ImportedSymbols() ([]string, error)

  // ImportedLibraries returns the paths of all libraries referred to by the binary f that are expected to be linked with the binary at dynamic link time.
  func (v File) ImportedLibraries() ([]string, error)

// A Load represents any Mach-O load command.
type Load struct{}

  // Raw for `Load`. Returns `[]byte`.
  func (v Load) Raw() []byte

// A LoadBytes is the uninterpreted bytes of a Mach-O load command.
type LoadBytes struct{}

  // Return the original load command bytes, including its header.
  func (v LoadBytes) Raw() []byte

// A SegmentHeader is the header for a Mach-O 32-bit or 64-bit load segment command.
type SegmentHeader struct{}

  // Command in the MACHO `SegmentHeader` record. Inspect this field after decoding the corresponding file entry.
  Cmd LoadCmd

  // Length of the data described by this entry. Check it before slicing the backing buffer.
  Len uint32

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name string

  // Address carried by the record. Use the address family when interpreting its byte representation.
  Addr uint64

  // Number of bytes occupied by the segment in memory, including zero-filled space.
  Memsz uint64

  // Byte offset of this record or its contents within the enclosing file.
  Offset uint64

  // Size in bytes of this segment’s data in the file. The in-memory extent may be larger.
  Filesz uint64

  // Memory protection flags requested when the loader maps this segment.
  Maxprot uint32

  // Memory protection flags requested when the loader maps this segment.
  Prot uint32

  // Number of section headers that follow this segment command.
  Nsect uint32

  // Flag in the MACHO `SegmentHeader` record. Stored in a 32-bit unsigned field.
  Flag uint32

// A Segment represents a Mach-O 32-bit or 64-bit load segment command.
type Segment struct{}

  // Embedded field `LoadBytes`. Access it with `v.LoadBytes` to select this component explicitly.
  LoadBytes LoadBytes

  // Embedded field `SegmentHeader`. Access it with `v.SegmentHeader` to select this component explicitly.
  SegmentHeader SegmentHeader

  // Embed ReaderAt for ReadAt method. Do not embed SectionReader directly to avoid having Read and Seek. If a client wants Read and Seek it must use Open() to avoid fighting over the seek offset with other clients.
  ReaderAt io.ReaderAt

  // Data reads and returns the contents of the segment.
  func (v Segment) Data() ([]byte, error)

  // Open returns a new ReadSeeker reading the segment.
  func (v Segment) Open() io.ReadSeeker

// Section header representation used by `debug/macho`. Inspect `Name`, `Seg`, `Addr` and `Size` on the resulting value.
type SectionHeader struct{}

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name string

  // Name of the segment containing this section.
  Seg string

  // Address carried by the record. Use the address family when interpreting its byte representation.
  Addr uint64

  // Size in the MACHO `SectionHeader` record. Stored in a 64-bit unsigned field.
  Size uint64

  // Byte offset of this record or its contents within the enclosing file.
  Offset uint32

  // Required alignment expressed as a power of two for this Mach-O entry.
  Align uint32

  // File offset of the first relocation for this section.
  Reloff uint32

  // Number of relocation entries for this section.
  Nreloc uint32

  // Bit mask of options or status indicators. Use bitwise AND to test individual flags.
  Flags uint32

// A Reloc represents a Mach-O relocation.
type Reloc struct{}

  // Address carried by the record. Use the address family when interpreting its byte representation.
  Addr uint32

  // Value in the MACHO `Reloc` record. Stored in a 32-bit unsigned field.
  Value uint32

  // when Scattered == false && Extern == true, Value is the symbol number. when Scattered == false && Extern == false, Value is the section number. when Scattered == true, Value is the value that this reloc refers to.
  Type uint8

  // 0=byte, 1=word, 2=long, 3=quad
  Len uint8

  // Pcrel in the MACHO `Reloc` record. Inspect this field after decoding the corresponding file entry.
  Pcrel bool

  // valid if Scattered == false
  Extern bool

  // Scattered in the MACHO `Reloc` record. Inspect this field after decoding the corresponding file entry.
  Scattered bool

// Section representation used by `debug/macho`. Returned by `pe.File.Section()` and `macho.File.Section()`.
type Section struct{}

  // Embedded field `SectionHeader`. Access it with `v.SectionHeader` to select this component explicitly.
  SectionHeader SectionHeader

  // Relocs in the MACHO `Section` record. Inspect this field after decoding the corresponding file entry.
  Relocs []Reloc

  // Embed ReaderAt for ReadAt method. Do not embed SectionReader directly to avoid having Read and Seek. If a client wants Read and Seek it must use Open() to avoid fighting over the seek offset with other clients.
  ReaderAt io.ReaderAt

  // Data reads and returns the contents of the Mach-O section.
  func (v Section) Data() ([]byte, error)

  // Open returns a new ReadSeeker reading the Mach-O section.
  func (v Section) Open() io.ReadSeeker

// A Dylib represents a Mach-O load dynamic library command.
type Dylib struct{}

  // Embedded field `LoadBytes`. Access it with `v.LoadBytes` to select this component explicitly.
  LoadBytes LoadBytes

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name string

  // Time in the MACHO `Dylib` record. Stored in a 32-bit unsigned field.
  Time uint32

  // Current version in the MACHO `Dylib` record. Stored in a 32-bit unsigned field.
  CurrentVersion uint32

  // Compat version in the MACHO `Dylib` record. Stored in a 32-bit unsigned field.
  CompatVersion uint32

// A Symtab represents a Mach-O symbol table command.
type Symtab struct{}

  // Embedded field `LoadBytes`. Access it with `v.LoadBytes` to select this component explicitly.
  LoadBytes LoadBytes

  // Embedded field `SymtabCmd`. Access it with `v.SymtabCmd` to select this component explicitly.
  SymtabCmd SymtabCmd

  // Syms in the MACHO `Symtab` record. Inspect this field after decoding the corresponding file entry.
  Syms []Symbol

// A Dysymtab represents a Mach-O dynamic symbol table command.
type Dysymtab struct{}

  // Embedded field `LoadBytes`. Access it with `v.LoadBytes` to select this component explicitly.
  LoadBytes LoadBytes

  // Embedded field `DysymtabCmd`. Access it with `v.DysymtabCmd` to select this component explicitly.
  DysymtabCmd DysymtabCmd

  // indices into Symtab.Syms
  IndirectSyms []uint32

// A Rpath represents a Mach-O rpath command.
type Rpath struct{}

  // Embedded field `LoadBytes`. Access it with `v.LoadBytes` to select this component explicitly.
  LoadBytes LoadBytes

  // Path in the MACHO `Rpath` record. Inspect this field after decoding the corresponding file entry.
  Path string

// A Symbol is a Mach-O 32-bit or 64-bit symbol table entry.
type Symbol struct{}

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name string

  // Type in the MACHO `Symbol` record. Stored in a 8-bit unsigned field.
  Type uint8

  // Sect in the MACHO `Symbol` record. Stored in a 8-bit unsigned field.
  Sect uint8

  // Desc in the MACHO `Symbol` record. Stored in a 16-bit unsigned field.
  Desc uint16

  // Value in the MACHO `Symbol` record. Stored in a 64-bit unsigned field.
  Value uint64

// FormatError is returned by some operations if the data does not have the correct format for an object file.
type FormatError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v FormatError) Error() string

// Open opens the named file using [os.Open] and prepares it for use as a Mach-O binary.
func Open(name string) (*File, error)

// NewFile creates a new [File] for accessing a Mach-O binary in an underlying reader. The Mach-O binary is expected to start at position 0 in the ReaderAt.
func NewFile(r io.ReaderAt) (*File, error)

// A FileHeader represents a Mach-O file header.
type FileHeader struct{}

  // File signature identifying the format variant. Inspect the magic before interpreting subsequent header fields.
  Magic uint32

  // Target CPU architecture encoded in the object file header.
  Cpu Cpu

  // CPU subtype refining the target architecture recorded in the header.
  SubCpu uint32

  // Type in the MACHO `FileHeader` record. Inspect this field after decoding the corresponding file entry.
  Type Type

  // Number of load commands following the file header.
  Ncmd uint32

  // Cmdsz in the MACHO `FileHeader` record. Stored in a 32-bit unsigned field.
  Cmdsz uint32

  // Bit mask of options or status indicators. Use bitwise AND to test individual flags.
  Flags uint32

// Value `0xfeedface` of type `uint32`. Compare against `macho.Magic32`.
const Magic32 uint32

// Value `0xfeedfacf` of type `uint32`. Compare against `macho.Magic64`.
const Magic64 uint32

// Value `0xcafebabe` of type `uint32`. Compare against `macho.MagicFat`.
const MagicFat uint32

// A Type is the Mach-O file type, e.g. an object file, executable, or dynamic library.
type Type struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Type) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v Type) GoString() string

// Value `1` of type `Type`. Compare against `macho.TypeObj`.
const TypeObj Type

// Value `2` of type `Type`. Compare against `macho.TypeExec`.
const TypeExec Type

// Value `6` of type `Type`. Compare against `macho.TypeDylib`.
const TypeDylib Type

// Value `8` of type `Type`. Compare against `macho.TypeBundle`.
const TypeBundle Type

// A Cpu is a Mach-O cpu type.
type Cpu struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Cpu) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v Cpu) GoString() string

// Value `7` of type `Cpu`. Compare against `macho.Cpu386`.
const Cpu386 Cpu

// Value `Cpu386 | cpuArch64` of type `Cpu`. Compare against `macho.CpuAmd64`.
const CpuAmd64 Cpu

// Value `12` of type `Cpu`. Compare against `macho.CpuArm`.
const CpuArm Cpu

// Value `CpuArm | cpuArch64` of type `Cpu`. Compare against `macho.CpuArm64`.
const CpuArm64 Cpu

// Value `18` of type `Cpu`. Compare against `macho.CpuPpc`.
const CpuPpc Cpu

// Value `CpuPpc | cpuArch64` of type `Cpu`. Compare against `macho.CpuPpc64`.
const CpuPpc64 Cpu

// A LoadCmd is a Mach-O load command.
type LoadCmd struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v LoadCmd) String() string

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v LoadCmd) GoString() string

// Value `0x1` of type `LoadCmd`. Compare against `macho.LoadCmdSegment`.
const LoadCmdSegment LoadCmd

// Value `0x2` of type `LoadCmd`. Compare against `macho.LoadCmdSymtab`.
const LoadCmdSymtab LoadCmd

// Value `0x4` of type `LoadCmd`. Compare against `macho.LoadCmdThread`.
const LoadCmdThread LoadCmd

// thread+stack
const LoadCmdUnixThread LoadCmd

// Value `0xb` of type `LoadCmd`. Compare against `macho.LoadCmdDysymtab`.
const LoadCmdDysymtab LoadCmd

// load dylib command
const LoadCmdDylib LoadCmd

// id dylinker command (not load dylinker command)
const LoadCmdDylinker LoadCmd

// Value `0x19` of type `LoadCmd`. Compare against `macho.LoadCmdSegment64`.
const LoadCmdSegment64 LoadCmd

// Value `0x8000001c` of type `LoadCmd`. Compare against `macho.LoadCmdRpath`.
const LoadCmdRpath LoadCmd

// A Segment32 is a 32-bit Mach-O segment load command.
type Segment32 struct{}

  // Command in the MACHO `Segment32` record. Inspect this field after decoding the corresponding file entry.
  Cmd LoadCmd

  // Length of the data described by this entry. Check it before slicing the backing buffer.
  Len uint32

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name [16]byte

  // Address carried by the record. Use the address family when interpreting its byte representation.
  Addr uint32

  // Number of bytes occupied by the segment in memory, including zero-filled space.
  Memsz uint32

  // Byte offset of this record or its contents within the enclosing file.
  Offset uint32

  // Size in bytes of this segment’s data in the file. The in-memory extent may be larger.
  Filesz uint32

  // Memory protection flags requested when the loader maps this segment.
  Maxprot uint32

  // Memory protection flags requested when the loader maps this segment.
  Prot uint32

  // Number of section headers that follow this segment command.
  Nsect uint32

  // Flag in the MACHO `Segment32` record. Stored in a 32-bit unsigned field.
  Flag uint32

// A Segment64 is a 64-bit Mach-O segment load command.
type Segment64 struct{}

  // Command in the MACHO `Segment64` record. Inspect this field after decoding the corresponding file entry.
  Cmd LoadCmd

  // Length of the data described by this entry. Check it before slicing the backing buffer.
  Len uint32

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name [16]byte

  // Address carried by the record. Use the address family when interpreting its byte representation.
  Addr uint64

  // Number of bytes occupied by the segment in memory, including zero-filled space.
  Memsz uint64

  // Byte offset of this record or its contents within the enclosing file.
  Offset uint64

  // Size in bytes of this segment’s data in the file. The in-memory extent may be larger.
  Filesz uint64

  // Memory protection flags requested when the loader maps this segment.
  Maxprot uint32

  // Memory protection flags requested when the loader maps this segment.
  Prot uint32

  // Number of section headers that follow this segment command.
  Nsect uint32

  // Flag in the MACHO `Segment64` record. Stored in a 32-bit unsigned field.
  Flag uint32

// A SymtabCmd is a Mach-O symbol table command.
type SymtabCmd struct{}

  // Command in the MACHO `SymtabCmd` record. Inspect this field after decoding the corresponding file entry.
  Cmd LoadCmd

  // Length of the data described by this entry. Check it before slicing the backing buffer.
  Len uint32

  // Symoff in the MACHO `SymtabCmd` record. Stored in a 32-bit unsigned field.
  Symoff uint32

  // Nsyms in the MACHO `SymtabCmd` record. Stored in a 32-bit unsigned field.
  Nsyms uint32

  // Stroff in the MACHO `SymtabCmd` record. Stored in a 32-bit unsigned field.
  Stroff uint32

  // Strsize in the MACHO `SymtabCmd` record. Stored in a 32-bit unsigned field.
  Strsize uint32

// A DysymtabCmd is a Mach-O dynamic symbol table command.
type DysymtabCmd struct{}

  // Command in the MACHO `DysymtabCmd` record. Inspect this field after decoding the corresponding file entry.
  Cmd LoadCmd

  // Length of the data described by this entry. Check it before slicing the backing buffer.
  Len uint32

  // Ilocalsym in the MACHO `DysymtabCmd` record. Stored in a 32-bit unsigned field.
  Ilocalsym uint32

  // Nlocalsym in the MACHO `DysymtabCmd` record. Stored in a 32-bit unsigned field.
  Nlocalsym uint32

  // Iextdefsym in the MACHO `DysymtabCmd` record. Stored in a 32-bit unsigned field.
  Iextdefsym uint32

  // Nextdefsym in the MACHO `DysymtabCmd` record. Stored in a 32-bit unsigned field.
  Nextdefsym uint32

  // Iundefsym in the MACHO `DysymtabCmd` record. Stored in a 32-bit unsigned field.
  Iundefsym uint32

  // Nundefsym in the MACHO `DysymtabCmd` record. Stored in a 32-bit unsigned field.
  Nundefsym uint32

  // Tocoffset in the MACHO `DysymtabCmd` record. Stored in a 32-bit unsigned field.
  Tocoffset uint32

  // Ntoc in the MACHO `DysymtabCmd` record. Stored in a 32-bit unsigned field.
  Ntoc uint32

  // Modtaboff in the MACHO `DysymtabCmd` record. Stored in a 32-bit unsigned field.
  Modtaboff uint32

  // Nmodtab in the MACHO `DysymtabCmd` record. Stored in a 32-bit unsigned field.
  Nmodtab uint32

  // Extrefsymoff in the MACHO `DysymtabCmd` record. Stored in a 32-bit unsigned field.
  Extrefsymoff uint32

  // Nextrefsyms in the MACHO `DysymtabCmd` record. Stored in a 32-bit unsigned field.
  Nextrefsyms uint32

  // Indirectsymoff in the MACHO `DysymtabCmd` record. Stored in a 32-bit unsigned field.
  Indirectsymoff uint32

  // Nindirectsyms in the MACHO `DysymtabCmd` record. Stored in a 32-bit unsigned field.
  Nindirectsyms uint32

  // Extreloff in the MACHO `DysymtabCmd` record. Stored in a 32-bit unsigned field.
  Extreloff uint32

  // Nextrel in the MACHO `DysymtabCmd` record. Stored in a 32-bit unsigned field.
  Nextrel uint32

  // Locreloff in the MACHO `DysymtabCmd` record. Stored in a 32-bit unsigned field.
  Locreloff uint32

  // Nlocrel in the MACHO `DysymtabCmd` record. Stored in a 32-bit unsigned field.
  Nlocrel uint32

// A DylibCmd is a Mach-O load dynamic library command.
type DylibCmd struct{}

  // Command in the MACHO `DylibCmd` record. Inspect this field after decoding the corresponding file entry.
  Cmd LoadCmd

  // Length of the data described by this entry. Check it before slicing the backing buffer.
  Len uint32

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name uint32

  // Time in the MACHO `DylibCmd` record. Stored in a 32-bit unsigned field.
  Time uint32

  // Current version in the MACHO `DylibCmd` record. Stored in a 32-bit unsigned field.
  CurrentVersion uint32

  // Compat version in the MACHO `DylibCmd` record. Stored in a 32-bit unsigned field.
  CompatVersion uint32

// A RpathCmd is a Mach-O rpath command.
type RpathCmd struct{}

  // Command in the MACHO `RpathCmd` record. Inspect this field after decoding the corresponding file entry.
  Cmd LoadCmd

  // Length of the data described by this entry. Check it before slicing the backing buffer.
  Len uint32

  // Path in the MACHO `RpathCmd` record. Stored in a 32-bit unsigned field.
  Path uint32

// A Thread is a Mach-O thread state command.
type Thread struct{}

  // Command in the MACHO `Thread` record. Inspect this field after decoding the corresponding file entry.
  Cmd LoadCmd

  // Length of the data described by this entry. Check it before slicing the backing buffer.
  Len uint32

  // Type in the MACHO `Thread` record. Stored in a 32-bit unsigned field.
  Type uint32

  // Data in the MACHO `Thread` record. Inspect this field after decoding the corresponding file entry.
  Data []uint32

// Value `0x1` of type `uint32`. Compare against `macho.FlagNoUndefs`.
const FlagNoUndefs uint32

// Value `0x2` of type `uint32`. Compare against `macho.FlagIncrLink`.
const FlagIncrLink uint32

// Value `0x4` of type `uint32`. Compare against `macho.FlagDyldLink`.
const FlagDyldLink uint32

// Value `0x8` of type `uint32`. Compare against `macho.FlagBindAtLoad`.
const FlagBindAtLoad uint32

// Value `0x10` of type `uint32`. Compare against `macho.FlagPrebound`.
const FlagPrebound uint32

// Value `0x20` of type `uint32`. Compare against `macho.FlagSplitSegs`.
const FlagSplitSegs uint32

// Value `0x40` of type `uint32`. Compare against `macho.FlagLazyInit`.
const FlagLazyInit uint32

// Value `0x80` of type `uint32`. Compare against `macho.FlagTwoLevel`.
const FlagTwoLevel uint32

// Value `0x100` of type `uint32`. Compare against `macho.FlagForceFlat`.
const FlagForceFlat uint32

// Value `0x200` of type `uint32`. Compare against `macho.FlagNoMultiDefs`.
const FlagNoMultiDefs uint32

// Value `0x400` of type `uint32`. Compare against `macho.FlagNoFixPrebinding`.
const FlagNoFixPrebinding uint32

// Value `0x800` of type `uint32`. Compare against `macho.FlagPrebindable`.
const FlagPrebindable uint32

// Value `0x1000` of type `uint32`. Compare against `macho.FlagAllModsBound`.
const FlagAllModsBound uint32

// Value `0x2000` of type `uint32`. Compare against `macho.FlagSubsectionsViaSymbols`.
const FlagSubsectionsViaSymbols uint32

// Value `0x4000` of type `uint32`. Compare against `macho.FlagCanonical`.
const FlagCanonical uint32

// Value `0x8000` of type `uint32`. Compare against `macho.FlagWeakDefines`.
const FlagWeakDefines uint32

// Value `0x10000` of type `uint32`. Compare against `macho.FlagBindsToWeak`.
const FlagBindsToWeak uint32

// Value `0x20000` of type `uint32`. Compare against `macho.FlagAllowStackExecution`.
const FlagAllowStackExecution uint32

// Value `0x40000` of type `uint32`. Compare against `macho.FlagRootSafe`.
const FlagRootSafe uint32

// Value `0x80000` of type `uint32`. Compare against `macho.FlagSetuidSafe`.
const FlagSetuidSafe uint32

// Value `0x100000` of type `uint32`. Compare against `macho.FlagNoReexportedDylibs`.
const FlagNoReexportedDylibs uint32

// Value `0x200000` of type `uint32`. Compare against `macho.FlagPIE`.
const FlagPIE uint32

// Value `0x400000` of type `uint32`. Compare against `macho.FlagDeadStrippableDylib`.
const FlagDeadStrippableDylib uint32

// Value `0x800000` of type `uint32`. Compare against `macho.FlagHasTLVDescriptors`.
const FlagHasTLVDescriptors uint32

// Value `0x1000000` of type `uint32`. Compare against `macho.FlagNoHeapExecution`.
const FlagNoHeapExecution uint32

// Value `0x2000000` of type `uint32`. Compare against `macho.FlagAppExtensionSafe`.
const FlagAppExtensionSafe uint32

// A Section32 is a 32-bit Mach-O section header.
type Section32 struct{}

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name [16]byte

  // Name of the segment containing this section.
  Seg [16]byte

  // Address carried by the record. Use the address family when interpreting its byte representation.
  Addr uint32

  // Size in the MACHO `Section32` record. Stored in a 32-bit unsigned field.
  Size uint32

  // Byte offset of this record or its contents within the enclosing file.
  Offset uint32

  // Required alignment expressed as a power of two for this Mach-O entry.
  Align uint32

  // File offset of the first relocation for this section.
  Reloff uint32

  // Number of relocation entries for this section.
  Nreloc uint32

  // Bit mask of options or status indicators. Use bitwise AND to test individual flags.
  Flags uint32

  // Reserved space preserving the binary layout of `Section32`. Leave this field at its zero value.
  Reserve1 uint32

  // Reserved space preserving the binary layout of `Section32`. Leave this field at its zero value.
  Reserve2 uint32

// A Section64 is a 64-bit Mach-O section header.
type Section64 struct{}

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name [16]byte

  // Name of the segment containing this section.
  Seg [16]byte

  // Address carried by the record. Use the address family when interpreting its byte representation.
  Addr uint64

  // Size in the MACHO `Section64` record. Stored in a 64-bit unsigned field.
  Size uint64

  // Byte offset of this record or its contents within the enclosing file.
  Offset uint32

  // Required alignment expressed as a power of two for this Mach-O entry.
  Align uint32

  // File offset of the first relocation for this section.
  Reloff uint32

  // Number of relocation entries for this section.
  Nreloc uint32

  // Bit mask of options or status indicators. Use bitwise AND to test individual flags.
  Flags uint32

  // Reserved space preserving the binary layout of `Section64`. Leave this field at its zero value.
  Reserve1 uint32

  // Reserved space preserving the binary layout of `Section64`. Leave this field at its zero value.
  Reserve2 uint32

  // Reserved space preserving the binary layout of `Section64`. Leave this field at its zero value.
  Reserve3 uint32

// An Nlist32 is a Mach-O 32-bit symbol table entry.
type Nlist32 struct{}

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name uint32

  // Type in the MACHO `Nlist32` record. Stored in a 8-bit unsigned field.
  Type uint8

  // Sect in the MACHO `Nlist32` record. Stored in a 8-bit unsigned field.
  Sect uint8

  // Desc in the MACHO `Nlist32` record. Stored in a 16-bit unsigned field.
  Desc uint16

  // Value in the MACHO `Nlist32` record. Stored in a 32-bit unsigned field.
  Value uint32

// An Nlist64 is a Mach-O 64-bit symbol table entry.
type Nlist64 struct{}

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name uint32

  // Type in the MACHO `Nlist64` record. Stored in a 8-bit unsigned field.
  Type uint8

  // Sect in the MACHO `Nlist64` record. Stored in a 8-bit unsigned field.
  Sect uint8

  // Desc in the MACHO `Nlist64` record. Stored in a 16-bit unsigned field.
  Desc uint16

  // Value in the MACHO `Nlist64` record. Stored in a 64-bit unsigned field.
  Value uint64

// Regs386 is the Mach-O 386 register structure.
type Regs386 struct{}

  // Ax in the MACHO `Regs386` record. Stored in a 32-bit unsigned field.
  AX uint32

  // Bx in the MACHO `Regs386` record. Stored in a 32-bit unsigned field.
  BX uint32

  // Cx in the MACHO `Regs386` record. Stored in a 32-bit unsigned field.
  CX uint32

  // Dx in the MACHO `Regs386` record. Stored in a 32-bit unsigned field.
  DX uint32

  // Di in the MACHO `Regs386` record. Stored in a 32-bit unsigned field.
  DI uint32

  // Si in the MACHO `Regs386` record. Stored in a 32-bit unsigned field.
  SI uint32

  // Bp in the MACHO `Regs386` record. Stored in a 32-bit unsigned field.
  BP uint32

  // Sp in the MACHO `Regs386` record. Stored in a 32-bit unsigned field.
  SP uint32

  // Ss in the MACHO `Regs386` record. Stored in a 32-bit unsigned field.
  SS uint32

  // Flags in the MACHO `Regs386` record. Stored in a 32-bit unsigned field.
  FLAGS uint32

  // IP in the MACHO `Regs386` record. Stored in a 32-bit unsigned field.
  IP uint32

  // Cs in the MACHO `Regs386` record. Stored in a 32-bit unsigned field.
  CS uint32

  // Ds in the MACHO `Regs386` record. Stored in a 32-bit unsigned field.
  DS uint32

  // Es in the MACHO `Regs386` record. Stored in a 32-bit unsigned field.
  ES uint32

  // Fs in the MACHO `Regs386` record. Stored in a 32-bit unsigned field.
  FS uint32

  // Gs in the MACHO `Regs386` record. Stored in a 32-bit unsigned field.
  GS uint32

// RegsAMD64 is the Mach-O AMD64 register structure.
type RegsAMD64 struct{}

  // Ax in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  AX uint64

  // Bx in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  BX uint64

  // Cx in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  CX uint64

  // Dx in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  DX uint64

  // Di in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  DI uint64

  // Si in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  SI uint64

  // Bp in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  BP uint64

  // Sp in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  SP uint64

  // R 8 in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  R8 uint64

  // R 9 in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  R9 uint64

  // R 10 in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  R10 uint64

  // R 11 in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  R11 uint64

  // R 12 in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  R12 uint64

  // R 13 in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  R13 uint64

  // R 14 in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  R14 uint64

  // R 15 in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  R15 uint64

  // IP in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  IP uint64

  // Flags in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  FLAGS uint64

  // Cs in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  CS uint64

  // Fs in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  FS uint64

  // Gs in the MACHO `RegsAMD64` record. Stored in a 64-bit unsigned field.
  GS uint64

// Reloc type generic representation used by `debug/macho`. Inspect `GoString` and `String` on the resulting value.
type RelocTypeGeneric struct{}

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v RelocTypeGeneric) GoString() string

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v RelocTypeGeneric) String() string

// Value `0` of type `RelocTypeGeneric`. Compare against `macho.GENERIC_RELOC_VANILLA`.
const GENERIC_RELOC_VANILLA RelocTypeGeneric

// Value `1` of type `RelocTypeGeneric`. Compare against `macho.GENERIC_RELOC_PAIR`.
const GENERIC_RELOC_PAIR RelocTypeGeneric

// Value `2` of type `RelocTypeGeneric`. Compare against `macho.GENERIC_RELOC_SECTDIFF`.
const GENERIC_RELOC_SECTDIFF RelocTypeGeneric

// Value `3` of type `RelocTypeGeneric`. Compare against `macho.GENERIC_RELOC_PB_LA_PTR`.
const GENERIC_RELOC_PB_LA_PTR RelocTypeGeneric

// Value `4` of type `RelocTypeGeneric`. Compare against `macho.GENERIC_RELOC_LOCAL_SECTDIFF`.
const GENERIC_RELOC_LOCAL_SECTDIFF RelocTypeGeneric

// Value `5` of type `RelocTypeGeneric`. Compare against `macho.GENERIC_RELOC_TLV`.
const GENERIC_RELOC_TLV RelocTypeGeneric

// Reloc type x86 64 representation used by `debug/macho`. Inspect `GoString` and `String` on the resulting value.
type RelocTypeX86_64 struct{}

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v RelocTypeX86_64) GoString() string

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v RelocTypeX86_64) String() string

// Value `0` of type `RelocTypeX86_64`. Compare against `macho.X86_64_RELOC_UNSIGNED`.
const X86_64_RELOC_UNSIGNED RelocTypeX86_64

// Value `1` of type `RelocTypeX86_64`. Compare against `macho.X86_64_RELOC_SIGNED`.
const X86_64_RELOC_SIGNED RelocTypeX86_64

// Value `2` of type `RelocTypeX86_64`. Compare against `macho.X86_64_RELOC_BRANCH`.
const X86_64_RELOC_BRANCH RelocTypeX86_64

// Value `3` of type `RelocTypeX86_64`. Compare against `macho.X86_64_RELOC_GOT_LOAD`.
const X86_64_RELOC_GOT_LOAD RelocTypeX86_64

// Value `4` of type `RelocTypeX86_64`. Compare against `macho.X86_64_RELOC_GOT`.
const X86_64_RELOC_GOT RelocTypeX86_64

// Value `5` of type `RelocTypeX86_64`. Compare against `macho.X86_64_RELOC_SUBTRACTOR`.
const X86_64_RELOC_SUBTRACTOR RelocTypeX86_64

// Value `6` of type `RelocTypeX86_64`. Compare against `macho.X86_64_RELOC_SIGNED_1`.
const X86_64_RELOC_SIGNED_1 RelocTypeX86_64

// Value `7` of type `RelocTypeX86_64`. Compare against `macho.X86_64_RELOC_SIGNED_2`.
const X86_64_RELOC_SIGNED_2 RelocTypeX86_64

// Value `8` of type `RelocTypeX86_64`. Compare against `macho.X86_64_RELOC_SIGNED_4`.
const X86_64_RELOC_SIGNED_4 RelocTypeX86_64

// Value `9` of type `RelocTypeX86_64`. Compare against `macho.X86_64_RELOC_TLV`.
const X86_64_RELOC_TLV RelocTypeX86_64

// Reloc type arm representation used by `debug/macho`. Inspect `GoString` and `String` on the resulting value.
type RelocTypeARM struct{}

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v RelocTypeARM) GoString() string

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v RelocTypeARM) String() string

// Value `0` of type `RelocTypeARM`. Compare against `macho.ARM_RELOC_VANILLA`.
const ARM_RELOC_VANILLA RelocTypeARM

// Value `1` of type `RelocTypeARM`. Compare against `macho.ARM_RELOC_PAIR`.
const ARM_RELOC_PAIR RelocTypeARM

// Value `2` of type `RelocTypeARM`. Compare against `macho.ARM_RELOC_SECTDIFF`.
const ARM_RELOC_SECTDIFF RelocTypeARM

// Value `3` of type `RelocTypeARM`. Compare against `macho.ARM_RELOC_LOCAL_SECTDIFF`.
const ARM_RELOC_LOCAL_SECTDIFF RelocTypeARM

// Value `4` of type `RelocTypeARM`. Compare against `macho.ARM_RELOC_PB_LA_PTR`.
const ARM_RELOC_PB_LA_PTR RelocTypeARM

// Value `5` of type `RelocTypeARM`. Compare against `macho.ARM_RELOC_BR24`.
const ARM_RELOC_BR24 RelocTypeARM

// Value `6` of type `RelocTypeARM`. Compare against `macho.ARM_THUMB_RELOC_BR22`.
const ARM_THUMB_RELOC_BR22 RelocTypeARM

// Value `7` of type `RelocTypeARM`. Compare against `macho.ARM_THUMB_32BIT_BRANCH`.
const ARM_THUMB_32BIT_BRANCH RelocTypeARM

// Value `8` of type `RelocTypeARM`. Compare against `macho.ARM_RELOC_HALF`.
const ARM_RELOC_HALF RelocTypeARM

// Value `9` of type `RelocTypeARM`. Compare against `macho.ARM_RELOC_HALF_SECTDIFF`.
const ARM_RELOC_HALF_SECTDIFF RelocTypeARM

// Reloc type arm64 representation used by `debug/macho`. Inspect `GoString` and `String` on the resulting value.
type RelocTypeARM64 struct{}

  // Format the value using Go syntax for `fmt` with the `%#v` verb.
  func (v RelocTypeARM64) GoString() string

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v RelocTypeARM64) String() string

// Value `0` of type `RelocTypeARM64`. Compare against `macho.ARM64_RELOC_UNSIGNED`.
const ARM64_RELOC_UNSIGNED RelocTypeARM64

// Value `1` of type `RelocTypeARM64`. Compare against `macho.ARM64_RELOC_SUBTRACTOR`.
const ARM64_RELOC_SUBTRACTOR RelocTypeARM64

// Value `2` of type `RelocTypeARM64`. Compare against `macho.ARM64_RELOC_BRANCH26`.
const ARM64_RELOC_BRANCH26 RelocTypeARM64

// Value `3` of type `RelocTypeARM64`. Compare against `macho.ARM64_RELOC_PAGE21`.
const ARM64_RELOC_PAGE21 RelocTypeARM64

// Value `4` of type `RelocTypeARM64`. Compare against `macho.ARM64_RELOC_PAGEOFF12`.
const ARM64_RELOC_PAGEOFF12 RelocTypeARM64

// Value `5` of type `RelocTypeARM64`. Compare against `macho.ARM64_RELOC_GOT_LOAD_PAGE21`.
const ARM64_RELOC_GOT_LOAD_PAGE21 RelocTypeARM64

// Value `6` of type `RelocTypeARM64`. Compare against `macho.ARM64_RELOC_GOT_LOAD_PAGEOFF12`.
const ARM64_RELOC_GOT_LOAD_PAGEOFF12 RelocTypeARM64

// Value `7` of type `RelocTypeARM64`. Compare against `macho.ARM64_RELOC_POINTER_TO_GOT`.
const ARM64_RELOC_POINTER_TO_GOT RelocTypeARM64

// Value `8` of type `RelocTypeARM64`. Compare against `macho.ARM64_RELOC_TLVP_LOAD_PAGE21`.
const ARM64_RELOC_TLVP_LOAD_PAGE21 RelocTypeARM64

// Value `9` of type `RelocTypeARM64`. Compare against `macho.ARM64_RELOC_TLVP_LOAD_PAGEOFF12`.
const ARM64_RELOC_TLVP_LOAD_PAGEOFF12 RelocTypeARM64

// Value `10` of type `RelocTypeARM64`. Compare against `macho.ARM64_RELOC_ADDEND`.
const ARM64_RELOC_ADDEND RelocTypeARM64
