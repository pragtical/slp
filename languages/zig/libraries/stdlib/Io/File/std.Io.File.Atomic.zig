const std = @import("std");

/// Access `std.Io.File.Atomic` after `const std = @import("std");`.
pub const Atomic = struct {

  /// Use `std.Io.File.Atomic.InitError` from `std.Io.File.Atomic`. Defined as `File.OpenError`.
  pub const InitError = File.OpenError;

  /// To release all resources, always call `deinit`, even after a successful
  /// `finish`.
  pub fn deinit(af: *Atomic, io: Io) void { unreachable; }

  /// Use `std.Io.File.Atomic.LinkError` from `std.Io.File.Atomic`. Defined as `File.HardLinkError || Dir.RenamePreserveError`.
  pub const LinkError = File.HardLinkError || Dir.RenamePreserveError;

  /// Atomically materializes the file into place, failing with
  /// `error.PathAlreadyExists` if something already exists there.
  ///
  /// If this operation could not be done with an unnamed temporary file, the
  /// named temporary file will be deleted in a following operation, which may
  /// independently fail. The result of that operation is stored in `delete_err`.
  pub fn link(af: *Atomic, io: Io) LinkError!void { unreachable; }

  /// Use `std.Io.File.Atomic.ReplaceError` from `std.Io.File.Atomic`. Defined as `Dir.RenameError`.
  pub const ReplaceError = Dir.RenameError;

  /// Atomically materializes the file into place, replacing any file that
  /// already exists there.
  ///
  /// Calling this function requires setting `CreateFileAtomicOptions.replace` to
  /// `true`.
  ///
  /// On Windows, this function introduces a period of time where some file
  /// system operations on the destination file will result in
  /// `error.AccessDenied`, including rename operations (such as the one used in
  /// this function).
  pub fn replace(af: *Atomic, io: Io) ReplaceError!void { unreachable; }
};
