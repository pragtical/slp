const std = @import("std");

/// Access `std.Build.Step.Compile` after `const std = @import("std");`.
pub const Compile = struct {

  /// Use `std.Build.Step.Compile.base_tag` from `std.Build.Step.Compile`. Defined as `.compile`.
  pub const base_tag: Step.Tag = .compile;

  /// The `std.Build.Step.Compile.ExpectedCompileErrors` union in `std.Build.Step.Compile`.
  pub const ExpectedCompileErrors = union {

    /// Use `.contains` when a `std.Build.Step.Compile.ExpectedCompileErrors` value is expected.
    contains,

    /// Use `.exact` when a `std.Build.Step.Compile.ExpectedCompileErrors` value is expected.
    exact,

    /// Use `.starts_with` when a `std.Build.Step.Compile.ExpectedCompileErrors` value is expected.
    starts_with,

    /// Use `.stderr_contains` when a `std.Build.Step.Compile.ExpectedCompileErrors` value is expected.
    stderr_contains,
  };

  /// The `std.Build.Step.Compile.Entry` union in `std.Build.Step.Compile`.
  pub const Entry = union {

    /// Let the compiler decide whether to make an entry point and what to name
    /// it.
    default,

    /// The executable will have no entry point.
    disabled,

    /// The executable will have an entry point with the default symbol name.
    enabled,

    /// The executable will have an entry point with the specified symbol name.
    symbol_name,
  };

  /// The `std.Build.Step.Compile.Options` struct in `std.Build.Step.Compile`.
  pub const Options = struct {

    /// Field of `std.Build.Step.Compile.Options` with type `[]const u8`.
    name: []const u8,

    /// Field of `std.Build.Step.Compile.Options` with type `*Module`.
    root_module: *Module,

    /// Field of `std.Build.Step.Compile.Options` with type `Kind`.
    kind: Kind,

    /// Field of `std.Build.Step.Compile.Options` with type `?std.builtin.LinkMode`. Defaults to `null`.
    linkage: ?std.builtin.LinkMode,

    /// Field of `std.Build.Step.Compile.Options` with type `?std.SemanticVersion`. Defaults to `null`.
    version: ?std.SemanticVersion,

    /// Field of `std.Build.Step.Compile.Options` with type `u64`. Defaults to `0`.
    max_rss: u64,

    /// Field of `std.Build.Step.Compile.Options` with type `[]const []const u8`. Defaults to `&.{}`.
    filters: []const []const u8,

    /// Field of `std.Build.Step.Compile.Options` with type `?TestRunner`. Defaults to `null`.
    test_runner: ?TestRunner,

    /// Field of `std.Build.Step.Compile.Options` with type `?bool`. Defaults to `null`.
    use_llvm: ?bool,

    /// Field of `std.Build.Step.Compile.Options` with type `?bool`. Defaults to `null`.
    use_lld: ?bool,

    /// Field of `std.Build.Step.Compile.Options` with type `?LazyPath`. Defaults to `null`.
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

    /// Win32 module definition file.
    win32_module_definition: ?LazyPath,

    /// (Darwin) Path to entitlements file
    entitlements: ?LazyPath,
  };

  /// Use `std.Build.Step.Compile.Kind` from `std.Build.Step.Compile`. Defined as `Configuration.Step.Compile.Kind`.
  pub const Kind = Configuration.Step.Compile.Kind;

  /// The `std.Build.Step.Compile.HeaderInstallation` union in `std.Build.Step.Compile`.
  pub const HeaderInstallation = union {

    /// Use `.file` when a `std.Build.Step.Compile.HeaderInstallation` value is expected.
    file,

    /// Use `.directory` when a `std.Build.Step.Compile.HeaderInstallation` value is expected.
    directory,

    /// The `std.Build.Step.Compile.HeaderInstallation.File` struct in `std.Build.Step.Compile.HeaderInstallation`.
    pub const File = struct {

      /// Field of `std.Build.Step.Compile.HeaderInstallation.File` with type `LazyPath`.
      source: LazyPath,

      /// Field of `std.Build.Step.Compile.HeaderInstallation.File` with type `[]const u8`.
      dest_rel_path: []const u8,

      /// Call `std.Build.Step.Compile.HeaderInstallation.File.dupe(file: File, graph: *const std.Build.Graph)`. The result type is `File`.
      pub fn dupe(file: File, graph: *const std.Build.Graph) File { unreachable; }
    };

    /// The `std.Build.Step.Compile.HeaderInstallation.Directory` struct in `std.Build.Step.Compile.HeaderInstallation`.
    pub const Directory = struct {

      /// Field of `std.Build.Step.Compile.HeaderInstallation.Directory` with type `LazyPath`.
      source: LazyPath,

      /// Field of `std.Build.Step.Compile.HeaderInstallation.Directory` with type `[]const u8`.
      dest_rel_path: []const u8,

      /// Field of `std.Build.Step.Compile.HeaderInstallation.Directory` with type `Directory.Options`.
      options: Directory.Options,

      /// The `std.Build.Step.Compile.HeaderInstallation.Directory.Options` struct in `std.Build.Step.Compile.HeaderInstallation.Directory`.
      pub const Options = struct {

        /// File paths that end in any of these suffixes will be excluded from installation.
        exclude_extensions: []const []const u8,

        /// Only file paths that end in any of these suffixes will be included in installation.
        /// `null` means that all suffixes will be included.
        /// `exclude_extensions` takes precedence over `include_extensions`.
        include_extensions: ?[]const []const u8,

        /// Call `std.Build.Step.Compile.HeaderInstallation.Directory.Options.dupe(opts: Directory.Options, graph: *const std.Build.Graph)`. The result type is `Directory.Options`.
        pub fn dupe(opts: Directory.Options, graph: *const std.Build.Graph) Directory.Options { unreachable; }
      };

      /// Call `std.Build.Step.Compile.HeaderInstallation.Directory.dupe(dir: Directory, graph: *const std.Build.Graph)`. The result type is `Directory`.
      pub fn dupe(dir: Directory, graph: *const std.Build.Graph) Directory { unreachable; }
    };

    /// Call `std.Build.Step.Compile.HeaderInstallation.getSource(installation: HeaderInstallation)`. The result type is `LazyPath`.
    pub fn getSource(installation: HeaderInstallation) LazyPath { unreachable; }

    /// Call `std.Build.Step.Compile.HeaderInstallation.dupe(installation: HeaderInstallation, graph: *const std.Build.Graph)`. The result type is `HeaderInstallation`.
    pub fn dupe(installation: HeaderInstallation, graph: *const std.Build.Graph) HeaderInstallation { unreachable; }
  };

  /// The `std.Build.Step.Compile.TestRunner` struct in `std.Build.Step.Compile`.
  pub const TestRunner = struct {

    /// Field of `std.Build.Step.Compile.TestRunner` with type `LazyPath`.
    path: LazyPath,

    /// Test runners can either be "simple", running tests when spawned and terminating when the
    /// tests are complete, or they can use `std.zig.Server` over stdio to interact more closely
    /// with the build system.
    mode: enum { simple, server },
  };

  /// Call `std.Build.Step.Compile.create(owner: *std.Build, options: Options)`. The result type is `*Compile`.
  pub fn create(owner: *std.Build, options: Options) *Compile { unreachable; }

  /// Marks the specified header for installation alongside this artifact.
  /// When a module links with this artifact, all headers marked for installation are added to that
  /// module's include search path.
  pub fn installHeader(cs: *Compile, source: LazyPath, dest_rel_path: []const u8) void { unreachable; }

  /// Marks headers from the specified directory for installation alongside this artifact.
  /// When a module links with this artifact, all headers marked for installation are added to that
  /// module's include search path.
  pub fn installHeadersDirectory(cs: *Compile, source: LazyPath, dest_rel_path: []const u8, options: HeaderInstallation.Directory.Options) void { unreachable; }

  /// Marks the specified config header for installation alongside this artifact.
  /// When a module links with this artifact, all headers marked for installation are added to that
  /// module's include search path.
  pub fn installConfigHeader(cs: *Compile, config_header: *Step.ConfigHeader) void { unreachable; }

  /// Forwards all headers marked for installation from `lib` to this artifact.
  /// When a module links with this artifact, all headers marked for installation are added to that
  /// module's include search path.
  pub fn installLibraryHeaders(cs: *Compile, lib: *Compile) void { unreachable; }

  /// Call `std.Build.Step.Compile.getEmittedIncludeTree(cs: *Compile)`. The result type is `LazyPath`.
  pub fn getEmittedIncludeTree(cs: *Compile) LazyPath { unreachable; }

  /// Call `std.Build.Step.Compile.addObjCopy(cs: *Compile, options: Step.ObjCopy.Options)`. The result type is `*Step.ObjCopy`.
  pub fn addObjCopy(cs: *Compile, options: Step.ObjCopy.Options) *Step.ObjCopy { unreachable; }

  /// Call `std.Build.Step.Compile.setLinkerScript(compile: *Compile, source: LazyPath)`. The result type is `void`.
  pub fn setLinkerScript(compile: *Compile, source: LazyPath) void { unreachable; }

  /// Call `std.Build.Step.Compile.setVersionScript(compile: *Compile, source: LazyPath)`. The result type is `void`.
  pub fn setVersionScript(compile: *Compile, source: LazyPath) void { unreachable; }

  /// Call `std.Build.Step.Compile.forceUndefinedSymbol(compile: *Compile, symbol_name: []const u8)`. The result type is `void`.
  pub fn forceUndefinedSymbol(compile: *Compile, symbol_name: []const u8) void { unreachable; }

  /// Returns whether the library, executable, or object depends on a particular system library.
  /// Includes transitive dependencies.
  pub fn dependsOnSystemLibrary(compile: *Compile, name: []const u8) bool { unreachable; }

  /// Call `std.Build.Step.Compile.isDynamicLibrary(compile: *const Compile)`. The result type is `bool`.
  pub fn isDynamicLibrary(compile: *const Compile) bool { unreachable; }

  /// Call `std.Build.Step.Compile.isStaticLibrary(compile: *const Compile)`. The result type is `bool`.
  pub fn isStaticLibrary(compile: *const Compile) bool { unreachable; }

  /// Call `std.Build.Step.Compile.isDll(compile: *Compile)`. The result type is `bool`.
  pub fn isDll(compile: *Compile) bool { unreachable; }

  /// Call `std.Build.Step.Compile.producesPdbFile(compile: *Compile)`. The result type is `bool`.
  pub fn producesPdbFile(compile: *Compile) bool { unreachable; }

  /// Call `std.Build.Step.Compile.producesCompilerRtDynLib(compile: *Compile)`. The result type is `bool`.
  pub fn producesCompilerRtDynLib(compile: *Compile) bool { unreachable; }

  /// Call `std.Build.Step.Compile.producesImplib(compile: *Compile)`. The result type is `bool`.
  pub fn producesImplib(compile: *Compile) bool { unreachable; }

  /// Call `std.Build.Step.Compile.setVerboseLink(compile: *Compile, value: bool)`. The result type is `void`.
  pub fn setVerboseLink(compile: *Compile, value: bool) void { unreachable; }

  /// Call `std.Build.Step.Compile.setVerboseCC(compile: *Compile, value: bool)`. The result type is `void`.
  pub fn setVerboseCC(compile: *Compile, value: bool) void { unreachable; }

  /// Call `std.Build.Step.Compile.setLibCFile(compile: *Compile, libc_file: ?LazyPath)`. The result type is `void`.
  pub fn setLibCFile(compile: *Compile, libc_file: ?LazyPath) void { unreachable; }

  /// Returns the path to the directory that contains the emitted binary file.
  pub fn getEmittedBinDirectory(compile: *Compile) LazyPath { unreachable; }

  /// Returns the path to the generated executable, library or object file.
  /// To run an executable built with zig build, use `run`, or create an install step and invoke it.
  pub fn getEmittedBin(compile: *Compile) LazyPath { unreachable; }

  /// Returns the path to the generated import library.
  /// This function can only be called for libraries.
  pub fn getEmittedImplib(compile: *Compile) LazyPath { unreachable; }

  /// Returns the path to the generated header file.
  /// This function can only be called for libraries or objects.
  pub fn getEmittedH(compile: *Compile) LazyPath { unreachable; }

  /// Returns the generated PDB file.
  /// If the compilation does not produce a PDB file, this causes a FileNotFound error
  /// at build time.
  pub fn getEmittedPdb(compile: *Compile) LazyPath { unreachable; }

  /// Returns the path to the generated documentation directory.
  pub fn getEmittedDocs(compile: *Compile) LazyPath { unreachable; }

  /// Returns the path to the generated assembly code.
  pub fn getEmittedAsm(compile: *Compile) LazyPath { unreachable; }

  /// Returns the path to the generated LLVM IR.
  pub fn getEmittedLlvmIr(compile: *Compile) LazyPath { unreachable; }

  /// Returns the path to the generated LLVM BC.
  pub fn getEmittedLlvmBc(compile: *Compile) LazyPath { unreachable; }

  /// Call `std.Build.Step.Compile.rootModuleTarget(c: *Compile)`. The result type is `std.Target`.
  pub fn rootModuleTarget(c: *Compile) std.Target { unreachable; }

  /// Return the full set of `Step.Compile` which `start` depends on, recursively. `start` itself is
  /// always returned as the first element. If `chase_dynamic` is `false`, then dynamic libraries are
  /// not included, and their dependencies are not considered; if `chase_dynamic` is `true`, dynamic
  /// libraries are treated the same as other linked `Compile`s.
  pub fn getCompileDependencies(start: *Compile, chase_dynamic: bool) []const *Compile { unreachable; }
};
