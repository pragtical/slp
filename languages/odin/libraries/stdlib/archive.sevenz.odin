import "core:archive/sevenz"

// Use `import "core:archive/sevenz"` for sevenz support. The module provides `close_member`, `close_reader`, `close_writer` and `commit`.
package archive_sevenz

  // Closes a reader from `open_member` and frees it
  close_member :: proc(reader: io.Reader)

  // Closes a reader and frees its memory
  close_reader :: proc(r: ^Reader)

  // Closes a writer and frees its memory
  close_writer :: proc(sw: ^Writer)

  // Finishes the archive: writes the header and, at a path, puts the archive in place
  commit :: proc(sw: ^Writer) -> (err: Error)

  // Starts a new 7z archive at a path
  create_from_path :: proc(sw: ^Writer, path: string, options: Writer_Options = {}, allocator := context.allocator) -> (err: Error)

  // Starts a new 7z archive on a stream
  create_from_stream :: proc(sw: ^Writer, s: io.Stream, options: Writer_Options = {}, allocator := context.allocator) -> (err: Error)

  // Returns the current member's entry in the archive header, for what `File_Info` leaves out
  current_entry :: proc(it: ^Iterator) -> (entry: ^Entry)

  // Reads the current member's data into a buffer, decompressed and checked
  extract_current_to_dynamic :: proc(it: ^Iterator, output: ^[dynamic]u8, options := archive.Read_Options{}) -> (err: Error)

  // Writes the current member's data to a writer, decompressed and checked
  extract_current_to_writer :: proc(it: ^Iterator, w: io.Writer, options := archive.Read_Options{}) -> (err: Error)

  // Reads a member's data into a buffer, decompressed and checked
  extract_to_dynamic :: proc(r: ^Reader, handle: archive.Handle, output: ^[dynamic]u8, options := archive.Read_Options{}) -> (err: Error)

  // Writes a member's data to a writer, decompressed and checked
  extract_to_writer :: proc(r: ^Reader, handle: archive.Handle, w: io.Writer, options := archive.Read_Options{}) -> (err: Error)

  // Finds a member by path
  find :: proc(r: ^Reader, path: string) -> (fi: archive.File_Info, err: Error)

  // Summarizes an archive
  info :: proc(r: ^Reader) -> (info: archive.Archive_Info)

  // Moves to the next member
  iterate :: proc(it: ^Iterator) -> (fi: archive.File_Info, index: int, ok: bool)

  // Creates an iterator over an archive's members, in storage order
  iterator_create :: proc(r: ^Reader) -> (it: Iterator)

  // Destroys an iterator, along with the reader `open_current` returned
  iterator_destroy :: proc(it: ^Iterator)

  // Tells why iteration stopped
  iterator_error :: proc(it: ^Iterator) -> (path: string, err: Error)

  // Returns the LZMA settings 7-Zip uses for a level, for `Writer_Options.lzma`
  lzma_options_7zip :: proc(level: int) -> (options: lzma.Options)

  // Opens the current member's data as a reader, which decompresses as it is read
  open_current :: proc(it: ^Iterator, options := archive.Read_Options{}) -> (reader: io.Reader, err: Error)

  // Opens a 7z archive held in memory
  open_from_bytes :: proc(r: ^Reader, data: []u8, options := compress.Options{}, allocator := context.allocator, read_options := archive.Read_Options{}) -> (err: Error)

  // Opens a 7z archive file
  open_from_path :: proc(r: ^Reader, path: string, options := compress.Options{}, allocator := context.allocator, read_options := archive.Read_Options{}, vfs: ^os.File = nil) -> (err: Error)

  // Opens a 7z archive from a stream
  open_from_stream :: proc(r: ^Reader, s: io.Stream, options := compress.Options{}, allocator := context.allocator, read_options := archive.Read_Options{}) -> (err: Error)

  // Opens a member's data as a reader, which decompresses as it is read
  open_member :: proc(r: ^Reader, handle: archive.Handle, options := archive.Read_Options{}, allocator := context.allocator) -> (reader: io.Reader, err: Error)

  // Reads the current member's link target, which 7z stores as the member's data
  read_link :: proc(it: ^Iterator, options := archive.Read_Options{}, allocator := context.allocator) -> (target: string, err: Error)

  // Exposes an open 7z reader as a read-only `^os.File` VFS root
  reader_to_file :: proc(r: ^Reader, options := archive.Read_Options{}) -> (f: ^os.File, err: Error)

  // Removes a member, taking effect at `commit`
  remove_entry :: proc(sw: ^Writer, path: string) -> (err: Error)

  // Renames a member, taking effect at `commit`
  rename_entry :: proc(sw: ^Writer, old_path, new_path: string) -> (err: Error)

  // Opens a 7z archive at a path to append, replace, remove or rename members
  update_from_path :: proc(sw: ^Writer, path: string, options: Writer_Options = {}, allocator := context.allocator) -> (err: Error)

  // Opens a 7z archive on a stream to append members in place
  update_from_stream :: proc(sw: ^Writer, s: io.Stream, options: Writer_Options = {}, allocator := context.allocator) -> (err: Error)

  // Adds an anti-item: a member that tells 7-Zip, applying this archive as an update, to delete `path`
  write_anti_item :: proc(sw: ^Writer, path: string, directory := false) -> (err: Error)

  // Adds a directory tree: its directories, regular files and symlinks
  write_directory :: proc(sw: ^Writer, dir: string, prefix := "", options: Entry_Options = {}) -> (err: Error)

  // Adds a regular file, stamped with the current time
  write_entry_simple :: proc(sw: ^Writer, name: string, data: Entry_Data = nil, options: Entry_Options = {}) -> (err: Error)

  // Adds a member described by a `File_Info`
  write_entry_with_info :: proc(sw: ^Writer, fi: archive.File_Info, data: Entry_Data = nil, options: Entry_Options = {}) -> (err: Error)

  // Exposes an active 7z writer as a writable `^os.File` VFS root
  writer_to_file :: proc(sw: ^Writer, options := archive.Read_Options{}) -> (f: ^os.File, err: Error)
