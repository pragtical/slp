import "core:archive/tar"

// Use `import "core:archive/tar"` for tar support. The module provides `close_reader`, `close_writer`, `commit` and `create_from_path`.
package archive_tar

  // Closes a reader and frees its memory
  close_reader :: proc(r: ^Reader)

  // Closes a writer and frees its memory
  close_writer :: proc(tw: ^Writer)

  // Finishes the archive: writes the end marker and, at a path, puts the archive in place
  commit :: proc(tw: ^Writer) -> (err: Error)

  // Starts a new tar archive at a path
  create_from_path :: proc(tw: ^Writer, path: string, options: Writer_Options = {}, allocator := context.allocator) -> (err: Error)

  // Starts a new tar archive on a stream
  create_from_stream :: proc(tw: ^Writer, s: io.Stream, options: Writer_Options = {}, allocator := context.allocator) -> (err: Error)

  // Returns the current member's raw header, for what `File_Info` leaves out
  current_entry :: proc(it: ^Iterator) -> (entry: ^Entry)

  // Reads the current member's data into a buffer; a sparse file's holes are filled with zeros
  extract_current_to_dynamic :: proc(it: ^Iterator, output: ^[dynamic]u8) -> (err: Error)

  // Writes the current member's data to a writer; a sparse file's holes are written as zeros
  extract_current_to_writer :: proc(it: ^Iterator, w: io.Writer) -> (err: Error)

  // Reads a member's data into a buffer, moving the reader's position to it
  extract_to_dynamic :: proc(r: ^Reader, handle: archive.Handle, output: ^[dynamic]u8) -> (err: Error)

  // Writes a member's data to a writer, moving the reader's position to it
  extract_to_writer :: proc(r: ^Reader, handle: archive.Handle, w: io.Writer) -> (err: Error)

  // Finds a member by path, moving the reader's position to it
  find :: proc(r: ^Reader, path: string) -> (fi: archive.File_Info, err: Error)

  // Summarizes an archive
  info :: proc(r: ^Reader) -> (info: archive.Archive_Info)

  // Moves to the next member
  iterate :: proc(it: ^Iterator) -> (fi: archive.File_Info, index: int, ok: bool)

  // Creates an iterator over an archive's members, in storage order
  iterator_create :: proc(r: ^Reader) -> (it: Iterator)

  // Destroys an iterator
  iterator_destroy :: proc(it: ^Iterator)

  // Tells why iteration stopped
  iterator_error :: proc(it: ^Iterator) -> (path: string, err: Error)

  // Splits the first pax record off a block of them, such as `Entry.local_records`
  next_record :: proc(records: ^[]u8) -> (key, value: string, ok: bool)

  // Opens the current member's data as a reader, which decompresses as it is read
  open_current :: proc(it: ^Iterator) -> (reader: io.Reader, err: Error)

  // Opens a tar archive held in memory, plain or compressed with gzip, bzip2, LZ4, LZMA, lzip or XZ
  open_from_bytes :: proc(r: ^Reader, data: []u8, options := compress.Options{}, allocator := context.allocator) -> (err: Error)

  // Opens a tar archive file, plain or compressed with gzip, bzip2, LZ4, LZMA, lzip or XZ
  open_from_path :: proc(r: ^Reader, path: string, options := compress.Options{}, allocator := context.allocator) -> (err: Error)

  // Opens a tar archive from a stream, plain or compressed with gzip, bzip2, LZ4, LZMA, lzip or XZ
  open_from_stream :: proc(r: ^Reader, s: io.Stream, options := compress.Options{}, allocator := context.allocator) -> (err: Error)

  // Opens a member's data as a reader, moving the reader's position to it
  open_member :: proc(r: ^Reader, handle: archive.Handle) -> (reader: io.Reader, err: Error)

  // Reads the current member's link target, which tar stores in the header
  read_link :: proc(it: ^Iterator, allocator := context.allocator) -> (target: string, err: Error)

  // Adds a directory tree: its directories, regular files and symlinks
  write_directory :: proc(tw: ^Writer, dir: string, prefix := "") -> (err: Error)

  // Adds a regular file, stamped with the current time
  write_entry_simple :: proc(tw: ^Writer, name: string, data: Entry_Data = nil) -> (err: Error)

  // Adds a member described by a `File_Info`
  write_entry_with_info :: proc(tw: ^Writer, fi: archive.File_Info, data: Entry_Data = nil) -> (err: Error)
