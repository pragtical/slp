const std = @import("std");

/// WriteFile is used to create a directory in an appropriate location inside
/// the local cache which has a set of files that have either been generated
/// during the build, or are copied from the source package.
pub const WriteFile = struct {

  /// Use `std.Build.Step.WriteFile.base_tag` from `std.Build.Step.WriteFile`. Defined as `.write_file`.
  pub const base_tag: Step.Tag = .write_file;

  /// The `std.Build.Step.WriteFile.Mode` union in `std.Build.Step.WriteFile`.
  pub const Mode = union {

    /// Default mode. Integrates with the cache system. The directory should be
    /// read-only during the make phase. Any different inputs result in
    /// different "o" subdirectory.
    whole_cached,

    /// In this mode, the directory will be placed inside "tmp" rather than
    /// "o", and caching will be skipped. During the `make` phase, the step
    /// will always do all the file system operations, and on successful build
    /// completion, the dir will be deleted along with all other tmp
    /// directories. The directory is therefore eligible to be used for
    /// mutations by other steps.
    tmp,

    /// The operations will not be performed against a freshly created
    /// directory, but instead act against a temporary directory.
    mutate,
  };

  /// Use `std.Build.Step.WriteFile.Embed` from `std.Build.Step.WriteFile`. Defined as `Configuration.Step.WriteFile.Embed`.
  pub const Embed = Configuration.Step.WriteFile.Embed;

  /// The `std.Build.Step.WriteFile.Copy` struct in `std.Build.Step.WriteFile`.
  pub const Copy = struct {

    /// Field of `std.Build.Step.WriteFile.Copy` with type `Configuration.String`.
    sub_path: Configuration.String,

    /// Field of `std.Build.Step.WriteFile.Copy` with type `std.Build.LazyPath`.
    src_file: std.Build.LazyPath,
  };

  /// The `std.Build.Step.WriteFile.Directory` struct in `std.Build.Step.WriteFile`.
  pub const Directory = struct {

    /// Field of `std.Build.Step.WriteFile.Directory` with type `Configuration.String`.
    sub_path: Configuration.String,

    /// Field of `std.Build.Step.WriteFile.Directory` with type `std.Build.LazyPath`.
    src_path: std.Build.LazyPath,

    /// Field of `std.Build.Step.WriteFile.Directory` with type `Configuration.OptionalStringList`.
    exclude_extensions: Configuration.OptionalStringList,

    /// Field of `std.Build.Step.WriteFile.Directory` with type `Configuration.OptionalStringList`.
    include_extensions: Configuration.OptionalStringList,
  };

  /// Call `std.Build.Step.WriteFile.create(owner: *std.Build)`. The result type is `*WriteFile`.
  pub fn create(owner: *std.Build) *WriteFile { unreachable; }

  /// Writes `contents` to a file at `sub_path` relative to the output
  /// directory.
  ///
  /// `sub_path` may be a basename, or it may include subdirectories, which are
  /// created as needed.
  pub fn add(wf: *WriteFile, sub_path: []const u8, contents: []const u8) std.Build.LazyPath { unreachable; }

  /// Copies the provided file to `sub_path` relative to the output directory.
  ///
  /// `sub_path` may be a basename, or it may include subdirectories, which are
  /// created as needed.
  pub fn addCopyFile(wf: *WriteFile, src_file: std.Build.LazyPath, sub_path: []const u8) std.Build.LazyPath { unreachable; }

  /// The `std.Build.Step.WriteFile.CopyDirectoryOptions` struct in `std.Build.Step.WriteFile`.
  pub const CopyDirectoryOptions = struct {

    /// File paths that end in any of these suffixes will be excluded from copying.
    exclude_extensions: []const []const u8,

    /// Only file paths that end in any of these suffixes will be included in copying.
    /// `null` means that all suffixes will be included.
    /// `exclude_extensions` takes precedence over `include_extensions`.
    include_extensions: ?[]const []const u8,
  };

  /// Copy files matching the specified exclude/include patterns to the specified
  /// subdirectory relative to this step's generated directory.
  ///
  /// The returned value is a lazy path to the generated subdirectory.
  pub fn addCopyDirectory(wf: *WriteFile, src_path: std.Build.LazyPath, sub_path: []const u8, options: CopyDirectoryOptions) std.Build.LazyPath { unreachable; }

  /// Returns a `LazyPath` representing the base directory that contains all the
  /// files from this `WriteFile`.
  pub fn getDirectory(wf: *WriteFile) std.Build.LazyPath { unreachable; }
};
