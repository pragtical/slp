const std = @import("std");

/// Contains all the same data as `Target`, additionally introducing the
/// concept of "the native target". The purpose of this abstraction is to
/// provide meaningful and unsurprising defaults. This struct does reference
/// any resources and it is copyable.
pub const Query = struct {

  /// The `std.Target.Query.CpuModel` union in `std.Target.Query`.
  pub const CpuModel = union {

    /// Always native
    native,

    /// Always baseline
    baseline,

    /// If CPU Architecture is native, then the CPU model will be native. Otherwise,
    /// it will be baseline.
    determined_by_arch_os,

    /// Use `.explicit` when a `std.Target.Query.CpuModel` value is expected.
    explicit,

    /// Call `std.Target.Query.CpuModel.eql(a: CpuModel, b: CpuModel)`. The result type is `bool`.
    pub fn eql(a: CpuModel, b: CpuModel) bool { unreachable; }
  };

  /// The `std.Target.Query.OsVersion` union in `std.Target.Query`.
  pub const OsVersion = union {

    /// Use `.none` when a `std.Target.Query.OsVersion` value is expected.
    none,

    /// Use `.semver` when a `std.Target.Query.OsVersion` value is expected.
    semver,

    /// Use `.windows` when a `std.Target.Query.OsVersion` value is expected.
    windows,

    /// Call `std.Target.Query.OsVersion.eql(a: OsVersion, b: OsVersion)`. The result type is `bool`.
    pub fn eql(a: OsVersion, b: OsVersion) bool { unreachable; }

    /// Call `std.Target.Query.OsVersion.eqlOpt(a: ?OsVersion, b: ?OsVersion)`. The result type is `bool`.
    pub fn eqlOpt(a: ?OsVersion, b: ?OsVersion) bool { unreachable; }
  };

  /// Use `std.Target.Query.SemanticVersion` from `std.Target.Query`. Defined as `std.SemanticVersion`.
  pub const SemanticVersion = std.SemanticVersion;

  /// Call `std.Target.Query.fromTarget(target: *const Target)`. The result type is `Query`.
  pub fn fromTarget(target: *const Target) Query { unreachable; }

  /// The `std.Target.Query.ParseOptions` struct in `std.Target.Query`.
  pub const ParseOptions = struct {

    /// This is sometimes called a "triple". It looks roughly like this:
    ///     riscv64-linux-musl
    /// The fields are, respectively:
    /// * CPU Architecture
    /// * Operating System (and optional version range)
    /// * C ABI (optional, with optional glibc version or Android API level)
    /// The string "native" can be used for CPU architecture as well as Operating System.
    /// If the CPU Architecture is specified as "native", then the Operating System and C ABI may be omitted.
    arch_os_abi: []const u8,

    /// Looks like "name+a+b-c-d+e", where "name" is a CPU Model name, "a", "b", and "e"
    /// are examples of CPU features to add to the set, and "c" and "d" are examples of CPU features
    /// to remove from the set.
    /// The following special strings are recognized for CPU Model name:
    /// * "baseline" - The "default" set of CPU features for cross-compiling. A conservative set
    ///                of features that is expected to be supported on most available hardware.
    /// * "native"   - The native CPU model is to be detected when compiling.
    /// If this field is not provided (`null`), then the value will depend on the
    /// parsed CPU Architecture. If native, then this will be "native". Otherwise, it will be "baseline".
    cpu_features: ?[]const u8,

    /// Field of `std.Target.Query.ParseOptions` with type `?[]const u8`. Defaults to `null`.
    object_format: ?[]const u8,

    /// Absolute path to dynamic linker, to override the default, which is either a natively
    /// detected path, or a standard path.
    dynamic_linker: ?[]const u8,

    /// If this is provided, the function will populate some information about parsing failures,
    /// so that user-friendly error messages can be delivered.
    diagnostics: ?*Diagnostics,

    /// The `std.Target.Query.ParseOptions.Diagnostics` struct in `std.Target.Query.ParseOptions`.
    pub const Diagnostics = struct {

      /// If the architecture was determined, this will be populated.
      arch: ?Target.Cpu.Arch,

      /// If the OS name was determined, this will be populated.
      os_name: ?[]const u8,

      /// If the OS tag was determined, this will be populated.
      os_tag: ?Target.Os.Tag,

      /// If the ABI was determined, this will be populated.
      abi: ?Target.Abi,

      /// If the CPU name was determined, this will be populated.
      cpu_name: ?[]const u8,

      /// If error.UnknownCpuFeature is returned, this will be populated.
      unknown_feature_name: ?[]const u8,

      /// If error.UnknownArchitecture is returned, this will be populated.
      unknown_architecture_name: ?[]const u8,
    };
  };

  /// Call `std.Target.Query.parse(args: ParseOptions)`. The result type is `!Query`.
  pub fn parse(args: ParseOptions) !Query { unreachable; }

  /// Similar to `parse` except instead of fully parsing, it only determines the CPU
  /// architecture and returns it if it can be determined, and returns `null` otherwise.
  /// This is intended to be used if the API user of Query needs to learn the
  /// target CPU architecture in order to fully populate `ParseOptions`.
  pub fn parseCpuArch(args: ParseOptions) ?Target.Cpu.Arch { unreachable; }

  /// Similar to `SemanticVersion.parse`, but with following changes:
  /// * Leading zeroes are allowed.
  /// * Supports only 2 or 3 version components (major, minor, [patch]). If 3-rd component is omitted, it will be 0.
  /// * Prerelease and build components are disallowed.
  pub fn parseVersion(ver: []const u8) error{ InvalidVersion, Overflow }!SemanticVersion { unreachable; }

  /// Call `std.Target.Query.isNativeCpu(self: Query)`. The result type is `bool`.
  pub fn isNativeCpu(self: Query) bool { unreachable; }

  /// Call `std.Target.Query.isNativeOs(self: Query)`. The result type is `bool`.
  pub fn isNativeOs(self: Query) bool { unreachable; }

  /// Call `std.Target.Query.isNativeAbi(self: Query)`. The result type is `bool`.
  pub fn isNativeAbi(self: Query) bool { unreachable; }

  /// Call `std.Target.Query.isNativeTriple(self: Query)`. The result type is `bool`.
  pub fn isNativeTriple(self: Query) bool { unreachable; }

  /// Call `std.Target.Query.isNative(self: Query)`. The result type is `bool`.
  pub fn isNative(self: Query) bool { unreachable; }

  /// Call `std.Target.Query.canDetectLibC(self: Query)`. The result type is `bool`.
  pub fn canDetectLibC(self: Query) bool { unreachable; }

  /// Call `std.Target.Query.zigTriple(self: Query, gpa: Allocator)`. The result type is `Allocator.Error![]u8`.
  pub fn zigTriple(self: Query, gpa: Allocator) Allocator.Error![]u8 { unreachable; }

  /// Renders the query into a textual representation that can be parsed via the
  /// `-mcpu` flag passed to the Zig compiler.
  /// Appends the result to `buffer`.
  pub fn serializeCpu(q: Query, buffer: *std.array_list.Managed(u8)) Allocator.Error!void { unreachable; }

  /// Call `std.Target.Query.serializeCpuAlloc(q: Query, ally: Allocator)`. The result type is `Allocator.Error![]u8`.
  pub fn serializeCpuAlloc(q: Query, ally: Allocator) Allocator.Error![]u8 { unreachable; }

  /// Deprecated; use `zigTriple` instead. Will be removed in 0.18.0.
  pub fn allocDescription(self: Query, allocator: Allocator) ![]u8 { unreachable; }

  /// Deprecated; set `glibc_version` directly. Will be removed in 0.18.0.
  pub fn setGnuLibCVersion(self: *Query, major: u32, minor: u32, patch: u32) void { unreachable; }

  /// Call `std.Target.Query.eql(a: Query, b: Query)`. The result type is `bool`.
  pub fn eql(a: Query, b: Query) bool { unreachable; }
};
