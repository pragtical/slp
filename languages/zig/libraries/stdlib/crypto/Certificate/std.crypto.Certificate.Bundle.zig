const std = @import("std");

/// A set of certificates. Typically pre-installed on every operating system,
/// these are "Certificate Authorities" used to validate SSL certificates.
/// This data structure stores certificates in DER-encoded form, all of them
/// concatenated together in the `bytes` array. The `map` field contains an
/// index from the DER-encoded subject name to the index of the containing
/// certificate within `bytes`.
pub const Bundle = struct {

  /// Use `std.crypto.Certificate.Bundle.empty` from `std.crypto.Certificate.Bundle`. Defined as `.{ .map = .empty, .bytes = .empty }`.
  pub const empty: Bundle = .{ .map = .empty, .bytes = .empty };

  /// Use `std.crypto.Certificate.Bundle.VerifyError` from `std.crypto.Certificate.Bundle`. See `Bundle.zig` for the target-specific definition.
  pub const VerifyError = undefined;

  /// Call `std.crypto.Certificate.Bundle.verify(cb: Bundle, subject: Certificate.Parsed, now_sec: i64)`. The result type is `VerifyError!void`.
  pub fn verify(cb: Bundle, subject: Certificate.Parsed, now_sec: i64) VerifyError!void { unreachable; }

  /// The returned bytes become invalid after calling any of the rescan functions
  /// or add functions.
  pub fn find(cb: Bundle, subject_name: []const u8) ?u32 { unreachable; }

  /// Call `std.crypto.Certificate.Bundle.deinit(cb: *Bundle, gpa: Allocator)`. The result type is `void`.
  pub fn deinit(cb: *Bundle, gpa: Allocator) void { unreachable; }

  /// Use `std.crypto.Certificate.Bundle.RescanError` from `std.crypto.Certificate.Bundle`. Defined as `RescanLinuxError || RescanMacError || RescanWithPathError || RescanWindowsError`.
  pub const RescanError = RescanLinuxError || RescanMacError || RescanWithPathError || RescanWindowsError;

  /// Clears the set of certificates and then scans the host operating system
  /// file system standard locations for certificates.
  /// For operating systems that do not have standard CA installations to be
  /// found, this function clears the set of certificates.
  pub fn rescan(cb: *Bundle, gpa: Allocator, io: Io, now: Io.Timestamp) RescanError!void { unreachable; }

  /// Use `std.crypto.Certificate.Bundle.AddCertsFromDirPathError` from `std.crypto.Certificate.Bundle`. Defined as `Io.File.OpenError || AddCertsFromDirError`.
  pub const AddCertsFromDirPathError = Io.File.OpenError || AddCertsFromDirError;

  /// Call `std.crypto.Certificate.Bundle.addCertsFromDirPath(cb: *Bundle, gpa: Allocator, io: Io, dir: Io.Dir, sub_dir_path: []const u8)`. The result type is `AddCertsFromDirPathError!void`.
  pub fn addCertsFromDirPath(cb: *Bundle, gpa: Allocator, io: Io, dir: Io.Dir, sub_dir_path: []const u8) AddCertsFromDirPathError!void { unreachable; }

  /// Call `std.crypto.Certificate.Bundle.addCertsFromDirPathAbsolute(cb: *Bundle, gpa: Allocator, io: Io, now: Io.Timestamp, abs_dir_path: []const u8)`. The result type is `AddCertsFromDirPathError!void`.
  pub fn addCertsFromDirPathAbsolute(cb: *Bundle, gpa: Allocator, io: Io, now: Io.Timestamp, abs_dir_path: []const u8) AddCertsFromDirPathError!void { unreachable; }

  /// Use `std.crypto.Certificate.Bundle.AddCertsFromDirError` from `std.crypto.Certificate.Bundle`. Defined as `AddCertsFromFilePathError`.
  pub const AddCertsFromDirError = AddCertsFromFilePathError;

  /// Call `std.crypto.Certificate.Bundle.addCertsFromDir(cb: *Bundle, gpa: Allocator, io: Io, now: Io.Timestamp, iterable_dir: Io.Dir)`. The result type is `AddCertsFromDirError!void`.
  pub fn addCertsFromDir(cb: *Bundle, gpa: Allocator, io: Io, now: Io.Timestamp, iterable_dir: Io.Dir) AddCertsFromDirError!void { unreachable; }

  /// Use `std.crypto.Certificate.Bundle.AddCertsFromFilePathError` from `std.crypto.Certificate.Bundle`. Defined as `Io.File.OpenError || AddCertsFromFileError`.
  pub const AddCertsFromFilePathError = Io.File.OpenError || AddCertsFromFileError;

  /// Call `std.crypto.Certificate.Bundle.addCertsFromFilePathAbsolute(cb: *Bundle, gpa: Allocator, io: Io, now: Io.Timestamp, abs_file_path: []const u8)`. The result type is `AddCertsFromFilePathError!void`.
  pub fn addCertsFromFilePathAbsolute(cb: *Bundle, gpa: Allocator, io: Io, now: Io.Timestamp, abs_file_path: []const u8) AddCertsFromFilePathError!void { unreachable; }

  /// Call `std.crypto.Certificate.Bundle.addCertsFromFilePath(cb: *Bundle, gpa: Allocator, io: Io, now: Io.Timestamp, dir: Io.Dir, sub_file_path: []const u8)`. The result type is `AddCertsFromFilePathError!void`.
  pub fn addCertsFromFilePath(cb: *Bundle, gpa: Allocator, io: Io, now: Io.Timestamp, dir: Io.Dir, sub_file_path: []const u8) AddCertsFromFilePathError!void { unreachable; }

  /// Use `std.crypto.Certificate.Bundle.AddCertsFromFileError` from `std.crypto.Certificate.Bundle`. See `Bundle.zig` for the target-specific definition.
  pub const AddCertsFromFileError = undefined;

  /// Call `std.crypto.Certificate.Bundle.addCertsFromFile(cb: *Bundle, gpa: Allocator, file_reader: *Io.File.Reader, now_sec: i64)`. The result type is `AddCertsFromFileError!void`.
  pub fn addCertsFromFile(cb: *Bundle, gpa: Allocator, file_reader: *Io.File.Reader, now_sec: i64) AddCertsFromFileError!void { unreachable; }

  /// Use `std.crypto.Certificate.Bundle.ParseCertError` from `std.crypto.Certificate.Bundle`. Defined as `Allocator.Error || Certificate.ParseError`.
  pub const ParseCertError = Allocator.Error || Certificate.ParseError;

  /// Call `std.crypto.Certificate.Bundle.parseCert(cb: *Bundle, gpa: Allocator, decoded_start: u32, now_sec: i64)`. The result type is `ParseCertError!void`.
  pub fn parseCert(cb: *Bundle, gpa: Allocator, decoded_start: u32, now_sec: i64) ParseCertError!void { unreachable; }
};
