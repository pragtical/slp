const std = @import("std");

/// Access `std.zig.Server` after `const std = @import("std");`.
pub const Server = struct {

  /// The ABI version of the build system protocol. Will be bumped whenever a
  /// backwards incompatible changes to the protocol is made.
  ///
  /// Does not apply to the internal compiler protocol or test runner.
  ///
  /// See `version` in `Message.Handshake`.
  pub const build_system_version: u32 = 1;

  /// The `std.zig.Server.Message` struct in `std.zig.Server`.
  pub const Message = struct {

    /// The `std.zig.Server.Message.Header` struct in `std.zig.Server.Message`.
    pub const Header = struct {

      /// Field of `std.zig.Server.Message.Header` with type `Tag`.
      tag: Tag,

      /// Size of the body only; does not include this Header.
      bytes_len: u32,
    };

    /// The `std.zig.Server.Message.Tag` enum in `std.zig.Server.Message`.
    pub const Tag = enum {

      /// Body is a UTF-8 string.
      zig_version,

      /// Body is an ErrorBundle.
      error_bundle,

      /// Body is a EmitDigest.
      emit_digest,

      /// Body is a TestMetadata
      test_metadata,

      /// Body is a TestResults
      test_results,

      /// Does not have a body.
      /// Notifies the build runner that the next test (requested by `Client.Message.Tag.run_test`)
      /// is starting execution. This message helps to ensure that the timestamp used by the build
      /// runner to enforce unit test time limits is relatively accurate under extreme system load
      /// (where there may be a non-trivial delay before the test process is scheduled).
      test_started,

      /// Body is a series of strings, delimited by null bytes.
      /// Each string is a prefixed file path.
      /// The first byte indicates the file prefix path (see prefixes fields
      /// of Cache). This byte is sent over the wire incremented so that null
      /// bytes are not confused with string terminators.
      /// The remaining bytes is the file path relative to that prefix.
      /// The prefixes are hard-coded in Compilation.create (cwd, zig lib dir, local cache dir)
      file_system_inputs,

      /// Body is:
      /// - a u64le that indicates the file path within the cache used
      ///   to store coverage information. The integer is a hash of the PCs
      ///   stored within that file.
      /// - u64le of total runs accumulated
      /// - u64le of unique runs accumulated
      /// - u64le of coverage accumulated
      coverage_id,

      /// Body is a u64le that indicates the function pointer virtual memory
      /// address of the fuzz unit test. This is used to provide a starting
      /// point to view coverage.
      fuzz_start_addr,

      /// Body is:
      /// - u32le test index.
      fuzz_test_change,

      /// Body is:
      /// - u32le test index
      /// - input in remaining bytes
      broadcast_fuzz_input,

      /// Body is a TimeReport.
      time_report,

      /// Body is a sequence of:
      /// - root_dir: InputDir,
      /// - sub_path: [:0]u8,
      discovered_inputs,

      /// Body is a Config.
      config,

      /// The first message sent by the server over the build system protocol.
      /// Body is a `Handshake`.
      /// This message only applies to the build system protocol.
      bsp_handshake,

      /// Notifies that a new configuration file is available.
      /// Body is a cwd relative path to the configuration file.
      /// This message only applies to the build system protocol.
      bsp_configuration,

      /// build.zig itself failed to build from source.
      /// Body is an `ErrorBundle`
      /// This message only applies to the build system protocol.
      bsp_configuration_failed,

      /// Does not have a body.
      /// This message only applies to the build system protocol.
      bsp_build_started,

      /// Does not have a body.
      /// This message only applies to the build system protocol.
      bsp_build_completed,

      /// Body is a `Configuration.Step.Index`.
      /// This message only applies to the build system protocol.
      bsp_step_started,

      /// Body is a `BuildStepCompleted`.
      /// This message only applies to the build system protocol.
      bsp_step_completed,
    };

    /// Trailing:
    /// * base_paths: BasePaths,
    pub const Handshake = struct {

      /// See `build_system_version`.
      version: u32,

      /// Field of `std.zig.Server.Message.Handshake` with type `Flags`.
      flags: Flags,

      /// The `std.zig.Server.Message.Handshake.Flags` struct in `std.zig.Server.Message.Handshake`.
      pub const Flags = struct {

        /// Field of `std.zig.Server.Message.Handshake.Flags` with type `bool`.
        file_system_watch_supported: bool,

        /// Field of `std.zig.Server.Message.Handshake.Flags` with type `u31`. Defaults to `0`.
        unused: u31,
      };
    };

    /// Trailing:
    /// * error_bundle: ErrorBundle,
    /// * generated_file: [generated_files_len]GeneratedFile,
    /// * path_bytes: [_]u8, // for each GeneratedFile
    ///   - PathPrefix
    ///   - sub_path: [_]u8,
    pub const BuildStepCompleted = struct {

      /// Field of `std.zig.Server.Message.BuildStepCompleted` with type `Configuration.Step.Index`.
      step_index: Configuration.Step.Index,

      /// Field of `std.zig.Server.Message.BuildStepCompleted` with type `Status`.
      status: Status,

      /// Field of `std.zig.Server.Message.BuildStepCompleted` with type `ErrorBundle`.
      error_bundle: ErrorBundle,

      /// Field of `std.zig.Server.Message.BuildStepCompleted` with type `u32`.
      generated_files_len: u32,

      /// The `std.zig.Server.Message.BuildStepCompleted.Status` enum in `std.zig.Server.Message.BuildStepCompleted`.
      pub const Status = enum {

        /// Use `.success` when a `std.zig.Server.Message.BuildStepCompleted.Status` value is expected.
        success,

        /// Use `.failure` when a `std.zig.Server.Message.BuildStepCompleted.Status` value is expected.
        failure,

        /// Use `.skipped` when a `std.zig.Server.Message.BuildStepCompleted.Status` value is expected.
        skipped,

        /// Use `.skipped_oom` when a `std.zig.Server.Message.BuildStepCompleted.Status` value is expected.
        skipped_oom,
      };
    };

    /// The `std.zig.Server.Message.GeneratedFile` struct in `std.zig.Server.Message`.
    pub const GeneratedFile = struct {

      /// Field of `std.zig.Server.Message.GeneratedFile` with type `Configuration.GeneratedFileIndex`.
      index: Configuration.GeneratedFileIndex,

      /// Includes only the path bytes, not the prefix or null byte.
      path_len: u32,
    };

    /// The `std.zig.Server.Message.PathPrefix` enum in `std.zig.Server.Message`.
    pub const PathPrefix = enum {

      /// Use `.cwd` when a `std.zig.Server.Message.PathPrefix` value is expected.
      cwd,

      /// Use `.zig_lib` when a `std.zig.Server.Message.PathPrefix` value is expected.
      zig_lib,

      /// Use `.local_cache` when a `std.zig.Server.Message.PathPrefix` value is expected.
      local_cache,

      /// Use `.global_cache` when a `std.zig.Server.Message.PathPrefix` value is expected.
      global_cache,

      /// Use `.build_root` when a `std.zig.Server.Message.PathPrefix` value is expected.
      build_root,
    };

    /// Trailing:
    /// * extra: [extra_len]u32,
    /// * string_bytes: [string_bytes_len]u8,
    /// See `std.zig.ErrorBundle`.
    pub const ErrorBundle = struct {

      /// Field of `std.zig.Server.Message.ErrorBundle` with type `u32`.
      extra_len: u32,

      /// Field of `std.zig.Server.Message.ErrorBundle` with type `u32`.
      string_bytes_len: u32,
    };

    /// Trailing:
    /// * name: [tests_len]u32
    ///   - null-terminated string_bytes index
    /// * expected_panic_msg: [tests_len]u32,
    ///   - null-terminated string_bytes index
    ///   - 0 means does not expect panic
    /// * string_bytes: [string_bytes_len]u8,
    pub const TestMetadata = struct {

      /// Field of `std.zig.Server.Message.TestMetadata` with type `u32`.
      string_bytes_len: u32,

      /// Field of `std.zig.Server.Message.TestMetadata` with type `u32`.
      tests_len: u32,
    };

    /// The `std.zig.Server.Message.TestResults` struct in `std.zig.Server.Message`.
    pub const TestResults = struct {

      /// Field of `std.zig.Server.Message.TestResults` with type `u32`.
      index: u32,

      /// Field of `std.zig.Server.Message.TestResults` with type `Flags align(4)`.
      flags: Flags align(4),

      /// The `std.zig.Server.Message.TestResults.Flags` struct in `std.zig.Server.Message.TestResults`.
      pub const Flags = struct {

        /// Field of `std.zig.Server.Message.TestResults.Flags` with type `Status`.
        status: Status,

        /// Field of `std.zig.Server.Message.TestResults.Flags` with type `bool`.
        fuzz: bool,

        /// Field of `std.zig.Server.Message.TestResults.Flags` with type `u30`.
        log_err_count: u30,

        /// Field of `std.zig.Server.Message.TestResults.Flags` with type `u31`.
        leak_count: u31,
      };

      /// Use `std.zig.Server.Message.TestResults.Status` from `std.zig.Server.Message.TestResults`. Defined as `enum(u2) { pass, fail, skip }`.
      pub const Status = enum(u2) { pass, fail, skip };
    };

    /// Trailing is the same as in `std.Build.abi.time_report.CompileResult`, excluding `step_name`.
    pub const TimeReport = struct {

      /// Field of `std.zig.Server.Message.TimeReport` with type `std.Build.abi.time_report.CompileResult.Stats align(4)`.
      stats: std.Build.abi.time_report.CompileResult.Stats align(4),

      /// Field of `std.zig.Server.Message.TimeReport` with type `u32`.
      llvm_pass_timings_len: u32,

      /// Field of `std.zig.Server.Message.TimeReport` with type `u32`.
      files_len: u32,

      /// Field of `std.zig.Server.Message.TimeReport` with type `u32`.
      decls_len: u32,

      /// Field of `std.zig.Server.Message.TimeReport` with type `Flags`.
      flags: Flags,

      /// The `std.zig.Server.Message.TimeReport.Flags` struct in `std.zig.Server.Message.TimeReport`.
      pub const Flags = struct {

        /// Field of `std.zig.Server.Message.TimeReport.Flags` with type `bool`.
        use_llvm: bool,

        /// Field of `std.zig.Server.Message.TimeReport.Flags` with type `u31`. Defaults to `0`.
        unused: u31,
      };
    };

    /// Trailing:
    /// * the hex digest of the cache directory within the /o/ subdirectory.
    pub const EmitDigest = struct {

      /// Field of `std.zig.Server.Message.EmitDigest` with type `Flags`.
      flags: Flags,

      /// The `std.zig.Server.Message.EmitDigest.Flags` struct in `std.zig.Server.Message.EmitDigest`.
      pub const Flags = struct {

        /// Field of `std.zig.Server.Message.EmitDigest.Flags` with type `bool`.
        cache_hit: bool,

        /// Field of `std.zig.Server.Message.EmitDigest.Flags` with type `u7`. Defaults to `0`.
        reserved: u7,
      };
    };

    /// A reference to one of the `.input_dir`s from the `.args` message.
    pub const InputDir = enum {

      /// Server cwd relative path, or absolute path.
      cwd,
    };

    /// Properties of the output binary target that are decided by the compiler.
    pub const Config = struct {

      /// Field of `std.zig.Server.Message.Config` with type `Flags`.
      flags: Flags,

      /// The `std.zig.Server.Message.Config.Flags` struct in `std.zig.Server.Message.Config`.
      pub const Flags = struct {

        /// Field of `std.zig.Server.Message.Config.Flags` with type `std.lang.OutputMode`.
        output_mode: std.lang.OutputMode,

        /// Field of `std.zig.Server.Message.Config.Flags` with type `std.lang.LinkMode`.
        link_mode: std.lang.LinkMode,

        /// Field of `std.zig.Server.Message.Config.Flags` with type `bool`.
        link_libc: bool,

        /// Field of `std.zig.Server.Message.Config.Flags` with type `bool`.
        link_libcpp: bool,

        /// Field of `std.zig.Server.Message.Config.Flags` with type `bool`.
        link_libunwind: bool,

        /// Field of `std.zig.Server.Message.Config.Flags` with type `bool`.
        pie: bool,

        /// Field of `std.zig.Server.Message.Config.Flags` with type `u1`. Defaults to `0`.
        unused: u1,
      };
    };
  };

  /// Call `std.zig.Server.receiveMessage(s: *Server)`. The result type is `!InMessage.Header`.
  pub fn receiveMessage(s: *Server) !InMessage.Header { unreachable; }

  /// Call `std.zig.Server.receiveBody_u8(s: *Server)`. The result type is `!u8`.
  pub fn receiveBody_u8(s: *Server) !u8 { unreachable; }

  /// Call `std.zig.Server.receiveBody_u32(s: *Server)`. The result type is `!u32`.
  pub fn receiveBody_u32(s: *Server) !u32 { unreachable; }

  /// Call `std.zig.Server.receiveBody_u64(s: *Server)`. The result type is `!u64`.
  pub fn receiveBody_u64(s: *Server) !u64 { unreachable; }

  /// Call `std.zig.Server.serveStringMessage(s: *Server, tag: OutMessage.Tag, msg: []const u8)`. The result type is `!void`.
  pub fn serveStringMessage(s: *Server, tag: OutMessage.Tag, msg: []const u8) !void { unreachable; }

  /// Don't forget to flush!
  pub fn serveMessageHeader(s: *const Server, header: OutMessage.Header) !void { unreachable; }

  /// Call `std.zig.Server.serveBodylessMessage(s: *const Server, tag: OutMessage.Tag)`. The result type is `Writer.Error!void`.
  pub fn serveBodylessMessage(s: *const Server, tag: OutMessage.Tag) Writer.Error!void { unreachable; }

  /// Call `std.zig.Server.serveU32Message(s: *const Server, tag: OutMessage.Tag, int: u32)`. The result type is `!void`.
  pub fn serveU32Message(s: *const Server, tag: OutMessage.Tag, int: u32) !void { unreachable; }

  /// Call `std.zig.Server.serveU64Message(s: *const Server, tag: OutMessage.Tag, int: u64)`. The result type is `!void`.
  pub fn serveU64Message(s: *const Server, tag: OutMessage.Tag, int: u64) !void { unreachable; }

  /// Call `std.zig.Server.serveCoverageIdMessage(s: *const Server, id: u64, runs: u64, unique: u64, cov: u64)`. The result type is `!void`.
  pub fn serveCoverageIdMessage(s: *const Server, id: u64, runs: u64, unique: u64, cov: u64) !void { unreachable; }

  /// Call `std.zig.Server.serveBroadcastFuzzInputMessage(s: *const Server, test_i: u32, bytes: []const u8)`. The result type is `!void`.
  pub fn serveBroadcastFuzzInputMessage(s: *const Server, test_i: u32, bytes: []const u8) !void { unreachable; }

  /// Call `std.zig.Server.serveEmitDigest(s: *Server, digest: *const [Cache.bin_digest_len]u8, header: OutMessage.EmitDigest)`. The result type is `!void`.
  pub fn serveEmitDigest(s: *Server, digest: *const [Cache.bin_digest_len]u8, header: OutMessage.EmitDigest) !void { unreachable; }

  /// Call `std.zig.Server.serveTestResults(s: *Server, msg: OutMessage.TestResults)`. The result type is `!void`.
  pub fn serveTestResults(s: *Server, msg: OutMessage.TestResults) !void { unreachable; }

  /// Call `std.zig.Server.serveErrorBundle(s: *Server, tag: Message.Tag, error_bundle: std.zig.ErrorBundle)`. The result type is `!void`.
  pub fn serveErrorBundle(s: *Server, tag: Message.Tag, error_bundle: std.zig.ErrorBundle) !void { unreachable; }

  /// Call `std.zig.Server.allocErrorBundle(gpa: Allocator, body: []const u8)`. The result type is `error{ OutOfMemory, EndOfStream }!std.zig.ErrorBundle`.
  pub fn allocErrorBundle(gpa: Allocator, body: []const u8) error{ OutOfMemory, EndOfStream }!std.zig.ErrorBundle { unreachable; }

  /// The `std.zig.Server.TestMetadata` struct in `std.zig.Server`.
  pub const TestMetadata = struct {

    /// Field of `std.zig.Server.TestMetadata` with type `[]const u32`.
    names: []const u32,

    /// Field of `std.zig.Server.TestMetadata` with type `[]const u32`.
    expected_panic_msgs: []const u32,

    /// Field of `std.zig.Server.TestMetadata` with type `[]const u8`.
    string_bytes: []const u8,
  };

  /// Call `std.zig.Server.serveTestMetadata(s: *Server, test_metadata: TestMetadata)`. The result type is `!void`.
  pub fn serveTestMetadata(s: *Server, test_metadata: TestMetadata) !void { unreachable; }

  /// Call `std.zig.Server.serveConfig(s: *Server, config: OutMessage.Config)`. The result type is `!void`.
  pub fn serveConfig(s: *Server, config: OutMessage.Config) !void { unreachable; }
};
