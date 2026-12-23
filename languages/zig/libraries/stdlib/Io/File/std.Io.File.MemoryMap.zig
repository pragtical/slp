const std = @import("std");

/// Memory intended to remain consistent with file contents.
pub const MemoryMap = struct {

  /// Use `std.Io.File.MemoryMap.Section` from `std.Io.File.MemoryMap`. Defined as `if (is_windows) std.os.windows.HANDLE else void`.
  pub const Section = if (is_windows) std.os.windows.HANDLE else void;

  /// Use `std.Io.File.MemoryMap.CreateError` from `std.Io.File.MemoryMap`. See `MemoryMap.zig` for the target-specific definition.
  pub const CreateError = undefined;

  /// The `std.Io.File.MemoryMap.CreateOptions` struct in `std.Io.File.MemoryMap`.
  pub const CreateOptions = struct {

    /// Size of the mapping, in bytes. If this is longer than the file size,
    /// `memory` beyond the file end will be filled with zeroes and it is
    /// unspecified whether, after calling `write`, the file length will be
    /// set to `len` or remain unchanged.
    ///
    /// This value has no minimum alignment requirement, but may gain
    /// efficiency benefits from being a multiple of `File.Stat.block_size`.
    len: usize,

    /// When this has read set to false, bytes that are not modified before a
    /// sync may have the original file contents, or may be set to zero.
    protection: std.process.MemoryProtection,

    /// If set to `true`, allows bytes observed before calling `read` to be
    /// undefined, and bytes unwritten before calling `write` to write
    /// undefined memory to the file.
    undefined_contents: bool,

    /// Prefault the pages. If this option is unsupported, it is silently
    /// ignored. Aside from custom Io implementations, this option is only
    /// supported on Linux and Windows.
    populate: bool,

    /// Asserted to be a multiple of page size which can be obtained via
    /// `std.heap.pageSize`.
    offset: u64,
  };

  /// To release the resources associated with the returned `MemoryMap`, call
  /// `destroy`.
  pub fn create(io: Io, file: File, options: CreateOptions) CreateError!MemoryMap { unreachable; }

  /// If `write` is not called before this function, changes to `memory` may or may
  /// not be synchronized to `file`.
  pub fn destroy(mm: *MemoryMap, io: Io) void { unreachable; }

  /// Use `std.Io.File.MemoryMap.SetLengthError` from `std.Io.File.MemoryMap`. See `MemoryMap.zig` for the target-specific definition.
  pub const SetLengthError = undefined;

  /// Change the size of the mapping. This does not sync the contents. The size
  /// of the file after calling this is unspecified until `write` is called.
  ///
  /// May change the pointer address of `memory`.
  pub fn setLength(mm: *MemoryMap, io: Io, new_len: usize) SetLengthError!void { unreachable; }

  /// Synchronizes the contents of `memory` from `file`.
  pub fn read(mm: *MemoryMap, io: Io) File.ReadPositionalError!void { unreachable; }

  /// Synchronizes the contents of `memory` to `file`.
  ///
  /// If `memory.len` is greater than file size, the bytes beyond the end of the
  /// file may be dropped, or they may be written, extending the size of the
  /// file.
  pub fn write(mm: *MemoryMap, io: Io) File.WritePositionalError!void { unreachable; }
};
