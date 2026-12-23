// `szip` reads and writes ZIP archives in V, using stored or DEFLATE-compressed entries. ZIP64, multi-disk and encrypted archives are unsupported and return an error. Reading validates entry bounds, uncompressed sizes and CRC-32 checksums. New entry names are written as UTF-8 with the ZIP language encoding flag. Appending preserves the encoding flag and raw name bytes of existing entries.
module szip
  // Select one of the compression level alternatives in `compress.szip`. Pass to `szip.open()`.
  pub enum CompressionLevel
  // Select one of the open mode alternatives in `compress.szip`. Pass to `szip.open()`.
  pub enum OpenMode

  // close flushes pending entries; use zip_files or zip_folder when write errors must be returned.
  pub fn (s Zip) close()
  // Close entry using the `compress.szip` API. Use `Zip.close_entry` with the zip state.
  pub fn (s Zip) close_entry()
  // Crc32 using the `compress.szip` API. Use `Zip.crc32` with the zip state.
  pub fn (s Zip) crc32() u32

  // create_entry writes the file at name to the current archive entry.
  pub fn (s Zip) create_entry(name string) !

  // extract_entry writes the current archive entry to path.
  pub fn (s Zip) extract_entry(path string) !
  // Index using the `compress.szip` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn (s Zip) index() !int
  // Test whether the receiver is directory for `Zip`.
  pub fn (s Zip) is_dir() !bool
  // Name using the `compress.szip` API. Use `Zip.name` with the zip state.
  pub fn (s Zip) name() string

  // open_entry finds a name case-insensitively when reading, or appends a new writable entry.
  pub fn (s Zip) open_entry(name string) !
  // Open entry by index using the `compress.szip` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn (s Zip) open_entry_by_index(index int) !

  // read_entry allocates the current entry's bytes; the caller must free the returned buffer.
  pub fn (s Zip) read_entry() !voidptr
  // Read entry buffer using the `compress.szip` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn (s Zip) read_entry_buf(buf voidptr, in_bsize int) !int

  // read_entry_bytes returns the fully validated, decompressed bytes of the
  // current entry. Unlike read_entry_buf, the caller does not have to
  // preallocate from the untrusted central-directory size: the entry is checked
  // against its local header, decompressed and checksum-verified first, and the
  // returned buffer is sized from the actual decoded length. The caller owns
  // the returned array and must free it.
  pub fn (s Zip) read_entry_bytes() ![]u8
  // Size using the `compress.szip` API. Use `Zip.size` with the zip state.
  pub fn (s Zip) size() u64
  // Total using the `compress.szip` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn (s Zip) total() !int

  // write_entry appends bytes to the currently open writable entry.
  pub fn (s Zip) write_entry(data []u8) !

  // extract_zip_to_dir extracts entries beneath dir and reports invalid paths or I/O failures.
  pub fn extract_zip_to_dir(file string, dir string) !bool
  // Open using the `compress.szip` API. Handle failure with `or { ... }` or propagate it with `!`.
  pub fn open(name string, level CompressionLevel, mode OpenMode) !&Zip

  // open_lazy opens a readable archive without decompressing and caching the
  // payload of every entry. Listing entries (total/name/size/is_dir) only
  // needs the central directory, so scanning large archives stays fast; an
  // entry is decoded (and validated) on demand when it is actually read.
  pub fn open_lazy(name string) !&Zip

  // zip_files writes the supplied files to a ZIP archive and reports write failures.
  pub fn zip_files(path_to_file []string, path_to_export_zip string) !

  // zip_folder archives a directory, optionally omitting empty folders.
  pub fn zip_folder(folder string, zip_file string, opt ZipFolderOptions) !
  // Represents zip in `compress.szip`. Returned by `szip.open()` and `szip.open_lazy()`.
  pub struct Zip {
  pub:

    // write state
    current int
    // Entries of `Zip`. Used by `total()` and `open_entry_by_index()`.
    entries []ZipEntry

    // cached file bytes for read
    filedata []u8
    // Level of `Zip`. Returned by `szip.open()` and `szip.open_lazy()`.
    level CompressionLevel
    // Mode of `Zip`. Used by `close()` and `open_entry()`.
    mode OpenMode
    // Path of `Zip`. Returned by `szip.open()` and `szip.open_lazy()`.
    path string
  }
  // Represents zip entry in `compress.szip`. Inspect `crc32`, `csize` and `data` on an instance.
  pub struct ZipEntry {
  pub:
    // Crc32 of `ZipEntry`.
    crc32 u32

    // compressed
    csize u64

    // uncompressed data (for write) / cached (for read)
    data []u8
    // Flags stored as `u16` on `ZipEntry`.
    flags u16
    // Whether `ZipEntry` is directory.
    is_dir bool

    // 0 = stored, 8 = deflate
    method u16
    // Name identifying the `ZipEntry` entry in `compress.szip`.
    name string

    // local header offset
    offset u64

    // uncompressed
    size u64
  }
  // Options for zip folder in `compress.szip`. Pass to `szip.zip_folder()`.
  pub struct ZipFolderOptions {
  pub:
    // Controls omit empty folders for `ZipFolderOptions`. Used by `zip_folder()`.
    omit_empty_folders bool
  }
