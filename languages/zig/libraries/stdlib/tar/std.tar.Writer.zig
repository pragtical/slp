const std = @import("std");

/// Access `std.tar.Writer` after `const std = @import("std");`.
pub const Writer = struct {

  /// Options for writing file/dir/link. If left empty 0o664 is used for
  /// file mode and current time for mtime.
  pub const Options = struct {

    /// File system permission mode.
    mode: u32,

    /// File system modification time.
    mtime: u64,
  };

  /// Sets prefix for all other write* method paths.
  /// `root` is assumed to use `/` for any path separators.
  pub fn setRoot(w: *Writer, root: []const u8) Error!void { unreachable; }

  /// Call `std.tar.Writer.writeDir(w: *Writer, sub_path: []const u8, options: Options)`. The result type is `Error!void`.
  pub fn writeDir(w: *Writer, sub_path: []const u8, options: Options) Error!void { unreachable; }

  /// Use `std.tar.Writer.WriteFileError` from `std.tar.Writer`. Defined as `Io.Writer.FileError || Error || Io.File.Reader.SizeError`.
  pub const WriteFileError = Io.Writer.FileError || Error || Io.File.Reader.SizeError;

  /// Call `std.tar.Writer.writeFileTimestamp(w: *Writer, sub_path: []const u8, file_reader: *Io.File.Reader, mtime: Io.Timestamp)`. The result type is `WriteFileError!void`.
  pub fn writeFileTimestamp(w: *Writer, sub_path: []const u8, file_reader: *Io.File.Reader, mtime: Io.Timestamp) WriteFileError!void { unreachable; }

  /// Call `std.tar.Writer.writeFile(w: *Writer, sub_path: []const u8, file_reader: *Io.File.Reader, mtime: u64)`. The result type is `WriteFileError!void`.
  pub fn writeFile(w: *Writer, sub_path: []const u8, file_reader: *Io.File.Reader, mtime: u64) WriteFileError!void { unreachable; }

  /// Use `std.tar.Writer.WriteFileStreamError` from `std.tar.Writer`. Defined as `Error || Io.Reader.StreamError`.
  pub const WriteFileStreamError = Error || Io.Reader.StreamError;

  /// Writes file reading file content from `reader`. Reads exactly `size` bytes
  /// from `reader`, or returns `error.EndOfStream`.
  pub fn writeFileStream(w: *Writer, sub_path: []const u8, size: u64, reader: *Io.Reader, options: Options) WriteFileStreamError!void { unreachable; }

  /// Writes file using bytes buffer `content` for size and file content.
  pub fn writeFileBytes(w: *Writer, sub_path: []const u8, content: []const u8, options: Options) Error!void { unreachable; }

  /// Call `std.tar.Writer.writeLink(w: *Writer, sub_path: []const u8, link_name: []const u8, options: Options)`. The result type is `Error!void`.
  pub fn writeLink(w: *Writer, sub_path: []const u8, link_name: []const u8, options: Options) Error!void { unreachable; }

  /// According to the specification, tar should finish with two zero blocks, but
  /// "reasonable system must not assume that such a block exists when reading an
  /// archive". Therefore, the Zig standard library recommends to not call this
  /// function.
  pub fn finishPedantically(w: *Writer) Io.Writer.Error!void { unreachable; }

  /// A struct that is exactly 512 bytes and matches tar file format. This is
  /// intended to be used for outputting tar files; for parsing there is
  /// `std.tar.Header`.
  pub const Header = struct {

    /// The `std.tar.Writer.Header.FileType` enum in `std.tar.Writer.Header`.
    pub const FileType = enum {

      /// Use `.regular` when a `std.tar.Writer.Header.FileType` value is expected.
      regular,

      /// Use `.symbolic_link` when a `std.tar.Writer.Header.FileType` value is expected.
      symbolic_link,

      /// Use `.directory` when a `std.tar.Writer.Header.FileType` value is expected.
      directory,

      /// Use `.gnu_long_name` when a `std.tar.Writer.Header.FileType` value is expected.
      gnu_long_name,

      /// Use `.gnu_long_link` when a `std.tar.Writer.Header.FileType` value is expected.
      gnu_long_link,
    };

    /// Call `std.tar.Writer.Header.init(typeflag: FileType)`. The result type is `Header`.
    pub fn init(typeflag: FileType) Header { unreachable; }

    /// Call `std.tar.Writer.Header.setSize(w: *Header, size: u64)`. The result type is `error{OctalOverflow}!void`.
    pub fn setSize(w: *Header, size: u64) error{OctalOverflow}!void { unreachable; }

    /// Call `std.tar.Writer.Header.setMode(w: *Header, mode: u32)`. The result type is `error{OctalOverflow}!void`.
    pub fn setMode(w: *Header, mode: u32) error{OctalOverflow}!void { unreachable; }

    /// Call `std.tar.Writer.Header.setMtime(w: *Header, mtime: u64)`. The result type is `error{OctalOverflow}!void`.
    pub fn setMtime(w: *Header, mtime: u64) error{OctalOverflow}!void { unreachable; }

    /// Call `std.tar.Writer.Header.updateChecksum(w: *Header)`. The result type is `!void`.
    pub fn updateChecksum(w: *Header) !void { unreachable; }

    /// Call `std.tar.Writer.Header.write(h: *Header, bw: *Io.Writer)`. The result type is `error{ OctalOverflow, WriteFailed }!void`.
    pub fn write(h: *Header, bw: *Io.Writer) error{ OctalOverflow, WriteFailed }!void { unreachable; }

    /// Call `std.tar.Writer.Header.setLinkname(w: *Header, link: []const u8)`. The result type is `!void`.
    pub fn setLinkname(w: *Header, link: []const u8) !void { unreachable; }

    /// Call `std.tar.Writer.Header.setPath(w: *Header, prefix: []const u8, sub_path: []const u8)`. The result type is `!void`.
    pub fn setPath(w: *Header, prefix: []const u8, sub_path: []const u8) !void { unreachable; }
  };
};
