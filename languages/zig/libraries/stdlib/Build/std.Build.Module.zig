const std = @import("std");

/// Access `std.Build.Module` after `const std = @import("std");`.
pub const Module = struct {

  /// The `std.Build.Module.RPath` union in `std.Build.Module`.
  pub const RPath = union {

    /// Use `.lazy_path` when a `std.Build.Module.RPath` value is expected.
    lazy_path,

    /// Use `.special` when a `std.Build.Module.RPath` value is expected.
    special,
  };

  /// The `std.Build.Module.LinkObject` union in `std.Build.Module`.
  pub const LinkObject = union {

    /// Use `.static_path` when a `std.Build.Module.LinkObject` value is expected.
    static_path,

    /// Use `.other_step` when a `std.Build.Module.LinkObject` value is expected.
    other_step,

    /// Use `.system_lib` when a `std.Build.Module.LinkObject` value is expected.
    system_lib,

    /// Use `.assembly_file` when a `std.Build.Module.LinkObject` value is expected.
    assembly_file,

    /// Use `.c_source_file` when a `std.Build.Module.LinkObject` value is expected.
    c_source_file,

    /// Use `.c_source_files` when a `std.Build.Module.LinkObject` value is expected.
    c_source_files,

    /// Deprecated. This functionality will be moved to an external package:
    /// https://codeberg.org/ziglang/rc
    win32_resource_file,
  };

  /// The `std.Build.Module.SystemLib` struct in `std.Build.Module`.
  pub const SystemLib = struct {

    /// Field of `std.Build.Module.SystemLib` with type `[]const u8`.
    name: []const u8,

    /// Field of `std.Build.Module.SystemLib` with type `bool`.
    needed: bool,

    /// Field of `std.Build.Module.SystemLib` with type `bool`.
    weak: bool,

    /// Field of `std.Build.Module.SystemLib` with type `UsePkgConfig`.
    use_pkg_config: UsePkgConfig,

    /// Field of `std.Build.Module.SystemLib` with type `std.builtin.LinkMode`.
    preferred_link_mode: std.builtin.LinkMode,

    /// Field of `std.Build.Module.SystemLib` with type `SystemLib.SearchStrategy`.
    search_strategy: SystemLib.SearchStrategy,

    /// Use `std.Build.Module.SystemLib.UsePkgConfig` from `std.Build.Module.SystemLib`. Defined as `std.Build.Configuration.SystemLib.UsePkgConfig`.
    pub const UsePkgConfig = std.Build.Configuration.SystemLib.UsePkgConfig;

    /// Use `std.Build.Module.SystemLib.SearchStrategy` from `std.Build.Module.SystemLib`. Defined as `std.Build.Configuration.SystemLib.SearchStrategy`.
    pub const SearchStrategy = std.Build.Configuration.SystemLib.SearchStrategy;
  };

  /// The `std.Build.Module.CSourceLanguage` enum in `std.Build.Module`.
  pub const CSourceLanguage = enum {

    /// Use `.c` when a `std.Build.Module.CSourceLanguage` value is expected.
    c,

    /// Use `.cpp` when a `std.Build.Module.CSourceLanguage` value is expected.
    cpp,

    /// Use `.objective_c` when a `std.Build.Module.CSourceLanguage` value is expected.
    objective_c,

    /// Use `.objective_cpp` when a `std.Build.Module.CSourceLanguage` value is expected.
    objective_cpp,

    /// Standard assembly
    assembly,

    /// Assembly with the C preprocessor
    assembly_with_preprocessor,

    /// The value passed to "-x" CLI flag of Clang.
    pub fn clangIdentifier(self: CSourceLanguage) [:0]const u8 { unreachable; }
  };

  /// The `std.Build.Module.CSourceFiles` struct in `std.Build.Module`.
  pub const CSourceFiles = struct {

    /// Field of `std.Build.Module.CSourceFiles` with type `LazyPath`.
    root: LazyPath,

    /// `files` is relative to `root`, which is
    /// the build root by default
    files: []const []const u8,

    /// Field of `std.Build.Module.CSourceFiles` with type `[]const []const u8`.
    flags: []const []const u8,

    /// By default, determines language of each file individually based on its file extension
    language: ?CSourceLanguage,
  };

  /// The `std.Build.Module.CSourceFile` struct in `std.Build.Module`.
  pub const CSourceFile = struct {

    /// Field of `std.Build.Module.CSourceFile` with type `LazyPath`.
    file: LazyPath,

    /// Field of `std.Build.Module.CSourceFile` with type `[]const []const u8`. Defaults to `&.{}`.
    flags: []const []const u8,

    /// By default, determines language of each file individually based on its file extension
    language: ?CSourceLanguage,

    /// Call `std.Build.Module.CSourceFile.dupe(file: CSourceFile, graph: *const std.Build.Graph)`. The result type is `CSourceFile`.
    pub fn dupe(file: CSourceFile, graph: *const std.Build.Graph) CSourceFile { unreachable; }
  };

  /// Deprecated. This functionality will be moved to an external package:
  /// https://codeberg.org/ziglang/rc
  pub const RcSourceFile = struct {

    /// Field of `std.Build.Module.RcSourceFile` with type `LazyPath`.
    file: LazyPath,

    /// Any option that rc.exe accepts will work here, with the exception of:
    /// - `/fo`: The output filename is set by the build system
    /// - `/p`: Only running the preprocessor is not supported in this context
    /// - `/:no-preprocess` (non-standard option): Not supported in this context
    /// - Any MUI-related option
    /// https://learn.microsoft.com/en-us/windows/win32/menurc/using-rc-the-rc-command-line-
    ///
    /// Implicitly defined options:
    ///  /x (ignore the INCLUDE environment variable)
    ///  /D_DEBUG or /DNDEBUG depending on the optimization mode
    flags: []const []const u8,

    /// Include paths that may or may not exist yet and therefore need to be
    /// specified as a LazyPath. Each path will be appended to the flags
    /// as `/I <resolved path>`.
    include_paths: []const LazyPath,

    /// Call `std.Build.Module.RcSourceFile.dupe(file: RcSourceFile, graph: *const std.Build.Graph)`. The result type is `RcSourceFile`.
    pub fn dupe(file: RcSourceFile, graph: *const std.Build.Graph) RcSourceFile { unreachable; }
  };

  /// The `std.Build.Module.IncludeDir` union in `std.Build.Module`.
  pub const IncludeDir = union {

    /// Use `.path` when a `std.Build.Module.IncludeDir` value is expected.
    path,

    /// Use `.path_system` when a `std.Build.Module.IncludeDir` value is expected.
    path_system,

    /// Use `.path_after` when a `std.Build.Module.IncludeDir` value is expected.
    path_after,

    /// Use `.framework_path` when a `std.Build.Module.IncludeDir` value is expected.
    framework_path,

    /// Use `.framework_path_system` when a `std.Build.Module.IncludeDir` value is expected.
    framework_path_system,

    /// Use `.other_step` when a `std.Build.Module.IncludeDir` value is expected.
    other_step,

    /// Use `.config_header_step` when a `std.Build.Module.IncludeDir` value is expected.
    config_header_step,

    /// Use `.embed_path` when a `std.Build.Module.IncludeDir` value is expected.
    embed_path,
  };

  /// The `std.Build.Module.LinkFrameworkOptions` struct in `std.Build.Module`.
  pub const LinkFrameworkOptions = struct {

    /// Causes dynamic libraries to be linked regardless of whether they are
    /// actually depended on. When false, dynamic libraries with no referenced
    /// symbols will be omitted by the linker.
    needed: bool,

    /// Marks all referenced symbols from this library as weak, meaning that if
    /// a same-named symbol is provided by another compilation unit, instead of
    /// emitting a "duplicate symbol" error, the linker will resolve all
    /// references to the symbol with the strong version.
    ///
    /// When the linker encounters two weak symbols, the chosen one is
    /// determined by the order compilation units are provided to the linker,
    /// priority given to later ones.
    weak: bool,
  };

  /// Unspecified options here will be inherited from parent `Module` when
  /// inserted into an import table.
  pub const CreateOptions = struct {

    /// This could either be a generated file, in which case the module
    /// contains exactly one file, or it could be a path to the root source
    /// file of directory of files which constitute the module.
    /// If `null`, it means this module is made up of only `link_objects`.
    root_source_file: ?LazyPath,

    /// The table of other modules that this module can access via `@import`.
    /// Imports are allowed to be cyclical, so this table can be added to after
    /// the `Module` is created via `addImport`.
    imports: []const Import,

    /// Field of `std.Build.Module.CreateOptions` with type `?std.Build.ResolvedTarget`. Defaults to `null`.
    target: ?std.Build.ResolvedTarget,

    /// Field of `std.Build.Module.CreateOptions` with type `?std.builtin.Optimize`. Defaults to `null`.
    optimize: ?std.builtin.Optimize,

    /// `true` requires a compilation that includes this Module to link libc.
    /// `false` causes a build failure if a compilation that includes this Module would link libc.
    /// `null` neither requires nor prevents libc from being linked.
    link_libc: ?bool,

    /// `true` requires a compilation that includes this Module to link libc++.
    /// `false` causes a build failure if a compilation that includes this Module would link libc++.
    /// `null` neither requires nor prevents libc++ from being linked.
    link_libcpp: ?bool,

    /// Field of `std.Build.Module.CreateOptions` with type `?bool`. Defaults to `null`.
    single_threaded: ?bool,

    /// Field of `std.Build.Module.CreateOptions` with type `?bool`. Defaults to `null`.
    strip: ?bool,

    /// Field of `std.Build.Module.CreateOptions` with type `?std.builtin.UnwindTables`. Defaults to `null`.
    unwind_tables: ?std.builtin.UnwindTables,

    /// Field of `std.Build.Module.CreateOptions` with type `?std.dwarf.Format`. Defaults to `null`.
    dwarf_format: ?std.dwarf.Format,

    /// Field of `std.Build.Module.CreateOptions` with type `std.builtin.CodeModel`. Defaults to `.default`.
    code_model: std.builtin.CodeModel,

    /// Field of `std.Build.Module.CreateOptions` with type `?bool`. Defaults to `null`.
    stack_protector: ?bool,

    /// Field of `std.Build.Module.CreateOptions` with type `?bool`. Defaults to `null`.
    stack_check: ?bool,

    /// Field of `std.Build.Module.CreateOptions` with type `?std.zig.SanitizeC`. Defaults to `null`.
    sanitize_c: ?std.zig.SanitizeC,

    /// Field of `std.Build.Module.CreateOptions` with type `?bool`. Defaults to `null`.
    sanitize_thread: ?bool,

    /// Field of `std.Build.Module.CreateOptions` with type `?bool`. Defaults to `null`.
    fuzz: ?bool,

    /// Whether to emit machine code that integrates with Valgrind.
    valgrind: ?bool,

    /// Position Independent Code
    pic: ?bool,

    /// Field of `std.Build.Module.CreateOptions` with type `?bool`. Defaults to `null`.
    red_zone: ?bool,

    /// Whether to omit the stack frame pointer. Frees up a register and makes it
    /// more difficult to obtain stack traces. Has target-dependent effects.
    omit_frame_pointer: ?bool,

    /// Field of `std.Build.Module.CreateOptions` with type `?bool`. Defaults to `null`.
    error_tracing: ?bool,

    /// Field of `std.Build.Module.CreateOptions` with type `?bool`. Defaults to `null`.
    no_builtin: ?bool,

    /// Field of `std.Build.Module.CreateOptions` with type `u16`. Defaults to `0`.
    patchable_function_entry: u16,
  };

  /// The `std.Build.Module.Import` struct in `std.Build.Module`.
  pub const Import = struct {

    /// Field of `std.Build.Module.Import` with type `[]const u8`.
    name: []const u8,

    /// Field of `std.Build.Module.Import` with type `*Module`.
    module: *Module,
  };

  /// Call `std.Build.Module.init(m: *Module, owner: *std.Build, value: union(enum) { options: CreateOptions, existing: *const Module })`. The result type is `void`.
  pub fn init(m: *Module, owner: *std.Build, value: union(enum) { options: CreateOptions, existing: *const Module }) void { unreachable; }

  /// Call `std.Build.Module.create(owner: *std.Build, options: CreateOptions)`. The result type is `*Module`.
  pub fn create(owner: *std.Build, options: CreateOptions) *Module { unreachable; }

  /// Adds an existing module to be used with `@import`.
  pub fn addImport(m: *Module, name: []const u8, module: *Module) void { unreachable; }

  /// Creates a new module and adds it to be used with `@import`.
  pub fn addAnonymousImport(m: *Module, name: []const u8, options: CreateOptions) void { unreachable; }

  /// Converts a set of key-value pairs into a Zig source file, and then inserts it into
  /// the Module's import table with the specified name. This makes the options importable
  /// via `@import("module_name")`.
  pub fn addOptions(m: *Module, module_name: []const u8, options: *Step.Options) void { unreachable; }

  /// The `std.Build.Module.LinkSystemLibraryOptions` struct in `std.Build.Module`.
  pub const LinkSystemLibraryOptions = struct {

    /// Causes dynamic libraries to be linked regardless of whether they are
    /// actually depended on. When false, dynamic libraries with no referenced
    /// symbols will be omitted by the linker.
    needed: bool,

    /// Marks all referenced symbols from this library as weak, meaning that if
    /// a same-named symbol is provided by another compilation unit, instead of
    /// emitting a "duplicate symbol" error, the linker will resolve all
    /// references to the symbol with the strong version.
    ///
    /// When the linker encounters two weak symbols, the chosen one is
    /// determined by the order compilation units are provided to the linker,
    /// priority given to later ones.
    weak: bool,

    /// Field of `std.Build.Module.LinkSystemLibraryOptions` with type `SystemLib.UsePkgConfig`. Defaults to `.yes`.
    use_pkg_config: SystemLib.UsePkgConfig,

    /// Field of `std.Build.Module.LinkSystemLibraryOptions` with type `std.builtin.LinkMode`. Defaults to `.dynamic`.
    preferred_link_mode: std.builtin.LinkMode,

    /// Field of `std.Build.Module.LinkSystemLibraryOptions` with type `SystemLib.SearchStrategy`. Defaults to `.paths_first`.
    search_strategy: SystemLib.SearchStrategy,
  };

  /// Call `std.Build.Module.linkSystemLibrary(m: *Module, name: []const u8, options: LinkSystemLibraryOptions)`. The result type is `void`.
  pub fn linkSystemLibrary(m: *Module, name: []const u8, options: LinkSystemLibraryOptions) void { unreachable; }

  /// Call `std.Build.Module.linkFramework(m: *Module, name: []const u8, options: LinkFrameworkOptions)`. The result type is `void`.
  pub fn linkFramework(m: *Module, name: []const u8, options: LinkFrameworkOptions) void { unreachable; }

  /// The `std.Build.Module.AddCSourceFilesOptions` struct in `std.Build.Module`.
  pub const AddCSourceFilesOptions = struct {

    /// When provided, `files` are relative to `root` rather than the
    /// package that owns the `Compile` step.
    root: ?LazyPath,

    /// Field of `std.Build.Module.AddCSourceFilesOptions` with type `[]const []const u8`.
    files: []const []const u8,

    /// Field of `std.Build.Module.AddCSourceFilesOptions` with type `[]const []const u8`. Defaults to `&.{}`.
    flags: []const []const u8,

    /// By default, determines language of each file individually based on its file extension
    language: ?CSourceLanguage,
  };

  /// Handy when you have many non-Zig source files and want them all to have the same flags.
  pub fn addCSourceFiles(m: *Module, options: AddCSourceFilesOptions) void { unreachable; }

  /// Call `std.Build.Module.addCSourceFile(m: *Module, source: CSourceFile)`. The result type is `void`.
  pub fn addCSourceFile(m: *Module, source: CSourceFile) void { unreachable; }

  /// Deprecated. This functionality will be moved to an external package:
  /// https://codeberg.org/ziglang/rc
  ///
  /// Resource files must have the extension `.rc`.
  /// Can be called regardless of target. The .rc file will be ignored
  /// if the target object format does not support embedded resources.
  pub fn addWin32ResourceFile(m: *Module, source: RcSourceFile) void { unreachable; }

  /// Call `std.Build.Module.addAssemblyFile(m: *Module, source: LazyPath)`. The result type is `void`.
  pub fn addAssemblyFile(m: *Module, source: LazyPath) void { unreachable; }

  /// Call `std.Build.Module.addObjectFile(m: *Module, object: LazyPath)`. The result type is `void`.
  pub fn addObjectFile(m: *Module, object: LazyPath) void { unreachable; }

  /// Call `std.Build.Module.addObject(m: *Module, object: *Step.Compile)`. The result type is `void`.
  pub fn addObject(m: *Module, object: *Step.Compile) void { unreachable; }

  /// Call `std.Build.Module.linkLibrary(m: *Module, library: *Step.Compile)`. The result type is `void`.
  pub fn linkLibrary(m: *Module, library: *Step.Compile) void { unreachable; }

  /// Call `std.Build.Module.addAfterIncludePath(m: *Module, lazy_path: LazyPath)`. The result type is `void`.
  pub fn addAfterIncludePath(m: *Module, lazy_path: LazyPath) void { unreachable; }

  /// Call `std.Build.Module.addSystemIncludePath(m: *Module, lazy_path: LazyPath)`. The result type is `void`.
  pub fn addSystemIncludePath(m: *Module, lazy_path: LazyPath) void { unreachable; }

  /// Call `std.Build.Module.addIncludePath(m: *Module, lazy_path: LazyPath)`. The result type is `void`.
  pub fn addIncludePath(m: *Module, lazy_path: LazyPath) void { unreachable; }

  /// Call `std.Build.Module.addConfigHeader(m: *Module, config_header: *Step.ConfigHeader)`. The result type is `void`.
  pub fn addConfigHeader(m: *Module, config_header: *Step.ConfigHeader) void { unreachable; }

  /// Call `std.Build.Module.addSystemFrameworkPath(m: *Module, directory_path: LazyPath)`. The result type is `void`.
  pub fn addSystemFrameworkPath(m: *Module, directory_path: LazyPath) void { unreachable; }

  /// Call `std.Build.Module.addFrameworkPath(m: *Module, directory_path: LazyPath)`. The result type is `void`.
  pub fn addFrameworkPath(m: *Module, directory_path: LazyPath) void { unreachable; }

  /// Call `std.Build.Module.addEmbedPath(m: *Module, lazy_path: LazyPath)`. The result type is `void`.
  pub fn addEmbedPath(m: *Module, lazy_path: LazyPath) void { unreachable; }

  /// Call `std.Build.Module.addLibraryPath(m: *Module, directory_path: LazyPath)`. The result type is `void`.
  pub fn addLibraryPath(m: *Module, directory_path: LazyPath) void { unreachable; }

  /// Call `std.Build.Module.addRPath(m: *Module, directory_path: LazyPath)`. The result type is `void`.
  pub fn addRPath(m: *Module, directory_path: LazyPath) void { unreachable; }

  /// Call `std.Build.Module.addRPathSpecial(m: *Module, bytes: []const u8)`. The result type is `void`.
  pub fn addRPathSpecial(m: *Module, bytes: []const u8) void { unreachable; }

  /// Equvialent to the following C code, applied to all C source files owned by
  /// this `Module`:
  /// ```c
  /// #define name value
  /// ```
  /// `name` and `value` need not live longer than the function call.
  pub fn addCMacro(m: *Module, name: []const u8, value: []const u8) void { unreachable; }

  /// Elements of `modules` and `names` are matched one-to-one.
  pub const Graph = struct {

    /// Field of `std.Build.Module.Graph` with type `[]const *Module`.
    modules: []const *Module,

    /// Field of `std.Build.Module.Graph` with type `[]const []const u8`.
    names: []const []const u8,
  };

  /// Given that `root` is the root `Module` of a compilation, return all
  /// `Module` in the module graph, including `root` itself. `root` is guaranteed
  /// to be the first module in the returned slice.
  pub fn getGraph(root: *Module) Graph { unreachable; }
};
