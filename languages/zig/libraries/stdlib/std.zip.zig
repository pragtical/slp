const std = @import("std");

/// The .ZIP File Format Specification is found here:
///    https://pkwaredownloads.blob.core.windows.net/pem/APPNOTE.txt
///
/// Note that this file uses the abbreviation "cd" for "central directory"
pub const zip = struct {

  /// The `std.zip.CompressionMethod` enum in `std.zip`.
  pub const CompressionMethod = enum {

    /// Use `.store` when a `std.zip.CompressionMethod` value is expected.
    store,

    /// Use `.deflate` when a `std.zip.CompressionMethod` value is expected.
    deflate,
  };

  /// Use `std.zip.central_file_header_sig` from `std.zip`. Defined as `[4]u8{ 'P', 'K', 1, 2 }`.
  pub const central_file_header_sig = [4]u8{ 'P', 'K', 1, 2 };

  /// Use `std.zip.local_file_header_sig` from `std.zip`. Defined as `[4]u8{ 'P', 'K', 3, 4 }`.
  pub const local_file_header_sig = [4]u8{ 'P', 'K', 3, 4 };

  /// Use `std.zip.end_record_sig` from `std.zip`. Defined as `[4]u8{ 'P', 'K', 5, 6 }`.
  pub const end_record_sig = [4]u8{ 'P', 'K', 5, 6 };

  /// Use `std.zip.end_record64_sig` from `std.zip`. Defined as `[4]u8{ 'P', 'K', 6, 6 }`.
  pub const end_record64_sig = [4]u8{ 'P', 'K', 6, 6 };

  /// Use `std.zip.end_locator64_sig` from `std.zip`. Defined as `[4]u8{ 'P', 'K', 6, 7 }`.
  pub const end_locator64_sig = [4]u8{ 'P', 'K', 6, 7 };

  /// The `std.zip.ExtraHeader` enum in `std.zip`.
  pub const ExtraHeader = enum {

    /// Use `.zip64_info` when a `std.zip.ExtraHeader` value is expected.
    zip64_info,
  };

  /// The `std.zip.LocalFileHeader` struct in `std.zip`.
  pub const LocalFileHeader = struct {

    /// Field of `std.zip.LocalFileHeader` with type `[4]u8 align(1)`.
    signature: [4]u8 align(1),

    /// Field of `std.zip.LocalFileHeader` with type `u16 align(1)`.
    version_needed_to_extract: u16 align(1),

    /// Field of `std.zip.LocalFileHeader` with type `GeneralPurposeFlags align(1)`.
    flags: GeneralPurposeFlags align(1),

    /// Field of `std.zip.LocalFileHeader` with type `CompressionMethod align(1)`.
    compression_method: CompressionMethod align(1),

    /// Field of `std.zip.LocalFileHeader` with type `u16 align(1)`.
    last_modification_time: u16 align(1),

    /// Field of `std.zip.LocalFileHeader` with type `u16 align(1)`.
    last_modification_date: u16 align(1),

    /// Field of `std.zip.LocalFileHeader` with type `u32 align(1)`.
    crc32: u32 align(1),

    /// Field of `std.zip.LocalFileHeader` with type `u32 align(1)`.
    compressed_size: u32 align(1),

    /// Field of `std.zip.LocalFileHeader` with type `u32 align(1)`.
    uncompressed_size: u32 align(1),

    /// Field of `std.zip.LocalFileHeader` with type `u16 align(1)`.
    filename_len: u16 align(1),

    /// Field of `std.zip.LocalFileHeader` with type `u16 align(1)`.
    extra_len: u16 align(1),
  };

  /// The `std.zip.CentralDirectoryFileHeader` struct in `std.zip`.
  pub const CentralDirectoryFileHeader = struct {

    /// Field of `std.zip.CentralDirectoryFileHeader` with type `[4]u8 align(1)`.
    signature: [4]u8 align(1),

    /// Field of `std.zip.CentralDirectoryFileHeader` with type `u16 align(1)`.
    version_made_by: u16 align(1),

    /// Field of `std.zip.CentralDirectoryFileHeader` with type `u16 align(1)`.
    version_needed_to_extract: u16 align(1),

    /// Field of `std.zip.CentralDirectoryFileHeader` with type `GeneralPurposeFlags align(1)`.
    flags: GeneralPurposeFlags align(1),

    /// Field of `std.zip.CentralDirectoryFileHeader` with type `CompressionMethod align(1)`.
    compression_method: CompressionMethod align(1),

    /// Field of `std.zip.CentralDirectoryFileHeader` with type `u16 align(1)`.
    last_modification_time: u16 align(1),

    /// Field of `std.zip.CentralDirectoryFileHeader` with type `u16 align(1)`.
    last_modification_date: u16 align(1),

    /// Field of `std.zip.CentralDirectoryFileHeader` with type `u32 align(1)`.
    crc32: u32 align(1),

    /// Field of `std.zip.CentralDirectoryFileHeader` with type `u32 align(1)`.
    compressed_size: u32 align(1),

    /// Field of `std.zip.CentralDirectoryFileHeader` with type `u32 align(1)`.
    uncompressed_size: u32 align(1),

    /// Field of `std.zip.CentralDirectoryFileHeader` with type `u16 align(1)`.
    filename_len: u16 align(1),

    /// Field of `std.zip.CentralDirectoryFileHeader` with type `u16 align(1)`.
    extra_len: u16 align(1),

    /// Field of `std.zip.CentralDirectoryFileHeader` with type `u16 align(1)`.
    comment_len: u16 align(1),

    /// Field of `std.zip.CentralDirectoryFileHeader` with type `u16 align(1)`.
    disk_number: u16 align(1),

    /// Field of `std.zip.CentralDirectoryFileHeader` with type `u16 align(1)`.
    internal_file_attributes: u16 align(1),

    /// Field of `std.zip.CentralDirectoryFileHeader` with type `u32 align(1)`.
    external_file_attributes: u32 align(1),

    /// Field of `std.zip.CentralDirectoryFileHeader` with type `u32 align(1)`.
    local_file_header_offset: u32 align(1),
  };

  /// The `std.zip.EndRecord64` struct in `std.zip`.
  pub const EndRecord64 = struct {

    /// Field of `std.zip.EndRecord64` with type `[4]u8 align(1)`.
    signature: [4]u8 align(1),

    /// Field of `std.zip.EndRecord64` with type `u64 align(1)`.
    end_record_size: u64 align(1),

    /// Field of `std.zip.EndRecord64` with type `u16 align(1)`.
    version_made_by: u16 align(1),

    /// Field of `std.zip.EndRecord64` with type `u16 align(1)`.
    version_needed_to_extract: u16 align(1),

    /// Field of `std.zip.EndRecord64` with type `u32 align(1)`.
    disk_number: u32 align(1),

    /// Field of `std.zip.EndRecord64` with type `u32 align(1)`.
    central_directory_disk_number: u32 align(1),

    /// Field of `std.zip.EndRecord64` with type `u64 align(1)`.
    record_count_disk: u64 align(1),

    /// Field of `std.zip.EndRecord64` with type `u64 align(1)`.
    record_count_total: u64 align(1),

    /// Field of `std.zip.EndRecord64` with type `u64 align(1)`.
    central_directory_size: u64 align(1),

    /// Field of `std.zip.EndRecord64` with type `u64 align(1)`.
    central_directory_offset: u64 align(1),
  };

  /// The `std.zip.EndLocator64` struct in `std.zip`.
  pub const EndLocator64 = struct {

    /// Field of `std.zip.EndLocator64` with type `[4]u8 align(1)`.
    signature: [4]u8 align(1),

    /// Field of `std.zip.EndLocator64` with type `u32 align(1)`.
    zip64_disk_count: u32 align(1),

    /// Field of `std.zip.EndLocator64` with type `u64 align(1)`.
    record_file_offset: u64 align(1),

    /// Field of `std.zip.EndLocator64` with type `u32 align(1)`.
    total_disk_count: u32 align(1),
  };

  /// The `std.zip.EndRecord` struct in `std.zip`.
  pub const EndRecord = struct {

    /// Field of `std.zip.EndRecord` with type `[4]u8 align(1)`.
    signature: [4]u8 align(1),

    /// Field of `std.zip.EndRecord` with type `u16 align(1)`.
    disk_number: u16 align(1),

    /// Field of `std.zip.EndRecord` with type `u16 align(1)`.
    central_directory_disk_number: u16 align(1),

    /// Field of `std.zip.EndRecord` with type `u16 align(1)`.
    record_count_disk: u16 align(1),

    /// Field of `std.zip.EndRecord` with type `u16 align(1)`.
    record_count_total: u16 align(1),

    /// Field of `std.zip.EndRecord` with type `u32 align(1)`.
    central_directory_size: u32 align(1),

    /// Field of `std.zip.EndRecord` with type `u32 align(1)`.
    central_directory_offset: u32 align(1),

    /// Field of `std.zip.EndRecord` with type `u16 align(1)`.
    comment_len: u16 align(1),

    /// Call `std.zip.EndRecord.need_zip64(self: EndRecord)`. The result type is `bool`.
    pub fn need_zip64(self: EndRecord) bool { unreachable; }

    /// Use `std.zip.EndRecord.FindBufferError` from `std.zip.EndRecord`. Defined as `error{ ZipNoEndRecord, ZipTruncated }`.
    pub const FindBufferError = error{ ZipNoEndRecord, ZipTruncated };

    /// TODO audit this logic
    pub fn findBuffer(buffer: []const u8) FindBufferError!EndRecord { unreachable; }

    /// Use `std.zip.EndRecord.FindFileError` from `std.zip.EndRecord`. See `zip.zig` for the target-specific definition.
    pub const FindFileError = undefined;

    /// Call `std.zip.EndRecord.findFile(fr: *File.Reader)`. The result type is `FindFileError!EndRecord`.
    pub fn findFile(fr: *File.Reader) FindFileError!EndRecord { unreachable; }
  };

  /// The `std.zip.Iterator` struct in `std.zip`.
  pub const Iterator = struct {

    /// Field of `std.zip.Iterator` with type `*File.Reader`.
    input: *File.Reader,

    /// Field of `std.zip.Iterator` with type `u64`.
    cd_record_count: u64,

    /// Field of `std.zip.Iterator` with type `u64`.
    cd_zip_offset: u64,

    /// Field of `std.zip.Iterator` with type `u64`.
    cd_size: u64,

    /// Field of `std.zip.Iterator` with type `u64`. Defaults to `0`.
    cd_record_index: u64,

    /// Field of `std.zip.Iterator` with type `u64`. Defaults to `0`.
    cd_record_offset: u64,

    /// Call `std.zip.Iterator.init(input: *File.Reader)`. The result type is `!Iterator`.
    pub fn init(input: *File.Reader) !Iterator { unreachable; }

    /// Call `std.zip.Iterator.next(self: *Iterator)`. The result type is `!?Entry`.
    pub fn next(self: *Iterator) !?Entry { unreachable; }

    /// The `std.zip.Iterator.Entry` struct in `std.zip.Iterator`.
    pub const Entry = struct {

      /// Field of `std.zip.Iterator.Entry` with type `u16`.
      version_needed_to_extract: u16,

      /// Field of `std.zip.Iterator.Entry` with type `GeneralPurposeFlags`.
      flags: GeneralPurposeFlags,

      /// Field of `std.zip.Iterator.Entry` with type `CompressionMethod`.
      compression_method: CompressionMethod,

      /// Field of `std.zip.Iterator.Entry` with type `u16`.
      last_modification_time: u16,

      /// Field of `std.zip.Iterator.Entry` with type `u16`.
      last_modification_date: u16,

      /// Field of `std.zip.Iterator.Entry` with type `u64`.
      header_zip_offset: u64,

      /// Field of `std.zip.Iterator.Entry` with type `u32`.
      crc32: u32,

      /// Field of `std.zip.Iterator.Entry` with type `u32`.
      filename_len: u32,

      /// Field of `std.zip.Iterator.Entry` with type `u64`.
      compressed_size: u64,

      /// Field of `std.zip.Iterator.Entry` with type `u64`.
      uncompressed_size: u64,

      /// Field of `std.zip.Iterator.Entry` with type `u64`.
      file_offset: u64,

      /// Call `std.zip.Iterator.Entry.getFilename(self: Entry, stream: *File.Reader, filename_buf: []u8, options: ExtractOptions)`. The result type is `![]u8`.
      pub fn getFilename(self: Entry, stream: *File.Reader, filename_buf: []u8, options: ExtractOptions) ![]u8 { unreachable; }

      /// Call `std.zip.Iterator.Entry.extractTo(self: Entry, stream: *File.Reader, w: *Writer)`. The result type is `!void`.
      pub fn extractTo(self: Entry, stream: *File.Reader, w: *Writer) !void { unreachable; }

      /// Call `std.zip.Iterator.Entry.extract(self: Entry, stream: *File.Reader, options: ExtractOptions, filename_buf: []u8, dest: Io.Dir)`. The result type is `!void`.
      pub fn extract(self: Entry, stream: *File.Reader, options: ExtractOptions, filename_buf: []u8, dest: Io.Dir) !void { unreachable; }
    };
  };

  /// The `std.zip.Diagnostics` struct in `std.zip`.
  pub const Diagnostics = struct {

    /// Field of `std.zip.Diagnostics` with type `std.mem.Allocator`.
    allocator: std.mem.Allocator,

    /// The common root directory for all extracted files if there is one.
    root_dir: []const u8,

    /// Field of `std.zip.Diagnostics` with type `bool`. Defaults to `false`.
    saw_first_file: bool,

    /// Call `std.zip.Diagnostics.deinit(self: *Diagnostics)`. The result type is `void`.
    pub fn deinit(self: *Diagnostics) void { unreachable; }

    /// Call `std.zip.Diagnostics.nextFilename(self: *Diagnostics, name: []const u8)`. The result type is `error{OutOfMemory}!void`.
    pub fn nextFilename(self: *Diagnostics, name: []const u8) error{OutOfMemory}!void { unreachable; }
  };

  /// The `std.zip.ExtractOptions` struct in `std.zip`.
  pub const ExtractOptions = struct {

    /// Allow filenames within the zip to use backslashes.  Back slashes are normalized
    /// to forward slashes before forwarding them to platform APIs.
    allow_backslashes: bool,

    /// Field of `std.zip.ExtractOptions` with type `?*Diagnostics`. Defaults to `null`.
    diagnostics: ?*Diagnostics,

    /// Field of `std.zip.ExtractOptions` with type `bool`. Defaults to `false`.
    verify_checksums: bool,
  };

  /// Extract the zipped files to the given `dest` directory.
  pub fn extract(dest: Io.Dir, fr: *File.Reader, options: ExtractOptions) !void { unreachable; }
};
