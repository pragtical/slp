// Package plan9obj implements access to Plan 9 a.out object files.
package plan9obj // import "debug/plan9obj"

// A FileHeader represents a Plan 9 a.out file header.
type FileHeader struct{}

  // File signature identifying the format variant. Inspect the magic before interpreting subsequent header fields.
  Magic uint32

  // Bss in the PLAN9OBJ `FileHeader` record. Stored in a 32-bit unsigned field.
  Bss uint32

  // Virtual address at which the loader begins execution.
  Entry uint64

  // Pointer size in the PLAN9OBJ `FileHeader` record. Inspect this field after decoding the corresponding file entry.
  PtrSize int

  // Load address in the PLAN9OBJ `FileHeader` record. Stored in a 64-bit unsigned field.
  LoadAddress uint64

  // Hdr size in the PLAN9OBJ `FileHeader` record. Stored in a 64-bit unsigned field.
  HdrSize uint64

// A File represents an open Plan 9 a.out file.
type File struct{}

  // Embedded field `FileHeader`. Access it with `v.FileHeader` to select this component explicitly.
  FileHeader FileHeader

  // Section headers and their contents in file order. Use `Section` to look up a section by name.
  Sections []*Section

  // Close closes the [File]. If the [File] was created using [NewFile] directly instead of [Open], Close has no effect.
  func (v File) Close() error

  // Symbols returns the symbol table for f.
  func (v File) Symbols() ([]Sym, error)

  // Section returns a section with the given name, or nil if no such section exists.
  func (v File) Section(name string) *Section

// A SectionHeader represents a single Plan 9 a.out section header. This structure doesn't exist on-disk, but eases navigation through the object file.
type SectionHeader struct{}

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name string

  // Size in the PLAN9OBJ `SectionHeader` record. Stored in a 32-bit unsigned field.
  Size uint32

  // Byte offset of this record or its contents within the enclosing file.
  Offset uint32

// A Section represents a single section in a Plan 9 a.out file.
type Section struct{}

  // Embedded field `SectionHeader`. Access it with `v.SectionHeader` to select this component explicitly.
  SectionHeader SectionHeader

  // Embed ReaderAt for ReadAt method. Do not embed SectionReader directly to avoid having Read and Seek. If a client wants Read and Seek it must use Open() to avoid fighting over the seek offset with other clients.
  ReaderAt io.ReaderAt

  // Data reads and returns the contents of the Plan 9 a.out section.
  func (v Section) Data() ([]byte, error)

  // Open returns a new ReadSeeker reading the Plan 9 a.out section.
  func (v Section) Open() io.ReadSeeker

// A Symbol represents an entry in a Plan 9 a.out symbol table section.
type Sym struct{}

  // Value in the PLAN9OBJ `Sym` record. Stored in a 64-bit unsigned field.
  Value uint64

  // Type in the PLAN9OBJ `Sym` record. Inspect this field after decoding the corresponding file entry.
  Type rune

  // Recorded name of this entry. For binary file formats, the reader resolves references to the string table.
  Name string

// Open opens the named file using [os.Open] and prepares it for use as a Plan 9 a.out binary.
func Open(name string) (*File, error)

// NewFile creates a new [File] for accessing a Plan 9 binary in an underlying reader. The Plan 9 binary is expected to start at position 0 in the ReaderAt.
func NewFile(r io.ReaderAt) (*File, error)

// ErrNoSymbols is returned by [File.Symbols] if there is no such section in the File.
var ErrNoSymbols

// 64-bit expanded header
const Magic64

// Magic386 identifier in `debug/plan9obj`. Refer to it as `plan9obj.Magic386` in comparisons.
const Magic386

// Magic amd64 identifier in `debug/plan9obj`. Refer to it as `plan9obj.MagicAMD64` in comparisons.
const MagicAMD64

// Magic arm identifier in `debug/plan9obj`. Refer to it as `plan9obj.MagicARM` in comparisons.
const MagicARM
