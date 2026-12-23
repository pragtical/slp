const std = @import("std");

/// Access `std.Build.Step.Run` after `const std = @import("std");`.
pub const Run = struct {

  /// Use `std.Build.Step.Run.base_tag` from `std.Build.Step.Run`. Defined as `.run`.
  pub const base_tag: Step.Tag = .run;

  /// Use `std.Build.Step.Run.Color` from `std.Build.Step.Run`. Defined as `std.Build.Configuration.Step.Run.Color`.
  pub const Color = std.Build.Configuration.Step.Run.Color;

  /// The `std.Build.Step.Run.StdIn` union in `std.Build.Step.Run`.
  pub const StdIn = union {

    /// Use `.none` when a `std.Build.Step.Run.StdIn` value is expected.
    none,

    /// Use `.bytes` when a `std.Build.Step.Run.StdIn` value is expected.
    bytes,

    /// Use `.lazy_path` when a `std.Build.Step.Run.StdIn` value is expected.
    lazy_path,
  };

  /// The `std.Build.Step.Run.StdIo` union in `std.Build.Step.Run`.
  pub const StdIo = union {

    /// Whether the Run step has side-effects will be determined by whether or not one
    /// of the args is an output file (added with `addOutputFileArg`).
    /// If the Run step is determined to have side-effects, this is the same as `inherit`.
    /// The step will fail if the subprocess crashes or returns a non-zero exit code.
    infer_from_args,

    /// Causes the Run step to be considered to have side-effects, and therefore
    /// always execute when it appears in the build graph.
    /// It also means that this step will obtain a global lock to prevent other
    /// steps from running in the meantime.
    /// The step will fail if the subprocess crashes or returns a non-zero exit code.
    inherit,

    /// Causes the Run step to be considered to *not* have side-effects. The
    /// process will be re-executed if any of the input dependencies are
    /// modified. The exit code and standard I/O streams will be checked for
    /// certain conditions, and the step will succeed or fail based on these
    /// conditions.
    /// Note that an explicit check for exit code 0 needs to be added to this
    /// list if such a check is desirable.
    check,

    /// This Run step is running a zig unit test binary and will communicate
    /// extra metadata over the IPC protocol.
    /// Deprecated, use `.protocol`.
    zig_test,

    /// This Run step is running a binary that will communicate over the IPC protocol.
    protocol,

    /// The `std.Build.Step.Run.StdIo.Check` union in `std.Build.Step.Run.StdIo`.
    pub const Check = union {

      /// Use `.expect_stderr_exact` when a `std.Build.Step.Run.StdIo.Check` value is expected.
      expect_stderr_exact,

      /// Use `.expect_stderr_match` when a `std.Build.Step.Run.StdIo.Check` value is expected.
      expect_stderr_match,

      /// Use `.expect_stdout_exact` when a `std.Build.Step.Run.StdIo.Check` value is expected.
      expect_stdout_exact,

      /// Use `.expect_stdout_match` when a `std.Build.Step.Run.StdIo.Check` value is expected.
      expect_stdout_match,

      /// Use `.expect_term` when a `std.Build.Step.Run.StdIo.Check` value is expected.
      expect_term,

      /// Use `.expect_stderr_snapshot` when a `std.Build.Step.Run.StdIo.Check` value is expected.
      expect_stderr_snapshot,

      /// Use `.expect_stdout_snapshot` when a `std.Build.Step.Run.StdIo.Check` value is expected.
      expect_stdout_snapshot,
    };
  };

  /// The `std.Build.Step.Run.Arg` union in `std.Build.Step.Run`.
  pub const Arg = union {

    /// Use `.artifact` when a `std.Build.Step.Run.Arg` value is expected.
    artifact,

    /// Use `.lazy_path` when a `std.Build.Step.Run.Arg` value is expected.
    lazy_path,

    /// Use `.decorated_directory` when a `std.Build.Step.Run.Arg` value is expected.
    decorated_directory,

    /// Use `.file_content` when a `std.Build.Step.Run.Arg` value is expected.
    file_content,

    /// Use `.bytes` when a `std.Build.Step.Run.Arg` value is expected.
    bytes,

    /// Use `.output_file` when a `std.Build.Step.Run.Arg` value is expected.
    output_file,

    /// Use `.output_file_dep` when a `std.Build.Step.Run.Arg` value is expected.
    output_file_dep,

    /// Use `.output_directory` when a `std.Build.Step.Run.Arg` value is expected.
    output_directory,

    /// The arguments passed after "--" on the "zig build" CLI.
    passthru,

    /// Use `.enable_darling` when a `std.Build.Step.Run.Arg` value is expected.
    enable_darling,

    /// Use `.enable_qemu` when a `std.Build.Step.Run.Arg` value is expected.
    enable_qemu,

    /// Use `.enable_rosetta` when a `std.Build.Step.Run.Arg` value is expected.
    enable_rosetta,

    /// Use `.enable_wasmtime` when a `std.Build.Step.Run.Arg` value is expected.
    enable_wasmtime,

    /// Use `.enable_wine` when a `std.Build.Step.Run.Arg` value is expected.
    enable_wine,
  };

  /// The `std.Build.Step.Run.ToggleFlags` struct in `std.Build.Step.Run`.
  pub const ToggleFlags = struct {

    /// The string to pass when enabled, or null to omit the arg.
    enabled: ?[]const u8,

    /// The string to pass when disabled, or null to omit the arg.
    disabled: ?[]const u8,
  };

  /// The `std.Build.Step.Run.DecoratedArtifact` struct in `std.Build.Step.Run`.
  pub const DecoratedArtifact = struct {

    /// Field of `std.Build.Step.Run.DecoratedArtifact` with type `[]const u8`.
    prefix: []const u8,

    /// Field of `std.Build.Step.Run.DecoratedArtifact` with type `[]const u8`.
    suffix: []const u8,

    /// Field of `std.Build.Step.Run.DecoratedArtifact` with type `*Step.Compile`.
    artifact: *Step.Compile,

    /// Field of `std.Build.Step.Run.DecoratedArtifact` with type `bool`.
    make_absolute: bool,
  };

  /// The `std.Build.Step.Run.DecoratedLazyPath` struct in `std.Build.Step.Run`.
  pub const DecoratedLazyPath = struct {

    /// Field of `std.Build.Step.Run.DecoratedLazyPath` with type `[]const u8`.
    prefix: []const u8,

    /// Field of `std.Build.Step.Run.DecoratedLazyPath` with type `std.Build.LazyPath`.
    lazy_path: std.Build.LazyPath,

    /// Field of `std.Build.Step.Run.DecoratedLazyPath` with type `[]const u8`.
    suffix: []const u8,

    /// Field of `std.Build.Step.Run.DecoratedLazyPath` with type `bool`.
    make_absolute: bool,
  };

  /// The `std.Build.Step.Run.DecoratedFileContent` struct in `std.Build.Step.Run`.
  pub const DecoratedFileContent = struct {

    /// Field of `std.Build.Step.Run.DecoratedFileContent` with type `[]const u8`.
    prefix: []const u8,

    /// Field of `std.Build.Step.Run.DecoratedFileContent` with type `std.Build.LazyPath`.
    lazy_path: std.Build.LazyPath,

    /// Field of `std.Build.Step.Run.DecoratedFileContent` with type `[]const u8`.
    suffix: []const u8,
  };

  /// The `std.Build.Step.Run.Output` struct in `std.Build.Step.Run`.
  pub const Output = struct {

    /// Field of `std.Build.Step.Run.Output` with type `Configuration.GeneratedFileIndex`.
    generated_file: Configuration.GeneratedFileIndex,

    /// Field of `std.Build.Step.Run.Output` with type `[]const u8`.
    prefix: []const u8,

    /// Field of `std.Build.Step.Run.Output` with type `[]const u8`.
    basename: []const u8,

    /// Field of `std.Build.Step.Run.Output` with type `[]const u8`.
    suffix: []const u8,

    /// Field of `std.Build.Step.Run.Output` with type `bool`.
    make_absolute: bool,
  };

  /// The `std.Build.Step.Run.CapturedStdIo` struct in `std.Build.Step.Run`.
  pub const CapturedStdIo = struct {

    /// Field of `std.Build.Step.Run.CapturedStdIo` with type `Configuration.GeneratedFileIndex`.
    generated_file: Configuration.GeneratedFileIndex,

    /// Field of `std.Build.Step.Run.CapturedStdIo` with type `[]const u8`.
    prefix: []const u8,

    /// Field of `std.Build.Step.Run.CapturedStdIo` with type `[]const u8`.
    basename: []const u8,

    /// Field of `std.Build.Step.Run.CapturedStdIo` with type `TrimWhitespace`.
    trim_whitespace: TrimWhitespace,

    /// The `std.Build.Step.Run.CapturedStdIo.Options` struct in `std.Build.Step.Run.CapturedStdIo`.
    pub const Options = struct {

      /// `null` means `stdout`/`stderr`.
      basename: ?[]const u8,

      /// Does not affect `expectStdOutEqual`/`expectStdErrEqual`.
      trim_whitespace: TrimWhitespace,
    };

    /// Use `std.Build.Step.Run.CapturedStdIo.TrimWhitespace` from `std.Build.Step.Run.CapturedStdIo`. Defined as `std.Build.Configuration.Step.Run.TrimWhitespace`.
    pub const TrimWhitespace = std.Build.Configuration.Step.Run.TrimWhitespace;
  };

  /// Call `std.Build.Step.Run.create(owner: *std.Build, name: []const u8)`. The result type is `*Run`.
  pub fn create(owner: *std.Build, name: []const u8) *Run { unreachable; }

  /// Call `std.Build.Step.Run.setName(run: *Run, name: []const u8)`. The result type is `void`.
  pub fn setName(run: *Run, name: []const u8) void { unreachable; }

  /// Deprecated, use `enableProtocolMode`.
  pub fn enableTestRunnerMode(run: *Run) void { unreachable; }

  /// Call `std.Build.Step.Run.enableProtocolMode(run: *Run)`. The result type is `void`.
  pub fn enableProtocolMode(run: *Run) void { unreachable; }

  /// The `std.Build.Step.Run.ArgOptions` struct in `std.Build.Step.Run`.
  pub const ArgOptions = struct {

    /// Field of `std.Build.Step.Run.ArgOptions` with type `[]const u8`. Defaults to `""`.
    prefix: []const u8,

    /// Field of `std.Build.Step.Run.ArgOptions` with type `[]const u8`. Defaults to `""`.
    suffix: []const u8,
  };

  /// The `std.Build.Step.Run.PathArgOptions` struct in `std.Build.Step.Run`.
  pub const PathArgOptions = struct {

    /// Field of `std.Build.Step.Run.PathArgOptions` with type `[]const u8`. Defaults to `""`.
    prefix: []const u8,

    /// Field of `std.Build.Step.Run.PathArgOptions` with type `[]const u8`. Defaults to `""`.
    suffix: []const u8,

    /// Makes the path absolute before passing it to the child process. Not supported by all hosts,
    /// prefer accepting relative paths when possible.
    make_absolute: bool,
  };

  /// Deprecated, use `addArtifactArg2`.
  pub fn addArtifactArg(run: *Run, artifact: *Step.Compile) void { unreachable; }

  /// Deprecated, use `addArtifactArg2`.
  pub fn addPrefixedArtifactArg(run: *Run, prefix: []const u8, artifact: *Step.Compile) void { unreachable; }

  /// Call `std.Build.Step.Run.addArtifactArg2(run: *Run, artifact: *Step.Compile, options: PathArgOptions)`. The result type is `void`.
  pub fn addArtifactArg2(run: *Run, artifact: *Step.Compile, options: PathArgOptions) void { unreachable; }

  /// Deprecated, use `addOutputFileArg2`.
  pub fn addOutputFileArg(run: *Run, sub_path: []const u8) std.Build.LazyPath { unreachable; }

  /// Deprecated, use `addOutputFileArg2`.
  pub fn addPrefixedOutputFileArg(run: *Run, prefix: []const u8, sub_path: []const u8) std.Build.LazyPath { unreachable; }

  /// Provides a file path as a command line argument to the command being run.
  ///
  /// For example, a prefix of "-o" and `sub_path` of "output.txt" will result in
  /// the child process seeing something like this: "-ozig-cache/.../output.txt"
  ///
  /// The child process will see a single argument, regardless of whether the
  /// prefix or `sub_path` have spaces.
  ///
  /// The returned `std.Build.LazyPath` can be used as inputs to other APIs
  /// throughout the build system.
  ///
  /// Related:
  /// * `addFileArg` - for input files given to the child process
  pub fn addOutputFileArg2(run: *Run, sub_path: []const u8, options: PathArgOptions) std.Build.LazyPath { unreachable; }

  /// See `addFileArg2`.
  pub fn addFileArg(run: *Run, lp: std.Build.LazyPath) void { unreachable; }

  /// See `addFileArg2`.
  pub fn addPrefixedFileArg(run: *Run, prefix: []const u8, lp: std.Build.LazyPath) void { unreachable; }

  /// Appends an input file to the command line arguments prepended with a string.
  ///
  /// For example, a prefix of "-F" will result in the child process seeing something
  /// like this: "-Fexample.txt"
  ///
  /// The child process will see a single argument, even if the prefix has
  /// spaces. Modifications to this file will be detected as a cache miss in
  /// subsequent builds, causing the child process to be re-executed.
  ///
  /// Related:
  /// * `addOutputFileArg` - for files generated by the child process
  pub fn addFileArg2(run: *Run, lp: std.Build.LazyPath, options: PathArgOptions) void { unreachable; }

  /// Deprecated, use `addFileContentArg2`.
  pub fn addFileContentArg(run: *Run, lp: std.Build.LazyPath) void { unreachable; }

  /// Deprecated, use `addFileContentArg2`.
  pub fn addPrefixedFileContentArg(run: *Run, prefix: []const u8, lp: std.Build.LazyPath) void { unreachable; }

  /// Appends the content of an input file to the command line arguments prepended with a string.
  ///
  /// For example, a prefix of "-F" will result in the child process seeing something
  /// like this: "-Fmy file content"
  ///
  /// The child process will see a single argument, even if the prefix and/or the file
  /// contain whitespace.
  /// This means that the entire file content up to EOF is rendered as one contiguous
  /// string, including escape sequences. Notably, any (trailing) newlines will show up
  /// like this: "hello,\nfile world!\n"
  ///
  /// Modifications to the source file will be detected as a cache miss in subsequent
  /// builds, causing the child process to be re-executed.
  ///
  /// This function may not be used to supply the first argument of a `Run` step.
  ///
  /// Related:
  /// * `addFileContentArg` - same thing but without the prefix
  pub fn addFileContentArg2(run: *Run, lp: std.Build.LazyPath, options: ArgOptions) void { unreachable; }

  /// Deprecated, use `addOutputDirectoryArg2`.
  pub fn addOutputDirectoryArg(run: *Run, basename: []const u8) std.Build.LazyPath { unreachable; }

  /// Deprecated, use `addOutputDirectoryArg2`.
  pub fn addPrefixedOutputDirectoryArg(run: *Run, prefix: []const u8, basename: []const u8) std.Build.LazyPath { unreachable; }

  /// Provides a directory path as a command line argument to the command being run.
  /// Asserts `basename` is not empty.
  ///
  /// For example, a prefix of "-o" and basename of "output_dir" will result in
  /// the child process seeing something like this: "-ozig-cache/.../output_dir"
  ///
  /// The child process will see a single argument, regardless of whether the
  /// prefix or basename have spaces.
  ///
  /// The returned `std.Build.LazyPath` can be used as inputs to other APIs
  /// throughout the build system.
  ///
  /// Related:
  /// * `addDirectoryArg` - for input directories given to the child process
  pub fn addOutputDirectoryArg2(run: *Run, basename: []const u8, options: PathArgOptions) std.Build.LazyPath { unreachable; }

  /// Deprecated, use `addDirectoryArg2`.
  pub fn addDirectoryArg(run: *Run, lazy_directory: std.Build.LazyPath) void { unreachable; }

  /// Deprecated, use `addDirectoryArg2`.
  pub fn addPrefixedDirectoryArg(run: *Run, prefix: []const u8, lazy_directory: std.Build.LazyPath) void { unreachable; }

  /// Deprecated, use `addDirectoryArg2`.
  pub fn addDecoratedDirectoryArg(run: *Run, prefix: []const u8, lazy_directory: std.Build.LazyPath, suffix: []const u8) void { unreachable; }

  /// Call `std.Build.Step.Run.addDirectoryArg2(run: *Run, lazy_directory: std.Build.LazyPath, options: PathArgOptions)`. The result type is `void`.
  pub fn addDirectoryArg2(run: *Run, lazy_directory: std.Build.LazyPath, options: PathArgOptions) void { unreachable; }

  /// Deprecated, use `addDepFileOutputArg2`.
  pub fn addDepFileOutputArg(run: *Run, basename: []const u8) std.Build.LazyPath { unreachable; }

  /// Deprecated, use `addDepFileOutputArg2`.
  pub fn addPrefixedDepFileOutputArg(run: *Run, prefix: []const u8, basename: []const u8) std.Build.LazyPath { unreachable; }

  /// Add a path argument to a dep file (.d) for the child process to write its
  /// discovered additional dependencies.
  /// Only one dep file argument is allowed by instance.
  pub fn addDepFileOutputArg2(run: *Run, basename: []const u8, options: PathArgOptions) std.Build.LazyPath { unreachable; }

  /// Appends the contents of `arg`, verbatim, to the command line that will be
  /// passed to the process being run.
  ///
  /// If `arg` is an input file, `addFileInput` (or related function) must be
  /// used instead to ensure correct cache behavior.
  ///
  /// If `arg` is an output file, `addOutputFileArg` (or related function) must
  /// be used instead to ensure correct cache behavior.
  pub fn addArg(run: *Run, arg: []const u8) void { unreachable; }

  /// Appends each of `args`, verbatim, to the command line that will be passed
  /// to the process being run.
  ///
  /// If any element of `args` is an input file, `addFileInput` must be used
  /// instead to ensure correct cache behavior.
  ///
  /// If any element of `args` is an output file, `addOutputFileArg` (or related
  /// function) must be used instead to ensure correct cache behavior.
  pub fn addArgs(run: *Run, args: []const []const u8) void { unreachable; }

  /// Appends the extra arguments provided to `zig build` to the command line
  /// that will be passed to the process being run.
  ///
  /// This causes the step to be considered to have side effects, disabling
  /// caching.
  ///
  /// In the example command `zig build run -- arg1 arg2`, "arg1" and "arg2" will
  /// be passed to the process being run.
  pub fn addPassthruArgs(run: *Run) void { unreachable; }

  /// Appends a custom string to the command line depending on the `-fdarling`
  /// value passed to `zig build`.
  pub fn addThirdPartyEnabledArgDarling(run: *Run, toggle_flags: ToggleFlags) void { unreachable; }

  /// Appends a custom string to the command line depending on the `-fqemu`
  /// value passed to `zig build`.
  pub fn addThirdPartyEnabledArgQemu(run: *Run, toggle_flags: ToggleFlags) void { unreachable; }

  /// Appends a custom string to the command line depending on the `-frosetta`
  /// value passed to `zig build`.
  pub fn addThirdPartyEnabledArgRosetta(run: *Run, toggle_flags: ToggleFlags) void { unreachable; }

  /// Appends a custom string to the command line depending on the `-fwasmtime`
  /// value passed to `zig build`.
  pub fn addThirdPartyEnabledArgWasmtime(run: *Run, toggle_flags: ToggleFlags) void { unreachable; }

  /// Appends a custom string to the command line depending on the `-fwine`
  /// value passed to `zig build`.
  pub fn addThirdPartyEnabledArgWine(run: *Run, toggle_flags: ToggleFlags) void { unreachable; }

  /// Call `std.Build.Step.Run.setStdIn(run: *Run, stdin: StdIn)`. The result type is `void`.
  pub fn setStdIn(run: *Run, stdin: StdIn) void { unreachable; }

  /// Call `std.Build.Step.Run.setCwd(run: *Run, cwd: Build.LazyPath)`. The result type is `void`.
  pub fn setCwd(run: *Run, cwd: Build.LazyPath) void { unreachable; }

  /// Call `std.Build.Step.Run.clearEnvironment(run: *Run)`. The result type is `void`.
  pub fn clearEnvironment(run: *Run) void { unreachable; }

  /// Call `std.Build.Step.Run.getEnvMap(run: *Run)`. The result type is `*EnvMap`.
  pub fn getEnvMap(run: *Run) *EnvMap { unreachable; }

  /// Call `std.Build.Step.Run.setEnvironmentVariable(run: *Run, key: []const u8, value: []const u8)`. The result type is `void`.
  pub fn setEnvironmentVariable(run: *Run, key: []const u8, value: []const u8) void { unreachable; }

  /// Call `std.Build.Step.Run.removeEnvironmentVariable(run: *Run, key: []const u8)`. The result type is `void`.
  pub fn removeEnvironmentVariable(run: *Run, key: []const u8) void { unreachable; }

  /// Call `std.Build.Step.Run.setPreopen(run: *Run, name: []const u8, resource: Build.LazyPath)`. The result type is `void`.
  pub fn setPreopen(run: *Run, name: []const u8, resource: Build.LazyPath) void { unreachable; }

  /// Adds a check for exact stderr match. Does not add any other checks.
  pub fn expectStdErrEqual(run: *Run, bytes: []const u8) void { unreachable; }

  /// Call `std.Build.Step.Run.expectStdErrMatch(run: *Run, bytes: []const u8)`. The result type is `void`.
  pub fn expectStdErrMatch(run: *Run, bytes: []const u8) void { unreachable; }

  /// Adds a check for exact stdout match as well as a check for exit code 0, if
  /// there is not already an expected termination check.
  pub fn expectStdOutEqual(run: *Run, bytes: []const u8) void { unreachable; }

  /// Adds a check for stdout match as well as a check for exit code 0, if there
  /// is not already an expected termination check.
  pub fn expectStdOutMatch(run: *Run, bytes: []const u8) void { unreachable; }

  /// Call `std.Build.Step.Run.expectExitCode(run: *Run, code: u8)`. The result type is `void`.
  pub fn expectExitCode(run: *Run, code: u8) void { unreachable; }

  /// Call `std.Build.Step.Run.hasTermCheck(run: Run)`. The result type is `bool`.
  pub fn hasTermCheck(run: Run) bool { unreachable; }

  /// Call `std.Build.Step.Run.addCheck(run: *Run, new_check: StdIo.Check)`. The result type is `void`.
  pub fn addCheck(run: *Run, new_check: StdIo.Check) void { unreachable; }

  /// Call `std.Build.Step.Run.captureStdErr(run: *Run, options: CapturedStdIo.Options)`. The result type is `std.Build.LazyPath`.
  pub fn captureStdErr(run: *Run, options: CapturedStdIo.Options) std.Build.LazyPath { unreachable; }

  /// Call `std.Build.Step.Run.captureStdOut(run: *Run, options: CapturedStdIo.Options)`. The result type is `std.Build.LazyPath`.
  pub fn captureStdOut(run: *Run, options: CapturedStdIo.Options) std.Build.LazyPath { unreachable; }

  /// Adds an additional input files that, when modified, indicates that this Run
  /// step should be re-executed.
  /// If the Run step is determined to have side-effects, the Run step is always
  /// executed when it appears in the build graph, regardless of whether this
  /// file has been modified.
  pub fn addFileInput(run: *Run, file_input: std.Build.LazyPath) void { unreachable; }
};
