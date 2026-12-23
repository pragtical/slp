const std = @import("std");

/// Access `std.Build` after `const std = @import("std");`.
pub const Build = struct {

  /// The `std.Build.ConfigureDependency` struct in `std.Build`.
  pub const ConfigureDependency = struct {

    /// Field of `std.Build.ConfigureDependency` with type `LazyPath`.
    lazy_path: LazyPath,

    /// Field of `std.Build.ConfigureDependency` with type `bool`.
    is_directory: bool,

    /// Field of `std.Build.ConfigureDependency` with type `bool`.
    metadata_only: bool,
  };

  /// The `std.Build.ReleaseMode` enum in `std.Build`.
  pub const ReleaseMode = enum {

    /// Use `.off` when a `std.Build.ReleaseMode` value is expected.
    off,

    /// Use `.any` when a `std.Build.ReleaseMode` value is expected.
    any,

    /// Use `.fast` when a `std.Build.ReleaseMode` value is expected.
    fast,

    /// Use `.safe` when a `std.Build.ReleaseMode` value is expected.
    safe,

    /// Use `.small` when a `std.Build.ReleaseMode` value is expected.
    small,
  };

  /// Shared state among all Build instances.
  /// Settings that are here rather than in Build are not configurable per-package.
  pub const Graph = struct {

    /// Field of `std.Build.Graph` with type `Io`.
    io: Io,

    /// Process lifetime.
    arena: Allocator,

    /// Field of `std.Build.Graph` with type `std.array_hash_map.String(SystemLibraryMode)`. Defaults to `.empty`.
    system_integration_options: std.array_hash_map.String(SystemLibraryMode),

    /// Field of `std.Build.Graph` with type `bool`. Defaults to `false`.
    system_package_mode: bool,

    /// Field of `std.Build.Graph` with type `[]const u8`.
    zig_exe: []const u8,

    /// Field of `std.Build.Graph` with type `process.Environ.Map`.
    environ_map: process.Environ.Map,

    /// Field of `std.Build.Graph` with type `std.array_hash_map.String(void)`. Defaults to `.empty`.
    needed_lazy_dependencies: std.array_hash_map.String(void),

    /// Information about the native target. Computed before build() is invoked.
    host: ResolvedTarget,

    /// Field of `std.Build.Graph` with type `PackageInstanceMap`. Defaults to `.empty`.
    dependency_cache: PackageInstanceMap,

    /// Field of `std.Build.Graph` with type `?bool`. Defaults to `null`.
    allow_so_scripts: ?bool,

    /// Field of `std.Build.Graph` with type `bool`. Defaults to `false`.
    time_report: bool,

    /// Field of `std.Build.Graph` with type `bool`. Defaults to `false`.
    verbose: bool,

    /// Similar to the `Io.Terminal.Mode` returned by `Io.lockStderr`, but also
    /// respects the '--color' flag.
    stderr_mode: ?Io.Terminal.Mode,

    /// Field of `std.Build.Graph` with type `ReleaseMode`. Defaults to `.off`.
    release_mode: ReleaseMode,

    /// Indexes correspond to `Configuration.GeneratedFileIndex`.
    generated_files: std.ArrayList(*Step),

    /// Field of `std.Build.Graph` with type `Configuration.Wip`.
    wip_configuration: Configuration.Wip,

    /// Field of `std.Build.Graph` with type `CachePoison`. Defaults to `.pure`.
    cache_poison: CachePoison,

    /// Observing this data causes cache poisoning. See `CachePoison`.
    search_prefixes: std.ArrayList([]const u8),

    /// Populated by calling one of:
    /// * `dependOnFileContents`
    /// * `dependOnFileMetadata`
    /// * `dependOnDirectoryContents`
    /// * `dependOnDirectoryMetadata`
    configure_dependencies: ArrayList(ConfigureDependency),

    /// If the cache is poisoned means that the **configure logic** had side
    /// effects, or otherwise did something that could not be tracked by the
    /// cache system.
    ///
    /// This is not to be confused with whether individual steps may have side
    /// effects when being evaluated; it has to do with the logic inside build.zig
    /// itself. For example, a `Run` step that prints "hello world" has side
    /// effects *at make time* and therefore does not warrant setting this flag,
    /// while checking for the existence of `scdoc` *at configure time* in order to
    /// choose the default value for a configuration option does.
    ///
    /// Keeping the cache pure will make `zig build` faster, bypassing the
    /// configurer process when identical configuration would be generated.
    ///
    /// When the cache is poisoned, the maker process will delete the build
    /// configuration file upon ingesting it since it cannot be reused.
    pub const CachePoison = enum {

      /// Use `.pure` when a `std.Build.Graph.CachePoison` value is expected.
      pure,

      /// Use `.poisoned` when a `std.Build.Graph.CachePoison` value is expected.
      poisoned,

      /// Indicates the user would like to see a stack trace if the cache
      /// would become poisoned.
      disallowed,

      /// Indicates the user would like to ignore the cache being poisoned
      /// and cache anyway, opting into cache hits on stale configuration.
      ignored,
    };

    /// Call `std.Build.Graph.addGeneratedFile(graph: *Graph, owner: *Step)`. The result type is `Configuration.GeneratedFileIndex`.
    pub fn addGeneratedFile(graph: *Graph, owner: *Step) Configuration.GeneratedFileIndex { unreachable; }

    /// Call `std.Build.Graph.dupeString(graph: *const Graph, bytes: []const u8)`. The result type is `[]const u8`.
    pub fn dupeString(graph: *const Graph, bytes: []const u8) []const u8 { unreachable; }

    /// Call `std.Build.Graph.dupePath(graph: *const Graph, bytes: []const u8)`. The result type is `[]const u8`.
    pub fn dupePath(graph: *const Graph, bytes: []const u8) []const u8 { unreachable; }

    /// Call `std.Build.Graph.dupeStrings(graph: *const Graph, strings: []const []const u8)`. The result type is `[]const []const u8`.
    pub fn dupeStrings(graph: *const Graph, strings: []const []const u8) []const []const u8 { unreachable; }

    /// An absolute path or a path relative to the current working directory of
    /// the build runner process.
    ///
    /// Use of this function indicates a dependency on the host system.
    pub fn cwdRelativePath(graph: *Graph, sub_path: []const u8) LazyPath { unreachable; }

    /// A path whose components and contents are known at some point during
    /// `Step` resolution, relative to the provided base directory.
    pub fn path(graph: *Graph, base: Configuration.LazyPath.Relative.Base, sub_path: []const u8) LazyPath { unreachable; }

    /// Allocates using the global process arena, failing the build on
    /// allocation failure.
    pub fn alloc(graph: *const Graph, comptime T: type, n: usize) []T { unreachable; }

    /// Allocates using the global process arena, failing the build on
    /// allocation failure.
    pub fn create(graph: *const Graph, comptime T: type) *T { unreachable; }

    /// Call `std.Build.Graph.addBytesList(graph: *Graph, bytes_list: []const []const u8)`. The result type is `[]const Configuration.Bytes`.
    pub fn addBytesList(graph: *Graph, bytes_list: []const []const u8) []const Configuration.Bytes { unreachable; }

    /// Call `std.Build.Graph.addBytes(graph: *Graph, bytes: []const u8)`. The result type is `Configuration.Bytes`.
    pub fn addBytes(graph: *Graph, bytes: []const u8) Configuration.Bytes { unreachable; }

    /// Call `std.Build.Graph.addString(graph: *Graph, bytes: []const u8)`. The result type is `Configuration.String`.
    pub fn addString(graph: *Graph, bytes: []const u8) Configuration.String { unreachable; }

    /// Indicates that the **configure logic** had side effects, or otherwise
    /// did something that could not be tracked by the cache system.
    ///
    /// See `CachePoison` documentation for more details.
    ///
    /// As an alternative to calling this function, consider these APIs instead:
    /// * `dependOnFileContents`
    pub fn poisonCache(graph: *Graph) void { unreachable; }
  };

  /// The `std.Build.SystemLibraryMode` enum in `std.Build`.
  pub const SystemLibraryMode = enum {

    /// User asked for the library to be disabled.
    /// The build runner has not confirmed whether the setting is recognized yet.
    user_disabled,

    /// User asked for the library to be enabled.
    /// The build runner has not confirmed whether the setting is recognized yet.
    user_enabled,

    /// The build runner has confirmed that this setting is recognized.
    /// System integration with this library has been resolved to off.
    declared_disabled,

    /// The build runner has confirmed that this setting is recognized.
    /// System integration with this library has been resolved to on.
    declared_enabled,
  };

  /// Build system implementation details.
  pub const PackageOptions = struct {

    /// Use `std.Build.PackageOptions.Map` from `std.Build.PackageOptions`. Defined as `std.array_hash_map.String(UserProvided)`.
    pub const Map = std.array_hash_map.String(UserProvided);

    /// The `std.Build.PackageOptions.UserProvided` union in `std.Build.PackageOptions`.
    pub const UserProvided = union {

      /// Use `.flag` when a `std.Build.PackageOptions.UserProvided` value is expected.
      flag,

      /// Use `.scalar` when a `std.Build.PackageOptions.UserProvided` value is expected.
      scalar,

      /// Use `.list` when a `std.Build.PackageOptions.UserProvided` value is expected.
      list,

      /// Use `.map` when a `std.Build.PackageOptions.UserProvided` value is expected.
      map,

      /// Use `.lazy_path` when a `std.Build.PackageOptions.UserProvided` value is expected.
      lazy_path,

      /// Use `.lazy_path_list` when a `std.Build.PackageOptions.UserProvided` value is expected.
      lazy_path_list,
    };

    /// Call `std.Build.PackageOptions.sort(map: *Map)`. The result type is `void`.
    pub fn sort(map: *Map) void { unreachable; }
  };

  /// Build system implementation detail.
  pub fn create(graph: *Graph, root: Cache.Path, available_deps: AvailableDeps) error{OutOfMemory}!*Build { unreachable; }

  /// Create a set of key-value pairs that can be converted into a Zig source
  /// file and then inserted into a Zig compilation's module table for importing.
  ///
  /// This provides a way to expose build.zig values to Zig source code with
  /// `@import`. Related: `Module.addOptions`.
  pub fn addOptions(b: *Build) *Step.Options { unreachable; }

  /// The `std.Build.ExecutableOptions` struct in `std.Build`.
  pub const ExecutableOptions = struct {

    /// Field of `std.Build.ExecutableOptions` with type `[]const u8`.
    name: []const u8,

    /// Field of `std.Build.ExecutableOptions` with type `*Module`.
    root_module: *Module,

    /// Field of `std.Build.ExecutableOptions` with type `?std.SemanticVersion`. Defaults to `null`.
    version: ?std.SemanticVersion,

    /// Field of `std.Build.ExecutableOptions` with type `?std.builtin.LinkMode`. Defaults to `null`.
    linkage: ?std.builtin.LinkMode,

    /// Field of `std.Build.ExecutableOptions` with type `u64`. Defaults to `0`.
    max_rss: u64,

    /// Field of `std.Build.ExecutableOptions` with type `?bool`. Defaults to `null`.
    use_llvm: ?bool,

    /// Field of `std.Build.ExecutableOptions` with type `?bool`. Defaults to `null`.
    use_lld: ?bool,

    /// Field of `std.Build.ExecutableOptions` with type `?LazyPath`. Defaults to `null`.
    zig_lib_dir: ?LazyPath,

    /// Deprecated. This functionality will be moved to an external package:
    /// https://codeberg.org/ziglang/rc
    ///
    /// Embed a `.manifest` file in the compilation if the object format supports it.
    /// https://learn.microsoft.com/en-us/windows/win32/sbscs/manifest-files-reference
    /// Manifest files must have the extension `.manifest`.
    /// Can be set regardless of target. The `.manifest` file will be ignored
    /// if the target object format does not support embedded manifests.
    win32_manifest: ?LazyPath,
  };

  /// Call `std.Build.addExecutable(b: *Build, options: ExecutableOptions)`. The result type is `*Step.Compile`.
  pub fn addExecutable(b: *Build, options: ExecutableOptions) *Step.Compile { unreachable; }

  /// The `std.Build.ObjectOptions` struct in `std.Build`.
  pub const ObjectOptions = struct {

    /// Field of `std.Build.ObjectOptions` with type `[]const u8`.
    name: []const u8,

    /// Field of `std.Build.ObjectOptions` with type `*Module`.
    root_module: *Module,

    /// Field of `std.Build.ObjectOptions` with type `u64`. Defaults to `0`.
    max_rss: u64,

    /// Field of `std.Build.ObjectOptions` with type `?bool`. Defaults to `null`.
    use_llvm: ?bool,

    /// Field of `std.Build.ObjectOptions` with type `?bool`. Defaults to `null`.
    use_lld: ?bool,

    /// Field of `std.Build.ObjectOptions` with type `?LazyPath`. Defaults to `null`.
    zig_lib_dir: ?LazyPath,
  };

  /// Call `std.Build.addObject(b: *Build, options: ObjectOptions)`. The result type is `*Step.Compile`.
  pub fn addObject(b: *Build, options: ObjectOptions) *Step.Compile { unreachable; }

  /// The `std.Build.LibraryOptions` struct in `std.Build`.
  pub const LibraryOptions = struct {

    /// Field of `std.Build.LibraryOptions` with type `std.builtin.LinkMode`. Defaults to `.static`.
    linkage: std.builtin.LinkMode,

    /// Field of `std.Build.LibraryOptions` with type `[]const u8`.
    name: []const u8,

    /// Field of `std.Build.LibraryOptions` with type `*Module`.
    root_module: *Module,

    /// Field of `std.Build.LibraryOptions` with type `?std.SemanticVersion`. Defaults to `null`.
    version: ?std.SemanticVersion,

    /// Field of `std.Build.LibraryOptions` with type `u64`. Defaults to `0`.
    max_rss: u64,

    /// Field of `std.Build.LibraryOptions` with type `?bool`. Defaults to `null`.
    use_llvm: ?bool,

    /// Field of `std.Build.LibraryOptions` with type `?bool`. Defaults to `null`.
    use_lld: ?bool,

    /// Field of `std.Build.LibraryOptions` with type `?LazyPath`. Defaults to `null`.
    zig_lib_dir: ?LazyPath,

    /// Deprecated. This functionality will be moved to an external package:
    /// https://codeberg.org/ziglang/rc
    ///
    /// Embed a `.manifest` file in the compilation if the object format supports it.
    /// https://learn.microsoft.com/en-us/windows/win32/sbscs/manifest-files-reference
    /// Manifest files must have the extension `.manifest`.
    /// Can be set regardless of target. The `.manifest` file will be ignored
    /// if the target object format does not support embedded manifests.
    win32_manifest: ?LazyPath,

    /// Win32 module definition file (.def).
    win32_module_definition: ?LazyPath,
  };

  /// Call `std.Build.addLibrary(b: *Build, options: LibraryOptions)`. The result type is `*Step.Compile`.
  pub fn addLibrary(b: *Build, options: LibraryOptions) *Step.Compile { unreachable; }

  /// The `std.Build.TestOptions` struct in `std.Build`.
  pub const TestOptions = struct {

    /// Field of `std.Build.TestOptions` with type `[]const u8`. Defaults to `"test"`.
    name: []const u8,

    /// Field of `std.Build.TestOptions` with type `*Module`.
    root_module: *Module,

    /// Field of `std.Build.TestOptions` with type `u64`. Defaults to `0`.
    max_rss: u64,

    /// Field of `std.Build.TestOptions` with type `[]const []const u8`. Defaults to `&.{}`.
    filters: []const []const u8,

    /// Field of `std.Build.TestOptions` with type `?Step.Compile.TestRunner`. Defaults to `null`.
    test_runner: ?Step.Compile.TestRunner,

    /// Field of `std.Build.TestOptions` with type `?bool`. Defaults to `null`.
    use_llvm: ?bool,

    /// Field of `std.Build.TestOptions` with type `?bool`. Defaults to `null`.
    use_lld: ?bool,

    /// Field of `std.Build.TestOptions` with type `?LazyPath`. Defaults to `null`.
    zig_lib_dir: ?LazyPath,

    /// Emits an object file instead of a test binary.
    /// The object must be linked separately.
    /// Usually used in conjunction with a custom `test_runner`.
    emit_object: bool,
  };

  /// Creates an executable containing unit tests.
  ///
  /// Equivalent to running the command `zig test --test-no-exec ...`.
  ///
  /// **This step does not run the unit tests**. Typically, the result of this
  /// function will be passed to `addRunArtifact`, creating a `Step.Run`. These
  /// two steps are separated because they are independently configured and
  /// cached.
  pub fn addTest(b: *Build, options: TestOptions) *Step.Compile { unreachable; }

  /// The `std.Build.AssemblyOptions` struct in `std.Build`.
  pub const AssemblyOptions = struct {

    /// Field of `std.Build.AssemblyOptions` with type `[]const u8`.
    name: []const u8,

    /// Field of `std.Build.AssemblyOptions` with type `LazyPath`.
    source_file: LazyPath,

    /// To choose the same computer as the one building the package, pass the
    /// `host` field of the package's `Build` instance.
    target: ResolvedTarget,

    /// Field of `std.Build.AssemblyOptions` with type `std.builtin.Optimize`.
    optimize: std.builtin.Optimize,

    /// Field of `std.Build.AssemblyOptions` with type `u64`. Defaults to `0`.
    max_rss: u64,

    /// Field of `std.Build.AssemblyOptions` with type `?LazyPath`. Defaults to `null`.
    zig_lib_dir: ?LazyPath,
  };

  /// This function creates a module and adds it to the package's module set, making
  /// it available to other packages which depend on this one.
  /// `createModule` can be used instead to create a private module.
  pub fn addModule(b: *Build, name: []const u8, options: Module.CreateOptions) *Module { unreachable; }

  /// This function creates a private module, to be used by the current package,
  /// but not exposed to other packages depending on this one.
  /// `addModule` can be used instead to create a public module.
  pub fn createModule(b: *Build, options: Module.CreateOptions) *Module { unreachable; }

  /// Creates a step that executes a process on the host system.
  ///
  /// `argv` is one or more command line arguments passed to the executed
  /// process. The first element is the name of the executable to run. More
  /// command line arguments can be added with methods of `Step.Run`, such as:
  /// * `Step.Run.addArgs`
  /// * `Step.Run.addArtifactArg`
  /// * `Step.Run.addFileArg`
  /// * `Step.Run.addOutputFileArg`
  ///
  /// This function introduces a system dependency, compromising reproducibility
  /// and making it more difficult to set up one's computer in order to build the
  /// project from source.
  ///
  /// See also:
  /// * `addRunArtifact`
  /// * `addRunFile`
  pub fn addSystemCommand(b: *Build, argv: []const []const u8) *Step.Run { unreachable; }

  /// Creates a `Step.Run` with an executable built with `addExecutable`.
  /// Add command line arguments with methods of `Step.Run`.
  ///
  /// It doesn't have to target the host. In some cases cross-compiled binaries
  /// can even be executed.
  ///
  /// This is declarative; it constructs a build step that may or may not be run
  /// depending on the options provided by the user to the build command.
  ///
  /// See also:
  /// * `addSystemCommand`
  /// * `addRunFile`
  pub fn addRunArtifact(b: *Build, exe: *Step.Compile) *Step.Run { unreachable; }

  /// Creates a step that executes the provided file.
  ///
  /// Add more command line arguments via methods of `Step.Run`.
  ///
  /// See also:
  /// * `addSystemCommand`
  /// * `addRunArtifact`
  pub fn addRunFile(b: *Build, executable: LazyPath) *Step.Run { unreachable; }

  /// Using the `values` provided, produces a C header file, possibly based on a
  /// template input file (e.g. config.h.in).
  /// When an input template file is provided, this function will fail the build
  /// when an option not found in the input file is provided in `values`, and
  /// when an option found in the input file is missing from `values`.
  pub fn addConfigHeader(b: *Build, options: Step.ConfigHeader.Options, values: anytype) *Step.ConfigHeader { unreachable; }

  /// Deprecated, call `Graph.dupeString` instead.
  pub fn dupe(b: *Build, bytes: []const u8) []const u8 { unreachable; }

  /// Deprecated, call `Graph.dupeStrings` instead.
  pub fn dupeStrings(b: *Build, strings: []const []const u8) []const []const u8 { unreachable; }

  /// Deprecated, call `Graph.dupePath` instead.
  pub fn dupePath(b: *Build, bytes: []const u8) []const u8 { unreachable; }

  /// Call `std.Build.addWriteFile(b: *Build, file_path: []const u8, data: []const u8)`. The result type is `*Step.WriteFile`.
  pub fn addWriteFile(b: *Build, file_path: []const u8, data: []const u8) *Step.WriteFile { unreachable; }

  /// Call `std.Build.addNamedWriteFiles(b: *Build, name: []const u8)`. The result type is `*Step.WriteFile`.
  pub fn addNamedWriteFiles(b: *Build, name: []const u8) *Step.WriteFile { unreachable; }

  /// Call `std.Build.addNamedLazyPath(b: *Build, name: []const u8, lp: LazyPath)`. The result type is `void`.
  pub fn addNamedLazyPath(b: *Build, name: []const u8, lp: LazyPath) void { unreachable; }

  /// Creates a step for mutating files inside a temporary directory created lazily
  /// and automatically cleaned up upon successful build.
  ///
  /// The directory will be placed inside "tmp" rather than "o", and caching will
  /// be skipped. During the `make` phase, the step will always do all the file
  /// system operations, and on successful build completion, the dir will be
  /// deleted along with all other tmp directories. The directory is therefore
  /// eligible to be used for mutations by other steps.
  ///
  /// See also:
  /// * `addWriteFiles`
  /// * `addMutateFiles`
  pub fn addTempFiles(b: *Build) *Step.WriteFile { unreachable; }

  /// Creates a step for mutating temporary directories created with `addTempFiles`.
  ///
  /// Consider instead `addWriteFiles` which is for creating a cached directory
  /// of files to operate on.
  ///
  /// This should only be used with a `tmp_path` obtained via `addTempFiles` or
  /// `tmpPath`.
  pub fn addMutateFiles(b: *Build, tmp_path: LazyPath) *Step.WriteFile { unreachable; }

  /// Call `std.Build.addWriteFiles(b: *Build)`. The result type is `*Step.WriteFile`.
  pub fn addWriteFiles(b: *Build) *Step.WriteFile { unreachable; }

  /// Creates a step for writing data to paths relative to the build root,
  /// mutating the project's source files.
  ///
  /// This build step was designed not to be used during the normal build
  /// process, but rather as a utility run by a developer with intention to
  /// update source files, which will then be committed to version control.
  ///
  /// Example use cases:
  /// * precompiling assets which are tracked by version control
  /// * snapshot testing
  pub fn addUpdateSourceFiles(b: *Build) *Step.UpdateSourceFiles { unreachable; }

  /// Call `std.Build.addFail(b: *Build, error_msg: []const u8)`. The result type is `*Step.Fail`.
  pub fn addFail(b: *Build, error_msg: []const u8) *Step.Fail { unreachable; }

  /// Call `std.Build.addFmt(b: *Build, options: Step.Fmt.Options)`. The result type is `*Step.Fmt`.
  pub fn addFmt(b: *Build, options: Step.Fmt.Options) *Step.Fmt { unreachable; }

  /// Call `std.Build.addTranslateC(b: *Build, options: Step.TranslateC.Options)`. The result type is `*Step.TranslateC`.
  pub fn addTranslateC(b: *Build, options: Step.TranslateC.Options) *Step.TranslateC { unreachable; }

  /// Call `std.Build.getInstallStep(b: *Build)`. The result type is `*Step`.
  pub fn getInstallStep(b: *Build) *Step { unreachable; }

  /// Call `std.Build.getUninstallStep(b: *Build)`. The result type is `*Step`.
  pub fn getUninstallStep(b: *Build) *Step { unreachable; }

  /// Creates a configuration option to be passed to the build.zig script.
  /// When a user directly runs `zig build`, they can set these options with `-D` arguments.
  /// When a project depends on a Zig package as a dependency, it programmatically sets
  /// these options when calling the dependency's build.zig script as a function.
  /// `null` is returned when an option is left to default.
  pub fn option(b: *Build, comptime T: type, name_raw: []const u8, description_raw: []const u8) ?T { unreachable; }

  /// Creates a top-level build step, exposed to the CLI user and advertised in
  /// the "--help" menu.
  pub fn step(b: *Build, name: []const u8, description: []const u8) *Step { unreachable; }

  /// The `std.Build.StandardOptimizeOptionOptions` struct in `std.Build`.
  pub const StandardOptimizeOptionOptions = struct {

    /// Field of `std.Build.StandardOptimizeOptionOptions` with type `?std.builtin.Optimize`. Defaults to `null`.
    preferred_optimize_mode: ?std.builtin.Optimize,
  };

  /// Call `std.Build.standardOptimizeOption(b: *Build, options: StandardOptimizeOptionOptions)`. The result type is `std.builtin.Optimize`.
  pub fn standardOptimizeOption(b: *Build, options: StandardOptimizeOptionOptions) std.builtin.Optimize { unreachable; }

  /// The `std.Build.StandardTargetOptionsArgs` struct in `std.Build`.
  pub const StandardTargetOptionsArgs = struct {

    /// Field of `std.Build.StandardTargetOptionsArgs` with type `?[]const Target.Query`. Defaults to `null`.
    whitelist: ?[]const Target.Query,

    /// Field of `std.Build.StandardTargetOptionsArgs` with type `Target.Query`. Defaults to `.{}`.
    default_target: Target.Query,
  };

  /// Exposes standard `zig build` options for choosing a target and additionally
  /// resolves the target query.
  pub fn standardTargetOptions(b: *Build, args: StandardTargetOptionsArgs) ResolvedTarget { unreachable; }

  /// Obtain a target query from a string, reporting diagnostics to stderr if the
  /// parsing failed.
  /// Asserts that the `diagnostics` field of `options` is `null`. This use case
  /// is handled instead by calling `std.Target.Query.parse` directly.
  pub fn parseTargetQuery(options: std.Target.Query.ParseOptions) error{ParseFailed}!std.Target.Query { unreachable; }

  /// Exposes standard `zig build` options for choosing a target.
  pub fn standardTargetOptionsQueryOnly(b: *Build, args: StandardTargetOptionsArgs) Target.Query { unreachable; }

  /// Build system implementation detail.
  pub fn addUserInputOption(b: *Build, name: []const u8, value_raw: []const u8) error{OutOfMemory}!bool { unreachable; }

  /// Build system implementation detail.
  pub fn addUserInputFlag(b: *Build, name: []const u8) error{OutOfMemory}!bool { unreachable; }

  /// This creates the install step and adds it to the dependencies of the
  /// top-level install step, using all the default options.
  /// See `addInstallArtifact` for a more flexible function.
  pub fn installArtifact(b: *Build, artifact: *Step.Compile) void { unreachable; }

  /// This merely creates the step; it does not add it to the dependencies of the
  /// top-level install step.
  pub fn addInstallArtifact(b: *Build, artifact: *Step.Compile, options: Step.InstallArtifact.Options) *Step.InstallArtifact { unreachable; }

  /// `dest_rel_path` is relative to prefix path
  pub fn installFile(b: *Build, src_path: []const u8, dest_rel_path: []const u8) void { unreachable; }

  /// Call `std.Build.installDirectory(b: *Build, options: Step.InstallDir.Options)`. The result type is `void`.
  pub fn installDirectory(b: *Build, options: Step.InstallDir.Options) void { unreachable; }

  /// `dest_rel_path` is relative to bin path
  pub fn installBinFile(b: *Build, src_path: []const u8, dest_rel_path: []const u8) void { unreachable; }

  /// `dest_rel_path` is relative to lib path
  pub fn installLibFile(b: *Build, src_path: []const u8, dest_rel_path: []const u8) void { unreachable; }

  /// Call `std.Build.addObjCopy(b: *Build, source: LazyPath, options: Step.ObjCopy.Options)`. The result type is `*Step.ObjCopy`.
  pub fn addObjCopy(b: *Build, source: LazyPath, options: Step.ObjCopy.Options) *Step.ObjCopy { unreachable; }

  /// `dest_rel_path` is relative to install prefix path
  pub fn addInstallFile(b: *Build, source: LazyPath, dest_rel_path: []const u8) *Step.InstallFile { unreachable; }

  /// `dest_rel_path` is relative to bin path
  pub fn addInstallBinFile(b: *Build, source: LazyPath, dest_rel_path: []const u8) *Step.InstallFile { unreachable; }

  /// `dest_rel_path` is relative to lib path
  pub fn addInstallLibFile(b: *Build, source: LazyPath, dest_rel_path: []const u8) *Step.InstallFile { unreachable; }

  /// `dest_rel_path` is relative to header path
  pub fn addInstallHeaderFile(b: *Build, source: LazyPath, dest_rel_path: []const u8) *Step.InstallFile { unreachable; }

  /// Call `std.Build.addInstallFileWithDir(b: *Build, source: LazyPath, install_dir: InstallDir, dest_rel_path: []const u8)`. The result type is `*Step.InstallFile`.
  pub fn addInstallFileWithDir(b: *Build, source: LazyPath, install_dir: InstallDir, dest_rel_path: []const u8) *Step.InstallFile { unreachable; }

  /// Call `std.Build.addInstallDirectory(b: *Build, options: Step.InstallDir.Options)`. The result type is `*Step.InstallDir`.
  pub fn addInstallDirectory(b: *Build, options: Step.InstallDir.Options) *Step.InstallDir { unreachable; }

  /// Call `std.Build.addCheckFile(b: *Build, file_source: LazyPath, options: Step.CheckFile.Options)`. The result type is `*Step.CheckFile`.
  pub fn addCheckFile(b: *Build, file_source: LazyPath, options: Step.CheckFile.Options) *Step.CheckFile { unreachable; }

  /// References a file or directory relative to the source root.
  pub fn path(b: *Build, sub_path: []const u8) LazyPath { unreachable; }

  /// Creates a list of files and/or directories relative to the source root.
  pub fn pathList(b: *Build, sub_paths: []const []const u8) []const LazyPath { unreachable; }

  /// Call `std.Build.pathJoin(b: *Build, paths: []const []const u8)`. The result type is `[]u8`.
  pub fn pathJoin(b: *Build, paths: []const []const u8) []u8 { unreachable; }

  /// Call `std.Build.pathResolve(b: *Build, paths: []const []const u8)`. The result type is `[]u8`.
  pub fn pathResolve(b: *Build, paths: []const []const u8) []u8 { unreachable; }

  /// Call `std.Build.fmt(b: *Build, comptime format: []const u8, args: anytype)`. The result type is `[]u8`.
  pub fn fmt(b: *Build, comptime format: []const u8, args: anytype) []u8 { unreachable; }

  /// Creates an anonymous `Step` that searches for an executable on the host that
  /// has more than one possible name.
  ///
  /// Returns the `LazyPath` of the found executable. The search only takes place
  /// if the `LazyPath` will be used by a depending `Step`.
  ///
  /// This API is useful in the following cases:
  /// * The binary is not named the same across all systems (for example "python"
  ///   vs "python3").
  /// * The binary may be produced by building from source rather than being
  ///   globally installed and will therefore be possibly found in one of the
  ///   search prefix paths.
  ///
  /// Names are searched in order, observing search prefixes first and then PATH
  /// environment variable.
  ///
  /// Windows file name extensions are searched automatically, respecting the
  /// PATHEXT environment variable, so they need not be included in this list.
  /// However, even on Windows, the names will be checked without appending
  /// extensions first, so that can be used as a priority system.
  ///
  /// See also:
  /// * `findProgram`
  pub fn findProgramLazy(b: *Build, options: Step.FindProgram.Options) LazyPath { unreachable; }

  /// Use `std.Build.FindProgramOptions` from `std.Build`. Defined as `Step.FindProgram.Options`.
  pub const FindProgramOptions = Step.FindProgram.Options;

  /// Immediately (in the configure phase), searches for an executable on the host
  /// that has more than one possible name.
  ///
  /// Calling this function poisons the configuration cache, so it is only
  /// appropriate when the existence of the program or its output needs to be
  /// observed by configuration logic. For more information, see
  /// `Graph.CachePoison` documentation.
  ///
  /// Names are searched in order, observing search prefixes first and then PATH
  /// environment variable.
  ///
  /// Windows file name extensions are searched automatically, respecting the
  /// PATHEXT environment variable, so they need not be included in this list.
  /// However, even on Windows, the names will be checked without appending
  /// extensions first, so that can be used as a priority system.
  ///
  /// See also:
  /// * `findProgramLazy`
  pub fn findProgram(b: *Build, options: FindProgramOptions) ?[]const u8 { unreachable; }

  /// Deprecated; use `runFallible`.
  pub fn runAllowFail(b: *Build, argv: []const []const u8, exit_code: *u8, stderr_behavior: process.SpawnOptions.StdIo) anyerror![]u8 { unreachable; }

  /// The `std.Build.RunOptions` struct in `std.Build`.
  pub const RunOptions = struct {

    /// Field of `std.Build.RunOptions` with type `process.SpawnOptions.StdIo`. Defaults to `.inherit`.
    stderr_behavior: process.SpawnOptions.StdIo,

    /// Fail the configuration if stdout is larger than this.
    stdout_limit: Io.Limit,

    /// Set to change the current working directory when spawning the child
    /// process.
    cwd: process.Child.Cwd,

    /// Replaces the child environment when provided. The PATH value from here
    /// is not used to resolve `argv[0]`; that resolution always uses parent
    /// environment.
    environ_map: ?*const process.Environ.Map,

    /// Field of `std.Build.RunOptions` with type `process.ArgExpansion`. Defaults to `.no_expand`.
    expand_arg0: process.ArgExpansion,
  };

  /// The `std.Build.RunResult` union in `std.Build`.
  pub const RunResult = union {

    /// Thild process exited with code 0, writing this stdout.
    success,

    /// The child process could not be created.
    spawn_failed,

    /// The child process indicated failure.
    bad_exit_code,

    /// The child process terminated abnormally.
    crashed,
  };

  /// Executes the provided command immediately, allowing failure.
  ///
  /// If the program exits successfully, stdout is returned. Otherwise, returns
  /// an indication of failure.
  ///
  /// See also:
  /// * `run`.
  pub fn runFallible(b: *Build, argv: []const []const u8, options: RunOptions) RunResult { unreachable; }

  /// Executes the provided command immediately.
  ///
  /// If the program exits successfully, stdout is returned. Otherwise, fails the
  /// build with a helpful message.
  ///
  /// See also:
  /// * `runFallible`.
  pub fn run(b: *Build, argv: []const []const u8) []u8 { unreachable; }

  /// Adds additional paths, equivalent to the `--search-prefix` arguments
  /// provided by the user. Paths added with this function have lower precedence
  /// than the ones specified by the user on the command line.
  ///
  /// It is generally best practice to avoid calling this function, instead
  /// relying on the user to provide these paths via the standard build system
  /// interface. However, when integrating with other build systems, the user may
  /// have already provided the information to the other build system, and thus
  /// it is desirable to use that same information without requiring the user to
  /// provide it again.
  pub fn addSearchPrefix(b: *Build, search_prefix: []const u8) void { unreachable; }

  /// Call `std.Build.isRoot(b: *const Build)`. The result type is `bool`.
  pub fn isRoot(b: *const Build) bool { unreachable; }

  /// The `std.Build.Dependency` struct in `std.Build`.
  pub const Dependency = struct {

    /// Field of `std.Build.Dependency` with type `*Build`.
    builder: *Build,

    /// Call `std.Build.Dependency.artifact(d: *Dependency, name: []const u8)`. The result type is `*Step.Compile`.
    pub fn artifact(d: *Dependency, name: []const u8) *Step.Compile { unreachable; }

    /// Call `std.Build.Dependency.module(d: *Dependency, name: []const u8)`. The result type is `*Module`.
    pub fn module(d: *Dependency, name: []const u8) *Module { unreachable; }

    /// Call `std.Build.Dependency.namedWriteFiles(d: *Dependency, name: []const u8)`. The result type is `*Step.WriteFile`.
    pub fn namedWriteFiles(d: *Dependency, name: []const u8) *Step.WriteFile { unreachable; }

    /// Call `std.Build.Dependency.namedLazyPath(d: *Dependency, name: []const u8)`. The result type is `LazyPath`.
    pub fn namedLazyPath(d: *Dependency, name: []const u8) LazyPath { unreachable; }

    /// Call `std.Build.Dependency.path(d: *Dependency, sub_path: []const u8)`. The result type is `LazyPath`.
    pub fn path(d: *Dependency, sub_path: []const u8) LazyPath { unreachable; }
  };

  /// Deprecated in favor of `dependencyLazy`.
  pub fn lazyDependency(b: *Build, name: []const u8, args: anytype) ?*Dependency { unreachable; }

  /// Declares that the current configuration does in fact require a potentially
  /// lazy dependency.
  ///
  /// If the dependency is already fetched, it is returned. However if the
  /// dependency is not yet fetched, then when the build script is finished
  /// running, the toolchain will not proceed to the make phase. Instead, the
  /// parent process will additionally fetch all the lazy dependencies that were
  /// actually required by running the build script, recompile the build script,
  /// and then run it again. In other words, if this function returns
  /// `error.LazyDependencyNeeded` it means that the only purpose of completing
  /// the configure phase is to find out all the other lazy dependencies that are
  /// also required. In this case, one must propagate the error all the way up
  /// and return it from the main build function.
  ///
  /// For non-lazy dependencies, this always succeeds.
  pub fn dependencyLazy(b: *Build, name: []const u8, args: anytype) error{LazyDependencyNeeded}!*Dependency { unreachable; }

  /// The `std.Build.PackageEntry` struct in `std.Build`.
  pub const PackageEntry = struct {

    /// Field of `std.Build.PackageEntry` with type `[]const u8`.
    hash: []const u8,

    /// Field of `std.Build.PackageEntry` with type `bool`.
    available: bool,

    /// Field of `std.Build.PackageEntry` with type `[]const u8`.
    build_root: []const u8,

    /// Field of `std.Build.PackageEntry` with type `AvailableDeps`.
    deps: AvailableDeps,

    /// Field of `std.Build.PackageEntry` with type `?*const fn (*Build) void`.
    run_build: ?*const fn (*Build) void,
  };

  /// Build system implementation detail.
  pub const package_map: std.StaticStringMap(PackageEntry) = undefined;

  /// Declares that the current configuration does in fact require a potentially
  /// lazy dependency.
  ///
  /// If the dependency is already fetched, it is returned. Otherwise, exits the
  /// configuration phase with intent to fetch the lazy dependency and rerun the
  /// configuration script.
  ///
  /// If it is known to the caller at this point that additional lazy
  /// dependencies are also required, it would save time to call `dependencyLazy`
  /// instead, handling `error.LazyDependencyNeeded` in a way that marks multiple
  /// potentially lazy dependencies as required before eventually returning
  /// that error from the top level build function.
  pub fn dependency(b: *Build, name: []const u8, args: anytype) *Dependency { unreachable; }

  /// In a build.zig file, this function is to `@import` what `lazyDependency` is to `dependency`.
  /// If the dependency is lazy and has not yet been fetched, it instructs the parent process to fetch
  /// that dependency after the build script has finished running, then returns `null`.
  /// If the dependency is lazy but has already been fetched, or if it is eager, it returns
  /// the build.zig struct of that dependency, just like a regular `@import`.
  pub fn lazyImport(b: *Build, comptime asking_build_zig: type, comptime dep_name: []const u8) ?type { unreachable; }

  /// Build system implementation detail.
  pub fn dependencyFromBuildZig(b: *Build, comptime build_zig: type, args: anytype) *Dependency { unreachable; }

  /// Build system implementation detail.
  pub fn runPackageScript(b: *Build, comptime build_zig: anytype) void { unreachable; }

  /// A reference to an existing or future path.
  pub const LazyPath = union {

    /// Deprecated; call `Graph.cwdRelativePath` instead.
    cwd_relative,

    /// Path to the Zig executable being used to execute "zig build".
    pub const zig_exe: LazyPath = .{ .relative = .{ .base = .zig_exe } };

    /// Path to the "lib/" directory from the Zig installation being used to
    /// execute "zig build".
    pub const zig_lib: LazyPath = .{ .relative = .{ .base = .zig_lib } };

    /// Path to the project's local cache directory (usually called ".zig-cache").
    pub const cache_root: LazyPath = .{ .relative = .{ .base = .local_cache } };

    /// Returns a lazy path referring to the directory containing this path.
    ///
    /// The dirname is not allowed to escape the logical root for underlying
    /// path. For example, if the path is relative to the build root, the
    /// dirname is not allowed to traverse outside of the build root.
    /// Similarly, if the path is a generated file inside zig-cache, the
    /// dirname is not allowed to traverse outside of zig-cache.
    pub fn dirname(lazy_path: LazyPath) LazyPath { unreachable; }

    /// Call `std.Build.LazyPath.path(lazy_path: LazyPath, b: *Build, sub_path: []const u8)`. The result type is `LazyPath`.
    pub fn path(lazy_path: LazyPath, b: *Build, sub_path: []const u8) LazyPath { unreachable; }

    /// Call `std.Build.LazyPath.join(lazy_path: LazyPath, arena: Allocator, sub_path: []const u8)`. The result type is `Allocator.Error!LazyPath`.
    pub fn join(lazy_path: LazyPath, arena: Allocator, sub_path: []const u8) Allocator.Error!LazyPath { unreachable; }

    /// Deprecated, use `format` instead.
    pub fn getDisplayName(lazy_path: LazyPath) []const u8 { unreachable; }

    /// Call `std.Build.LazyPath.format(lp: LazyPath, w: *Io.Writer)`. The result type is `Io.Writer.Error!void`.
    pub fn format(lp: LazyPath, w: *Io.Writer) Io.Writer.Error!void { unreachable; }

    /// Adds dependencies this file source implies to the given step.
    pub fn addStepDependencies(lazy_path: LazyPath, other_step: *Step) void { unreachable; }

    /// Copies the internal strings.
    ///
    /// The `graph` parameter is only used for the global arena allocator.
    pub fn dupe(lazy_path: LazyPath, graph: *const Graph) LazyPath { unreachable; }

    /// Copies the slice of paths and all internal strings.
    ///
    /// The `graph` parameter is only used for the global arena allocator.
    pub fn dupeList(lazy_paths: []const LazyPath, graph: *const Graph) []const LazyPath { unreachable; }
  };

  /// The `std.Build.InstallDir` union in `std.Build`.
  pub const InstallDir = union {

    /// Use `.prefix` when a `std.Build.InstallDir` value is expected.
    prefix,

    /// Use `.lib` when a `std.Build.InstallDir` value is expected.
    lib,

    /// Use `.bin` when a `std.Build.InstallDir` value is expected.
    bin,

    /// Use `.header` when a `std.Build.InstallDir` value is expected.
    header,

    /// A path relative to the prefix
    custom,

    /// Duplicates the install directory including the path if set to custom.
    pub fn dupe(dir: InstallDir, graph: *const Graph) InstallDir { unreachable; }
  };

  /// Creates a path leading to a directory inside "tmp" subdirectory of local
  /// cache which is created on demand and cleaned up by the build runner upon
  /// success.
  pub fn tmpPath(b: *Build) LazyPath { unreachable; }

  /// A pair of target query and fully resolved target.
  /// This type is generally required by build system API that need to be given a
  /// target. The query is kept because the Zig toolchain needs to know which parts
  /// of the target are "native". This can apply to the CPU, the OS, or even the ABI.
  pub const ResolvedTarget = struct {

    /// Field of `std.Build.ResolvedTarget` with type `Target.Query`.
    query: Target.Query,

    /// Field of `std.Build.ResolvedTarget` with type `Target`.
    result: Target,
  };

  /// Converts a target query into a fully resolved target that can be passed to
  /// various parts of the API.
  pub fn resolveTargetQuery(b: *Build, query: Target.Query) ResolvedTarget { unreachable; }

  /// Call `std.Build.wantSharedLibSymLinks(target: Target)`. The result type is `bool`.
  pub fn wantSharedLibSymLinks(target: Target) bool { unreachable; }

  /// The `std.Build.SystemIntegrationOptionConfig` struct in `std.Build`.
  pub const SystemIntegrationOptionConfig = struct {

    /// If left as null, then the default will depend on system_package_mode.
    default: ?bool,
  };

  /// Call `std.Build.systemIntegrationOption(b: *Build, name: []const u8, config: SystemIntegrationOptionConfig)`. The result type is `bool`.
  pub fn systemIntegrationOption(b: *Build, name: []const u8, config: SystemIntegrationOptionConfig) bool { unreachable; }

  /// Indicates that the build.zig logic depends on a particular file's contents.
  ///
  /// If the file is created, deleted, or has its contents changed, the configure
  /// phase will be repeated. If the inode or mtime change, but the file contents
  /// remain the same, it will not cause the configure logic to be repeated.
  ///
  /// This is an alternative to `Graph.poisonCache` that avoids making every invocation
  /// of `zig build` into a cache miss.
  ///
  /// Only a subset of `LazyPath` are supported:
  /// - Relative to cwd
  /// - Relative to any package root
  /// - Relative to zig cache or zig installation
  ///
  /// If the file would be inside one of the search prefixes, then the dependency
  /// cannot be tracked; `Graph.poisonCache` must be used instead.
  pub fn dependOnFileContents(b: *Build, lazy_path: LazyPath) void { unreachable; }

  /// Indicates that the build.zig logic depends on a particular file's size,
  /// inode, mtime, and contents.
  ///
  /// If the file is created, deleted, has its contents changed, or the inode
  /// changes, or the mtime changes, the configure phase will be repeated.
  ///
  /// This is an alternative to `Graph.poisonCache` that avoids making every invocation
  /// of `zig build` into a cache miss.
  ///
  /// Only a subset of `LazyPath` are supported:
  /// - Relative to cwd
  /// - Relative to any package root
  /// - Relative to zig cache or zig installation
  ///
  /// If the file would be inside one of the search prefixes, then the dependency
  /// cannot be tracked; `Graph.poisonCache` must be used instead.
  pub fn dependOnFileMetadata(b: *Build, lazy_path: LazyPath) void { unreachable; }

  /// Indicates that the build.zig logic depends on a particular directory's entries.
  ///
  /// This is an alternative to `Graph.poisonCache` that avoids making every invocation
  /// of `zig build` into a cache miss.
  ///
  /// If any file is created, deleted, or renamed in this directory, leaving the
  /// directory in a different state than last configuration with respect to
  /// existence and naming of entries, the configure phase will be repeated.
  ///
  /// Only a subset of `LazyPath` are supported:
  /// - Relative to cwd
  /// - Relative to any package root
  /// - Relative to zig cache or zig installation
  ///
  /// If the directory would be inside one of the search prefixes, then the dependency
  /// cannot be tracked; `Graph.poisonCache` must be used instead.
  ///
  /// Not recursive.
  pub fn dependOnDirectoryContents(b: *Build, lazy_path: LazyPath) void { unreachable; }

  /// Indicates that the build.zig logic depends on a particular directory's last
  /// modification date.
  ///
  /// This is an alternative to `Graph.poisonCache` that avoids making every invocation
  /// of `zig build` into a cache miss.
  ///
  /// If any file is created, deleted, or renamed in this directory, the
  /// configure phase will be repeated.
  ///
  /// Only a subset of `LazyPath` are supported:
  /// - Relative to cwd
  /// - Relative to any package root
  /// - Relative to zig cache or zig installation
  ///
  /// If the directory would be inside one of the search prefixes, then the dependency
  /// cannot be tracked; `Graph.poisonCache` must be used instead.
  ///
  /// Not recursive.
  pub fn dependOnDirectoryMetadata(b: *Build, lazy_path: LazyPath) void { unreachable; }

  /// Build system implementation detail.
  pub fn serializeConfigurationExiting(b: *Build) noreturn { unreachable; }
};
