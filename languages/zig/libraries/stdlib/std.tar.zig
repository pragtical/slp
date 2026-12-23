const std = @import("std");

/// Tar archive is single ordinary file which can contain many files (or
/// directories, symlinks, ...). It's build by series of blocks each size of 512
/// bytes. First block of each entry is header which defines type, name, size
/// permissions and other attributes. Header is followed by series of blocks of
/// file content, if any that entry has content. Content is padded to the block
/// size, so next header always starts at block boundary.
///
/// This simple format is extended by GNU and POSIX pax extensions to support
/// file names longer than 256 bytes and additional attributes.
///
/// This is not comprehensive tar parser. Here we are only file types needed to
/// support Zig package manager; normal file, directory, symbolic link. And
/// subset of attributes: name, size, permissions.
///
/// GNU tar reference: https://www.gnu.org/software/tar/manual/html_node/Standard.html
/// pax reference: https://pubs.opengroup.org/onlinepubs/9699919799/utilities/pax.html#tag_20_92_13
pub const tar = struct {

  /// Provide this to receive detailed error messages.
  /// When this is provided, some errors which would otherwise be returned
  /// immediately will instead be added to this structure. The API user must check
  /// the errors in diagnostics to know whether the operation succeeded or failed.
  pub const Diagnostics = struct {

    /// Field of `std.tar.Diagnostics` with type `std.mem.Allocator`.
    allocator: std.mem.Allocator,

    /// Field of `std.tar.Diagnostics` with type `std.ArrayList(Error)`. Defaults to `.empty`.
    errors: std.ArrayList(Error),

    /// Field of `std.tar.Diagnostics` with type `usize`. Defaults to `0`.
    entries: usize,

    /// Field of `std.tar.Diagnostics` with type `[]const u8`. Defaults to `""`.
    root_dir: []const u8,

    /// The `std.tar.Diagnostics.Error` union in `std.tar.Diagnostics`.
    pub const Error = union {
    };

    /// Call `std.tar.Diagnostics.deinit(d: *Diagnostics)`. The result type is `void`.
    pub fn deinit(d: *Diagnostics) void { unreachable; }
  };

  /// Deprecated, renamed to `ExtractOptions`.
  pub const PipeOptions = ExtractOptions;

  /// The `std.tar.ExtractOptions` struct in `std.tar`.
  pub const ExtractOptions = struct {

    /// Number of directory levels to skip when extracting files.
    strip_components: u32,

    /// How to handle the "mode" property of files from within the tar file.
    mode_mode: ModeMode,

    /// Prevents creation of empty directories.
    exclude_empty_directories: bool,

    /// Collects error messages during unpacking
    diagnostics: ?*Diagnostics,

    /// The `std.tar.ExtractOptions.ModeMode` enum in `std.tar.ExtractOptions`.
    pub const ModeMode = enum {

      /// The mode from the tar file is completely ignored. Files are created
      /// with the default mode when creating files.
      ignore,

      /// The mode from the tar file is inspected for the owner executable bit
      /// only. This bit is copied to the group and other executable bits.
      /// Other bits of the mode are left as the default when creating files.
      executable_bit_only,
    };
  };

  /// Type of the file returned by iterator `next` method.
  pub const FileKind = enum {

    /// Use `.directory` when a `std.tar.FileKind` value is expected.
    directory,

    /// Use `.sym_link` when a `std.tar.FileKind` value is expected.
    sym_link,

    /// Use `.file` when a `std.tar.FileKind` value is expected.
    file,
  };

  /// Iterator over entries in the tar file represented by reader.
  pub const Iterator = struct {

    /// Field of `std.tar.Iterator` with type `*Io.Reader`.
    reader: *Io.Reader,

    /// Field of `std.tar.Iterator` with type `?*Diagnostics`. Defaults to `null`.
    diagnostics: ?*Diagnostics,

    /// Field of `std.tar.Iterator` with type `[Header.SIZE]u8`. Defaults to `undefined`.
    header_buffer: [Header.SIZE]u8,

    /// Field of `std.tar.Iterator` with type `[]u8`.
    file_name_buffer: []u8,

    /// Field of `std.tar.Iterator` with type `[]u8`.
    link_name_buffer: []u8,

    /// Field of `std.tar.Iterator` with type `usize`. Defaults to `0`.
    padding: usize,

    /// Field of `std.tar.Iterator` with type `u64`. Defaults to `0`.
    unread_file_bytes: u64,

    /// Options for iterator.
    /// Buffers should be provided by the caller.
    pub const Options = struct {

      /// Use a buffer with length `std.fs.max_path_bytes` to match file system capabilities.
      file_name_buffer: []u8,

      /// Use a buffer with length `std.fs.max_path_bytes` to match file system capabilities.
      link_name_buffer: []u8,

      /// Collects error messages during unpacking
      diagnostics: ?*Diagnostics,
    };

    /// Iterates over files in tar archive.
    /// `next` returns each file in tar archive.
    pub fn init(reader: *Io.Reader, options: Options) Iterator { unreachable; }

    /// The `std.tar.Iterator.File` struct in `std.tar.Iterator`.
    pub const File = struct {

      /// Field of `std.tar.Iterator.File` with type `u32`. Defaults to `0`.
      mode: u32,

      /// Field of `std.tar.Iterator.File` with type `FileKind`. Defaults to `.file`.
      kind: FileKind,
    };

    /// Iterates through the tar archive as if it is a series of files.
    /// Internally, the tar format often uses entries (header with optional
    /// content) to add meta data that describes the next file. These
    /// entries should not normally be visible to the outside. As such, this
    /// loop iterates through one or more entries until it collects a all
    /// file attributes.
    pub fn next(self: *Iterator) !?File { unreachable; }

    /// Call `std.tar.Iterator.streamRemaining(it: *Iterator, file: File, w: *Io.Writer)`. The result type is `Io.Reader.StreamError!void`.
    pub fn streamRemaining(it: *Iterator, file: File, w: *Io.Writer) Io.Reader.StreamError!void { unreachable; }
  };

  /// The `std.tar.PaxIterator` struct in `std.tar`.
  pub const PaxIterator = struct {

    /// Field of `std.tar.PaxIterator` with type `*Io.Reader`.
    reader: *Io.Reader,

    /// Call `std.tar.PaxIterator.next(self: *Self)`. The result type is `!?Attribute`.
    pub fn next(self: *Self) !?Attribute { unreachable; }
  };

  /// Deprecated, renamed to `extract`.
  pub const pipeToFileSystem = extract;

  /// Ingests tar file from `reader`, populating file contents within `dir`. If
  /// any file would be extracted outside of `dir`, an error is return instead.
  pub fn extract(io: Io, dir: Io.Dir, reader: *Io.Reader, options: ExtractOptions) !void { unreachable; }
};
