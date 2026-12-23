const std = @import("std");

/// The serialized output of configure phase ingested by make phase.
pub const Configuration = struct {

  /// The field order here matches `Configuration` which documents the order in
  /// the serialized format.
  pub const Header = struct {

    /// Field of `std.Build.Configuration.Header` with type `u32`.
    string_bytes_len: u32,

    /// Field of `std.Build.Configuration.Header` with type `u32`.
    steps_len: u32,

    /// Field of `std.Build.Configuration.Header` with type `u32`.
    path_deps_len: u32,

    /// Field of `std.Build.Configuration.Header` with type `u32`.
    unlazy_deps_len: u32,

    /// Field of `std.Build.Configuration.Header` with type `u32`.
    system_integrations_len: u32,

    /// Field of `std.Build.Configuration.Header` with type `u32`.
    available_options_len: u32,

    /// Field of `std.Build.Configuration.Header` with type `u32`.
    search_prefixes_len: u32,

    /// Field of `std.Build.Configuration.Header` with type `u32`.
    extra_len: u32,

    /// Field of `std.Build.Configuration.Header` with type `Step.Index`.
    default_step: Step.Index,

    /// There is not actually any data stored for this - it just provides a way
    /// for maker process to preallocate an array for these.
    generated_files_len: u32,

    /// Field of `std.Build.Configuration.Header` with type `Flags`.
    flags: Flags,

    /// The `std.Build.Configuration.Header.Flags` struct in `std.Build.Configuration.Header`.
    pub const Flags = struct {

      /// Field of `std.Build.Configuration.Header.Flags` with type `bool`.
      poisoned: bool,

      /// Field of `std.Build.Configuration.Header.Flags` with type `u31`. Defaults to `0`.
      _: u31,
    };
  };

  /// The `std.Build.Configuration.Wip` struct in `std.Build.Configuration`.
  pub const Wip = struct {

    /// Field of `std.Build.Configuration.Wip` with type `Allocator`.
    gpa: Allocator,

    /// Field of `std.Build.Configuration.Wip` with type `StringTable`. Defaults to `.empty`.
    string_table: StringTable,

    /// De-duplicates an array inside `extra`.
    dedupe_table: DedupeTable,

    /// Field of `std.Build.Configuration.Wip` with type `TargetsTable`. Defaults to `.empty`.
    targets_table: TargetsTable,

    /// Field of `std.Build.Configuration.Wip` with type `std.ArrayList(u8)`. Defaults to `.empty`.
    string_bytes: std.ArrayList(u8),

    /// Field of `std.Build.Configuration.Wip` with type `std.ArrayList(String)`. Defaults to `.empty`.
    unlazy_deps: std.ArrayList(String),

    /// Field of `std.Build.Configuration.Wip` with type `std.ArrayList(SystemIntegration)`. Defaults to `.empty`.
    system_integrations: std.ArrayList(SystemIntegration),

    /// Field of `std.Build.Configuration.Wip` with type `std.ArrayList(AvailableOption)`. Defaults to `.empty`.
    available_options: std.ArrayList(AvailableOption),

    /// Field of `std.Build.Configuration.Wip` with type `std.ArrayList(Step)`. Defaults to `.empty`.
    steps: std.ArrayList(Step),

    /// Field of `std.Build.Configuration.Wip` with type `std.ArrayList(PathDep)`. Defaults to `.empty`.
    path_deps: std.ArrayList(PathDep),

    /// Field of `std.Build.Configuration.Wip` with type `std.ArrayList(String)`. Defaults to `.empty`.
    search_prefixes: std.ArrayList(String),

    /// Field of `std.Build.Configuration.Wip` with type `std.ArrayList(u32)`. Defaults to `.empty`.
    extra: std.ArrayList(u32),

    /// Field of `std.Build.Configuration.Wip` with type `u32`. Defaults to `0`.
    next_generated_file_index: u32,

    /// Field of `std.Build.Configuration.Wip` with type `bool`. Defaults to `false`.
    cache_poison: bool,

    /// Call `std.Build.Configuration.Wip.init(gpa: Allocator)`. The result type is `Wip`.
    pub fn init(gpa: Allocator) Wip { unreachable; }

    /// Call `std.Build.Configuration.Wip.deinit(wip: *Wip)`. The result type is `void`.
    pub fn deinit(wip: *Wip) void { unreachable; }

    /// The `std.Build.Configuration.Wip.Static` struct in `std.Build.Configuration.Wip`.
    pub const Static = struct {

      /// Field of `std.Build.Configuration.Wip.Static` with type `Step.Index`.
      default_step: Step.Index,

      /// Field of `std.Build.Configuration.Wip.Static` with type `u32`.
      generated_files_len: u32,

      /// Field of `std.Build.Configuration.Wip.Static` with type `bool`.
      poisoned: bool,
    };

    /// Call `std.Build.Configuration.Wip.write(wip: *Wip, w: *Io.Writer, static: Static)`. The result type is `Io.Writer.Error!void`.
    pub fn write(wip: *Wip, w: *Io.Writer, static: Static) Io.Writer.Error!void { unreachable; }

    /// Call `std.Build.Configuration.Wip.addString(wip: *Wip, bytes: []const u8)`. The result type is `Allocator.Error!String`.
    pub fn addString(wip: *Wip, bytes: []const u8) Allocator.Error!String { unreachable; }

    /// Call `std.Build.Configuration.Wip.addOptionalString(wip: *Wip, bytes: ?[]const u8)`. The result type is `Allocator.Error!OptionalString`.
    pub fn addOptionalString(wip: *Wip, bytes: ?[]const u8) Allocator.Error!OptionalString { unreachable; }

    /// Call `std.Build.Configuration.Wip.addStringList(wip: *Wip, list: []const []const u8)`. The result type is `Allocator.Error!StringList`.
    pub fn addStringList(wip: *Wip, list: []const []const u8) Allocator.Error!StringList { unreachable; }

    /// Call `std.Build.Configuration.Wip.addBytes(wip: *Wip, bytes: []const u8)`. The result type is `Allocator.Error!Bytes`.
    pub fn addBytes(wip: *Wip, bytes: []const u8) Allocator.Error!Bytes { unreachable; }

    /// Call `std.Build.Configuration.Wip.addSemVer(wip: *Wip, sv: std.SemanticVersion)`. The result type is `Allocator.Error!String`.
    pub fn addSemVer(wip: *Wip, sv: std.SemanticVersion) Allocator.Error!String { unreachable; }

    /// Call `std.Build.Configuration.Wip.addTargetQuery(wip: *Wip, q: *const std.Target.Query)`. The result type is `!TargetQuery.OptionalIndex`.
    pub fn addTargetQuery(wip: *Wip, q: *const std.Target.Query) !TargetQuery.OptionalIndex { unreachable; }

    /// Call `std.Build.Configuration.Wip.addTarget(wip: *Wip, t: std.Target)`. The result type is `!TargetQuery.Index`.
    pub fn addTarget(wip: *Wip, t: std.Target) !TargetQuery.Index { unreachable; }

    /// Call `std.Build.Configuration.Wip.addExtra(wip: *Wip, comptime T: type, v: T)`. The result type is `Allocator.Error!T.Index`.
    pub fn addExtra(wip: *Wip, comptime T: type, v: T) Allocator.Error!T.Index { unreachable; }

    /// Call `std.Build.Configuration.Wip.addExtraErased(wip: *Wip, comptime T: type, v: T)`. The result type is `Allocator.Error!u32`.
    pub fn addExtraErased(wip: *Wip, comptime T: type, v: T) Allocator.Error!u32 { unreachable; }

    /// Same as `addExtra` but uses a hash map to possibly return an already
    /// existing index instead of appending to `extra`.
    pub fn addDeduped(wip: *Wip, comptime T: type, v: T) Allocator.Error!T.Index { unreachable; }

    /// Call `std.Build.Configuration.Wip.addExtraReserved(wip: *Wip, comptime T: type, v: T)`. The result type is `T.Index`.
    pub fn addExtraReserved(wip: *Wip, comptime T: type, v: T) T.Index { unreachable; }

    /// Call `std.Build.Configuration.Wip.addExtraReservedErased(wip: *Wip, comptime T: type, v: T)`. The result type is `u32`.
    pub fn addExtraReservedErased(wip: *Wip, comptime T: type, v: T) u32 { unreachable; }

    /// Call `std.Build.Configuration.Wip.addGeneratedFile(wip: *Wip)`. The result type is `GeneratedFileIndex`.
    pub fn addGeneratedFile(wip: *Wip) GeneratedFileIndex { unreachable; }

    /// Returned slice expires upon next append to the configuration.
    pub fn stringSlice(wip: *const Wip, s: String) [:0]const u8 { unreachable; }
  };

  /// The `std.Build.Configuration.SystemIntegration` struct in `std.Build.Configuration`.
  pub const SystemIntegration = struct {

    /// Field of `std.Build.Configuration.SystemIntegration` with type `String`.
    name: String,

    /// Field of `std.Build.Configuration.SystemIntegration` with type `Status`.
    status: Status,

    /// The `std.Build.Configuration.SystemIntegration.Status` enum in `std.Build.Configuration.SystemIntegration`.
    pub const Status = enum {

      /// Use `.disabled` when a `std.Build.Configuration.SystemIntegration.Status` value is expected.
      disabled,

      /// Use `.enabled` when a `std.Build.Configuration.SystemIntegration.Status` value is expected.
      enabled,
    };
  };

  /// The `std.Build.Configuration.AvailableOption` struct in `std.Build.Configuration`.
  pub const AvailableOption = struct {

    /// Field of `std.Build.Configuration.AvailableOption` with type `String`.
    name: String,

    /// Field of `std.Build.Configuration.AvailableOption` with type `String`.
    description: String,

    /// Field of `std.Build.Configuration.AvailableOption` with type `Type`.
    type: Type,

    /// If the `type_id` is `enum` or `enum_list` this provides the list of enum options
    enum_options: OptionalStringList,

    /// The `std.Build.Configuration.AvailableOption.Type` enum in `std.Build.Configuration.AvailableOption`.
    pub const Type = enum {

      /// Use `.bool` when a `std.Build.Configuration.AvailableOption.Type` value is expected.
      bool,

      /// Use `.int` when a `std.Build.Configuration.AvailableOption.Type` value is expected.
      int,

      /// Use `.float` when a `std.Build.Configuration.AvailableOption.Type` value is expected.
      float,

      /// Use `.enum_list` when a `std.Build.Configuration.AvailableOption.Type` value is expected.
      enum_list,

      /// Use `.string` when a `std.Build.Configuration.AvailableOption.Type` value is expected.
      string,

      /// Use `.list` when a `std.Build.Configuration.AvailableOption.Type` value is expected.
      list,

      /// Use `.build_id` when a `std.Build.Configuration.AvailableOption.Type` value is expected.
      build_id,

      /// Use `.lazy_path` when a `std.Build.Configuration.AvailableOption.Type` value is expected.
      lazy_path,

      /// Use `.lazy_path_list` when a `std.Build.Configuration.AvailableOption.Type` value is expected.
      lazy_path_list,
    };
  };

  /// The `std.Build.Configuration.Step` struct in `std.Build.Configuration`.
  pub const Step = struct {

    /// Field of `std.Build.Configuration.Step` with type `String`.
    name: String,

    /// Field of `std.Build.Configuration.Step` with type `Package.Index`.
    owner: Package.Index,

    /// Field of `std.Build.Configuration.Step` with type `Deps.Index`.
    deps: Deps.Index,

    /// Field of `std.Build.Configuration.Step` with type `MaxRss`.
    max_rss: MaxRss,

    /// Points into `steps`.
    pub const Index = enum {

      /// Call `std.Build.Configuration.Step.Index.ptr(i: Index, c: *const Configuration)`. The result type is `*const Step`.
      pub fn ptr(i: Index, c: *const Configuration) *const Step { unreachable; }
    };

    /// Shared by all steps.
    pub const Flags = struct {

      /// Field of `std.Build.Configuration.Step.Flags` with type `Tag`.
      tag: Tag,

      /// Field of `std.Build.Configuration.Step.Flags` with type `u27`. Defaults to `0`.
      _: u27,
    };

    /// The `std.Build.Configuration.Step.Tag` enum in `std.Build.Configuration.Step`.
    pub const Tag = enum {

      /// Use `.check_file` when a `std.Build.Configuration.Step.Tag` value is expected.
      check_file,

      /// Use `.compile` when a `std.Build.Configuration.Step.Tag` value is expected.
      compile,

      /// Use `.config_header` when a `std.Build.Configuration.Step.Tag` value is expected.
      config_header,

      /// Use `.fail` when a `std.Build.Configuration.Step.Tag` value is expected.
      fail,

      /// Use `.find_program` when a `std.Build.Configuration.Step.Tag` value is expected.
      find_program,

      /// Use `.fmt` when a `std.Build.Configuration.Step.Tag` value is expected.
      fmt,

      /// Use `.install_artifact` when a `std.Build.Configuration.Step.Tag` value is expected.
      install_artifact,

      /// Use `.install_dir` when a `std.Build.Configuration.Step.Tag` value is expected.
      install_dir,

      /// Use `.install_file` when a `std.Build.Configuration.Step.Tag` value is expected.
      install_file,

      /// Use `.obj_copy` when a `std.Build.Configuration.Step.Tag` value is expected.
      obj_copy,

      /// Use `.options` when a `std.Build.Configuration.Step.Tag` value is expected.
      options,

      /// Use `.run` when a `std.Build.Configuration.Step.Tag` value is expected.
      run,

      /// Use `.top_level` when a `std.Build.Configuration.Step.Tag` value is expected.
      top_level,

      /// Use `.translate_c` when a `std.Build.Configuration.Step.Tag` value is expected.
      translate_c,

      /// Use `.update_source_files` when a `std.Build.Configuration.Step.Tag` value is expected.
      update_source_files,

      /// Use `.write_file` when a `std.Build.Configuration.Step.Tag` value is expected.
      write_file,
    };

    /// The `std.Build.Configuration.Step.TopLevel` struct in `std.Build.Configuration.Step`.
    pub const TopLevel = struct {

      /// Field of `std.Build.Configuration.Step.TopLevel` with type `@This().Flags`. Defaults to `.{}`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.Step.TopLevel` with type `String`.
      description: String,

      /// The `std.Build.Configuration.Step.TopLevel.Flags` struct in `std.Build.Configuration.Step.TopLevel`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.Step.TopLevel.Flags` with type `Tag`. Defaults to `.top_level`.
        tag: Tag,

        /// Field of `std.Build.Configuration.Step.TopLevel.Flags` with type `u27`. Defaults to `0`.
        _: u27,
      };
    };

    /// The first dependency step index will be the compile step whose
    /// artifacts are being installed with this step.
    pub const InstallArtifact = struct {

      /// Field of `std.Build.Configuration.Step.InstallArtifact` with type `@This().Flags`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.Step.InstallArtifact` with type `Storage.FlagOptional(.flags, .bin_dir, InstallDestDir)`.
      bin_dir: Storage.FlagOptional(.flags, .bin_dir, InstallDestDir),

      /// Field of `std.Build.Configuration.Step.InstallArtifact` with type `Storage.FlagOptional(.flags, .implib_dir, InstallDestDir)`.
      implib_dir: Storage.FlagOptional(.flags, .implib_dir, InstallDestDir),

      /// Field of `std.Build.Configuration.Step.InstallArtifact` with type `Storage.FlagOptional(.flags, .pdb_dir, InstallDestDir)`.
      pdb_dir: Storage.FlagOptional(.flags, .pdb_dir, InstallDestDir),

      /// Field of `std.Build.Configuration.Step.InstallArtifact` with type `Storage.FlagOptional(.flags, .h_dir, InstallDestDir)`.
      h_dir: Storage.FlagOptional(.flags, .h_dir, InstallDestDir),

      /// Field of `std.Build.Configuration.Step.InstallArtifact` with type `Storage.FlagOptional(.flags, .bin_sub_path, String)`.
      bin_sub_path: Storage.FlagOptional(.flags, .bin_sub_path, String),

      /// The `std.Build.Configuration.Step.InstallArtifact.Flags` struct in `std.Build.Configuration.Step.InstallArtifact`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.Step.InstallArtifact.Flags` with type `Tag`. Defaults to `.install_artifact`.
        tag: Tag,

        /// Field of `std.Build.Configuration.Step.InstallArtifact.Flags` with type `bool`.
        dylib_symlinks: bool,

        /// Field of `std.Build.Configuration.Step.InstallArtifact.Flags` with type `bool`.
        bin_dir: bool,

        /// Field of `std.Build.Configuration.Step.InstallArtifact.Flags` with type `bool`.
        implib_dir: bool,

        /// Field of `std.Build.Configuration.Step.InstallArtifact.Flags` with type `bool`.
        pdb_dir: bool,

        /// Field of `std.Build.Configuration.Step.InstallArtifact.Flags` with type `bool`.
        h_dir: bool,

        /// Field of `std.Build.Configuration.Step.InstallArtifact.Flags` with type `bool`.
        bin_sub_path: bool,

        /// Field of `std.Build.Configuration.Step.InstallArtifact.Flags` with type `u21`. Defaults to `0`.
        _: u21,
      };
    };

    /// The `std.Build.Configuration.Step.Run` struct in `std.Build.Configuration.Step`.
    pub const Run = struct {

      /// Field of `std.Build.Configuration.Step.Run` with type `@This().Flags`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.Step.Run` with type `Flags2`.
      flags2: Flags2,

      /// Field of `std.Build.Configuration.Step.Run` with type `Storage.LengthPrefixedList(Arg.Index)`.
      args: Storage.LengthPrefixedList(Arg.Index),

      /// Field of `std.Build.Configuration.Step.Run` with type `Storage.FlagOptional(.flags, .cwd, LazyPath.Index)`.
      cwd: Storage.FlagOptional(.flags, .cwd, LazyPath.Index),

      /// Field of `std.Build.Configuration.Step.Run` with type `Storage.FlagLengthPrefixedList(.flags, .preopens, Preopen)`.
      preopens: Storage.FlagLengthPrefixedList(.flags, .preopens, Preopen),

      /// Field of `std.Build.Configuration.Step.Run` with type `Storage.FlagOptional(.flags, .captured_stdout, CapturedStream)`.
      captured_stdout: Storage.FlagOptional(.flags, .captured_stdout, CapturedStream),

      /// Field of `std.Build.Configuration.Step.Run` with type `Storage.FlagOptional(.flags, .captured_stderr, CapturedStream)`.
      captured_stderr: Storage.FlagOptional(.flags, .captured_stderr, CapturedStream),

      /// Field of `std.Build.Configuration.Step.Run` with type `Storage.LengthPrefixedList(LazyPath.Index)`.
      file_inputs: Storage.LengthPrefixedList(LazyPath.Index),

      /// Field of `std.Build.Configuration.Step.Run` with type `Storage.FlagOptional(.flags, .stdio_limit, u64)`.
      stdio_limit: Storage.FlagOptional(.flags, .stdio_limit, u64),

      /// Always a compile step.
      producer: Storage.FlagOptional(.flags, .producer, Step.Index),

      /// First half is keys, second half is values.
      environ_map: Storage.FlagOptional(.flags, .environ_map, EnvironMap.Index),

      /// Field of `std.Build.Configuration.Step.Run` with type `Storage.FlagUnion(.flags, .stdin, StdIn)`.
      stdin: Storage.FlagUnion(.flags, .stdin, StdIn),

      /// Field of `std.Build.Configuration.Step.Run` with type `Storage.FlagOptional(.flags2, .expect_stderr_exact, Bytes)`.
      expect_stderr_exact: Storage.FlagOptional(.flags2, .expect_stderr_exact, Bytes),

      /// Field of `std.Build.Configuration.Step.Run` with type `Storage.FlagOptional(.flags2, .expect_stdout_exact, Bytes)`.
      expect_stdout_exact: Storage.FlagOptional(.flags2, .expect_stdout_exact, Bytes),

      /// Field of `std.Build.Configuration.Step.Run` with type `Storage.FlagLengthPrefixedList(.flags2, .expect_stderr_match, Bytes)`.
      expect_stderr_match: Storage.FlagLengthPrefixedList(.flags2, .expect_stderr_match, Bytes),

      /// Field of `std.Build.Configuration.Step.Run` with type `Storage.FlagLengthPrefixedList(.flags2, .expect_stdout_match, Bytes)`.
      expect_stdout_match: Storage.FlagLengthPrefixedList(.flags2, .expect_stdout_match, Bytes),

      /// Field of `std.Build.Configuration.Step.Run` with type `Storage.FlagOptional(.flags2, .expect_term, u32)`.
      expect_term_value: Storage.FlagOptional(.flags2, .expect_term, u32),

      /// Field of `std.Build.Configuration.Step.Run` with type `Storage.FlagOptional(.flags2, .expect_stdout_snapshot, LazyPath.Index)`.
      expect_stdout_snapshot: Storage.FlagOptional(.flags2, .expect_stdout_snapshot, LazyPath.Index),

      /// Field of `std.Build.Configuration.Step.Run` with type `Storage.FlagOptional(.flags2, .expect_stderr_snapshot, LazyPath.Index)`.
      expect_stderr_snapshot: Storage.FlagOptional(.flags2, .expect_stderr_snapshot, LazyPath.Index),

      /// The `std.Build.Configuration.Step.Run.CapturedStream` struct in `std.Build.Configuration.Step.Run`.
      pub const CapturedStream = struct {

        /// Field of `std.Build.Configuration.Step.Run.CapturedStream` with type `GeneratedFileIndex`.
        generated_file: GeneratedFileIndex,

        /// Field of `std.Build.Configuration.Step.Run.CapturedStream` with type `String`.
        basename: String,
      };

      /// The `std.Build.Configuration.Step.Run.Arg` struct in `std.Build.Configuration.Step.Run`.
      pub const Arg = struct {

        /// Field of `std.Build.Configuration.Step.Run.Arg` with type `@This().Flags`.
        flags: @This().Flags,

        /// Field of `std.Build.Configuration.Step.Run.Arg` with type `Storage.FlagOptional(.flags, .prefix, String)`.
        prefix: Storage.FlagOptional(.flags, .prefix, String),

        /// Field of `std.Build.Configuration.Step.Run.Arg` with type `Storage.FlagOptional(.flags, .suffix, String)`.
        suffix: Storage.FlagOptional(.flags, .suffix, String),

        /// Field of `std.Build.Configuration.Step.Run.Arg` with type `Storage.FlagOptional(.flags, .basename, String)`.
        basename: Storage.FlagOptional(.flags, .basename, String),

        /// Field of `std.Build.Configuration.Step.Run.Arg` with type `Storage.FlagOptional(.flags, .path, LazyPath.Index)`.
        path: Storage.FlagOptional(.flags, .path, LazyPath.Index),

        /// Always a compile step.
        producer: Storage.FlagOptional(.flags, .producer, Step.Index),

        /// Field of `std.Build.Configuration.Step.Run.Arg` with type `Storage.FlagOptional(.flags, .generated, GeneratedFileIndex)`.
        generated: Storage.FlagOptional(.flags, .generated, GeneratedFileIndex),

        /// The `std.Build.Configuration.Step.Run.Arg.Flags` struct in `std.Build.Configuration.Step.Run.Arg`.
        pub const Flags = struct {

          /// Field of `std.Build.Configuration.Step.Run.Arg.Flags` with type `Arg.Tag`.
          tag: Arg.Tag,

          /// Field of `std.Build.Configuration.Step.Run.Arg.Flags` with type `bool`.
          prefix: bool,

          /// Field of `std.Build.Configuration.Step.Run.Arg.Flags` with type `bool`.
          suffix: bool,

          /// Field of `std.Build.Configuration.Step.Run.Arg.Flags` with type `bool`.
          basename: bool,

          /// Field of `std.Build.Configuration.Step.Run.Arg.Flags` with type `bool`.
          path: bool,

          /// Field of `std.Build.Configuration.Step.Run.Arg.Flags` with type `bool`.
          producer: bool,

          /// Field of `std.Build.Configuration.Step.Run.Arg.Flags` with type `bool`.
          generated: bool,

          /// Field of `std.Build.Configuration.Step.Run.Arg.Flags` with type `bool`.
          dep_file: bool,

          /// Field of `std.Build.Configuration.Step.Run.Arg.Flags` with type `bool`.
          make_absolute: bool,

          /// Field of `std.Build.Configuration.Step.Run.Arg.Flags` with type `u20`. Defaults to `0`.
          _: u20,
        };

        /// The `std.Build.Configuration.Step.Run.Arg.Tag` enum in `std.Build.Configuration.Step.Run.Arg`.
        pub const Tag = enum {

          /// Use `.artifact` when a `std.Build.Configuration.Step.Run.Arg.Tag` value is expected.
          artifact,

          /// `path` contains the file.
          path_file,

          /// Use `.path_directory` when a `std.Build.Configuration.Step.Run.Arg.Tag` value is expected.
          path_directory,

          /// `prefix` contains the string.
          string,

          /// Use `.file_content` when a `std.Build.Configuration.Step.Run.Arg.Tag` value is expected.
          file_content,

          /// Use `.output_file` when a `std.Build.Configuration.Step.Run.Arg.Tag` value is expected.
          output_file,

          /// Use `.output_directory` when a `std.Build.Configuration.Step.Run.Arg.Tag` value is expected.
          output_directory,

          /// Use `.passthru` when a `std.Build.Configuration.Step.Run.Arg.Tag` value is expected.
          passthru,

          /// `prefix` contains the enabled string.
          /// `suffix` contains the disabled string.
          enable_darling,

          /// Use `.enable_qemu` when a `std.Build.Configuration.Step.Run.Arg.Tag` value is expected.
          enable_qemu,

          /// Use `.enable_rosetta` when a `std.Build.Configuration.Step.Run.Arg.Tag` value is expected.
          enable_rosetta,

          /// Use `.enable_wasmtime` when a `std.Build.Configuration.Step.Run.Arg.Tag` value is expected.
          enable_wasmtime,

          /// Use `.enable_wine` when a `std.Build.Configuration.Step.Run.Arg.Tag` value is expected.
          enable_wine,
        };

        /// Use `std.Build.Configuration.Step.Run.Arg.Index` from `std.Build.Configuration.Step.Run.Arg`. Defined as `IndexType(@This())`.
        pub const Index = IndexType(@This());
      };

      /// The `std.Build.Configuration.Step.Run.Color` enum in `std.Build.Configuration.Step.Run`.
      pub const Color = enum {

        /// `CLICOLOR_FORCE` is set, and `NO_COLOR` is unset.
        enable,

        /// `NO_COLOR` is set, and `CLICOLOR_FORCE` is unset.
        disable,

        /// If the build runner is using color, equivalent to `.enable`. Otherwise, equivalent to `.disable`.
        inherit,

        /// If stderr is captured or checked, equivalent to `.disable`. Otherwise, equivalent to `.inherit`.
        auto,

        /// The build runner does not modify the `CLICOLOR_FORCE` or `NO_COLOR` environment variables.
        /// They are treated like normal variables, so can be controlled through `setEnvironmentVariable`.
        manual,
      };

      /// The `std.Build.Configuration.Step.Run.Preopen` struct in `std.Build.Configuration.Step.Run`.
      pub const Preopen = struct {

        /// Field of `std.Build.Configuration.Step.Run.Preopen` with type `String`.
        name: String,

        /// Field of `std.Build.Configuration.Step.Run.Preopen` with type `LazyPath.Index`.
        path: LazyPath.Index,
      };

      /// The `std.Build.Configuration.Step.Run.StdIn` union in `std.Build.Configuration.Step.Run`.
      pub const StdIn = union {

        /// Use `.none` when a `std.Build.Configuration.Step.Run.StdIn` value is expected.
        none,

        /// Use `.bytes` when a `std.Build.Configuration.Step.Run.StdIn` value is expected.
        bytes,

        /// Use `.lazy_path` when a `std.Build.Configuration.Step.Run.StdIn` value is expected.
        lazy_path,

        /// Use `std.Build.Configuration.Step.Run.StdIn.Tag` from `std.Build.Configuration.Step.Run.StdIn`. Defined as `enum(u2) { none, bytes, lazy_path }`.
        pub const Tag = enum(u2) { none, bytes, lazy_path };
      };

      /// Use `std.Build.Configuration.Step.Run.TrimWhitespace` from `std.Build.Configuration.Step.Run`. Defined as `enum(u2) { none, all, leading, trailing }`.
      pub const TrimWhitespace = enum(u2) { none, all, leading, trailing };

      /// Use `std.Build.Configuration.Step.Run.StdIo` from `std.Build.Configuration.Step.Run`. Defined as `enum(u3) { infer_from_args, inherit, check, zig_test, protocol }`.
      pub const StdIo = enum(u3) { infer_from_args, inherit, check, zig_test, protocol };

      /// Use `std.Build.Configuration.Step.Run.ExpectTermStatus` from `std.Build.Configuration.Step.Run`. Defined as `enum(u2) { exited, signal, stopped, unknown }`.
      pub const ExpectTermStatus = enum(u2) { exited, signal, stopped, unknown };

      /// The `std.Build.Configuration.Step.Run.Flags` struct in `std.Build.Configuration.Step.Run`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.Step.Run.Flags` with type `Tag`. Defaults to `.run`.
        tag: Tag,

        /// Field of `std.Build.Configuration.Step.Run.Flags` with type `bool`.
        disable_zig_progress: bool,

        /// Field of `std.Build.Configuration.Step.Run.Flags` with type `bool`.
        skip_foreign_checks: bool,

        /// Field of `std.Build.Configuration.Step.Run.Flags` with type `bool`.
        failing_to_execute_foreign_is_an_error: bool,

        /// Field of `std.Build.Configuration.Step.Run.Flags` with type `bool`.
        has_side_effects: bool,

        /// Field of `std.Build.Configuration.Step.Run.Flags` with type `Color`.
        color: Color,

        /// Field of `std.Build.Configuration.Step.Run.Flags` with type `StdIn.Tag`.
        stdin: StdIn.Tag,

        /// Field of `std.Build.Configuration.Step.Run.Flags` with type `StdIo`.
        stdio: StdIo,

        /// Field of `std.Build.Configuration.Step.Run.Flags` with type `TrimWhitespace`.
        stdout_trim_whitespace: TrimWhitespace,

        /// Field of `std.Build.Configuration.Step.Run.Flags` with type `TrimWhitespace`.
        stderr_trim_whitespace: TrimWhitespace,

        /// Field of `std.Build.Configuration.Step.Run.Flags` with type `bool`.
        stdio_limit: bool,

        /// Field of `std.Build.Configuration.Step.Run.Flags` with type `bool`.
        producer: bool,

        /// Field of `std.Build.Configuration.Step.Run.Flags` with type `bool`.
        cwd: bool,

        /// Field of `std.Build.Configuration.Step.Run.Flags` with type `bool`.
        captured_stdout: bool,

        /// Field of `std.Build.Configuration.Step.Run.Flags` with type `bool`.
        captured_stderr: bool,

        /// Field of `std.Build.Configuration.Step.Run.Flags` with type `bool`.
        environ_map: bool,

        /// Field of `std.Build.Configuration.Step.Run.Flags` with type `bool`.
        preopens: bool,

        /// Field of `std.Build.Configuration.Step.Run.Flags` with type `u3`. Defaults to `0`.
        _: u3,
      };

      /// The `std.Build.Configuration.Step.Run.Flags2` struct in `std.Build.Configuration.Step.Run`.
      pub const Flags2 = struct {

        /// Field of `std.Build.Configuration.Step.Run.Flags2` with type `bool`.
        expect_stderr_exact: bool,

        /// Field of `std.Build.Configuration.Step.Run.Flags2` with type `bool`.
        expect_stdout_exact: bool,

        /// Field of `std.Build.Configuration.Step.Run.Flags2` with type `bool`.
        expect_stderr_match: bool,

        /// Field of `std.Build.Configuration.Step.Run.Flags2` with type `bool`.
        expect_stdout_match: bool,

        /// Field of `std.Build.Configuration.Step.Run.Flags2` with type `bool`.
        expect_term: bool,

        /// Field of `std.Build.Configuration.Step.Run.Flags2` with type `ExpectTermStatus`.
        expect_term_status: ExpectTermStatus,

        /// Field of `std.Build.Configuration.Step.Run.Flags2` with type `bool`.
        expect_stdout_snapshot: bool,

        /// Field of `std.Build.Configuration.Step.Run.Flags2` with type `bool`.
        expect_stderr_snapshot: bool,

        /// Field of `std.Build.Configuration.Step.Run.Flags2` with type `u23`. Defaults to `0`.
        _: u23,
      };
    };

    /// The `std.Build.Configuration.Step.Compile` struct in `std.Build.Configuration.Step`.
    pub const Compile = struct {

      /// Field of `std.Build.Configuration.Step.Compile` with type `@This().Flags`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.Step.Compile` with type `Flags2`.
      flags2: Flags2,

      /// Field of `std.Build.Configuration.Step.Compile` with type `Flags3`.
      flags3: Flags3,

      /// Field of `std.Build.Configuration.Step.Compile` with type `Flags4`.
      flags4: Flags4,

      /// Field of `std.Build.Configuration.Step.Compile` with type `Module.Index`.
      root_module: Module.Index,

      /// Field of `std.Build.Configuration.Step.Compile` with type `String`.
      root_name: String,

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagLengthPrefixedList(.flags, .filters_len, String)`.
      filters: Storage.FlagLengthPrefixedList(.flags, .filters_len, String),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagLengthPrefixedList(.flags, .installed_headers_len, Storage.Extended(InstalledHeader.Flags, InstalledHeader))`.
      installed_headers: Storage.FlagLengthPrefixedList(.flags, .installed_headers_len, Storage.Extended(InstalledHeader.Flags, InstalledHeader)),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagLengthPrefixedList(.flags, .force_undefined_symbols_len, String)`.
      force_undefined_symbols: Storage.FlagLengthPrefixedList(.flags, .force_undefined_symbols_len, String),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagUnion(.flags4, .expect_errors, ExpectErrors)`.
      expect_errors: Storage.FlagUnion(.flags4, .expect_errors, ExpectErrors),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .linker_script, LazyPath.Index)`.
      linker_script: Storage.FlagOptional(.flags4, .linker_script, LazyPath.Index),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .version_script, LazyPath.Index)`.
      version_script: Storage.FlagOptional(.flags4, .version_script, LazyPath.Index),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags3, .zig_lib_dir, LazyPath.Index)`.
      zig_lib_dir: Storage.FlagOptional(.flags3, .zig_lib_dir, LazyPath.Index),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .libc_file, LazyPath.Index)`.
      libc_file: Storage.FlagOptional(.flags4, .libc_file, LazyPath.Index),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags3, .win32_manifest, LazyPath.Index)`.
      win32_manifest: Storage.FlagOptional(.flags3, .win32_manifest, LazyPath.Index),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags3, .win32_module_definition, LazyPath.Index)`.
      win32_module_definition: Storage.FlagOptional(.flags3, .win32_module_definition, LazyPath.Index),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .entitlements, LazyPath.Index)`.
      entitlements: Storage.FlagOptional(.flags4, .entitlements, LazyPath.Index),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.EnumOptional(.flags3, .entry, .symbol_name, String)`.
      entry: Storage.EnumOptional(.flags3, .entry, .symbol_name, String),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .install_name, String)`.
      install_name: Storage.FlagOptional(.flags4, .install_name, String),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags3, .initial_memory, u64)`.
      initial_memory: Storage.FlagOptional(.flags3, .initial_memory, u64),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags3, .max_memory, u64)`.
      max_memory: Storage.FlagOptional(.flags3, .max_memory, u64),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags3, .global_base, u64)`.
      global_base: Storage.FlagOptional(.flags3, .global_base, u64),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags3, .image_base, u64)`.
      image_base: Storage.FlagOptional(.flags3, .image_base, u64),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .link_z_common_page_size, u64)`.
      link_z_common_page_size: Storage.FlagOptional(.flags4, .link_z_common_page_size, u64),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .link_z_max_page_size, u64)`.
      link_z_max_page_size: Storage.FlagOptional(.flags4, .link_z_max_page_size, u64),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .pagezero_size, u64)`.
      pagezero_size: Storage.FlagOptional(.flags4, .pagezero_size, u64),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .stack_size, u64)`.
      stack_size: Storage.FlagOptional(.flags4, .stack_size, u64),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .headerpad_size, u32)`.
      headerpad_size: Storage.FlagOptional(.flags4, .headerpad_size, u32),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .error_limit, u32)`.
      error_limit: Storage.FlagOptional(.flags4, .error_limit, u32),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.EnumOptional(.flags3, .build_id, .hexstring, String)`.
      build_id: Storage.EnumOptional(.flags3, .build_id, .hexstring, String),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagUnion(.flags3, .test_runner, TestRunner)`.
      test_runner: Storage.FlagUnion(.flags3, .test_runner, TestRunner),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .emit_directory, GeneratedFileIndex)`.
      emit_directory: Storage.FlagOptional(.flags4, .emit_directory, GeneratedFileIndex),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .generated_docs, GeneratedFileIndex)`.
      generated_docs: Storage.FlagOptional(.flags4, .generated_docs, GeneratedFileIndex),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .generated_asm, GeneratedFileIndex)`.
      generated_asm: Storage.FlagOptional(.flags4, .generated_asm, GeneratedFileIndex),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .generated_bin, GeneratedFileIndex)`.
      generated_bin: Storage.FlagOptional(.flags4, .generated_bin, GeneratedFileIndex),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .generated_pdb, GeneratedFileIndex)`.
      generated_pdb: Storage.FlagOptional(.flags4, .generated_pdb, GeneratedFileIndex),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .generated_implib, GeneratedFileIndex)`.
      generated_implib: Storage.FlagOptional(.flags4, .generated_implib, GeneratedFileIndex),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .generated_llvm_bc, GeneratedFileIndex)`.
      generated_llvm_bc: Storage.FlagOptional(.flags4, .generated_llvm_bc, GeneratedFileIndex),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .generated_llvm_ir, GeneratedFileIndex)`.
      generated_llvm_ir: Storage.FlagOptional(.flags4, .generated_llvm_ir, GeneratedFileIndex),

      /// Field of `std.Build.Configuration.Step.Compile` with type `Storage.FlagOptional(.flags4, .generated_h, GeneratedFileIndex)`.
      generated_h: Storage.FlagOptional(.flags4, .generated_h, GeneratedFileIndex),

      /// The `std.Build.Configuration.Step.Compile.InstalledHeader` union in `std.Build.Configuration.Step.Compile`.
      pub const InstalledHeader = union {

        /// Use `.file` when a `std.Build.Configuration.Step.Compile.InstalledHeader` value is expected.
        file,

        /// Use `.directory` when a `std.Build.Configuration.Step.Compile.InstalledHeader` value is expected.
        directory,

        /// The `std.Build.Configuration.Step.Compile.InstalledHeader.Flags` struct in `std.Build.Configuration.Step.Compile.InstalledHeader`.
        pub const Flags = struct {

          /// Field of `std.Build.Configuration.Step.Compile.InstalledHeader.Flags` with type `InstalledHeader.Tag`.
          tag: InstalledHeader.Tag,

          /// Field of `std.Build.Configuration.Step.Compile.InstalledHeader.Flags` with type `u24`. Defaults to `0`.
          _: u24,
        };

        /// The `std.Build.Configuration.Step.Compile.InstalledHeader.Tag` enum in `std.Build.Configuration.Step.Compile.InstalledHeader`.
        pub const Tag = enum {

          /// Use `.file` when a `std.Build.Configuration.Step.Compile.InstalledHeader.Tag` value is expected.
          file,

          /// Use `.directory` when a `std.Build.Configuration.Step.Compile.InstalledHeader.Tag` value is expected.
          directory,
        };

        /// The `std.Build.Configuration.Step.Compile.InstalledHeader.File` struct in `std.Build.Configuration.Step.Compile.InstalledHeader`.
        pub const File = struct {

          /// Field of `std.Build.Configuration.Step.Compile.InstalledHeader.File` with type `@This().Flags`. Defaults to `.{}`.
          flags: @This().Flags,

          /// Field of `std.Build.Configuration.Step.Compile.InstalledHeader.File` with type `LazyPath.Index`.
          source: LazyPath.Index,

          /// Field of `std.Build.Configuration.Step.Compile.InstalledHeader.File` with type `String`.
          dest_sub_path: String,

          /// The `std.Build.Configuration.Step.Compile.InstalledHeader.File.Flags` struct in `std.Build.Configuration.Step.Compile.InstalledHeader.File`.
          pub const Flags = struct {

            /// Field of `std.Build.Configuration.Step.Compile.InstalledHeader.File.Flags` with type `InstalledHeader.Tag`. Defaults to `.file`.
            tag: InstalledHeader.Tag,

            /// Field of `std.Build.Configuration.Step.Compile.InstalledHeader.File.Flags` with type `u24`. Defaults to `0`.
            _: u24,
          };
        };

        /// The `std.Build.Configuration.Step.Compile.InstalledHeader.Directory` struct in `std.Build.Configuration.Step.Compile.InstalledHeader`.
        pub const Directory = struct {

          /// Field of `std.Build.Configuration.Step.Compile.InstalledHeader.Directory` with type `@This().Flags`.
          flags: @This().Flags,

          /// Field of `std.Build.Configuration.Step.Compile.InstalledHeader.Directory` with type `LazyPath.Index`.
          source: LazyPath.Index,

          /// Field of `std.Build.Configuration.Step.Compile.InstalledHeader.Directory` with type `String`.
          dest_sub_path: String,

          /// Field of `std.Build.Configuration.Step.Compile.InstalledHeader.Directory` with type `Storage.FlagLengthPrefixedList(.flags, .exclude_extensions, String)`.
          exclude_extensions: Storage.FlagLengthPrefixedList(.flags, .exclude_extensions, String),

          /// Field of `std.Build.Configuration.Step.Compile.InstalledHeader.Directory` with type `Storage.FlagLengthPrefixedList(.flags, .include_extensions, String)`.
          include_extensions: Storage.FlagLengthPrefixedList(.flags, .include_extensions, String),

          /// The `std.Build.Configuration.Step.Compile.InstalledHeader.Directory.Flags` struct in `std.Build.Configuration.Step.Compile.InstalledHeader.Directory`.
          pub const Flags = struct {

            /// Field of `std.Build.Configuration.Step.Compile.InstalledHeader.Directory.Flags` with type `InstalledHeader.Tag`. Defaults to `.directory`.
            tag: InstalledHeader.Tag,

            /// Field of `std.Build.Configuration.Step.Compile.InstalledHeader.Directory.Flags` with type `bool`.
            exclude_extensions: bool,

            /// Field of `std.Build.Configuration.Step.Compile.InstalledHeader.Directory.Flags` with type `bool`.
            include_extensions: bool,

            /// Field of `std.Build.Configuration.Step.Compile.InstalledHeader.Directory.Flags` with type `u22`. Defaults to `0`.
            _: u22,
          };
        };
      };

      /// The `std.Build.Configuration.Step.Compile.ExpectErrors` union in `std.Build.Configuration.Step.Compile`.
      pub const ExpectErrors = union {

        /// Use `std.Build.Configuration.Step.Compile.ExpectErrors.Tag` from `std.Build.Configuration.Step.Compile.ExpectErrors`. Defined as `enum(u3) { contains, exact, starts_with, stderr_contains, none }`.
        pub const Tag = enum(u3) { contains, exact, starts_with, stderr_contains, none };

        /// Use `.contains` when a `std.Build.Configuration.Step.Compile.ExpectErrors` value is expected.
        contains,

        /// Use `.exact` when a `std.Build.Configuration.Step.Compile.ExpectErrors` value is expected.
        exact,

        /// Use `.starts_with` when a `std.Build.Configuration.Step.Compile.ExpectErrors` value is expected.
        starts_with,

        /// Use `.stderr_contains` when a `std.Build.Configuration.Step.Compile.ExpectErrors` value is expected.
        stderr_contains,

        /// Use `.none` when a `std.Build.Configuration.Step.Compile.ExpectErrors` value is expected.
        none,
      };

      /// The `std.Build.Configuration.Step.Compile.TestRunner` union in `std.Build.Configuration.Step.Compile`.
      pub const TestRunner = union {

        /// Use `std.Build.Configuration.Step.Compile.TestRunner.Tag` from `std.Build.Configuration.Step.Compile.TestRunner`. Defined as `enum(u2) { default, simple, server }`.
        pub const Tag = enum(u2) { default, simple, server };

        /// Use `.default` when a `std.Build.Configuration.Step.Compile.TestRunner` value is expected.
        default,

        /// Use `.simple` when a `std.Build.Configuration.Step.Compile.TestRunner` value is expected.
        simple,

        /// Use `.server` when a `std.Build.Configuration.Step.Compile.TestRunner` value is expected.
        server,
      };

      /// Use `std.Build.Configuration.Step.Compile.Entry` from `std.Build.Configuration.Step.Compile`. Defined as `enum(u2) { default, disabled, enabled, symbol_name }`.
      pub const Entry = enum(u2) { default, disabled, enabled, symbol_name };

      /// The `std.Build.Configuration.Step.Compile.Lto` enum in `std.Build.Configuration.Step.Compile`.
      pub const Lto = enum {

        /// Use `.none` when a `std.Build.Configuration.Step.Compile.Lto` value is expected.
        none,

        /// Use `.full` when a `std.Build.Configuration.Step.Compile.Lto` value is expected.
        full,

        /// Use `.thin` when a `std.Build.Configuration.Step.Compile.Lto` value is expected.
        thin,

        /// Use `.default` when a `std.Build.Configuration.Step.Compile.Lto` value is expected.
        default,

        /// Call `std.Build.Configuration.Step.Compile.Lto.init(lto: ?std.zig.LtoMode)`. The result type is `Lto`.
        pub fn init(lto: ?std.zig.LtoMode) Lto { unreachable; }
      };

      /// The `std.Build.Configuration.Step.Compile.BuildId` enum in `std.Build.Configuration.Step.Compile`.
      pub const BuildId = enum {

        /// Use `.none` when a `std.Build.Configuration.Step.Compile.BuildId` value is expected.
        none,

        /// Use `.fast` when a `std.Build.Configuration.Step.Compile.BuildId` value is expected.
        fast,

        /// Use `.uuid` when a `std.Build.Configuration.Step.Compile.BuildId` value is expected.
        uuid,

        /// Use `.sha1` when a `std.Build.Configuration.Step.Compile.BuildId` value is expected.
        sha1,

        /// Use `.md5` when a `std.Build.Configuration.Step.Compile.BuildId` value is expected.
        md5,

        /// Use `.hexstring` when a `std.Build.Configuration.Step.Compile.BuildId` value is expected.
        hexstring,

        /// Use `.default` when a `std.Build.Configuration.Step.Compile.BuildId` value is expected.
        default,

        /// Call `std.Build.Configuration.Step.Compile.BuildId.init(build_id: ?std.zig.BuildId)`. The result type is `BuildId`.
        pub fn init(build_id: ?std.zig.BuildId) BuildId { unreachable; }

        /// Call `std.Build.Configuration.Step.Compile.BuildId.unwrap(this: @This(), hexstring: ?String, c: *const Configuration)`. The result type is `?std.zig.BuildId`.
        pub fn unwrap(this: @This(), hexstring: ?String, c: *const Configuration) ?std.zig.BuildId { unreachable; }
      };

      /// The `std.Build.Configuration.Step.Compile.WasiExecModel` enum in `std.Build.Configuration.Step.Compile`.
      pub const WasiExecModel = enum {

        /// Use `.default` when a `std.Build.Configuration.Step.Compile.WasiExecModel` value is expected.
        default,

        /// Use `.command` when a `std.Build.Configuration.Step.Compile.WasiExecModel` value is expected.
        command,

        /// Use `.reactor` when a `std.Build.Configuration.Step.Compile.WasiExecModel` value is expected.
        reactor,

        /// Call `std.Build.Configuration.Step.Compile.WasiExecModel.init(wasi_exec_model: ?std.builtin.WasiExecModel)`. The result type is `WasiExecModel`.
        pub fn init(wasi_exec_model: ?std.builtin.WasiExecModel) WasiExecModel { unreachable; }
      };

      /// The `std.Build.Configuration.Step.Compile.Linkage` enum in `std.Build.Configuration.Step.Compile`.
      pub const Linkage = enum {

        /// Use `.static` when a `std.Build.Configuration.Step.Compile.Linkage` value is expected.
        static,

        /// Use `.dynamic` when a `std.Build.Configuration.Step.Compile.Linkage` value is expected.
        dynamic,

        /// Use `.default` when a `std.Build.Configuration.Step.Compile.Linkage` value is expected.
        default,

        /// Call `std.Build.Configuration.Step.Compile.Linkage.init(link_mode: ?std.builtin.LinkMode)`. The result type is `Linkage`.
        pub fn init(link_mode: ?std.builtin.LinkMode) Linkage { unreachable; }

        /// Call `std.Build.Configuration.Step.Compile.Linkage.unwrap(this: @This())`. The result type is `?std.builtin.LinkMode`.
        pub fn unwrap(this: @This()) ?std.builtin.LinkMode { unreachable; }
      };

      /// The `std.Build.Configuration.Step.Compile.Kind` enum in `std.Build.Configuration.Step.Compile`.
      pub const Kind = enum {

        /// Use `.exe` when a `std.Build.Configuration.Step.Compile.Kind` value is expected.
        exe,

        /// Use `.lib` when a `std.Build.Configuration.Step.Compile.Kind` value is expected.
        lib,

        /// Use `.obj` when a `std.Build.Configuration.Step.Compile.Kind` value is expected.
        obj,

        /// Use `.test_obj` when a `std.Build.Configuration.Step.Compile.Kind` value is expected.
        test_obj,

        /// Call `std.Build.Configuration.Step.Compile.Kind.isTest(kind: Kind)`. The result type is `bool`.
        pub fn isTest(kind: Kind) bool { unreachable; }

        /// Call `std.Build.Configuration.Step.Compile.Kind.toOutputMode(kind: Kind)`. The result type is `std.builtin.OutputMode`.
        pub fn toOutputMode(kind: Kind) std.builtin.OutputMode { unreachable; }
      };

      /// The `std.Build.Configuration.Step.Compile.Subsystem` enum in `std.Build.Configuration.Step.Compile`.
      pub const Subsystem = enum {

        /// Use `.console` when a `std.Build.Configuration.Step.Compile.Subsystem` value is expected.
        console,

        /// Use `.windows` when a `std.Build.Configuration.Step.Compile.Subsystem` value is expected.
        windows,

        /// Use `.posix` when a `std.Build.Configuration.Step.Compile.Subsystem` value is expected.
        posix,

        /// Use `.native` when a `std.Build.Configuration.Step.Compile.Subsystem` value is expected.
        native,

        /// Use `.efi_application` when a `std.Build.Configuration.Step.Compile.Subsystem` value is expected.
        efi_application,

        /// Use `.efi_boot_service_driver` when a `std.Build.Configuration.Step.Compile.Subsystem` value is expected.
        efi_boot_service_driver,

        /// Use `.efi_rom` when a `std.Build.Configuration.Step.Compile.Subsystem` value is expected.
        efi_rom,

        /// Use `.efi_runtime_driver` when a `std.Build.Configuration.Step.Compile.Subsystem` value is expected.
        efi_runtime_driver,

        /// Use `.default` when a `std.Build.Configuration.Step.Compile.Subsystem` value is expected.
        default,

        /// Call `std.Build.Configuration.Step.Compile.Subsystem.init(subsystem: ?std.zig.Subsystem)`. The result type is `Subsystem`.
        pub fn init(subsystem: ?std.zig.Subsystem) Subsystem { unreachable; }
      };

      /// The `std.Build.Configuration.Step.Compile.Flags` struct in `std.Build.Configuration.Step.Compile`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `Tag`. Defaults to `.compile`.
        tag: Tag,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        filters_len: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        installed_headers_len: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        force_undefined_symbols_len: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        verbose_link: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        verbose_cc: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        rdynamic: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        import_memory: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        export_memory: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        import_symbols: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        import_table: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        export_table: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        growable_table: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        shared_memory: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        link_eh_frame_hdr: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        link_emit_relocs: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        link_function_sections: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        link_data_sections: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        linker_dynamicbase: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        link_z_notext: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        link_z_relro: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        link_z_lazy: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        link_z_defs: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        headerpad_max_install_names: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        dead_strip_dylibs: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        force_load_objc: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        discard_local_symbols: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags` with type `bool`.
        mingw_unicode_entry_point: bool,
      };

      /// The `std.Build.Configuration.Step.Compile.Flags2` struct in `std.Build.Configuration.Step.Compile`.
      pub const Flags2 = struct {

        /// Field of `std.Build.Configuration.Step.Compile.Flags2` with type `DefaultingBool`.
        pie: DefaultingBool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags2` with type `DefaultingBool`.
        formatted_panics: DefaultingBool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags2` with type `DefaultingBool`.
        bundle_compiler_rt: DefaultingBool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags2` with type `DefaultingBool`.
        bundle_ubsan_rt: DefaultingBool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags2` with type `DefaultingBool`.
        each_lib_rpath: DefaultingBool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags2` with type `DefaultingBool`.
        link_gc_sections: DefaultingBool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags2` with type `DefaultingBool`.
        linker_allow_shlib_undefined: DefaultingBool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags2` with type `DefaultingBool`.
        linker_allow_undefined_version: DefaultingBool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags2` with type `DefaultingBool`.
        linker_enable_new_dtags: DefaultingBool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags2` with type `DefaultingBool`.
        dll_export_fns: DefaultingBool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags2` with type `DefaultingBool`.
        use_llvm: DefaultingBool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags2` with type `DefaultingBool`.
        use_lld: DefaultingBool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags2` with type `DefaultingBool`.
        use_new_linker: DefaultingBool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags2` with type `DefaultingBool`.
        allow_so_scripts: DefaultingBool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags2` with type `DefaultingBool`.
        sanitize_coverage_trace_pc_guard: DefaultingBool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags2` with type `Linkage`.
        linkage: Linkage,
      };

      /// The `std.Build.Configuration.Step.Compile.Flags3` struct in `std.Build.Configuration.Step.Compile`.
      pub const Flags3 = struct {

        /// Field of `std.Build.Configuration.Step.Compile.Flags3` with type `bool`.
        version: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags3` with type `bool`.
        initial_memory: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags3` with type `bool`.
        max_memory: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags3` with type `Kind`.
        kind: Kind,

        /// Field of `std.Build.Configuration.Step.Compile.Flags3` with type `std.zig.CompressDebugSections`.
        compress_debug_sections: std.zig.CompressDebugSections,

        /// Field of `std.Build.Configuration.Step.Compile.Flags3` with type `bool`.
        global_base: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags3` with type `TestRunner.Tag`.
        test_runner: TestRunner.Tag,

        /// Field of `std.Build.Configuration.Step.Compile.Flags3` with type `WasiExecModel`.
        wasi_exec_model: WasiExecModel,

        /// Field of `std.Build.Configuration.Step.Compile.Flags3` with type `bool`.
        win32_manifest: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags3` with type `bool`.
        win32_module_definition: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags3` with type `bool`.
        zig_lib_dir: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags3` with type `std.zig.RcIncludes`.
        rc_includes: std.zig.RcIncludes,

        /// Field of `std.Build.Configuration.Step.Compile.Flags3` with type `bool`.
        image_base: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags3` with type `BuildId`.
        build_id: BuildId,

        /// Field of `std.Build.Configuration.Step.Compile.Flags3` with type `Entry`.
        entry: Entry,

        /// Field of `std.Build.Configuration.Step.Compile.Flags3` with type `Lto`.
        lto: Lto,

        /// Field of `std.Build.Configuration.Step.Compile.Flags3` with type `Subsystem`.
        subsystem: Subsystem,

        /// Field of `std.Build.Configuration.Step.Compile.Flags3` with type `u2`. Defaults to `0`.
        _: u2,
      };

      /// The `std.Build.Configuration.Step.Compile.Flags4` struct in `std.Build.Configuration.Step.Compile`.
      pub const Flags4 = struct {

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        libc_file: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        link_z_common_page_size: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        link_z_max_page_size: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        pagezero_size: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        stack_size: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        headerpad_size: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        error_limit: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        install_name: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        entitlements: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `ExpectErrors.Tag`.
        expect_errors: ExpectErrors.Tag,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        linker_script: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        version_script: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        emit_directory: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        generated_docs: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        generated_asm: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        generated_bin: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        generated_pdb: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        generated_implib: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        generated_llvm_bc: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        generated_llvm_ir: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `bool`.
        generated_h: bool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `DefaultingBool`.
        incremental: DefaultingBool,

        /// Field of `std.Build.Configuration.Step.Compile.Flags4` with type `u7`. Defaults to `0`.
        _: u7,
      };

      /// Call `std.Build.Configuration.Step.Compile.isDynamicLibrary(compile: *const Compile)`. The result type is `bool`.
      pub fn isDynamicLibrary(compile: *const Compile) bool { unreachable; }

      /// Call `std.Build.Configuration.Step.Compile.isStaticLibrary(compile: *const Compile)`. The result type is `bool`.
      pub fn isStaticLibrary(compile: *const Compile) bool { unreachable; }

      /// Call `std.Build.Configuration.Step.Compile.producesImplib(compile: *const Compile, c: *const Configuration)`. The result type is `bool`.
      pub fn producesImplib(compile: *const Compile, c: *const Configuration) bool { unreachable; }

      /// Call `std.Build.Configuration.Step.Compile.isDll(compile: *const Compile, c: *const Configuration)`. The result type is `bool`.
      pub fn isDll(compile: *const Compile, c: *const Configuration) bool { unreachable; }

      /// Call `std.Build.Configuration.Step.Compile.rootModuleTarget(compile: *const Compile, c: *const Configuration)`. The result type is `TargetQuery`.
      pub fn rootModuleTarget(compile: *const Compile, c: *const Configuration) TargetQuery { unreachable; }
    };

    /// The `std.Build.Configuration.Step.CheckFile` struct in `std.Build.Configuration.Step`.
    pub const CheckFile = struct {

      /// Field of `std.Build.Configuration.Step.CheckFile` with type `@This().Flags`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.Step.CheckFile` with type `LazyPath.Index`.
      file: LazyPath.Index,

      /// Field of `std.Build.Configuration.Step.CheckFile` with type `Storage.FlagOptional(.flags, .expected_exact, Bytes)`.
      expected_exact: Storage.FlagOptional(.flags, .expected_exact, Bytes),

      /// Field of `std.Build.Configuration.Step.CheckFile` with type `Storage.FlagLengthPrefixedList(.flags, .expected_matches, Bytes)`.
      expected_matches: Storage.FlagLengthPrefixedList(.flags, .expected_matches, Bytes),

      /// Field of `std.Build.Configuration.Step.CheckFile` with type `Storage.FlagOptional(.flags, .max_bytes, u32)`.
      max_bytes: Storage.FlagOptional(.flags, .max_bytes, u32),

      /// The `std.Build.Configuration.Step.CheckFile.Flags` struct in `std.Build.Configuration.Step.CheckFile`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.Step.CheckFile.Flags` with type `Tag`. Defaults to `.check_file`.
        tag: Tag,

        /// Field of `std.Build.Configuration.Step.CheckFile.Flags` with type `bool`.
        expected_exact: bool,

        /// Field of `std.Build.Configuration.Step.CheckFile.Flags` with type `bool`.
        expected_matches: bool,

        /// Field of `std.Build.Configuration.Step.CheckFile.Flags` with type `bool`.
        max_bytes: bool,

        /// Field of `std.Build.Configuration.Step.CheckFile.Flags` with type `u24`. Defaults to `0`.
        _: u24,
      };
    };

    /// The `std.Build.Configuration.Step.ConfigHeader` struct in `std.Build.Configuration.Step`.
    pub const ConfigHeader = struct {

      /// Field of `std.Build.Configuration.Step.ConfigHeader` with type `@This().Flags`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.Step.ConfigHeader` with type `Storage.FlagOptional(.flags, .template_file, LazyPath.Index)`.
      template_file: Storage.FlagOptional(.flags, .template_file, LazyPath.Index),

      /// Field of `std.Build.Configuration.Step.ConfigHeader` with type `GeneratedFileIndex`.
      generated_dir: GeneratedFileIndex,

      /// Field of `std.Build.Configuration.Step.ConfigHeader` with type `Storage.FlagOptional(.flags, .input_size_limit, u64)`.
      input_size_limit: Storage.FlagOptional(.flags, .input_size_limit, u64),

      /// Field of `std.Build.Configuration.Step.ConfigHeader` with type `String`.
      include_path: String,

      /// Field of `std.Build.Configuration.Step.ConfigHeader` with type `Storage.FlagOptional(.flags, .include_guard, String)`.
      include_guard: Storage.FlagOptional(.flags, .include_guard, String),

      /// Field of `std.Build.Configuration.Step.ConfigHeader` with type `Storage.LengthPrefixedList(Value.Pair)`.
      values: Storage.LengthPrefixedList(Value.Pair),

      /// The `std.Build.Configuration.Step.ConfigHeader.Style` enum in `std.Build.Configuration.Step.ConfigHeader`.
      pub const Style = enum {

        /// Use `.autoconf_undef` when a `std.Build.Configuration.Step.ConfigHeader.Style` value is expected.
        autoconf_undef,

        /// Use `.autoconf_at` when a `std.Build.Configuration.Step.ConfigHeader.Style` value is expected.
        autoconf_at,

        /// Use `.cmake` when a `std.Build.Configuration.Step.ConfigHeader.Style` value is expected.
        cmake,

        /// Use `.meson` when a `std.Build.Configuration.Step.ConfigHeader.Style` value is expected.
        meson,

        /// Use `.blank` when a `std.Build.Configuration.Step.ConfigHeader.Style` value is expected.
        blank,

        /// Use `.nasm` when a `std.Build.Configuration.Step.ConfigHeader.Style` value is expected.
        nasm,

        /// Call `std.Build.Configuration.Step.ConfigHeader.Style.init(s: std.Build.Step.ConfigHeader.Style)`. The result type is `Style`.
        pub fn init(s: std.Build.Step.ConfigHeader.Style) Style { unreachable; }
      };

      /// The `std.Build.Configuration.Step.ConfigHeader.Value` struct in `std.Build.Configuration.Step.ConfigHeader`.
      pub const Value = struct {

        /// Field of `std.Build.Configuration.Step.ConfigHeader.Value` with type `@This().Flags`.
        flags: @This().Flags,

        /// Field of `std.Build.Configuration.Step.ConfigHeader.Value` with type `Storage.EnumOptional(.flags, .tag, .i64, i64)`.
        i64: Storage.EnumOptional(.flags, .tag, .i64, i64),

        /// Field of `std.Build.Configuration.Step.ConfigHeader.Value` with type `Storage.EnumOptional(.flags, .tag, .u64, u64)`.
        u64: Storage.EnumOptional(.flags, .tag, .u64, u64),

        /// Field of `std.Build.Configuration.Step.ConfigHeader.Value` with type `Storage.EnumOptional(.flags, .tag, .ident, String)`.
        ident: Storage.EnumOptional(.flags, .tag, .ident, String),

        /// Field of `std.Build.Configuration.Step.ConfigHeader.Value` with type `Storage.EnumOptional(.flags, .tag, .string, String)`.
        string: Storage.EnumOptional(.flags, .tag, .string, String),

        /// The `std.Build.Configuration.Step.ConfigHeader.Value.Flags` struct in `std.Build.Configuration.Step.ConfigHeader.Value`.
        pub const Flags = struct {

          /// Field of `std.Build.Configuration.Step.ConfigHeader.Value.Flags` with type `Value.Tag`.
          tag: Value.Tag,

          /// Field of `std.Build.Configuration.Step.ConfigHeader.Value.Flags` with type `u29`.
          small: u29,
        };

        /// The `std.Build.Configuration.Step.ConfigHeader.Value.Tag` enum in `std.Build.Configuration.Step.ConfigHeader.Value`.
        pub const Tag = enum {

          /// Use `.ident` when a `std.Build.Configuration.Step.ConfigHeader.Value.Tag` value is expected.
          ident,

          /// Use `.string` when a `std.Build.Configuration.Step.ConfigHeader.Value.Tag` value is expected.
          string,

          /// Use `.small_unsigned` when a `std.Build.Configuration.Step.ConfigHeader.Value.Tag` value is expected.
          small_unsigned,

          /// Use `.small_signed` when a `std.Build.Configuration.Step.ConfigHeader.Value.Tag` value is expected.
          small_signed,

          /// Use `.i64` when a `std.Build.Configuration.Step.ConfigHeader.Value.Tag` value is expected.
          i64,

          /// Use `.u64` when a `std.Build.Configuration.Step.ConfigHeader.Value.Tag` value is expected.
          u64,
        };

        /// The `std.Build.Configuration.Step.ConfigHeader.Value.Pair` struct in `std.Build.Configuration.Step.ConfigHeader.Value`.
        pub const Pair = struct {

          /// Field of `std.Build.Configuration.Step.ConfigHeader.Value.Pair` with type `String`.
          key: String,

          /// Field of `std.Build.Configuration.Step.ConfigHeader.Value.Pair` with type `Value.Index`.
          index: Value.Index,
        };

        /// The `std.Build.Configuration.Step.ConfigHeader.Value.Index` enum in `std.Build.Configuration.Step.ConfigHeader.Value`.
        pub const Index = enum {

          /// Use `.int_0` when a `std.Build.Configuration.Step.ConfigHeader.Value.Index` value is expected.
          int_0,

          /// Use `.int_1` when a `std.Build.Configuration.Step.ConfigHeader.Value.Index` value is expected.
          int_1,

          /// Use `.bool_false` when a `std.Build.Configuration.Step.ConfigHeader.Value.Index` value is expected.
          bool_false,

          /// Use `.bool_true` when a `std.Build.Configuration.Step.ConfigHeader.Value.Index` value is expected.
          bool_true,

          /// Use `.undef` when a `std.Build.Configuration.Step.ConfigHeader.Value.Index` value is expected.
          undef,

          /// Use `.defined` when a `std.Build.Configuration.Step.ConfigHeader.Value.Index` value is expected.
          defined,

          /// Call `std.Build.Configuration.Step.ConfigHeader.Value.Index.unpack(this: @This(), c: *const Configuration)`. The result type is `Unpacked`.
          pub fn unpack(this: @This(), c: *const Configuration) Unpacked { unreachable; }
        };

        /// The `std.Build.Configuration.Step.ConfigHeader.Value.Unpacked` union in `std.Build.Configuration.Step.ConfigHeader.Value`.
        pub const Unpacked = union {

          /// Use `.bool` when a `std.Build.Configuration.Step.ConfigHeader.Value.Unpacked` value is expected.
          bool,

          /// Use `.undef` when a `std.Build.Configuration.Step.ConfigHeader.Value.Unpacked` value is expected.
          undef,

          /// Use `.defined` when a `std.Build.Configuration.Step.ConfigHeader.Value.Unpacked` value is expected.
          defined,

          /// Use `.i64` when a `std.Build.Configuration.Step.ConfigHeader.Value.Unpacked` value is expected.
          i64,

          /// Use `.u64` when a `std.Build.Configuration.Step.ConfigHeader.Value.Unpacked` value is expected.
          u64,

          /// Use `.ident` when a `std.Build.Configuration.Step.ConfigHeader.Value.Unpacked` value is expected.
          ident,

          /// Use `.string` when a `std.Build.Configuration.Step.ConfigHeader.Value.Unpacked` value is expected.
          string,
        };

        /// Call `std.Build.Configuration.Step.ConfigHeader.Value.initSigned(x: i64)`. The result type is `@This()`.
        pub fn initSigned(x: i64) @This() { unreachable; }
      };

      /// The `std.Build.Configuration.Step.ConfigHeader.Flags` struct in `std.Build.Configuration.Step.ConfigHeader`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.Step.ConfigHeader.Flags` with type `Tag`. Defaults to `.config_header`.
        tag: Tag,

        /// Field of `std.Build.Configuration.Step.ConfigHeader.Flags` with type `bool`.
        template_file: bool,

        /// Field of `std.Build.Configuration.Step.ConfigHeader.Flags` with type `Style`.
        style: Style,

        /// Field of `std.Build.Configuration.Step.ConfigHeader.Flags` with type `bool`.
        input_size_limit: bool,

        /// Field of `std.Build.Configuration.Step.ConfigHeader.Flags` with type `bool`.
        include_guard: bool,

        /// Field of `std.Build.Configuration.Step.ConfigHeader.Flags` with type `u21`. Defaults to `0`.
        _: u21,
      };
    };

    /// The `std.Build.Configuration.Step.Fail` struct in `std.Build.Configuration.Step`.
    pub const Fail = struct {

      /// Field of `std.Build.Configuration.Step.Fail` with type `@This().Flags`. Defaults to `.{}`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.Step.Fail` with type `String`.
      msg: String,

      /// The `std.Build.Configuration.Step.Fail.Flags` struct in `std.Build.Configuration.Step.Fail`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.Step.Fail.Flags` with type `Tag`. Defaults to `.fail`.
        tag: Tag,

        /// Field of `std.Build.Configuration.Step.Fail.Flags` with type `u27`. Defaults to `0`.
        _: u27,
      };
    };

    /// The `std.Build.Configuration.Step.Fmt` struct in `std.Build.Configuration.Step`.
    pub const Fmt = struct {

      /// Field of `std.Build.Configuration.Step.Fmt` with type `@This().Flags`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.Step.Fmt` with type `Storage.FlagLengthPrefixedList(.flags, .paths, LazyPath.Index)`.
      paths: Storage.FlagLengthPrefixedList(.flags, .paths, LazyPath.Index),

      /// Field of `std.Build.Configuration.Step.Fmt` with type `Storage.FlagLengthPrefixedList(.flags, .exclude_paths, LazyPath.Index)`.
      exclude_paths: Storage.FlagLengthPrefixedList(.flags, .exclude_paths, LazyPath.Index),

      /// The `std.Build.Configuration.Step.Fmt.Flags` struct in `std.Build.Configuration.Step.Fmt`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.Step.Fmt.Flags` with type `Tag`. Defaults to `.fmt`.
        tag: Tag,

        /// Field of `std.Build.Configuration.Step.Fmt.Flags` with type `bool`.
        paths: bool,

        /// Field of `std.Build.Configuration.Step.Fmt.Flags` with type `bool`.
        exclude_paths: bool,

        /// Field of `std.Build.Configuration.Step.Fmt.Flags` with type `bool`.
        check: bool,

        /// Field of `std.Build.Configuration.Step.Fmt.Flags` with type `u24`. Defaults to `0`.
        _: u24,
      };
    };

    /// The `std.Build.Configuration.Step.FindProgram` struct in `std.Build.Configuration.Step`.
    pub const FindProgram = struct {

      /// Field of `std.Build.Configuration.Step.FindProgram` with type `@This().Flags`. Defaults to `.{}`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.Step.FindProgram` with type `StringList`.
      names: StringList,

      /// Field of `std.Build.Configuration.Step.FindProgram` with type `GeneratedFileIndex`.
      found_path: GeneratedFileIndex,

      /// The `std.Build.Configuration.Step.FindProgram.Flags` struct in `std.Build.Configuration.Step.FindProgram`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.Step.FindProgram.Flags` with type `Tag`. Defaults to `.find_program`.
        tag: Tag,

        /// Field of `std.Build.Configuration.Step.FindProgram.Flags` with type `u27`. Defaults to `0`.
        _: u27,
      };
    };

    /// The `std.Build.Configuration.Step.InstallDir` struct in `std.Build.Configuration.Step`.
    pub const InstallDir = struct {

      /// Field of `std.Build.Configuration.Step.InstallDir` with type `@This().Flags`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.Step.InstallDir` with type `LazyPath.Index`.
      source_dir: LazyPath.Index,

      /// Field of `std.Build.Configuration.Step.InstallDir` with type `InstallDestDir`.
      dest_dir: InstallDestDir,

      /// Field of `std.Build.Configuration.Step.InstallDir` with type `Storage.FlagOptional(.flags, .dest_sub_path, String)`.
      dest_sub_path: Storage.FlagOptional(.flags, .dest_sub_path, String),

      /// Field of `std.Build.Configuration.Step.InstallDir` with type `Storage.FlagLengthPrefixedList(.flags, .exclude_extensions, String)`.
      exclude_extensions: Storage.FlagLengthPrefixedList(.flags, .exclude_extensions, String),

      /// Field of `std.Build.Configuration.Step.InstallDir` with type `Storage.FlagLengthPrefixedList(.flags, .include_extensions, String)`.
      include_extensions: Storage.FlagLengthPrefixedList(.flags, .include_extensions, String),

      /// Field of `std.Build.Configuration.Step.InstallDir` with type `Storage.FlagLengthPrefixedList(.flags, .blank_extensions, String)`.
      blank_extensions: Storage.FlagLengthPrefixedList(.flags, .blank_extensions, String),

      /// The `std.Build.Configuration.Step.InstallDir.Flags` struct in `std.Build.Configuration.Step.InstallDir`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.Step.InstallDir.Flags` with type `Tag`. Defaults to `.install_dir`.
        tag: Tag,

        /// Field of `std.Build.Configuration.Step.InstallDir.Flags` with type `bool`.
        dest_sub_path: bool,

        /// Field of `std.Build.Configuration.Step.InstallDir.Flags` with type `bool`.
        exclude_extensions: bool,

        /// Field of `std.Build.Configuration.Step.InstallDir.Flags` with type `bool`.
        include_extensions: bool,

        /// Field of `std.Build.Configuration.Step.InstallDir.Flags` with type `bool`.
        include_extensions_active: bool,

        /// Field of `std.Build.Configuration.Step.InstallDir.Flags` with type `bool`.
        blank_extensions: bool,

        /// Field of `std.Build.Configuration.Step.InstallDir.Flags` with type `u22`. Defaults to `0`.
        _: u22,
      };
    };

    /// The `std.Build.Configuration.Step.InstallFile` struct in `std.Build.Configuration.Step`.
    pub const InstallFile = struct {

      /// Field of `std.Build.Configuration.Step.InstallFile` with type `@This().Flags`. Defaults to `.{}`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.Step.InstallFile` with type `LazyPath.Index`.
      source: LazyPath.Index,

      /// Field of `std.Build.Configuration.Step.InstallFile` with type `InstallDestDir`.
      dest_dir: InstallDestDir,

      /// Field of `std.Build.Configuration.Step.InstallFile` with type `String`.
      dest_sub_path: String,

      /// The `std.Build.Configuration.Step.InstallFile.Flags` struct in `std.Build.Configuration.Step.InstallFile`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.Step.InstallFile.Flags` with type `Tag`. Defaults to `.install_file`.
        tag: Tag,

        /// Field of `std.Build.Configuration.Step.InstallFile.Flags` with type `u27`. Defaults to `0`.
        _: u27,
      };
    };

    /// The `std.Build.Configuration.Step.ObjCopy` struct in `std.Build.Configuration.Step`.
    pub const ObjCopy = struct {

      /// Field of `std.Build.Configuration.Step.ObjCopy` with type `@This().Flags`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.Step.ObjCopy` with type `LazyPath.Index`.
      input_file: LazyPath.Index,

      /// Field of `std.Build.Configuration.Step.ObjCopy` with type `GeneratedFileIndex`.
      output_file: GeneratedFileIndex,

      /// Field of `std.Build.Configuration.Step.ObjCopy` with type `Storage.FlagOptional(.flags, .basename, String)`.
      basename: Storage.FlagOptional(.flags, .basename, String),

      /// Field of `std.Build.Configuration.Step.ObjCopy` with type `Storage.FlagOptional(.flags, .debug_file, GeneratedFileIndex)`.
      debug_file: Storage.FlagOptional(.flags, .debug_file, GeneratedFileIndex),

      /// Field of `std.Build.Configuration.Step.ObjCopy` with type `Storage.FlagOptional(.flags, .debug_basename, String)`.
      debug_basename: Storage.FlagOptional(.flags, .debug_basename, String),

      /// Field of `std.Build.Configuration.Step.ObjCopy` with type `Storage.FlagOptional(.flags, .only_section, String)`.
      only_section: Storage.FlagOptional(.flags, .only_section, String),

      /// Field of `std.Build.Configuration.Step.ObjCopy` with type `Storage.FlagOptional(.flags, .pad_to, u64)`.
      pad_to: Storage.FlagOptional(.flags, .pad_to, u64),

      /// Field of `std.Build.Configuration.Step.ObjCopy` with type `Storage.FlagLengthPrefixedList(.flags, .add_section, AddSection)`.
      add_section: Storage.FlagLengthPrefixedList(.flags, .add_section, AddSection),

      /// Field of `std.Build.Configuration.Step.ObjCopy` with type `Storage.FlagLengthPrefixedList(.flags, .update_section, UpdateSection)`.
      update_section: Storage.FlagLengthPrefixedList(.flags, .update_section, UpdateSection),

      /// The `std.Build.Configuration.Step.ObjCopy.Format` enum in `std.Build.Configuration.Step.ObjCopy`.
      pub const Format = enum {

        /// Use `.binary` when a `std.Build.Configuration.Step.ObjCopy.Format` value is expected.
        binary,

        /// Use `.hex` when a `std.Build.Configuration.Step.ObjCopy.Format` value is expected.
        hex,

        /// Use `.elf` when a `std.Build.Configuration.Step.ObjCopy.Format` value is expected.
        elf,

        /// Use `.default` when a `std.Build.Configuration.Step.ObjCopy.Format` value is expected.
        default,

        /// Call `std.Build.Configuration.Step.ObjCopy.Format.init(f: ?std.Build.Step.ObjCopy.Format)`. The result type is `@This()`.
        pub fn init(f: ?std.Build.Step.ObjCopy.Format) @This() { unreachable; }
      };

      /// The `std.Build.Configuration.Step.ObjCopy.Strip` enum in `std.Build.Configuration.Step.ObjCopy`.
      pub const Strip = enum {

        /// Use `.none` when a `std.Build.Configuration.Step.ObjCopy.Strip` value is expected.
        none,

        /// Use `.debug` when a `std.Build.Configuration.Step.ObjCopy.Strip` value is expected.
        debug,

        /// Use `.debug_and_symbols` when a `std.Build.Configuration.Step.ObjCopy.Strip` value is expected.
        debug_and_symbols,
      };

      /// The `std.Build.Configuration.Step.ObjCopy.AddSection` struct in `std.Build.Configuration.Step.ObjCopy`.
      pub const AddSection = struct {

        /// Field of `std.Build.Configuration.Step.ObjCopy.AddSection` with type `String`.
        section_name: String,

        /// Field of `std.Build.Configuration.Step.ObjCopy.AddSection` with type `LazyPath.Index`.
        file_path: LazyPath.Index,
      };

      /// The `std.Build.Configuration.Step.ObjCopy.UpdateSection` struct in `std.Build.Configuration.Step.ObjCopy`.
      pub const UpdateSection = struct {

        /// Field of `std.Build.Configuration.Step.ObjCopy.UpdateSection` with type `String`.
        section_name: String,

        /// Field of `std.Build.Configuration.Step.ObjCopy.UpdateSection` with type `@This().Flags`.
        flags: @This().Flags,

        /// The `std.Build.Configuration.Step.ObjCopy.UpdateSection.Flags` struct in `std.Build.Configuration.Step.ObjCopy.UpdateSection`.
        pub const Flags = struct {

          /// Field of `std.Build.Configuration.Step.ObjCopy.UpdateSection.Flags` with type `SectionFlags`.
          section_flags: SectionFlags,

          /// Field of `std.Build.Configuration.Step.ObjCopy.UpdateSection.Flags` with type `Alignment`.
          alignment: Alignment,

          /// Field of `std.Build.Configuration.Step.ObjCopy.UpdateSection.Flags` with type `u17`. Defaults to `0`.
          _: u17,
        };
      };

      /// The `std.Build.Configuration.Step.ObjCopy.SectionFlags` struct in `std.Build.Configuration.Step.ObjCopy`.
      pub const SectionFlags = struct {

        /// add SHF_ALLOC
        alloc: bool,

        /// if section is SHT_NOBITS, set SHT_PROGBITS, otherwise do nothing
        contents: bool,

        /// if section is SHT_NOBITS, set SHT_PROGBITS, otherwise do nothing (same as contents)
        load: bool,

        /// readonly: clear default SHF_WRITE flag
        readonly: bool,

        /// add SHF_EXECINSTR
        code: bool,

        /// add SHF_EXCLUDE
        exclude: bool,

        /// add SHF_X86_64_LARGE. Fatal error if target is not x86_64
        large: bool,

        /// add SHF_MERGE
        merge: bool,

        /// add SHF_STRINGS
        strings: bool,

        /// Use `std.Build.Configuration.Step.ObjCopy.SectionFlags.default` from `std.Build.Configuration.Step.ObjCopy.SectionFlags`. Defined as `.{}`.
        pub const default: @This() = .{};
      };

      /// The `std.Build.Configuration.Step.ObjCopy.Flags` struct in `std.Build.Configuration.Step.ObjCopy`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.Step.ObjCopy.Flags` with type `Tag`. Defaults to `.obj_copy`.
        tag: Tag,

        /// Field of `std.Build.Configuration.Step.ObjCopy.Flags` with type `bool`.
        basename: bool,

        /// Field of `std.Build.Configuration.Step.ObjCopy.Flags` with type `bool`.
        debug_file: bool,

        /// Field of `std.Build.Configuration.Step.ObjCopy.Flags` with type `bool`.
        debug_basename: bool,

        /// Field of `std.Build.Configuration.Step.ObjCopy.Flags` with type `Format`.
        format: Format,

        /// Field of `std.Build.Configuration.Step.ObjCopy.Flags` with type `Strip`.
        strip: Strip,

        /// Field of `std.Build.Configuration.Step.ObjCopy.Flags` with type `bool`.
        compress_debug: bool,

        /// Field of `std.Build.Configuration.Step.ObjCopy.Flags` with type `bool`.
        only_section: bool,

        /// Field of `std.Build.Configuration.Step.ObjCopy.Flags` with type `bool`.
        pad_to: bool,

        /// Field of `std.Build.Configuration.Step.ObjCopy.Flags` with type `bool`.
        add_section: bool,

        /// Field of `std.Build.Configuration.Step.ObjCopy.Flags` with type `bool`.
        update_section: bool,

        /// Field of `std.Build.Configuration.Step.ObjCopy.Flags` with type `u15`. Defaults to `0`.
        _: u15,
      };
    };

    /// The `std.Build.Configuration.Step.Options` struct in `std.Build.Configuration.Step`.
    pub const Options = struct {

      /// Field of `std.Build.Configuration.Step.Options` with type `@This().Flags`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.Step.Options` with type `GeneratedFileIndex`.
      generated_file: GeneratedFileIndex,

      /// Field of `std.Build.Configuration.Step.Options` with type `Bytes`.
      contents: Bytes,

      /// Field of `std.Build.Configuration.Step.Options` with type `Storage.FlagLengthPrefixedList(.flags, .files, NamedPath)`.
      files: Storage.FlagLengthPrefixedList(.flags, .files, NamedPath),

      /// Field of `std.Build.Configuration.Step.Options` with type `Storage.FlagLengthPrefixedList(.flags, .directories, NamedPath)`.
      directories: Storage.FlagLengthPrefixedList(.flags, .directories, NamedPath),

      /// Field of `std.Build.Configuration.Step.Options` with type `Storage.FlagLengthPrefixedList(.flags, .untracked_paths, NamedPath)`.
      untracked_paths: Storage.FlagLengthPrefixedList(.flags, .untracked_paths, NamedPath),

      /// The `std.Build.Configuration.Step.Options.NamedPath` struct in `std.Build.Configuration.Step.Options`.
      pub const NamedPath = struct {

        /// Field of `std.Build.Configuration.Step.Options.NamedPath` with type `String`.
        name: String,

        /// Field of `std.Build.Configuration.Step.Options.NamedPath` with type `LazyPath.Index`.
        path: LazyPath.Index,
      };

      /// The `std.Build.Configuration.Step.Options.Flags` struct in `std.Build.Configuration.Step.Options`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.Step.Options.Flags` with type `Tag`. Defaults to `.options`.
        tag: Tag,

        /// Field of `std.Build.Configuration.Step.Options.Flags` with type `bool`.
        files: bool,

        /// Field of `std.Build.Configuration.Step.Options.Flags` with type `bool`.
        directories: bool,

        /// Field of `std.Build.Configuration.Step.Options.Flags` with type `bool`.
        untracked_paths: bool,

        /// Field of `std.Build.Configuration.Step.Options.Flags` with type `u24`. Defaults to `0`.
        _: u24,
      };
    };

    /// The `std.Build.Configuration.Step.TranslateC` struct in `std.Build.Configuration.Step`.
    pub const TranslateC = struct {

      /// Field of `std.Build.Configuration.Step.TranslateC` with type `@This().Flags`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.Step.TranslateC` with type `LazyPath.Index`.
      src_path: LazyPath.Index,

      /// Field of `std.Build.Configuration.Step.TranslateC` with type `GeneratedFileIndex`.
      output_file: GeneratedFileIndex,

      /// Field of `std.Build.Configuration.Step.TranslateC` with type `Storage.UnionList(.flags, .include_dirs, Module.IncludeDir)`.
      include_dirs: Storage.UnionList(.flags, .include_dirs, Module.IncludeDir),

      /// Field of `std.Build.Configuration.Step.TranslateC` with type `Storage.FlagLengthPrefixedList(.flags, .system_libs, SystemLib.Index)`.
      system_libs: Storage.FlagLengthPrefixedList(.flags, .system_libs, SystemLib.Index),

      /// Field of `std.Build.Configuration.Step.TranslateC` with type `Storage.FlagLengthPrefixedList(.flags, .cc_argv, String)`.
      cc_argv: Storage.FlagLengthPrefixedList(.flags, .cc_argv, String),

      /// Field of `std.Build.Configuration.Step.TranslateC` with type `ResolvedTarget.OptionalIndex`.
      target: ResolvedTarget.OptionalIndex,

      /// The `std.Build.Configuration.Step.TranslateC.Flags` struct in `std.Build.Configuration.Step.TranslateC`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.Step.TranslateC.Flags` with type `Tag`. Defaults to `.translate_c`.
        tag: Tag,

        /// Field of `std.Build.Configuration.Step.TranslateC.Flags` with type `bool`.
        include_dirs: bool,

        /// Field of `std.Build.Configuration.Step.TranslateC.Flags` with type `bool`.
        system_libs: bool,

        /// Field of `std.Build.Configuration.Step.TranslateC.Flags` with type `bool`.
        cc_argv: bool,

        /// Field of `std.Build.Configuration.Step.TranslateC.Flags` with type `bool`.
        link_libc: bool,

        /// Field of `std.Build.Configuration.Step.TranslateC.Flags` with type `Module.Optimize`.
        optimize: Module.Optimize,

        /// Field of `std.Build.Configuration.Step.TranslateC.Flags` with type `u20`. Defaults to `0`.
        _: u20,
      };
    };

    /// The `std.Build.Configuration.Step.UpdateSourceFiles` struct in `std.Build.Configuration.Step`.
    pub const UpdateSourceFiles = struct {

      /// Field of `std.Build.Configuration.Step.UpdateSourceFiles` with type `@This().Flags`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.Step.UpdateSourceFiles` with type `Storage.FlagLengthPrefixedList(.flags, .embeds, Embed)`.
      embeds: Storage.FlagLengthPrefixedList(.flags, .embeds, Embed),

      /// Field of `std.Build.Configuration.Step.UpdateSourceFiles` with type `Storage.FlagLengthPrefixedList(.flags, .copies, Copy)`.
      copies: Storage.FlagLengthPrefixedList(.flags, .copies, Copy),

      /// Use `std.Build.Configuration.Step.UpdateSourceFiles.Embed` from `std.Build.Configuration.Step.UpdateSourceFiles`. Defined as `WriteFile.Embed`.
      pub const Embed = WriteFile.Embed;

      /// Use `std.Build.Configuration.Step.UpdateSourceFiles.Copy` from `std.Build.Configuration.Step.UpdateSourceFiles`. Defined as `WriteFile.Copy`.
      pub const Copy = WriteFile.Copy;

      /// The `std.Build.Configuration.Step.UpdateSourceFiles.Flags` struct in `std.Build.Configuration.Step.UpdateSourceFiles`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.Step.UpdateSourceFiles.Flags` with type `Tag`. Defaults to `.update_source_files`.
        tag: Tag,

        /// Field of `std.Build.Configuration.Step.UpdateSourceFiles.Flags` with type `bool`.
        embeds: bool,

        /// Field of `std.Build.Configuration.Step.UpdateSourceFiles.Flags` with type `bool`.
        copies: bool,

        /// Field of `std.Build.Configuration.Step.UpdateSourceFiles.Flags` with type `u25`. Defaults to `0`.
        _: u25,
      };
    };

    /// The `std.Build.Configuration.Step.WriteFile` struct in `std.Build.Configuration.Step`.
    pub const WriteFile = struct {

      /// Field of `std.Build.Configuration.Step.WriteFile` with type `@This().Flags`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.Step.WriteFile` with type `GeneratedFileIndex`.
      generated_directory: GeneratedFileIndex,

      /// Field of `std.Build.Configuration.Step.WriteFile` with type `Storage.FlagLengthPrefixedList(.flags, .embeds, Embed)`.
      embeds: Storage.FlagLengthPrefixedList(.flags, .embeds, Embed),

      /// Field of `std.Build.Configuration.Step.WriteFile` with type `Storage.FlagLengthPrefixedList(.flags, .copies, Copy)`.
      copies: Storage.FlagLengthPrefixedList(.flags, .copies, Copy),

      /// Field of `std.Build.Configuration.Step.WriteFile` with type `Storage.FlagLengthPrefixedList(.flags, .directories, Directory)`.
      directories: Storage.FlagLengthPrefixedList(.flags, .directories, Directory),

      /// Field of `std.Build.Configuration.Step.WriteFile` with type `Storage.EnumOptional(.flags, .mode, .mutate, LazyPath.Index)`.
      mutate_path: Storage.EnumOptional(.flags, .mode, .mutate, LazyPath.Index),

      /// The `std.Build.Configuration.Step.WriteFile.Embed` struct in `std.Build.Configuration.Step.WriteFile`.
      pub const Embed = struct {

        /// Field of `std.Build.Configuration.Step.WriteFile.Embed` with type `String`.
        sub_path: String,

        /// Field of `std.Build.Configuration.Step.WriteFile.Embed` with type `Bytes`.
        contents: Bytes,
      };

      /// The `std.Build.Configuration.Step.WriteFile.Copy` struct in `std.Build.Configuration.Step.WriteFile`.
      pub const Copy = struct {

        /// Field of `std.Build.Configuration.Step.WriteFile.Copy` with type `String`.
        sub_path: String,

        /// Field of `std.Build.Configuration.Step.WriteFile.Copy` with type `LazyPath.Index`.
        src_file: LazyPath.Index,
      };

      /// The `std.Build.Configuration.Step.WriteFile.Directory` struct in `std.Build.Configuration.Step.WriteFile`.
      pub const Directory = struct {

        /// Field of `std.Build.Configuration.Step.WriteFile.Directory` with type `String`.
        sub_path: String,

        /// Field of `std.Build.Configuration.Step.WriteFile.Directory` with type `LazyPath.Index`.
        src_path: LazyPath.Index,

        /// Field of `std.Build.Configuration.Step.WriteFile.Directory` with type `OptionalStringList`.
        exclude_extensions: OptionalStringList,

        /// Field of `std.Build.Configuration.Step.WriteFile.Directory` with type `OptionalStringList`.
        include_extensions: OptionalStringList,
      };

      /// The `std.Build.Configuration.Step.WriteFile.Mode` enum in `std.Build.Configuration.Step.WriteFile`.
      pub const Mode = enum {

        /// Use `.whole_cached` when a `std.Build.Configuration.Step.WriteFile.Mode` value is expected.
        whole_cached,

        /// Use `.tmp` when a `std.Build.Configuration.Step.WriteFile.Mode` value is expected.
        tmp,

        /// Use `.mutate` when a `std.Build.Configuration.Step.WriteFile.Mode` value is expected.
        mutate,
      };

      /// The `std.Build.Configuration.Step.WriteFile.Flags` struct in `std.Build.Configuration.Step.WriteFile`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.Step.WriteFile.Flags` with type `Tag`. Defaults to `.write_file`.
        tag: Tag,

        /// Field of `std.Build.Configuration.Step.WriteFile.Flags` with type `bool`.
        embeds: bool,

        /// Field of `std.Build.Configuration.Step.WriteFile.Flags` with type `bool`.
        copies: bool,

        /// Field of `std.Build.Configuration.Step.WriteFile.Flags` with type `bool`.
        directories: bool,

        /// Field of `std.Build.Configuration.Step.WriteFile.Flags` with type `Mode`.
        mode: Mode,

        /// Field of `std.Build.Configuration.Step.WriteFile.Flags` with type `u22`. Defaults to `0`.
        _: u22,
      };
    };

    /// Call `std.Build.Configuration.Step.flags(s: *const Step, c: *const Configuration)`. The result type is `Flags`.
    pub fn flags(s: *const Step, c: *const Configuration) Flags { unreachable; }
  };

  /// The `std.Build.Configuration.MaxRss` enum in `std.Build.Configuration`.
  pub const MaxRss = enum {

    /// Use `.none` when a `std.Build.Configuration.MaxRss` value is expected.
    none,

    /// Call `std.Build.Configuration.MaxRss.toBytes(mr: MaxRss)`. The result type is `u64`.
    pub fn toBytes(mr: MaxRss) u64 { unreachable; }

    /// Call `std.Build.Configuration.MaxRss.fromBytes(bytes: u64)`. The result type is `MaxRss`.
    pub fn fromBytes(bytes: u64) MaxRss { unreachable; }
  };

  /// The `std.Build.Configuration.LazyPath` union in `std.Build.Configuration`.
  pub const LazyPath = union {

    /// Use `.source_path` when a `std.Build.Configuration.LazyPath` value is expected.
    source_path,

    /// Use `.relative` when a `std.Build.Configuration.LazyPath` value is expected.
    relative,

    /// Use `.generated` when a `std.Build.Configuration.LazyPath` value is expected.
    generated,

    /// The `std.Build.Configuration.LazyPath.Tag` enum in `std.Build.Configuration.LazyPath`.
    pub const Tag = enum {

      /// A source file path relative to build root.
      source_path,

      /// Relative to the directory indicated in flags.
      relative,

      /// Path is available only after it is populated by its owning step.
      generated,
    };

    /// The `std.Build.Configuration.LazyPath.Flags` struct in `std.Build.Configuration.LazyPath`.
    pub const Flags = struct {

      /// Field of `std.Build.Configuration.LazyPath.Flags` with type `Tag`.
      tag: Tag,

      /// Field of `std.Build.Configuration.LazyPath.Flags` with type `u24`. Defaults to `0`.
      _: u24,
    };

    /// An index into `extra`.
    pub const Index = IndexType(@This());

    /// An index into `extra`, or `null`.
    pub const OptionalIndex = enum {

      /// Use `.none` when a `std.Build.Configuration.LazyPath.OptionalIndex` value is expected.
      none,

      /// Call `std.Build.Configuration.LazyPath.OptionalIndex.unwrap(this: @This())`. The result type is `?Index`.
      pub fn unwrap(this: @This()) ?Index { unreachable; }
    };

    /// The `std.Build.Configuration.LazyPath.SourcePath` struct in `std.Build.Configuration.LazyPath`.
    pub const SourcePath = struct {

      /// Field of `std.Build.Configuration.LazyPath.SourcePath` with type `@This().Flags`. Defaults to `.{}`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.LazyPath.SourcePath` with type `Package.Index`.
      owner: Package.Index,

      /// Field of `std.Build.Configuration.LazyPath.SourcePath` with type `String`.
      sub_path: String,

      /// The `std.Build.Configuration.LazyPath.SourcePath.Flags` struct in `std.Build.Configuration.LazyPath.SourcePath`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.LazyPath.SourcePath.Flags` with type `Tag`. Defaults to `.source_path`.
        tag: Tag,

        /// Field of `std.Build.Configuration.LazyPath.SourcePath.Flags` with type `u24`. Defaults to `0`.
        _: u24,
      };
    };

    /// The `std.Build.Configuration.LazyPath.Generated` struct in `std.Build.Configuration.LazyPath`.
    pub const Generated = struct {

      /// Field of `std.Build.Configuration.LazyPath.Generated` with type `@This().Flags`. Defaults to `.{}`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.LazyPath.Generated` with type `GeneratedFileIndex`.
      index: GeneratedFileIndex,

      /// Applied after `up`.
      sub_path: String,

      /// The `std.Build.Configuration.LazyPath.Generated.Flags` struct in `std.Build.Configuration.LazyPath.Generated`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.LazyPath.Generated.Flags` with type `Tag`. Defaults to `.generated`.
        tag: Tag,

        /// The number of parent directories to go up.
        /// 0 means the generated file itself.
        /// 1 means the directory of the generated file.
        /// 2 means the parent of that directory, and so on.
        up: u24,
      };
    };

    /// The `std.Build.Configuration.LazyPath.Relative` struct in `std.Build.Configuration.LazyPath`.
    pub const Relative = struct {

      /// Field of `std.Build.Configuration.LazyPath.Relative` with type `@This().Flags`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.LazyPath.Relative` with type `String`.
      sub_path: String,

      /// The `std.Build.Configuration.LazyPath.Relative.Flags` struct in `std.Build.Configuration.LazyPath.Relative`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.LazyPath.Relative.Flags` with type `Tag`. Defaults to `.relative`.
        tag: Tag,

        /// Field of `std.Build.Configuration.LazyPath.Relative.Flags` with type `Base`.
        base: Base,

        /// Field of `std.Build.Configuration.LazyPath.Relative.Flags` with type `u16`. Defaults to `0`.
        _: u16,
      };

      /// The deployed_prefix and related paths exist to support the use-case
      /// of embedding absolute paths to other build artifacts in the build
      /// artifacts themselves. For example pkg-config files are artifacts
      /// which must contain absolute paths to the other library/header
      /// artifacts they describe. Note that this feature is only supported to
      /// faciliate interoperability with such legacy systems. In general,
      /// embedding absolute paths in build artifacts should be avoided.
      pub const Base = enum {

        /// Use `.cwd` when a `std.Build.Configuration.LazyPath.Relative.Base` value is expected.
        cwd,

        /// Use `.local_cache` when a `std.Build.Configuration.LazyPath.Relative.Base` value is expected.
        local_cache,

        /// Use `.global_cache` when a `std.Build.Configuration.LazyPath.Relative.Base` value is expected.
        global_cache,

        /// Must not be used with Relative since package index is missing.
        build_root,

        /// Use `.zig_exe` when a `std.Build.Configuration.LazyPath.Relative.Base` value is expected.
        zig_exe,

        /// Use `.zig_lib` when a `std.Build.Configuration.LazyPath.Relative.Base` value is expected.
        zig_lib,

        /// Path that artifacts will be written to by the build system.
        /// Equivalent to $DESTDIR/deployed_prefix if $DESTDIR is set.
        install_prefix,

        /// Path that artifacts will be written to by the build system.
        /// Equivalent to $DESTDIR/deployed_lib if $DESTDIR is set.
        install_lib,

        /// Path that artifacts will be written to by the build system.
        /// Equivalent to $DESTDIR/deployed_bin if $DESTDIR is set.
        install_bin,

        /// Path that artifacts will be written to by the build system.
        /// Equivalent to $DESTDIR/deployed_include if $DESTDIR is set.
        install_include,

        /// Path that artifacts will be deployed to on the target system.
        /// Unaffected by $DESTDIR.
        deployed_prefix,

        /// Path that artifacts will be deployed to on the target system.
        /// Unaffected by $DESTDIR.
        deployed_lib,

        /// Path that artifacts will be deployed to on the target system.
        /// Unaffected by $DESTDIR.
        deployed_bin,

        /// Path that artifacts will be deployed to on the target system.
        /// Unaffected by $DESTDIR.
        deployed_include,

        /// Use `.libc_runtimes` when a `std.Build.Configuration.LazyPath.Relative.Base` value is expected.
        libc_runtimes,
      };
    };
  };

  /// The `std.Build.Configuration.GeneratedFileIndex` enum in `std.Build.Configuration`.
  pub const GeneratedFileIndex = enum {
  };

  /// The `std.Build.Configuration.OptionalGeneratedFileIndex` enum in `std.Build.Configuration`.
  pub const OptionalGeneratedFileIndex = enum {

    /// Use `.none` when a `std.Build.Configuration.OptionalGeneratedFileIndex` value is expected.
    none,

    /// Call `std.Build.Configuration.OptionalGeneratedFileIndex.init(i: ?GeneratedFileIndex)`. The result type is `OptionalGeneratedFileIndex`.
    pub fn init(i: ?GeneratedFileIndex) OptionalGeneratedFileIndex { unreachable; }

    /// Call `std.Build.Configuration.OptionalGeneratedFileIndex.unwrap(this: @This())`. The result type is `?GeneratedFileIndex`.
    pub fn unwrap(this: @This()) ?GeneratedFileIndex { unreachable; }
  };

  /// The `std.Build.Configuration.Package` struct in `std.Build.Configuration`.
  pub const Package = struct {

    /// Field of `std.Build.Configuration.Package` with type `String`.
    dep_prefix: String,

    /// Field of `std.Build.Configuration.Package` with type `String`.
    hash: String,

    /// Field of `std.Build.Configuration.Package` with type `String`.
    root_path: String,

    /// The `std.Build.Configuration.Package.Index` enum in `std.Build.Configuration.Package`.
    pub const Index = enum {

      /// Use `.root` when a `std.Build.Configuration.Package.Index` value is expected.
      root,

      /// Returns `null` for root package.
      pub fn get(i: @This(), c: *const Configuration) ?Package { unreachable; }

      /// Call `std.Build.Configuration.Package.Index.depPrefixSlice(i: @This(), c: *const Configuration)`. The result type is `[:0]const u8`.
      pub fn depPrefixSlice(i: @This(), c: *const Configuration) [:0]const u8 { unreachable; }
    };

    /// The `std.Build.Configuration.Package.OptionalIndex` enum in `std.Build.Configuration.Package`.
    pub const OptionalIndex = enum {

      /// Use `.none` when a `std.Build.Configuration.Package.OptionalIndex` value is expected.
      none,

      /// Use `.root` when a `std.Build.Configuration.Package.OptionalIndex` value is expected.
      root,

      /// Call `std.Build.Configuration.Package.OptionalIndex.init(i: Index)`. The result type is `OptionalIndex`.
      pub fn init(i: Index) OptionalIndex { unreachable; }

      /// Call `std.Build.Configuration.Package.OptionalIndex.unwrap(this: @This())`. The result type is `?Index`.
      pub fn unwrap(this: @This()) ?Index { unreachable; }
    };
  };

  /// The `std.Build.Configuration.Module` struct in `std.Build.Configuration`.
  pub const Module = struct {

    /// Field of `std.Build.Configuration.Module` with type `Flags`.
    flags: Flags,

    /// Field of `std.Build.Configuration.Module` with type `Flags2`.
    flags2: Flags2,

    /// Field of `std.Build.Configuration.Module` with type `ImportTable.Index`.
    import_table: ImportTable.Index,

    /// Field of `std.Build.Configuration.Module` with type `Package.Index`.
    owner: Package.Index,

    /// Field of `std.Build.Configuration.Module` with type `LazyPath.OptionalIndex`.
    root_source_file: LazyPath.OptionalIndex,

    /// Field of `std.Build.Configuration.Module` with type `ResolvedTarget.OptionalIndex`.
    resolved_target: ResolvedTarget.OptionalIndex,

    /// Field of `std.Build.Configuration.Module` with type `Storage.FlagLengthPrefixedList(.flags, .c_macros, String)`.
    c_macros: Storage.FlagLengthPrefixedList(.flags, .c_macros, String),

    /// Field of `std.Build.Configuration.Module` with type `Storage.FlagLengthPrefixedList(.flags, .lib_paths, LazyPath.Index)`.
    lib_paths: Storage.FlagLengthPrefixedList(.flags, .lib_paths, LazyPath.Index),

    /// Field of `std.Build.Configuration.Module` with type `Storage.FlagLengthPrefixedList(.flags, .export_symbol_names, String)`.
    export_symbol_names: Storage.FlagLengthPrefixedList(.flags, .export_symbol_names, String),

    /// Field of `std.Build.Configuration.Module` with type `Storage.UnionList(.flags, .include_dirs, IncludeDir)`.
    include_dirs: Storage.UnionList(.flags, .include_dirs, IncludeDir),

    /// Field of `std.Build.Configuration.Module` with type `Storage.UnionList(.flags, .rpaths, RPath)`.
    rpaths: Storage.UnionList(.flags, .rpaths, RPath),

    /// Field of `std.Build.Configuration.Module` with type `Storage.UnionList(.flags, .link_objects, LinkObject)`.
    link_objects: Storage.UnionList(.flags, .link_objects, LinkObject),

    /// Field of `std.Build.Configuration.Module` with type `Storage.FlagLengthPrefixedList(.flags, .frameworks, Framework)`.
    frameworks: Storage.FlagLengthPrefixedList(.flags, .frameworks, Framework),

    /// Field of `std.Build.Configuration.Module` with type `u32`.
    patchable_function_entry: u32,

    /// The `std.Build.Configuration.Module.Optimize` enum in `std.Build.Configuration.Module`.
    pub const Optimize = enum {

      /// Use `.debug` when a `std.Build.Configuration.Module.Optimize` value is expected.
      debug,

      /// Use `.safe` when a `std.Build.Configuration.Module.Optimize` value is expected.
      safe,

      /// Use `.fast` when a `std.Build.Configuration.Module.Optimize` value is expected.
      fast,

      /// Use `.small` when a `std.Build.Configuration.Module.Optimize` value is expected.
      small,

      /// Use `.default` when a `std.Build.Configuration.Module.Optimize` value is expected.
      default,

      /// Call `std.Build.Configuration.Module.Optimize.init(o: ?std.builtin.Optimize)`. The result type is `Optimize`.
      pub fn init(o: ?std.builtin.Optimize) Optimize { unreachable; }
    };

    /// The `std.Build.Configuration.Module.UnwindTables` enum in `std.Build.Configuration.Module`.
    pub const UnwindTables = enum {

      /// Use `.none` when a `std.Build.Configuration.Module.UnwindTables` value is expected.
      none,

      /// Use `.sync` when a `std.Build.Configuration.Module.UnwindTables` value is expected.
      sync,

      /// Use `.async` when a `std.Build.Configuration.Module.UnwindTables` value is expected.
      async,

      /// Use `.default` when a `std.Build.Configuration.Module.UnwindTables` value is expected.
      default,

      /// Call `std.Build.Configuration.Module.UnwindTables.init(ut: ?std.builtin.UnwindTables)`. The result type is `UnwindTables`.
      pub fn init(ut: ?std.builtin.UnwindTables) UnwindTables { unreachable; }
    };

    /// The `std.Build.Configuration.Module.SanitizeC` enum in `std.Build.Configuration.Module`.
    pub const SanitizeC = enum {

      /// Use `.off` when a `std.Build.Configuration.Module.SanitizeC` value is expected.
      off,

      /// Use `.trap` when a `std.Build.Configuration.Module.SanitizeC` value is expected.
      trap,

      /// Use `.full` when a `std.Build.Configuration.Module.SanitizeC` value is expected.
      full,

      /// Use `.default` when a `std.Build.Configuration.Module.SanitizeC` value is expected.
      default,

      /// Call `std.Build.Configuration.Module.SanitizeC.init(sc: ?std.zig.SanitizeC)`. The result type is `SanitizeC`.
      pub fn init(sc: ?std.zig.SanitizeC) SanitizeC { unreachable; }
    };

    /// The `std.Build.Configuration.Module.DwarfFormat` enum in `std.Build.Configuration.Module`.
    pub const DwarfFormat = enum {

      /// Use `.default` when a `std.Build.Configuration.Module.DwarfFormat` value is expected.
      default,

      /// Call `std.Build.Configuration.Module.DwarfFormat.init(df: ?std.dwarf.Format)`. The result type is `DwarfFormat`.
      pub fn init(df: ?std.dwarf.Format) DwarfFormat { unreachable; }
    };

    /// The `std.Build.Configuration.Module.Flags` struct in `std.Build.Configuration.Module`.
    pub const Flags = struct {

      /// Field of `std.Build.Configuration.Module.Flags` with type `Optimize`.
      optimize: Optimize,

      /// Field of `std.Build.Configuration.Module.Flags` with type `DefaultingBool`.
      strip: DefaultingBool,

      /// Field of `std.Build.Configuration.Module.Flags` with type `UnwindTables`.
      unwind_tables: UnwindTables,

      /// Field of `std.Build.Configuration.Module.Flags` with type `DwarfFormat`.
      dwarf_format: DwarfFormat,

      /// Field of `std.Build.Configuration.Module.Flags` with type `DefaultingBool`.
      single_threaded: DefaultingBool,

      /// Field of `std.Build.Configuration.Module.Flags` with type `DefaultingBool`.
      stack_protector: DefaultingBool,

      /// Field of `std.Build.Configuration.Module.Flags` with type `DefaultingBool`.
      stack_check: DefaultingBool,

      /// Field of `std.Build.Configuration.Module.Flags` with type `SanitizeC`.
      sanitize_c: SanitizeC,

      /// Field of `std.Build.Configuration.Module.Flags` with type `DefaultingBool`.
      sanitize_thread: DefaultingBool,

      /// Field of `std.Build.Configuration.Module.Flags` with type `DefaultingBool`.
      fuzz: DefaultingBool,

      /// Field of `std.Build.Configuration.Module.Flags` with type `std.builtin.CodeModel`.
      code_model: std.builtin.CodeModel,

      /// Field of `std.Build.Configuration.Module.Flags` with type `bool`.
      c_macros: bool,

      /// Field of `std.Build.Configuration.Module.Flags` with type `bool`.
      include_dirs: bool,

      /// Field of `std.Build.Configuration.Module.Flags` with type `bool`.
      lib_paths: bool,

      /// Field of `std.Build.Configuration.Module.Flags` with type `bool`.
      rpaths: bool,

      /// Field of `std.Build.Configuration.Module.Flags` with type `bool`.
      frameworks: bool,

      /// Field of `std.Build.Configuration.Module.Flags` with type `bool`.
      link_objects: bool,

      /// Field of `std.Build.Configuration.Module.Flags` with type `bool`.
      export_symbol_names: bool,
    };

    /// The `std.Build.Configuration.Module.Flags2` struct in `std.Build.Configuration.Module`.
    pub const Flags2 = struct {

      /// Field of `std.Build.Configuration.Module.Flags2` with type `DefaultingBool`.
      valgrind: DefaultingBool,

      /// Field of `std.Build.Configuration.Module.Flags2` with type `DefaultingBool`.
      pic: DefaultingBool,

      /// Field of `std.Build.Configuration.Module.Flags2` with type `DefaultingBool`.
      red_zone: DefaultingBool,

      /// Field of `std.Build.Configuration.Module.Flags2` with type `DefaultingBool`.
      omit_frame_pointer: DefaultingBool,

      /// Field of `std.Build.Configuration.Module.Flags2` with type `DefaultingBool`.
      error_tracing: DefaultingBool,

      /// Field of `std.Build.Configuration.Module.Flags2` with type `DefaultingBool`.
      link_libc: DefaultingBool,

      /// Field of `std.Build.Configuration.Module.Flags2` with type `DefaultingBool`.
      link_libcpp: DefaultingBool,

      /// Field of `std.Build.Configuration.Module.Flags2` with type `DefaultingBool`.
      no_builtin: DefaultingBool,

      /// Field of `std.Build.Configuration.Module.Flags2` with type `u16`. Defaults to `0`.
      _: u16,
    };

    /// The `std.Build.Configuration.Module.IncludeDir` union in `std.Build.Configuration.Module`.
    pub const IncludeDir = union {

      /// Use `.path` when a `std.Build.Configuration.Module.IncludeDir` value is expected.
      path,

      /// Use `.path_system` when a `std.Build.Configuration.Module.IncludeDir` value is expected.
      path_system,

      /// Use `.path_after` when a `std.Build.Configuration.Module.IncludeDir` value is expected.
      path_after,

      /// Use `.framework_path` when a `std.Build.Configuration.Module.IncludeDir` value is expected.
      framework_path,

      /// Use `.framework_path_system` when a `std.Build.Configuration.Module.IncludeDir` value is expected.
      framework_path_system,

      /// Always `Step.Tag.config_header`.
      config_header_step,

      /// Use `.embed_path` when a `std.Build.Configuration.Module.IncludeDir` value is expected.
      embed_path,
    };

    /// The `std.Build.Configuration.Module.RPath` union in `std.Build.Configuration.Module`.
    pub const RPath = union {

      /// Use `.lazy_path` when a `std.Build.Configuration.Module.RPath` value is expected.
      lazy_path,

      /// Use `.special` when a `std.Build.Configuration.Module.RPath` value is expected.
      special,
    };

    /// The `std.Build.Configuration.Module.LinkObject` union in `std.Build.Configuration.Module`.
    pub const LinkObject = union {

      /// Use `.static_path` when a `std.Build.Configuration.Module.LinkObject` value is expected.
      static_path,

      /// Always `Step.Tag.compile`.
      other_step,

      /// Use `.system_lib` when a `std.Build.Configuration.Module.LinkObject` value is expected.
      system_lib,

      /// Use `.assembly_file` when a `std.Build.Configuration.Module.LinkObject` value is expected.
      assembly_file,

      /// Use `.c_source_file` when a `std.Build.Configuration.Module.LinkObject` value is expected.
      c_source_file,

      /// Use `.c_source_files` when a `std.Build.Configuration.Module.LinkObject` value is expected.
      c_source_files,

      /// Use `.win32_resource_file` when a `std.Build.Configuration.Module.LinkObject` value is expected.
      win32_resource_file,
    };

    /// The `std.Build.Configuration.Module.Framework` struct in `std.Build.Configuration.Module`.
    pub const Framework = struct {

      /// Field of `std.Build.Configuration.Module.Framework` with type `@This().Flags`.
      flags: @This().Flags,

      /// Field of `std.Build.Configuration.Module.Framework` with type `String`.
      name: String,

      /// The `std.Build.Configuration.Module.Framework.Flags` struct in `std.Build.Configuration.Module.Framework`.
      pub const Flags = struct {

        /// Field of `std.Build.Configuration.Module.Framework.Flags` with type `bool`.
        needed: bool,

        /// Field of `std.Build.Configuration.Module.Framework.Flags` with type `bool`.
        weak: bool,

        /// Field of `std.Build.Configuration.Module.Framework.Flags` with type `u30`. Defaults to `0`.
        _: u30,
      };
    };

    /// Use `std.Build.Configuration.Module.Index` from `std.Build.Configuration.Module`. Defined as `IndexType(@This())`.
    pub const Index = IndexType(@This());
  };

  /// The `std.Build.Configuration.ImportTable` struct in `std.Build.Configuration`.
  pub const ImportTable = struct {

    /// Field of `std.Build.Configuration.ImportTable` with type `Storage.MultiList(Import)`.
    imports: Storage.MultiList(Import),

    /// The `std.Build.Configuration.ImportTable.Import` struct in `std.Build.Configuration.ImportTable`.
    pub const Import = struct {

      /// Field of `std.Build.Configuration.ImportTable.Import` with type `String`.
      name: String,

      /// Field of `std.Build.Configuration.ImportTable.Import` with type `Module.Index`.
      module: Module.Index,
    };

    /// Points into `extra`.
    pub const Index = enum {

      /// Use `.invalid` when a `std.Build.Configuration.ImportTable.Index` value is expected.
      invalid,

      /// Call `std.Build.Configuration.ImportTable.Index.get(this: @This(), c: *const Configuration)`. The result type is `ImportTable`.
      pub fn get(this: @This(), c: *const Configuration) ImportTable { unreachable; }
    };
  };

  /// The `std.Build.Configuration.Deps` struct in `std.Build.Configuration`.
  pub const Deps = struct {

    /// Field of `std.Build.Configuration.Deps` with type `Storage.LengthPrefixedList(Step.Index)`.
    steps: Storage.LengthPrefixedList(Step.Index),

    /// The `std.Build.Configuration.Deps.Index` enum in `std.Build.Configuration.Deps`.
    pub const Index = enum {

      /// Call `std.Build.Configuration.Deps.Index.get(this: @This(), c: *const Configuration)`. The result type is `Deps`.
      pub fn get(this: @This(), c: *const Configuration) Deps { unreachable; }

      /// Call `std.Build.Configuration.Deps.Index.slice(this: @This(), c: *const Configuration)`. The result type is `[]const Step.Index`.
      pub fn slice(this: @This(), c: *const Configuration) []const Step.Index { unreachable; }
    };
  };

  /// The `std.Build.Configuration.EnvironMap` struct in `std.Build.Configuration`.
  pub const EnvironMap = struct {

    /// Field of `std.Build.Configuration.EnvironMap` with type `StringList`.
    keys: StringList,

    /// Field of `std.Build.Configuration.EnvironMap` with type `StringList`.
    values: StringList,

    /// Use `std.Build.Configuration.EnvironMap.Index` from `std.Build.Configuration.EnvironMap`. Defined as `IndexType(@This())`.
    pub const Index = IndexType(@This());
  };

  /// Points into `extra`, where the first element is count of strings, following
  /// elements is `String` per count.
  ///
  /// Stored identically to `Deps`.
  pub const StringList = enum {

    /// Call `std.Build.Configuration.StringList.slice(this: @This(), c: *const Configuration)`. The result type is `[]const String`.
    pub fn slice(this: @This(), c: *const Configuration) []const String { unreachable; }
  };

  /// The `std.Build.Configuration.OptionalStringList` enum in `std.Build.Configuration`.
  pub const OptionalStringList = enum {

    /// Use `.none` when a `std.Build.Configuration.OptionalStringList` value is expected.
    none,

    /// Call `std.Build.Configuration.OptionalStringList.init(opt_string_list: ?StringList)`. The result type is `OptionalStringList`.
    pub fn init(opt_string_list: ?StringList) OptionalStringList { unreachable; }

    /// Call `std.Build.Configuration.OptionalStringList.unwrap(this: @This())`. The result type is `?StringList`.
    pub fn unwrap(this: @This()) ?StringList { unreachable; }

    /// Call `std.Build.Configuration.OptionalStringList.slice(this: @This(), c: *const Configuration)`. The result type is `?[]const String`.
    pub fn slice(this: @This(), c: *const Configuration) ?[]const String { unreachable; }
  };

  /// The `std.Build.Configuration.PathDep` struct in `std.Build.Configuration`.
  pub const PathDep = struct {

    /// Field of `std.Build.Configuration.PathDep` with type `Flags`.
    flags: Flags,

    /// Field of `std.Build.Configuration.PathDep` with type `String`.
    sub: String,

    /// Field of `std.Build.Configuration.PathDep` with type `Package.OptionalIndex`.
    pkg: Package.OptionalIndex,

    /// The `std.Build.Configuration.PathDep.Flags` struct in `std.Build.Configuration.PathDep`.
    pub const Flags = struct {

      /// Field of `std.Build.Configuration.PathDep.Flags` with type `bool`.
      is_directory: bool,

      /// Field of `std.Build.Configuration.PathDep.Flags` with type `bool`.
      metadata_only: bool,

      /// Field of `std.Build.Configuration.PathDep.Flags` with type `LazyPath.Relative.Base`.
      base: LazyPath.Relative.Base,

      /// Field of `std.Build.Configuration.PathDep.Flags` with type `u22`. Defaults to `0`.
      _: u22,
    };
  };

  /// The `std.Build.Configuration.InstallDestDir` enum in `std.Build.Configuration`.
  pub const InstallDestDir = enum {

    /// Use `.none` when a `std.Build.Configuration.InstallDestDir` value is expected.
    none,

    /// Use `.prefix` when a `std.Build.Configuration.InstallDestDir` value is expected.
    prefix,

    /// Use `.lib` when a `std.Build.Configuration.InstallDestDir` value is expected.
    lib,

    /// Use `.bin` when a `std.Build.Configuration.InstallDestDir` value is expected.
    bin,

    /// Use `.header` when a `std.Build.Configuration.InstallDestDir` value is expected.
    header,

    /// Call `std.Build.Configuration.InstallDestDir.initCustom(sub_path: String)`. The result type is `InstallDestDir`.
    pub fn initCustom(sub_path: String) InstallDestDir { unreachable; }

    /// The `std.Build.Configuration.InstallDestDir.Unpacked` union in `std.Build.Configuration.InstallDestDir`.
    pub const Unpacked = union {

      /// Use `.prefix` when a `std.Build.Configuration.InstallDestDir.Unpacked` value is expected.
      prefix,

      /// Use `.lib` when a `std.Build.Configuration.InstallDestDir.Unpacked` value is expected.
      lib,

      /// Use `.bin` when a `std.Build.Configuration.InstallDestDir.Unpacked` value is expected.
      bin,

      /// Use `.header` when a `std.Build.Configuration.InstallDestDir.Unpacked` value is expected.
      header,

      /// Use `.sub_path` when a `std.Build.Configuration.InstallDestDir.Unpacked` value is expected.
      sub_path,
    };

    /// Call `std.Build.Configuration.InstallDestDir.unpack(this: @This())`. The result type is `?Unpacked`.
    pub fn unpack(this: @This()) ?Unpacked { unreachable; }
  };

  /// Points into `string_bytes`, null-terminated.
  pub const OptionalString = enum {

    /// Use `.empty` when a `std.Build.Configuration.OptionalString` value is expected.
    empty,

    /// The string "root".
    root,

    /// Use `.none` when a `std.Build.Configuration.OptionalString` value is expected.
    none,

    /// Call `std.Build.Configuration.OptionalString.init(s: String)`. The result type is `OptionalString`.
    pub fn init(s: String) OptionalString { unreachable; }

    /// Call `std.Build.Configuration.OptionalString.unwrap(this: @This())`. The result type is `?String`.
    pub fn unwrap(this: @This()) ?String { unreachable; }

    /// Call `std.Build.Configuration.OptionalString.slice(this: @This(), c: *const Configuration)`. The result type is `?[:0]const u8`.
    pub fn slice(this: @This(), c: *const Configuration) ?[:0]const u8 { unreachable; }
  };

  /// Points into `string_bytes`, null-terminated.
  pub const String = enum {

    /// Use `.empty` when a `std.Build.Configuration.String` value is expected.
    empty,

    /// The string "root".
    root,

    /// Call `std.Build.Configuration.String.slice(index: String, c: *const Configuration)`. The result type is `[:0]const u8`.
    pub fn slice(index: String, c: *const Configuration) [:0]const u8 { unreachable; }
  };

  /// Arbitrary sequence of bytes that may contain null bytes.
  pub const Bytes = struct {

    /// Points into `string_bytes`.
    index: u32,

    /// Field of `std.Build.Configuration.Bytes` with type `u32`.
    len: u32,

    /// Call `std.Build.Configuration.Bytes.slice(bytes: Bytes, c: *const Configuration)`. The result type is `[]const u8`.
    pub fn slice(bytes: Bytes, c: *const Configuration) []const u8 { unreachable; }
  };

  /// Stored as a power-of-two, with one special value to indicate none.
  pub const Alignment = enum {

    /// Use `.none` when a `std.Build.Configuration.Alignment` value is expected.
    none,

    /// Call `std.Build.Configuration.Alignment.init(optional_alignment: ?std.mem.Alignment)`. The result type is `@This()`.
    pub fn init(optional_alignment: ?std.mem.Alignment) @This() { unreachable; }

    /// Call `std.Build.Configuration.Alignment.toBytes(a: @This())`. The result type is `?u64`.
    pub fn toBytes(a: @This()) ?u64 { unreachable; }
  };

  /// The `std.Build.Configuration.DefaultingBool` enum in `std.Build.Configuration`.
  pub const DefaultingBool = enum {

    /// Use `.false` when a `std.Build.Configuration.DefaultingBool` value is expected.
    false,

    /// Use `.true` when a `std.Build.Configuration.DefaultingBool` value is expected.
    true,

    /// Use `.default` when a `std.Build.Configuration.DefaultingBool` value is expected.
    default,

    /// Call `std.Build.Configuration.DefaultingBool.init(b: ?bool)`. The result type is `DefaultingBool`.
    pub fn init(b: ?bool) DefaultingBool { unreachable; }

    /// Call `std.Build.Configuration.DefaultingBool.toBool(db: DefaultingBool)`. The result type is `?bool`.
    pub fn toBool(db: DefaultingBool) ?bool { unreachable; }
  };

  /// The `std.Build.Configuration.SystemLib` struct in `std.Build.Configuration`.
  pub const SystemLib = struct {

    /// Field of `std.Build.Configuration.SystemLib` with type `String`.
    name: String,

    /// Field of `std.Build.Configuration.SystemLib` with type `Flags`.
    flags: Flags,

    /// Use `std.Build.Configuration.SystemLib.Index` from `std.Build.Configuration.SystemLib`. Defined as `IndexType(@This())`.
    pub const Index = IndexType(@This());

    /// The `std.Build.Configuration.SystemLib.UsePkgConfig` enum in `std.Build.Configuration.SystemLib`.
    pub const UsePkgConfig = enum {

      /// Don't use pkg-config, just pass -lfoo where foo is name.
      no,

      /// Try to get information on how to link the library from pkg-config.
      /// If that fails, fall back to passing -lfoo where foo is name.
      yes,

      /// Try to get information on how to link the library from pkg-config.
      /// If that fails, error out.
      force,
    };

    /// Use `std.Build.Configuration.SystemLib.LinkMode` from `std.Build.Configuration.SystemLib`. Defined as `std.builtin.LinkMode`.
    pub const LinkMode = std.builtin.LinkMode;

    /// The `std.Build.Configuration.SystemLib.Flags` struct in `std.Build.Configuration.SystemLib`.
    pub const Flags = struct {

      /// Field of `std.Build.Configuration.SystemLib.Flags` with type `bool`.
      needed: bool,

      /// Field of `std.Build.Configuration.SystemLib.Flags` with type `bool`.
      weak: bool,

      /// Field of `std.Build.Configuration.SystemLib.Flags` with type `UsePkgConfig`.
      use_pkg_config: UsePkgConfig,

      /// Field of `std.Build.Configuration.SystemLib.Flags` with type `LinkMode`.
      preferred_link_mode: LinkMode,

      /// Field of `std.Build.Configuration.SystemLib.Flags` with type `SearchStrategy`.
      search_strategy: SearchStrategy,

      /// Field of `std.Build.Configuration.SystemLib.Flags` with type `u25`. Defaults to `0`.
      _: u25,
    };

    /// Use `std.Build.Configuration.SystemLib.SearchStrategy` from `std.Build.Configuration.SystemLib`. Defined as `enum(u2) { paths_first, mode_first, no_fallback }`.
    pub const SearchStrategy = enum(u2) { paths_first, mode_first, no_fallback };
  };

  /// The `std.Build.Configuration.CSourceFiles` struct in `std.Build.Configuration`.
  pub const CSourceFiles = struct {

    /// Field of `std.Build.Configuration.CSourceFiles` with type `Flags`.
    flags: Flags,

    /// Field of `std.Build.Configuration.CSourceFiles` with type `LazyPath.Index`.
    root: LazyPath.Index,

    /// Field of `std.Build.Configuration.CSourceFiles` with type `Storage.FlagList(.flags, .args_len, String)`.
    args: Storage.FlagList(.flags, .args_len, String),

    /// Field of `std.Build.Configuration.CSourceFiles` with type `Storage.LengthPrefixedList(String)`.
    sub_paths: Storage.LengthPrefixedList(String),

    /// Use `std.Build.Configuration.CSourceFiles.Index` from `std.Build.Configuration.CSourceFiles`. Defined as `IndexType(@This())`.
    pub const Index = IndexType(@This());

    /// The `std.Build.Configuration.CSourceFiles.Flags` struct in `std.Build.Configuration.CSourceFiles`.
    pub const Flags = struct {

      /// C compiler CLI flags.
      args_len: u29,

      /// Field of `std.Build.Configuration.CSourceFiles.Flags` with type `OptionalCSourceLanguage`.
      lang: OptionalCSourceLanguage,
    };
  };

  /// The `std.Build.Configuration.CSourceFile` struct in `std.Build.Configuration`.
  pub const CSourceFile = struct {

    /// Field of `std.Build.Configuration.CSourceFile` with type `Flags`.
    flags: Flags,

    /// Field of `std.Build.Configuration.CSourceFile` with type `LazyPath.Index`.
    file: LazyPath.Index,

    /// Field of `std.Build.Configuration.CSourceFile` with type `Storage.FlagList(.flags, .args_len, String)`.
    args: Storage.FlagList(.flags, .args_len, String),

    /// Use `std.Build.Configuration.CSourceFile.Index` from `std.Build.Configuration.CSourceFile`. Defined as `IndexType(@This())`.
    pub const Index = IndexType(@This());

    /// The `std.Build.Configuration.CSourceFile.Flags` struct in `std.Build.Configuration.CSourceFile`.
    pub const Flags = struct {

      /// C compiler CLI flags.
      args_len: u29,

      /// Field of `std.Build.Configuration.CSourceFile.Flags` with type `OptionalCSourceLanguage`.
      lang: OptionalCSourceLanguage,
    };
  };

  /// The `std.Build.Configuration.RcSourceFile` struct in `std.Build.Configuration`.
  pub const RcSourceFile = struct {

    /// Field of `std.Build.Configuration.RcSourceFile` with type `Flags`.
    flags: Flags,

    /// Field of `std.Build.Configuration.RcSourceFile` with type `LazyPath.Index`.
    file: LazyPath.Index,

    /// Field of `std.Build.Configuration.RcSourceFile` with type `Storage.FlagList(.flags, .args_len, String)`.
    args: Storage.FlagList(.flags, .args_len, String),

    /// Field of `std.Build.Configuration.RcSourceFile` with type `Storage.FlagLengthPrefixedList(.flags, .include_paths, LazyPath.Index)`.
    include_paths: Storage.FlagLengthPrefixedList(.flags, .include_paths, LazyPath.Index),

    /// Use `std.Build.Configuration.RcSourceFile.Index` from `std.Build.Configuration.RcSourceFile`. Defined as `IndexType(@This())`.
    pub const Index = IndexType(@This());

    /// The `std.Build.Configuration.RcSourceFile.Flags` struct in `std.Build.Configuration.RcSourceFile`.
    pub const Flags = struct {

      /// C compiler CLI flags.
      args_len: u31,

      /// Field of `std.Build.Configuration.RcSourceFile.Flags` with type `bool`.
      include_paths: bool,
    };
  };

  /// The `std.Build.Configuration.OptionalCSourceLanguage` enum in `std.Build.Configuration`.
  pub const OptionalCSourceLanguage = enum {

    /// Use `.c` when a `std.Build.Configuration.OptionalCSourceLanguage` value is expected.
    c,

    /// Use `.cpp` when a `std.Build.Configuration.OptionalCSourceLanguage` value is expected.
    cpp,

    /// Use `.objective_c` when a `std.Build.Configuration.OptionalCSourceLanguage` value is expected.
    objective_c,

    /// Use `.objective_cpp` when a `std.Build.Configuration.OptionalCSourceLanguage` value is expected.
    objective_cpp,

    /// Use `.assembly` when a `std.Build.Configuration.OptionalCSourceLanguage` value is expected.
    assembly,

    /// Use `.assembly_with_preprocessor` when a `std.Build.Configuration.OptionalCSourceLanguage` value is expected.
    assembly_with_preprocessor,

    /// Use `.default` when a `std.Build.Configuration.OptionalCSourceLanguage` value is expected.
    default,

    /// Call `std.Build.Configuration.OptionalCSourceLanguage.init(x: ?std.Build.Module.CSourceLanguage)`. The result type is `@This()`.
    pub fn init(x: ?std.Build.Module.CSourceLanguage) @This() { unreachable; }

    /// Call `std.Build.Configuration.OptionalCSourceLanguage.get(this: @This())`. The result type is `?std.Build.Module.CSourceLanguage`.
    pub fn get(this: @This()) ?std.Build.Module.CSourceLanguage { unreachable; }
  };

  /// The `std.Build.Configuration.ResolvedTarget` struct in `std.Build.Configuration`.
  pub const ResolvedTarget = struct {

    /// none indicates host.
    query: TargetQuery.OptionalIndex,

    /// defaults will be resolved.
    result: TargetQuery.Index,

    /// Use `std.Build.Configuration.ResolvedTarget.Index` from `std.Build.Configuration.ResolvedTarget`. Defined as `IndexType(@This())`.
    pub const Index = IndexType(@This());

    /// The `std.Build.Configuration.ResolvedTarget.OptionalIndex` enum in `std.Build.Configuration.ResolvedTarget`.
    pub const OptionalIndex = enum {

      /// Use `.none` when a `std.Build.Configuration.ResolvedTarget.OptionalIndex` value is expected.
      none,

      /// Call `std.Build.Configuration.ResolvedTarget.OptionalIndex.init(i: Index)`. The result type is `OptionalIndex`.
      pub fn init(i: Index) OptionalIndex { unreachable; }

      /// Call `std.Build.Configuration.ResolvedTarget.OptionalIndex.unwrap(this: @This())`. The result type is `?Index`.
      pub fn unwrap(this: @This()) ?Index { unreachable; }

      /// Call `std.Build.Configuration.ResolvedTarget.OptionalIndex.get(this: @This(), c: *const Configuration)`. The result type is `?ResolvedTarget`.
      pub fn get(this: @This(), c: *const Configuration) ?ResolvedTarget { unreachable; }
    };

    /// Call `std.Build.Configuration.ResolvedTarget.unwrapQuery(rt: *const ResolvedTarget, c: *const Configuration)`. The result type is `?std.Target.Query`.
    pub fn unwrapQuery(rt: *const ResolvedTarget, c: *const Configuration) ?std.Target.Query { unreachable; }
  };

  /// The `std.Build.Configuration.TargetQuery` struct in `std.Build.Configuration`.
  pub const TargetQuery = struct {

    /// Field of `std.Build.Configuration.TargetQuery` with type `Flags`.
    flags: Flags,

    /// Field of `std.Build.Configuration.TargetQuery` with type `Storage.FlagOptional(.flags, .cpu_features_add, std.Target.Cpu.Feature.Set)`.
    cpu_features_add: Storage.FlagOptional(.flags, .cpu_features_add, std.Target.Cpu.Feature.Set),

    /// Field of `std.Build.Configuration.TargetQuery` with type `Storage.FlagOptional(.flags, .cpu_features_sub, std.Target.Cpu.Feature.Set)`.
    cpu_features_sub: Storage.FlagOptional(.flags, .cpu_features_sub, std.Target.Cpu.Feature.Set),

    /// Field of `std.Build.Configuration.TargetQuery` with type `Storage.EnumOptional(.flags, .cpu_model, .explicit, String)`.
    cpu_name: Storage.EnumOptional(.flags, .cpu_model, .explicit, String),

    /// Field of `std.Build.Configuration.TargetQuery` with type `Storage.FlagUnion(.flags, .os_version_min, OsVersion)`.
    os_version_min: Storage.FlagUnion(.flags, .os_version_min, OsVersion),

    /// Field of `std.Build.Configuration.TargetQuery` with type `Storage.FlagUnion(.flags, .os_version_max, OsVersion)`.
    os_version_max: Storage.FlagUnion(.flags, .os_version_max, OsVersion),

    /// Field of `std.Build.Configuration.TargetQuery` with type `Storage.FlagOptional(.flags, .glibc_version, String)`.
    glibc_version: Storage.FlagOptional(.flags, .glibc_version, String),

    /// Field of `std.Build.Configuration.TargetQuery` with type `Storage.FlagOptional(.flags, .android_api_level, u32)`.
    android_api_level: Storage.FlagOptional(.flags, .android_api_level, u32),

    /// Field of `std.Build.Configuration.TargetQuery` with type `Storage.FlagOptional(.flags, .dynamic_linker, String)`.
    dynamic_linker: Storage.FlagOptional(.flags, .dynamic_linker, String),

    /// The `std.Build.Configuration.TargetQuery.Index` enum in `std.Build.Configuration.TargetQuery`.
    pub const Index = enum {

      /// Call `std.Build.Configuration.TargetQuery.Index.extraSlice(i: Index, extra: []const u32)`. The result type is `[]const u32`.
      pub fn extraSlice(i: Index, extra: []const u32) []const u32 { unreachable; }

      /// Call `std.Build.Configuration.TargetQuery.Index.length(i: Index, extra: []const u32)`. The result type is `usize`.
      pub fn length(i: Index, extra: []const u32) usize { unreachable; }

      /// Call `std.Build.Configuration.TargetQuery.Index.get(this: @This(), c: *const Configuration)`. The result type is `TargetQuery`.
      pub fn get(this: @This(), c: *const Configuration) TargetQuery { unreachable; }
    };

    /// The `std.Build.Configuration.TargetQuery.OptionalIndex` enum in `std.Build.Configuration.TargetQuery`.
    pub const OptionalIndex = enum {

      /// Use `.none` when a `std.Build.Configuration.TargetQuery.OptionalIndex` value is expected.
      none,

      /// Call `std.Build.Configuration.TargetQuery.OptionalIndex.init(i: Index)`. The result type is `OptionalIndex`.
      pub fn init(i: Index) OptionalIndex { unreachable; }

      /// Call `std.Build.Configuration.TargetQuery.OptionalIndex.unwrap(this: @This())`. The result type is `?Index`.
      pub fn unwrap(this: @This()) ?Index { unreachable; }

      /// Call `std.Build.Configuration.TargetQuery.OptionalIndex.get(this: @This(), c: *const Configuration)`. The result type is `?TargetQuery`.
      pub fn get(this: @This(), c: *const Configuration) ?TargetQuery { unreachable; }
    };

    /// The `std.Build.Configuration.TargetQuery.CpuModel` enum in `std.Build.Configuration.TargetQuery`.
    pub const CpuModel = enum {

      /// Use `.native` when a `std.Build.Configuration.TargetQuery.CpuModel` value is expected.
      native,

      /// Use `.baseline` when a `std.Build.Configuration.TargetQuery.CpuModel` value is expected.
      baseline,

      /// Use `.determined_by_arch_os` when a `std.Build.Configuration.TargetQuery.CpuModel` value is expected.
      determined_by_arch_os,

      /// Use `.explicit` when a `std.Build.Configuration.TargetQuery.CpuModel` value is expected.
      explicit,

      /// Call `std.Build.Configuration.TargetQuery.CpuModel.init(x: std.Target.Query.CpuModel)`. The result type is `@This()`.
      pub fn init(x: std.Target.Query.CpuModel) @This() { unreachable; }
    };

    /// The `std.Build.Configuration.TargetQuery.OsVersion` union in `std.Build.Configuration.TargetQuery`.
    pub const OsVersion = union {

      /// Use `std.Build.Configuration.TargetQuery.OsVersion.Tag` from `std.Build.Configuration.TargetQuery.OsVersion`. Defined as `enum(u2) { none, semver, windows, default }`.
      pub const Tag = enum(u2) { none, semver, windows, default };

      /// Use `.none` when a `std.Build.Configuration.TargetQuery.OsVersion` value is expected.
      none,

      /// Use `.semver` when a `std.Build.Configuration.TargetQuery.OsVersion` value is expected.
      semver,

      /// Use `.windows` when a `std.Build.Configuration.TargetQuery.OsVersion` value is expected.
      windows,

      /// Use `.default` when a `std.Build.Configuration.TargetQuery.OsVersion` value is expected.
      default,

      /// Call `std.Build.Configuration.TargetQuery.OsVersion.unwrap(this: @This(), c: *const Configuration)`. The result type is `?std.Target.Query.OsVersion`.
      pub fn unwrap(this: @This(), c: *const Configuration) ?std.Target.Query.OsVersion { unreachable; }
    };

    /// The `std.Build.Configuration.TargetQuery.Abi` enum in `std.Build.Configuration.TargetQuery`.
    pub const Abi = enum {

      /// Use `.none` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      none,

      /// Use `.gnu` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      gnu,

      /// Use `.gnuabin32` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      gnuabin32,

      /// Use `.gnuabi64` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      gnuabi64,

      /// Use `.gnueabi` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      gnueabi,

      /// Use `.gnueabihf` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      gnueabihf,

      /// Use `.gnuf32` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      gnuf32,

      /// Use `.gnusf` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      gnusf,

      /// Use `.gnux32` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      gnux32,

      /// Use `.eabi` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      eabi,

      /// Use `.eabihf` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      eabihf,

      /// Use `.abin32` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      abin32,

      /// Use `.x32` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      x32,

      /// Use `.ilp32` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      ilp32,

      /// Use `.android` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      android,

      /// Use `.androideabi` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      androideabi,

      /// Use `.musl` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      musl,

      /// Use `.muslabin32` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      muslabin32,

      /// Use `.muslabi64` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      muslabi64,

      /// Use `.musleabi` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      musleabi,

      /// Use `.musleabihf` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      musleabihf,

      /// Use `.muslf32` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      muslf32,

      /// Use `.muslsf` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      muslsf,

      /// Use `.muslx32` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      muslx32,

      /// Use `.msvc` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      msvc,

      /// Use `.itanium` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      itanium,

      /// Use `.simulator` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      simulator,

      /// Use `.ohos` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      ohos,

      /// Use `.ohoseabi` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      ohoseabi,

      /// Use `.call0` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      call0,

      /// Use `.default` when a `std.Build.Configuration.TargetQuery.Abi` value is expected.
      default,

      /// Call `std.Build.Configuration.TargetQuery.Abi.init(x: ?std.Target.Abi)`. The result type is `@This()`.
      pub fn init(x: ?std.Target.Abi) @This() { unreachable; }

      /// Call `std.Build.Configuration.TargetQuery.Abi.unwrap(this: @This())`. The result type is `?std.Target.Abi`.
      pub fn unwrap(this: @This()) ?std.Target.Abi { unreachable; }
    };

    /// The `std.Build.Configuration.TargetQuery.CpuArch` enum in `std.Build.Configuration.TargetQuery`.
    pub const CpuArch = enum {

      /// Use `.aarch64` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      aarch64,

      /// Use `.aarch64_be` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      aarch64_be,

      /// Use `.alpha` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      alpha,

      /// Use `.amdgcn` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      amdgcn,

      /// Use `.arc` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      arc,

      /// Use `.arceb` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      arceb,

      /// Use `.arm` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      arm,

      /// Use `.armeb` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      armeb,

      /// Use `.avr` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      avr,

      /// Use `.bpfeb` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      bpfeb,

      /// Use `.bpfel` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      bpfel,

      /// Use `.csky` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      csky,

      /// Use `.ez80` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      ez80,

      /// Use `.hexagon` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      hexagon,

      /// Use `.hppa` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      hppa,

      /// Use `.hppa64` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      hppa64,

      /// Use `.kalimba` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      kalimba,

      /// Use `.kvx` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      kvx,

      /// Use `.lanai` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      lanai,

      /// Use `.loongarch32` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      loongarch32,

      /// Use `.loongarch64` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      loongarch64,

      /// Use `.m68k` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      m68k,

      /// Use `.m88k` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      m88k,

      /// Use `.microblaze` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      microblaze,

      /// Use `.microblazeel` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      microblazeel,

      /// Use `.mips` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      mips,

      /// Use `.mipsel` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      mipsel,

      /// Use `.mips64` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      mips64,

      /// Use `.mips64el` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      mips64el,

      /// Use `.msp430` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      msp430,

      /// Use `.nvptx` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      nvptx,

      /// Use `.nvptx64` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      nvptx64,

      /// Use `.or1k` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      or1k,

      /// Use `.powerpc` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      powerpc,

      /// Use `.powerpcle` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      powerpcle,

      /// Use `.powerpc64` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      powerpc64,

      /// Use `.powerpc64le` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      powerpc64le,

      /// Use `.propeller` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      propeller,

      /// Use `.riscv32` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      riscv32,

      /// Use `.riscv32be` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      riscv32be,

      /// Use `.riscv64` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      riscv64,

      /// Use `.riscv64be` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      riscv64be,

      /// Use `.s390x` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      s390x,

      /// Use `.sh` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      sh,

      /// Use `.sheb` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      sheb,

      /// Use `.sparc` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      sparc,

      /// Use `.sparc64` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      sparc64,

      /// Use `.spork8` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      spork8,

      /// Use `.spirv32` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      spirv32,

      /// Use `.spirv64` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      spirv64,

      /// Use `.thumb` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      thumb,

      /// Use `.thumbeb` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      thumbeb,

      /// Use `.ve` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      ve,

      /// Use `.wasm32` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      wasm32,

      /// Use `.wasm64` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      wasm64,

      /// Use `.x86_16` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      x86_16,

      /// Use `.x86` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      x86,

      /// Use `.x86_64` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      x86_64,

      /// Use `.xcore` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      xcore,

      /// Use `.xtensa` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      xtensa,

      /// Use `.xtensaeb` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      xtensaeb,

      /// Use `.default` when a `std.Build.Configuration.TargetQuery.CpuArch` value is expected.
      default,

      /// Call `std.Build.Configuration.TargetQuery.CpuArch.init(x: ?std.Target.Cpu.Arch)`. The result type is `@This()`.
      pub fn init(x: ?std.Target.Cpu.Arch) @This() { unreachable; }

      /// Call `std.Build.Configuration.TargetQuery.CpuArch.unwrap(this: @This())`. The result type is `?std.Target.Cpu.Arch`.
      pub fn unwrap(this: @This()) ?std.Target.Cpu.Arch { unreachable; }
    };

    /// The `std.Build.Configuration.TargetQuery.OsTag` enum in `std.Build.Configuration.TargetQuery`.
    pub const OsTag = enum {

      /// Use `.freestanding` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      freestanding,

      /// Use `.other` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      other,

      /// Use `.contiki` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      contiki,

      /// Use `.fuchsia` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      fuchsia,

      /// Use `.hermit` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      hermit,

      /// Use `.managarm` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      managarm,

      /// Use `.haiku` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      haiku,

      /// Use `.hurd` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      hurd,

      /// Use `.illumos` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      illumos,

      /// Use `.linux` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      linux,

      /// Use `.plan9` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      plan9,

      /// Use `.rtems` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      rtems,

      /// Use `.serenity` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      serenity,

      /// Use `.dragonfly` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      dragonfly,

      /// Use `.freebsd` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      freebsd,

      /// Use `.netbsd` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      netbsd,

      /// Use `.openbsd` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      openbsd,

      /// Use `.driverkit` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      driverkit,

      /// Use `.ios` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      ios,

      /// Use `.maccatalyst` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      maccatalyst,

      /// Use `.macos` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      macos,

      /// Use `.tvos` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      tvos,

      /// Use `.visionos` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      visionos,

      /// Use `.watchos` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      watchos,

      /// Use `.windows` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      windows,

      /// Use `.uefi` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      uefi,

      /// Use `.wiiu` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      wiiu,

      /// Use `.gba` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      gba,

      /// Use `.psx` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      psx,

      /// Use `.ps3` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      ps3,

      /// Use `.ps4` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      ps4,

      /// Use `.ps5` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      ps5,

      /// Use `.psp` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      psp,

      /// Use `.vita` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      vita,

      /// Use `.emscripten` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      emscripten,

      /// Use `.wasi` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      wasi,

      /// Use `.amdhsa` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      amdhsa,

      /// Use `.amdpal` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      amdpal,

      /// Use `.cuda` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      cuda,

      /// Use `.mesa3d` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      mesa3d,

      /// Use `.nvcl` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      nvcl,

      /// Use `.opencl` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      opencl,

      /// Use `.opengl` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      opengl,

      /// Use `.vulkan` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      vulkan,

      /// Use `.tios` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      tios,

      /// Use `.ashetos` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      ashetos,

      /// Use `.default` when a `std.Build.Configuration.TargetQuery.OsTag` value is expected.
      default,

      /// Call `std.Build.Configuration.TargetQuery.OsTag.init(x: ?std.Target.Os.Tag)`. The result type is `@This()`.
      pub fn init(x: ?std.Target.Os.Tag) @This() { unreachable; }

      /// Call `std.Build.Configuration.TargetQuery.OsTag.unwrap(this: @This())`. The result type is `?std.Target.Os.Tag`.
      pub fn unwrap(this: @This()) ?std.Target.Os.Tag { unreachable; }
    };

    /// The `std.Build.Configuration.TargetQuery.ObjectFormat` enum in `std.Build.Configuration.TargetQuery`.
    pub const ObjectFormat = enum {

      /// Use `.c` when a `std.Build.Configuration.TargetQuery.ObjectFormat` value is expected.
      c,

      /// Use `.coff` when a `std.Build.Configuration.TargetQuery.ObjectFormat` value is expected.
      coff,

      /// Use `.elf` when a `std.Build.Configuration.TargetQuery.ObjectFormat` value is expected.
      elf,

      /// Use `.hex` when a `std.Build.Configuration.TargetQuery.ObjectFormat` value is expected.
      hex,

      /// Use `.macho` when a `std.Build.Configuration.TargetQuery.ObjectFormat` value is expected.
      macho,

      /// Use `.plan9` when a `std.Build.Configuration.TargetQuery.ObjectFormat` value is expected.
      plan9,

      /// Use `.raw` when a `std.Build.Configuration.TargetQuery.ObjectFormat` value is expected.
      raw,

      /// Use `.spirv` when a `std.Build.Configuration.TargetQuery.ObjectFormat` value is expected.
      spirv,

      /// Use `.wasm` when a `std.Build.Configuration.TargetQuery.ObjectFormat` value is expected.
      wasm,

      /// Use `.default` when a `std.Build.Configuration.TargetQuery.ObjectFormat` value is expected.
      default,

      /// Call `std.Build.Configuration.TargetQuery.ObjectFormat.init(x: ?std.Target.ObjectFormat)`. The result type is `@This()`.
      pub fn init(x: ?std.Target.ObjectFormat) @This() { unreachable; }

      /// Call `std.Build.Configuration.TargetQuery.ObjectFormat.unwrap(this: @This())`. The result type is `?std.Target.ObjectFormat`.
      pub fn unwrap(this: @This()) ?std.Target.ObjectFormat { unreachable; }
    };

    /// The `std.Build.Configuration.TargetQuery.Flags` struct in `std.Build.Configuration.TargetQuery`.
    pub const Flags = struct {

      /// Field of `std.Build.Configuration.TargetQuery.Flags` with type `CpuArch`.
      cpu_arch: CpuArch,

      /// Field of `std.Build.Configuration.TargetQuery.Flags` with type `CpuModel`.
      cpu_model: CpuModel,

      /// Field of `std.Build.Configuration.TargetQuery.Flags` with type `bool`.
      cpu_features_add: bool,

      /// Field of `std.Build.Configuration.TargetQuery.Flags` with type `bool`.
      cpu_features_sub: bool,

      /// Field of `std.Build.Configuration.TargetQuery.Flags` with type `OsTag`.
      os_tag: OsTag,

      /// Field of `std.Build.Configuration.TargetQuery.Flags` with type `Abi`.
      abi: Abi,

      /// Field of `std.Build.Configuration.TargetQuery.Flags` with type `ObjectFormat`.
      object_format: ObjectFormat,

      /// Field of `std.Build.Configuration.TargetQuery.Flags` with type `OsVersion.Tag`.
      os_version_min: OsVersion.Tag,

      /// Field of `std.Build.Configuration.TargetQuery.Flags` with type `OsVersion.Tag`.
      os_version_max: OsVersion.Tag,

      /// Field of `std.Build.Configuration.TargetQuery.Flags` with type `bool`.
      glibc_version: bool,

      /// Field of `std.Build.Configuration.TargetQuery.Flags` with type `bool`.
      android_api_level: bool,

      /// Field of `std.Build.Configuration.TargetQuery.Flags` with type `bool`.
      dynamic_linker: bool,
    };

    /// Call `std.Build.Configuration.TargetQuery.unwrapTarget(tq: *const TargetQuery, c: *const Configuration)`. The result type is `std.Target`.
    pub fn unwrapTarget(tq: *const TargetQuery, c: *const Configuration) std.Target { unreachable; }
  };

  /// The `std.Build.Configuration.Storage` enum in `std.Build.Configuration`.
  pub const Storage = enum {

    /// Use `.flag_optional` when a `std.Build.Configuration.Storage` value is expected.
    flag_optional,

    /// Use `.enum_optional` when a `std.Build.Configuration.Storage` value is expected.
    enum_optional,

    /// Use `.extended` when a `std.Build.Configuration.Storage` value is expected.
    extended,

    /// Use `.length_prefixed_list` when a `std.Build.Configuration.Storage` value is expected.
    length_prefixed_list,

    /// Use `.flag_length_prefixed_list` when a `std.Build.Configuration.Storage` value is expected.
    flag_length_prefixed_list,

    /// Use `.union_list` when a `std.Build.Configuration.Storage` value is expected.
    union_list,

    /// Use `.flag_union` when a `std.Build.Configuration.Storage` value is expected.
    flag_union,

    /// Use `.multi_list` when a `std.Build.Configuration.Storage` value is expected.
    multi_list,

    /// Use `.flag_list` when a `std.Build.Configuration.Storage` value is expected.
    flag_list,

    /// The presence of the field is determined by a boolean within a packed
    /// struct.
    pub fn FlagOptional(comptime flags_arg: @EnumLiteral(), comptime flag_arg: @EnumLiteral(), comptime ValueArg: type) type { unreachable; }

    /// The type of the field is determined by an enum within a packed struct.
    pub fn FlagUnion(comptime flags_arg: @EnumLiteral(), comptime flag_arg: @EnumLiteral(), comptime UnionArg: type) type { unreachable; }

    /// The field is present if an enum tag from flags matches a specific value.
    pub fn EnumOptional(comptime flags_arg: @EnumLiteral(), comptime flag_arg: @EnumLiteral(), comptime tag_arg: @EnumLiteral(), comptime ValueArg: type) type { unreachable; }

    /// The field indexes into an auxilary buffer, with the first element being
    /// a packed struct that contains the tag.
    pub fn Extended(comptime BaseFlags: type, comptime U: type) type { unreachable; }

    /// A field in flags determines whether the length is zero or nonzero. If
    /// the length is nonzero, then there is a length field followed by the
    /// list. The elements need well-defined memory layout but can otherwise be
    /// any multiple of u32 length. The length is the number of elements, not
    /// the number of u32s.
    pub fn FlagLengthPrefixedList(comptime flags_arg: @EnumLiteral(), comptime flag_arg: @EnumLiteral(), comptime ElemArg: type) type { unreachable; }

    /// The field contains a u32 length followed by that many items. Each
    /// element needs well-defined memory layout but can otherwise be any
    /// multiple of u32 length. The length is number of elements, not the
    /// number of u32s.
    pub fn LengthPrefixedList(comptime ElemArg: type) type { unreachable; }

    /// The field is a list whose length is an integer inside flags.
    pub fn FlagList(comptime flags_arg: @EnumLiteral(), comptime flag_arg: @EnumLiteral(), comptime ElemArg: type) type { unreachable; }

    /// The field contains a u32 length followed by that many items for the
    /// first field, that many items for the second field, etc.
    pub fn MultiList(comptime ElemArg: type) type { unreachable; }

    /// `UnionArg` is a tagged union with a small integer for the enum tag.
    ///
    /// A field in flags determines whether the metadata is present.
    ///
    /// The metadata is bit-packed consecutive packed struct which is the
    /// `UnionArg` enum tag combined with a "last" marker boolean field.
    /// When "last" is true, the element is the last one, providing
    /// the length of the list.
    ///
    /// Following is each element of the list; each bitcastable to u32.
    pub fn UnionList(comptime flags_arg: @EnumLiteral(), comptime flag_arg: @EnumLiteral(), comptime UnionArg: type) type { unreachable; }

    /// Call `std.Build.Configuration.Storage.dataLength(buffer: []const u32, i: usize, comptime S: type)`. The result type is `usize`.
    pub fn dataLength(buffer: []const u32, i: usize, comptime S: type) usize { unreachable; }

    /// Call `std.Build.Configuration.Storage.data(buffer: []const u32, i: *usize, comptime T: type)`. The result type is `T`.
    pub fn data(buffer: []const u32, i: *usize, comptime T: type) T { unreachable; }
  };

  /// Call `std.Build.Configuration.extraData(c: *const Configuration, comptime T: type, index: usize)`. The result type is `T`.
  pub fn extraData(c: *const Configuration, comptime T: type, index: usize) T { unreachable; }

  /// Use `std.Build.Configuration.LoadFileError` from `std.Build.Configuration`. Defined as `Io.File.Reader.Error || Allocator.Error || error{EndOfStream}`.
  pub const LoadFileError = Io.File.Reader.Error || Allocator.Error || error{EndOfStream};

  /// Call `std.Build.Configuration.loadFile(arena: Allocator, io: Io, file: Io.File)`. The result type is `LoadFileError!Configuration`.
  pub fn loadFile(arena: Allocator, io: Io, file: Io.File) LoadFileError!Configuration { unreachable; }

  /// Use `std.Build.Configuration.LoadError` from `std.Build.Configuration`. Defined as `Io.Reader.Error || Allocator.Error`.
  pub const LoadError = Io.Reader.Error || Allocator.Error;

  /// Call `std.Build.Configuration.load(arena: Allocator, reader: *Io.Reader)`. The result type is `LoadError!Configuration`.
  pub fn load(arena: Allocator, reader: *Io.Reader) LoadError!Configuration { unreachable; }

  /// Loads bits using native endianness when `value` spans multiple bytes.
  /// On big endian architectures, `bit_offset` uses MSb 0 bit numbering.
  /// On little endian architectures, `bit_offset` uses LSb 0 bit numbering.
  /// See `storeBits`.
  pub fn loadBits(comptime Int: type, buffer: []const Int, bit_offset: usize, comptime Result: type) Result { unreachable; }

  /// Store bits using native endianness when `value` spans multiple bytes.
  /// On big endian architectures:
  /// - For a given value, the bits of an earlier byte are more significant than the bits of subsequent bytes.
  /// - `bit_offset` uses MSb 0 bit numbering.
  /// On little endian architectures:
  /// - For a given value, the bits of an earlier byte are less significant than the bits of subsequent bytes.
  /// - `bit_offset` uses LSb 0 bit numbering.
  pub fn storeBits(comptime Int: type, buffer: []Int, bit_offset: usize, value: anytype) void { unreachable; }
};
