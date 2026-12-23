import "core:archive"

// Use `import "core:archive"` for archive support. The module provides `check_member_path`, `close`, `close_member` and `extract_all`.
package archive

  // Checks that a member path is safe to extract below a directory
  check_member_path :: proc(path: string, windows := ODIN_OS == .Windows || ODIN_OS == .UEFI) -> (err: Error)

  // Closes an archive and frees its memory
  close :: proc(a: ^Archive)

  // Closes a reader from `open_member` and frees it
  close_member :: proc(r: io.Reader)

  // Extracts every regular file and directory into a directory
  extract_all :: proc(a: ^Archive, dir: string, options := Extract_Options{}, allocator := context.allocator) -> (err: Error)

  // Extracts the current member below the extractor's directory
  extract_current_to_dir :: proc(d: ^Extractor, it: ^Iterator, fi: File_Info, path: string, overwrite := false) -> (err: Error)

  // Reads the current member's data into a buffer, decompressed and checked
  extract_current_to_dynamic :: proc(it: ^Iterator, output: ^[dynamic]u8, options := Read_Options{}) -> (err: Error)

  // Writes the current member's data to a writer, decompressed and checked
  extract_current_to_writer :: proc(it: ^Iterator, w: io.Writer, options := Read_Options{}) -> (err: Error)

  // Extracts the next member that matches a target
  extract_iterate :: proc(it: ^Extract_Iterator) -> (target: ^Target, index: int, ok: bool)

  // Creates an iterator that extracts targets in one pass over an archive
  extract_iterator_create :: proc(a: ^Archive, targets: []Target, options := Extract_Options{}, allocator := context.allocator) -> (it: Extract_Iterator)

  // Destroys an extract iterator
  extract_iterator_destroy :: proc(it: ^Extract_Iterator)

  // Tells why the last `extract_iterate` failed
  extract_iterator_error :: proc(it: ^Extract_Iterator) -> (path: string, err: Error)

  // Extracts targets in one pass over an archive
  extract_many :: proc(a: ^Archive, targets: []Target, options := Extract_Options{}, allocator := context.allocator) -> (err: Error)

  // Reads a member's data into a buffer, decompressed and checked
  extract_to_dynamic :: proc(a: ^Archive, handle: Handle, output: ^[dynamic]u8, options := Read_Options{}) -> (err: Error)

  // Writes a member's data to a writer, decompressed and checked
  extract_to_writer :: proc(a: ^Archive, handle: Handle, w: io.Writer, options := Read_Options{}) -> (err: Error)

  // Creates an extractor, which extracts members into a directory one at a time
  extractor_create :: proc(dir: string, options := Extract_Options{}, allocator := context.allocator) -> (d: Extractor, err: Error)

  // Destroys an extractor
  extractor_destroy :: proc(d: ^Extractor)

  // Clones a member's info, so it outlives the iterator or reader it came from
  file_info_clone :: proc(fi: File_Info, allocator: runtime.Allocator) -> (cloned: File_Info, err: runtime.Allocator_Error)

  // Frees a member's info from `file_info_clone`
  file_info_delete :: proc(fi: File_Info, allocator: runtime.Allocator)

  // Finds a member by path
  find :: proc(a: ^Archive, path: string) -> (fi: File_Info, err: Error)

  // Summarizes an archive
  info :: proc(a: ^Archive) -> (info: Archive_Info)

  // Moves to the next member
  iterate :: proc(it: ^Iterator) -> (fi: File_Info, index: int, ok: bool)

  // Creates an iterator over an archive's members, in storage order
  iterator_create :: proc(a: ^Archive) -> (it: Iterator)

  // Destroys an iterator, along with the reader `open_current` returned
  iterator_destroy :: proc(it: ^Iterator)

  // Tells why iteration stopped
  iterator_error :: proc(it: ^Iterator) -> (path: string, err: Error)

  // Opens the current member's data as a reader, which decompresses as it is read
  open_current :: proc(it: ^Iterator, options := Read_Options{}) -> (r: io.Reader, err: Error)

  // Opens an archive held in memory, detecting its format
  open_from_bytes :: proc(data: []u8, options := compress.Options{}, allocator := context.allocator, read_options := Read_Options{}) -> (a: Archive, err: Error)

  // Opens an archive file, detecting its format
  open_from_path :: proc(path: string, options := compress.Options{}, allocator := context.allocator, read_options := Read_Options{}) -> (a: Archive, err: Error)

  // Opens an archive from a stream, detecting its format
  open_from_stream :: proc(s: io.Stream, options := compress.Options{}, allocator := context.allocator, read_options := Read_Options{}) -> (a: Archive, err: Error)

  // Opens a member's data as a reader, which decompresses as it is read
  open_member :: proc(a: ^Archive, handle: Handle, options := Read_Options{}) -> (r: io.Reader, err: Error)

  // Reads the current member's link target
  read_link :: proc(it: ^Iterator, options := Read_Options{}, allocator := context.allocator) -> (target: string, err: Error)

  // Converts a member's entry type to `os.File_Type`
  to_os_file_type :: proc(fi: File_Info) -> (type: os.File_Type)

  // Converts a member's Unix mode to `os.Permissions`
  to_os_permissions :: proc(fi: File_Info) -> (permissions: os.Permissions)

  // Detects an archive's format from its first bytes
  which :: proc(head: []u8) -> (format: Format)
