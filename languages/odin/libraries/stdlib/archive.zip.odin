import "core:archive/zip"

// Use `import "core:archive/zip"` for zip support. The module provides `append_text`, `apply_zip64`, `close_member` and `close_reader`.
package archive_zip
  // Append text for `archive.zip`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/archive/zip/format.odin#L159)
  append_text :: proc(dst: ^[dynamic]u8, raw: []u8, is_utf8: bool) -> (err: runtime.Allocator_Error)
  // Apply zip64 for `archive.zip`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/archive/zip/format.odin#L89)
  apply_zip64 :: proc(data: []u8, size, compressed_size, offset: ^i64, disk: ^u32) -> (ok: bool)

  // Closes a reader from `open_member` and frees it
  close_member :: proc(reader: io.Reader)

  // Closes a reader and frees its memory
  close_reader :: proc(r: ^Reader)

  // Closes a writer and frees its memory
  close_writer :: proc(zw: ^Writer)

  // Finishes the archive: writes the central directory and, at a path, puts the archive in place
  commit :: proc(zw: ^Writer) -> (err: Error)

  // Starts a new zip archive at a path
  create_from_path :: proc(zw: ^Writer, path: string, options: Writer_Options = {}, allocator := context.allocator) -> (err: Error)

  // Starts a new zip archive on a stream
  create_from_stream :: proc(zw: ^Writer, s: io.Stream, options: Writer_Options = {}, allocator := context.allocator) -> (err: Error)

  // Returns the current member's format details, for what `File_Info` leaves out
  current_entry :: proc(it: ^Iterator) -> (entry: ^Entry)
  // Decode name for `archive.zip`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/archive/zip/format.odin#L145)
  decode_name :: proc(dst: ^[dynamic]u8, raw: []u8, flags: Flags, host: Host, extra: []u8) -> (err: runtime.Allocator_Error)
  // Dos time for `archive.zip`. Usage: `archive_zip.dos_time(dos_time, dos_date, zone)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/archive/zip/format.odin#L227)
  dos_time :: proc(dos_time, dos_date: u16, zone: ^datetime.TZ_Region = nil) -> (t: time.Time)

  // Reads the current member's data into a buffer, decompressed and checked
  extract_current_to_dynamic :: proc(it: ^Iterator, output: ^[dynamic]u8, options := archive.Read_Options{}) -> (err: Error)

  // Writes the current member's data to a writer, decompressed and checked
  extract_current_to_writer :: proc(it: ^Iterator, w: io.Writer, options := archive.Read_Options{}) -> (err: Error)

  // Reads a member's data into a buffer, decompressed and checked
  extract_to_dynamic :: proc(r: ^Reader, handle: archive.Handle, output: ^[dynamic]u8, options := archive.Read_Options{}) -> (err: Error)

  // Writes a member's data to a writer, decompressed and checked
  extract_to_writer :: proc(r: ^Reader, handle: archive.Handle, w: io.Writer, options := archive.Read_Options{}) -> (err: Error)
  // Fill info for `archive.zip`. Updates `fi.crc32`, `fi.dos_attributes` and `fi.encrypted`. [Source](https://github.com/odin-lang/Odin/blob/master/core/archive/zip/format.odin#L175)
  fill_info :: proc(fi: ^archive.File_Info, header: Central_Header, name, central_extra, local_extra: []u8, zone: ^datetime.TZ_Region)

  // Finds a member by path
  find :: proc(r: ^Reader, path: string) -> (fi: archive.File_Info, err: Error)
  // Find end for `archive.zip`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/archive/zip/format.odin#L23)
  find_end :: proc(tail: []u8) -> (pos: int, ok: bool)
  // Find extra for `archive.zip`. When `id == want`, returns `found, true`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/archive/zip/format.odin#L13)
  find_extra :: proc(extra: []u8, want: Extra_ID) -> (data: []u8, ok: bool)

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
  // Method supported for `archive.zip`. Usage: `archive_zip.method_supported(method)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/archive/zip/format.odin#L130)
  method_supported :: proc(method: Method) -> bool
  // Name is UTF8 for `archive.zip`. When `.UTF8 in flags`, returns `true`. [Source](https://github.com/odin-lang/Odin/blob/master/core/archive/zip/format.odin#L138)
  name_is_utf8 :: proc(raw: []u8, flags: Flags, host: Host) -> bool

  // Splits the next extra field off a header's extra data
  next_extra :: proc(extra: ^[]u8) -> (id: Extra_ID, data: []u8, ok: bool)

  // Opens the current member's data as a reader, which decompresses as it is read
  open_current :: proc(it: ^Iterator, options := archive.Read_Options{}) -> (reader: io.Reader, err: Error)

  // Opens a zip archive held in memory
  open_from_bytes :: proc(r: ^Reader, data: []u8, options := compress.Options{}, allocator := context.allocator) -> (err: Error)

  // Opens a zip archive file
  open_from_path :: proc(r: ^Reader, path: string, options := compress.Options{}, allocator := context.allocator, vfs: ^os.File = nil) -> (err: Error)

  // Opens a zip archive from a stream
  open_from_stream :: proc(r: ^Reader, s: io.Stream, options := compress.Options{}, allocator := context.allocator) -> (err: Error)

  // Opens a member's data as a reader, which decompresses as it is read
  open_member :: proc(r: ^Reader, handle: archive.Handle, options := archive.Read_Options{}, allocator := context.allocator) -> (reader: io.Reader, err: Error)
  // Consume central from the `archive.zip` input. Check the parse error before using the result.
  parse_central :: proc(directory: []u8, offset: int) -> (header: Central_Header, name, extra, comment: []u8, next: int, err: Zip_Error)
  // Consume end from the `archive.zip` input. Check `ok` before reading the other returned values.
  parse_end :: proc(b: []u8) -> (end: End_Record, ok: bool)
  // Consume local from the `archive.zip` input. Check `ok` before reading the other returned values.
  parse_local :: proc(b: []u8) -> (header: Local_Header, ok: bool)
  // Consume zip64 end from the `archive.zip` input. Check `ok` before reading the other returned values.
  parse_zip64_end :: proc(b: []u8) -> (end: Zip64_End_Record, ok: bool)
  // Consume zip64 locator from the `archive.zip` input. Check `ok` before reading the other returned values.
  parse_zip64_locator :: proc(b: []u8) -> (locator: Zip64_Locator, ok: bool)

  // Reads the current member's link target, which zip stores as the member's data
  read_link :: proc(it: ^Iterator, options := archive.Read_Options{}, allocator := context.allocator) -> (target: string, err: Error)

  // Exposes an open zip reader as a read-only `^os.File` VFS root
  reader_to_file :: proc(r: ^Reader, options := archive.Read_Options{}) -> (f: ^os.File, err: Error)

  // Removes a member, taking effect at `commit`
  remove_entry :: proc(zw: ^Writer, path: string) -> (err: Error)

  // Renames a member, taking effect at `commit`
  rename_entry :: proc(zw: ^Writer, old_path, new_path: string) -> (err: Error)

  // Opens a zip archive at a path to append, replace, remove or rename members
  update_from_path :: proc(zw: ^Writer, path: string, options: Writer_Options = {}, allocator := context.allocator) -> (err: Error)

  // Opens a zip archive on a stream to append members in place
  update_from_stream :: proc(zw: ^Writer, s: io.Stream, options: Writer_Options = {}, allocator := context.allocator) -> (err: Error)

  // Adds a directory tree: its directories, regular files and symlinks
  write_directory :: proc(zw: ^Writer, dir: string, prefix := "", options: Entry_Options = {}) -> (err: Error)

  // Adds a regular file, stamped with the current time
  write_entry_simple :: proc(zw: ^Writer, name: string, data: Entry_Data = nil, options: Entry_Options = {}) -> (err: Error)

  // Adds a member described by a `File_Info`
  write_entry_with_info :: proc(zw: ^Writer, fi: archive.File_Info, data: Entry_Data = nil, options: Entry_Options = {}) -> (err: Error)

  // Exposes an active zip writer as a writable `^os.File` VFS root
  writer_to_file :: proc(zw: ^Writer, options := archive.Read_Options{}) -> (f: ^os.File, err: Error)
  // Zip method for `archive.zip`. Usage: `archive_zip.zip_method(method)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/archive/zip/format.odin#L114)
  zip_method :: proc(method: Method) -> (m: archive.Method)
