const std = @import("std");

/// All the details about the machine that will be executing code.
/// Unlike `Query` which might leave some things as "default" or "host", this
/// data is fully resolved into a concrete set of OS versions, CPU features,
/// etc.
pub const Target = struct {

  /// The `std.Target.Os` struct in `std.Target`.
  pub const Os = struct {

    /// Field of `std.Target.Os` with type `Tag`.
    tag: Tag,

    /// Field of `std.Target.Os` with type `VersionRange`.
    version_range: VersionRange,

    /// The `std.Target.Os.Tag` enum in `std.Target.Os`.
    pub const Tag = enum {

      /// Use `.freestanding` when a `std.Target.Os.Tag` value is expected.
      freestanding,

      /// Use `.other` when a `std.Target.Os.Tag` value is expected.
      other,

      /// Use `.contiki` when a `std.Target.Os.Tag` value is expected.
      contiki,

      /// Use `.fuchsia` when a `std.Target.Os.Tag` value is expected.
      fuchsia,

      /// Use `.hermit` when a `std.Target.Os.Tag` value is expected.
      hermit,

      /// Use `.managarm` when a `std.Target.Os.Tag` value is expected.
      managarm,

      /// Use `.haiku` when a `std.Target.Os.Tag` value is expected.
      haiku,

      /// Use `.hurd` when a `std.Target.Os.Tag` value is expected.
      hurd,

      /// Use `.illumos` when a `std.Target.Os.Tag` value is expected.
      illumos,

      /// Use `.linux` when a `std.Target.Os.Tag` value is expected.
      linux,

      /// Use `.plan9` when a `std.Target.Os.Tag` value is expected.
      plan9,

      /// Use `.rtems` when a `std.Target.Os.Tag` value is expected.
      rtems,

      /// Use `.serenity` when a `std.Target.Os.Tag` value is expected.
      serenity,

      /// Use `.dragonfly` when a `std.Target.Os.Tag` value is expected.
      dragonfly,

      /// Use `.freebsd` when a `std.Target.Os.Tag` value is expected.
      freebsd,

      /// Use `.netbsd` when a `std.Target.Os.Tag` value is expected.
      netbsd,

      /// Use `.openbsd` when a `std.Target.Os.Tag` value is expected.
      openbsd,

      /// Use `.driverkit` when a `std.Target.Os.Tag` value is expected.
      driverkit,

      /// Use `.ios` when a `std.Target.Os.Tag` value is expected.
      ios,

      /// Use `.maccatalyst` when a `std.Target.Os.Tag` value is expected.
      maccatalyst,

      /// Use `.macos` when a `std.Target.Os.Tag` value is expected.
      macos,

      /// Use `.tvos` when a `std.Target.Os.Tag` value is expected.
      tvos,

      /// Use `.visionos` when a `std.Target.Os.Tag` value is expected.
      visionos,

      /// Use `.watchos` when a `std.Target.Os.Tag` value is expected.
      watchos,

      /// Use `.windows` when a `std.Target.Os.Tag` value is expected.
      windows,

      /// Use `.uefi` when a `std.Target.Os.Tag` value is expected.
      uefi,

      /// Use `.wiiu` when a `std.Target.Os.Tag` value is expected.
      wiiu,

      /// Use `.gba` when a `std.Target.Os.Tag` value is expected.
      gba,

      /// Use `.psx` when a `std.Target.Os.Tag` value is expected.
      psx,

      /// Use `.ps3` when a `std.Target.Os.Tag` value is expected.
      ps3,

      /// Use `.ps4` when a `std.Target.Os.Tag` value is expected.
      ps4,

      /// Use `.ps5` when a `std.Target.Os.Tag` value is expected.
      ps5,

      /// Use `.psp` when a `std.Target.Os.Tag` value is expected.
      psp,

      /// Use `.vita` when a `std.Target.Os.Tag` value is expected.
      vita,

      /// Use `.emscripten` when a `std.Target.Os.Tag` value is expected.
      emscripten,

      /// Use `.wasi` when a `std.Target.Os.Tag` value is expected.
      wasi,

      /// Use `.amdhsa` when a `std.Target.Os.Tag` value is expected.
      amdhsa,

      /// Use `.amdpal` when a `std.Target.Os.Tag` value is expected.
      amdpal,

      /// Use `.cuda` when a `std.Target.Os.Tag` value is expected.
      cuda,

      /// Use `.mesa3d` when a `std.Target.Os.Tag` value is expected.
      mesa3d,

      /// Use `.nvcl` when a `std.Target.Os.Tag` value is expected.
      nvcl,

      /// Use `.opencl` when a `std.Target.Os.Tag` value is expected.
      opencl,

      /// Use `.opengl` when a `std.Target.Os.Tag` value is expected.
      opengl,

      /// Use `.vulkan` when a `std.Target.Os.Tag` value is expected.
      vulkan,

      /// Use `.tios` when a `std.Target.Os.Tag` value is expected.
      tios,

      /// Use `.ashetos` when a `std.Target.Os.Tag` value is expected.
      ashetos,

      /// Call `std.Target.Os.Tag.isDarwin(tag: Tag)`. The result type is `bool`.
      pub fn isDarwin(tag: Tag) bool { unreachable; }

      /// Deprecated; to be removed in 0.18.0. Check for relevant tags instead.
      pub fn isBSD(tag: Tag) bool { unreachable; }

      /// Call `std.Target.Os.Tag.exeFileExt(tag: Tag, arch: Cpu.Arch)`. The result type is `[:0]const u8`.
      pub fn exeFileExt(tag: Tag, arch: Cpu.Arch) [:0]const u8 { unreachable; }

      /// Call `std.Target.Os.Tag.staticLibSuffix(tag: Tag, abi: Abi)`. The result type is `[:0]const u8`.
      pub fn staticLibSuffix(tag: Tag, abi: Abi) [:0]const u8 { unreachable; }

      /// Call `std.Target.Os.Tag.dynamicLibSuffix(tag: Tag)`. The result type is `[:0]const u8`.
      pub fn dynamicLibSuffix(tag: Tag) [:0]const u8 { unreachable; }

      /// Call `std.Target.Os.Tag.libPrefix(tag: Os.Tag, abi: Abi)`. The result type is `[:0]const u8`.
      pub fn libPrefix(tag: Os.Tag, abi: Abi) [:0]const u8 { unreachable; }

      /// Call `std.Target.Os.Tag.defaultVersionRange(tag: Tag, arch: Cpu.Arch, abi: Abi)`. The result type is `Os`.
      pub fn defaultVersionRange(tag: Tag, arch: Cpu.Arch, abi: Abi) Os { unreachable; }

      /// Call `std.Target.Os.Tag.versionRangeTag(tag: Tag)`. The result type is `@typeInfo(TaggedVersionRange).@"union".tag_type.?`.
      pub fn versionRangeTag(tag: Tag) @typeInfo(TaggedVersionRange).@"union".tag_type.? { unreachable; }
    };

    /// Based on NTDDI version constants from
    /// https://docs.microsoft.com/en-us/cpp/porting/modifying-winver-and-win32-winnt
    pub const WindowsVersion = enum {

      /// Use `.nt4` when a `std.Target.Os.WindowsVersion` value is expected.
      nt4,

      /// Use `.win2k` when a `std.Target.Os.WindowsVersion` value is expected.
      win2k,

      /// Use `.xp` when a `std.Target.Os.WindowsVersion` value is expected.
      xp,

      /// Use `.ws2003` when a `std.Target.Os.WindowsVersion` value is expected.
      ws2003,

      /// Use `.vista` when a `std.Target.Os.WindowsVersion` value is expected.
      vista,

      /// Use `.win7` when a `std.Target.Os.WindowsVersion` value is expected.
      win7,

      /// Use `.win8` when a `std.Target.Os.WindowsVersion` value is expected.
      win8,

      /// Use `.win8_1` when a `std.Target.Os.WindowsVersion` value is expected.
      win8_1,

      /// Use `.win10_th2` when a `std.Target.Os.WindowsVersion` value is expected.
      win10_th2,

      /// Use `.win10_rs1` when a `std.Target.Os.WindowsVersion` value is expected.
      win10_rs1,

      /// Use `.win10_rs2` when a `std.Target.Os.WindowsVersion` value is expected.
      win10_rs2,

      /// Use `.win10_rs3` when a `std.Target.Os.WindowsVersion` value is expected.
      win10_rs3,

      /// Use `.win10_rs4` when a `std.Target.Os.WindowsVersion` value is expected.
      win10_rs4,

      /// Use `.win10_rs5` when a `std.Target.Os.WindowsVersion` value is expected.
      win10_rs5,

      /// Use `.win10_19h1` when a `std.Target.Os.WindowsVersion` value is expected.
      win10_19h1,

      /// Latest Windows version that the Zig Standard Library is aware of
      pub const latest = WindowsVersion.win11_kr;

      /// Compared against build numbers reported by the runtime to distinguish win10 versions,
      /// where 0x0A000000 + index corresponds to the WindowsVersion u32 value.
      pub const known_win10_build_numbers = undefined;

      /// Returns whether the first version `ver` is newer (greater) than or equal to the second version `ver`.
      pub fn isAtLeast(ver: WindowsVersion, min_ver: WindowsVersion) bool { unreachable; }

      /// The `std.Target.Os.WindowsVersion.Range` struct in `std.Target.Os.WindowsVersion`.
      pub const Range = struct {

        /// Field of `std.Target.Os.WindowsVersion.Range` with type `WindowsVersion`.
        min: WindowsVersion,

        /// Field of `std.Target.Os.WindowsVersion.Range` with type `WindowsVersion`.
        max: WindowsVersion,

        /// Call `std.Target.Os.WindowsVersion.Range.includesVersion(range: Range, ver: WindowsVersion)`. The result type is `bool`.
        pub fn includesVersion(range: Range, ver: WindowsVersion) bool { unreachable; }

        /// Checks if system is guaranteed to be at least `version` or older than `version`.
        /// Returns `null` if a runtime check is required.
        pub fn isAtLeast(range: Range, min_ver: WindowsVersion) ?bool { unreachable; }
      };

      /// Call `std.Target.Os.WindowsVersion.parse(str: []const u8)`. The result type is `!WindowsVersion`.
      pub fn parse(str: []const u8) !WindowsVersion { unreachable; }

      /// This function is defined to serialize a Zig source code representation of this
      /// type, that, when parsed, will deserialize into the same data.
      pub fn format(wv: WindowsVersion, w: *std.Io.Writer) std.Io.Writer.Error!void { unreachable; }
    };

    /// The `std.Target.Os.HurdVersionRange` struct in `std.Target.Os`.
    pub const HurdVersionRange = struct {

      /// Field of `std.Target.Os.HurdVersionRange` with type `std.SemanticVersion.Range`.
      range: std.SemanticVersion.Range,

      /// Field of `std.Target.Os.HurdVersionRange` with type `std.SemanticVersion`.
      glibc: std.SemanticVersion,

      /// Call `std.Target.Os.HurdVersionRange.includesVersion(range: HurdVersionRange, ver: std.SemanticVersion)`. The result type is `bool`.
      pub fn includesVersion(range: HurdVersionRange, ver: std.SemanticVersion) bool { unreachable; }

      /// Checks if system is guaranteed to be at least `version` or older than `version`.
      /// Returns `null` if a runtime check is required.
      pub fn isAtLeast(range: HurdVersionRange, ver: std.SemanticVersion) ?bool { unreachable; }
    };

    /// The `std.Target.Os.LinuxVersionRange` struct in `std.Target.Os`.
    pub const LinuxVersionRange = struct {

      /// Field of `std.Target.Os.LinuxVersionRange` with type `std.SemanticVersion.Range`.
      range: std.SemanticVersion.Range,

      /// Field of `std.Target.Os.LinuxVersionRange` with type `std.SemanticVersion`.
      glibc: std.SemanticVersion,

      /// Android API level.
      android: u32,

      /// Call `std.Target.Os.LinuxVersionRange.includesVersion(range: LinuxVersionRange, ver: std.SemanticVersion)`. The result type is `bool`.
      pub fn includesVersion(range: LinuxVersionRange, ver: std.SemanticVersion) bool { unreachable; }

      /// Checks if system is guaranteed to be at least `version` or older than `version`.
      /// Returns `null` if a runtime check is required.
      pub fn isAtLeast(range: LinuxVersionRange, ver: std.SemanticVersion) ?bool { unreachable; }
    };

    /// The version ranges here represent the minimum OS version to be supported
    /// and the maximum OS version to be supported. The default values represent
    /// the range that the Zig Standard Library bases its abstractions on.
    ///
    /// The minimum version of the range is the main setting to tweak for a target.
    /// Usually, the maximum target OS version will remain the default, which is
    /// the latest released version of the OS.
    ///
    /// To test at compile time if the target is guaranteed to support a given OS feature,
    /// one should check that the minimum version of the range is greater than or equal to
    /// the version the feature was introduced in.
    ///
    /// To test at compile time if the target certainly will not support a given OS feature,
    /// one should check that the maximum version of the range is less than the version the
    /// feature was introduced in.
    ///
    /// If neither of these cases apply, a runtime check should be used to determine if the
    /// target supports a given OS feature.
    ///
    /// Binaries built with a given maximum version will continue to function on newer
    /// operating system versions. However, such a binary may not take full advantage of the
    /// newer operating system APIs.
    ///
    /// See `Os.isAtLeast`.
    pub const VersionRange = union {

      /// Use `.none` when a `std.Target.Os.VersionRange` value is expected.
      none,

      /// Use `.semver` when a `std.Target.Os.VersionRange` value is expected.
      semver,

      /// Use `.hurd` when a `std.Target.Os.VersionRange` value is expected.
      hurd,

      /// Use `.linux` when a `std.Target.Os.VersionRange` value is expected.
      linux,

      /// Use `.windows` when a `std.Target.Os.VersionRange` value is expected.
      windows,

      /// The default `VersionRange` represents the range that the Zig Standard Library
      /// bases its abstractions on.
      pub fn default(arch: Cpu.Arch, tag: Tag, abi: Abi) VersionRange { unreachable; }
    };

    /// The `std.Target.Os.TaggedVersionRange` union in `std.Target.Os`.
    pub const TaggedVersionRange = union {

      /// Use `.none` when a `std.Target.Os.TaggedVersionRange` value is expected.
      none,

      /// Use `.semver` when a `std.Target.Os.TaggedVersionRange` value is expected.
      semver,

      /// Use `.hurd` when a `std.Target.Os.TaggedVersionRange` value is expected.
      hurd,

      /// Use `.linux` when a `std.Target.Os.TaggedVersionRange` value is expected.
      linux,

      /// Use `.windows` when a `std.Target.Os.TaggedVersionRange` value is expected.
      windows,

      /// Call `std.Target.Os.TaggedVersionRange.gnuLibCVersion(range: TaggedVersionRange)`. The result type is `?std.SemanticVersion`.
      pub fn gnuLibCVersion(range: TaggedVersionRange) ?std.SemanticVersion { unreachable; }
    };

    /// Provides a tagged union. `Target` does not store the tag because it is
    /// redundant with the OS tag; this function abstracts that part away.
    pub fn versionRange(os: Os) TaggedVersionRange { unreachable; }

    /// Checks if system is guaranteed to be at least `version` or older than `version`.
    /// Returns `null` if a runtime check is required.
    pub fn isAtLeast(os: Os, comptime tag: Tag, ver: switch (tag.versionRangeTag()) { .none => void, .semver, .hurd, .linux => std.SemanticVersion, .windows => WindowsVersion, }) ?bool { unreachable; }
  };

  /// The `std.Target.Abi` enum in `std.Target`.
  pub const Abi = enum {

    /// Use `.none` when a `std.Target.Abi` value is expected.
    none,

    /// Use `.gnu` when a `std.Target.Abi` value is expected.
    gnu,

    /// Use `.gnuabin32` when a `std.Target.Abi` value is expected.
    gnuabin32,

    /// Use `.gnuabi64` when a `std.Target.Abi` value is expected.
    gnuabi64,

    /// Use `.gnueabi` when a `std.Target.Abi` value is expected.
    gnueabi,

    /// Use `.gnueabihf` when a `std.Target.Abi` value is expected.
    gnueabihf,

    /// Use `.gnuf32` when a `std.Target.Abi` value is expected.
    gnuf32,

    /// Use `.gnusf` when a `std.Target.Abi` value is expected.
    gnusf,

    /// Use `.gnux32` when a `std.Target.Abi` value is expected.
    gnux32,

    /// Use `.eabi` when a `std.Target.Abi` value is expected.
    eabi,

    /// Use `.eabihf` when a `std.Target.Abi` value is expected.
    eabihf,

    /// Use `.abin32` when a `std.Target.Abi` value is expected.
    abin32,

    /// Use `.x32` when a `std.Target.Abi` value is expected.
    x32,

    /// Use `.ilp32` when a `std.Target.Abi` value is expected.
    ilp32,

    /// Use `.android` when a `std.Target.Abi` value is expected.
    android,

    /// Use `.androideabi` when a `std.Target.Abi` value is expected.
    androideabi,

    /// Use `.musl` when a `std.Target.Abi` value is expected.
    musl,

    /// Use `.muslabin32` when a `std.Target.Abi` value is expected.
    muslabin32,

    /// Use `.muslabi64` when a `std.Target.Abi` value is expected.
    muslabi64,

    /// Use `.musleabi` when a `std.Target.Abi` value is expected.
    musleabi,

    /// Use `.musleabihf` when a `std.Target.Abi` value is expected.
    musleabihf,

    /// Use `.muslf32` when a `std.Target.Abi` value is expected.
    muslf32,

    /// Use `.muslsf` when a `std.Target.Abi` value is expected.
    muslsf,

    /// Use `.muslx32` when a `std.Target.Abi` value is expected.
    muslx32,

    /// Use `.msvc` when a `std.Target.Abi` value is expected.
    msvc,

    /// Use `.itanium` when a `std.Target.Abi` value is expected.
    itanium,

    /// Use `.simulator` when a `std.Target.Abi` value is expected.
    simulator,

    /// Use `.ohos` when a `std.Target.Abi` value is expected.
    ohos,

    /// Use `.ohoseabi` when a `std.Target.Abi` value is expected.
    ohoseabi,

    /// Use `.call0` when a `std.Target.Abi` value is expected.
    call0,

    /// Call `std.Target.Abi.default(arch: Cpu.Arch, os_tag: Os.Tag)`. The result type is `Abi`.
    pub fn default(arch: Cpu.Arch, os_tag: Os.Tag) Abi { unreachable; }

    /// Call `std.Target.Abi.isGnu(abi: Abi)`. The result type is `bool`.
    pub fn isGnu(abi: Abi) bool { unreachable; }

    /// Call `std.Target.Abi.isMusl(abi: Abi)`. The result type is `bool`.
    pub fn isMusl(abi: Abi) bool { unreachable; }

    /// Call `std.Target.Abi.isOpenHarmony(abi: Abi)`. The result type is `bool`.
    pub fn isOpenHarmony(abi: Abi) bool { unreachable; }

    /// Call `std.Target.Abi.isAndroid(abi: Abi)`. The result type is `bool`.
    pub fn isAndroid(abi: Abi) bool { unreachable; }

    /// The `std.Target.Abi.Float` enum in `std.Target.Abi`.
    pub const Float = enum {

      /// Use `.hard` when a `std.Target.Abi.Float` value is expected.
      hard,

      /// Use `.soft` when a `std.Target.Abi.Float` value is expected.
      soft,
    };

    /// Call `std.Target.Abi.float(abi: Abi)`. The result type is `Float`.
    pub fn float(abi: Abi) Float { unreachable; }
  };

  /// The `std.Target.ObjectFormat` enum in `std.Target`.
  pub const ObjectFormat = enum {

    /// C source code.
    c,

    /// The Common Object File Format used by Windows and UEFI.
    coff,

    /// The Executable and Linkable Format used by many Unixes.
    elf,

    /// The Intel HEX format for storing binary code in ASCII text.
    hex,

    /// The Mach object format used by macOS and other Apple platforms.
    macho,

    /// The a.out format used by Plan 9 from Bell Labs.
    plan9,

    /// Machine code with no metadata.
    raw,

    /// The Khronos Group's Standard Portable Intermediate Representation V.
    spirv,

    /// The WebAssembly binary format.
    wasm,

    /// Call `std.Target.ObjectFormat.fileExt(of: ObjectFormat, arch: Cpu.Arch)`. The result type is `[:0]const u8`.
    pub fn fileExt(of: ObjectFormat, arch: Cpu.Arch) [:0]const u8 { unreachable; }

    /// Call `std.Target.ObjectFormat.default(os_tag: Os.Tag, arch: Cpu.Arch)`. The result type is `ObjectFormat`.
    pub fn default(os_tag: Os.Tag, arch: Cpu.Arch) ObjectFormat { unreachable; }
  };

  /// Call `std.Target.toElfMachine(target: *const Target)`. The result type is `std.elf.EM`.
  pub fn toElfMachine(target: *const Target) std.elf.EM { unreachable; }

  /// Call `std.Target.toCoffMachine(target: *const Target)`. The result type is `std.coff.IMAGE.FILE.MACHINE`.
  pub fn toCoffMachine(target: *const Target) std.coff.IMAGE.FILE.MACHINE { unreachable; }

  /// The `std.Target.Cpu` struct in `std.Target`.
  pub const Cpu = struct {

    /// Architecture
    arch: Arch,

    /// The CPU model to target. It has a set of features
    /// which are overridden with the `features` field.
    model: *const Model,

    /// An explicit list of the entire CPU feature set. It may differ from the specific CPU model's features.
    features: Feature.Set,

    /// The `std.Target.Cpu.Feature` struct in `std.Target.Cpu`.
    pub const Feature = struct {

      /// The bit index into `Set`. Has a default value of `undefined` because the canonical
      /// structures are populated via comptime logic.
      index: Set.Index,

      /// Has a default value of `undefined` because the canonical
      /// structures are populated via comptime logic.
      name: []const u8,

      /// If this corresponds to an LLVM-recognized feature, this will be populated;
      /// otherwise null.
      llvm_name: ?[:0]const u8,

      /// Human-friendly UTF-8 text.
      description: []const u8,

      /// Sparse `Set` of features this depends on.
      dependencies: Set,

      /// A bit set of all the features.
      ///
      /// The typed features for a given `Target.Cpu.Arch` can be found in
      /// `@field(Target, @tagName(arch.family()))`.
      pub const Set = struct {

        /// Field of `std.Target.Cpu.Feature.Set` with type `[usize_count]usize`.
        ints: [usize_count]usize,

        /// Use `std.Target.Cpu.Feature.Set.needed_bit_count` from `std.Target.Cpu.Feature.Set`. Defined as `347`.
        pub const needed_bit_count = 347;

        /// Use `std.Target.Cpu.Feature.Set.byte_count` from `std.Target.Cpu.Feature.Set`. Defined as `@divCeil(needed_bit_count, 8)`.
        pub const byte_count = @divCeil(needed_bit_count, 8);

        /// Use `std.Target.Cpu.Feature.Set.usize_count` from `std.Target.Cpu.Feature.Set`. Defined as `(byte_count + (@sizeOf(usize) - 1)) / @sizeOf(usize)`.
        pub const usize_count = (byte_count + (@sizeOf(usize) - 1)) / @sizeOf(usize);

        /// Use `std.Target.Cpu.Feature.Set.Index` from `std.Target.Cpu.Feature.Set`. Defined as `std.math.Log2Int(@Int(.unsigned, usize_count * @bitSizeOf(usize)))`.
        pub const Index = std.math.Log2Int(@Int(.unsigned, usize_count * @bitSizeOf(usize)));

        /// Use `std.Target.Cpu.Feature.Set.ShiftInt` from `std.Target.Cpu.Feature.Set`. Defined as `std.math.Log2Int(usize)`.
        pub const ShiftInt = std.math.Log2Int(usize);

        /// Use `std.Target.Cpu.Feature.Set.empty` from `std.Target.Cpu.Feature.Set`. Defined as `.{ .ints = @splat(0) }`.
        pub const empty: Set = .{ .ints = @splat(0) };

        /// Call `std.Target.Cpu.Feature.Set.isEmpty(set: Set)`. The result type is `bool`.
        pub fn isEmpty(set: Set) bool { unreachable; }

        /// Call `std.Target.Cpu.Feature.Set.count(set: Set)`. The result type is `std.math.IntFittingRange(0, needed_bit_count)`.
        pub fn count(set: Set) std.math.IntFittingRange(0, needed_bit_count) { unreachable; }

        /// Call `std.Target.Cpu.Feature.Set.isEnabled(set: Set, arch_feature_index: Index)`. The result type is `bool`.
        pub fn isEnabled(set: Set, arch_feature_index: Index) bool { unreachable; }

        /// Adds the specified feature but not its dependencies.
        pub fn addFeature(set: *Set, arch_feature_index: Index) void { unreachable; }

        /// Adds the specified feature set but not its dependencies.
        pub fn addFeatureSet(set: *Set, other_set: Set) void { unreachable; }

        /// Removes the specified feature but not its dependents.
        pub fn removeFeature(set: *Set, arch_feature_index: Index) void { unreachable; }

        /// Removes the specified feature but not its dependents.
        pub fn removeFeatureSet(set: *Set, other_set: Set) void { unreachable; }

        /// Call `std.Target.Cpu.Feature.Set.populateDependencies(set: *Set, all_features_list: []const Cpu.Feature)`. The result type is `void`.
        pub fn populateDependencies(set: *Set, all_features_list: []const Cpu.Feature) void { unreachable; }

        /// Call `std.Target.Cpu.Feature.Set.asBytes(set: *const Set)`. The result type is `*const [byte_count]u8`.
        pub fn asBytes(set: *const Set) *const [byte_count]u8 { unreachable; }

        /// Call `std.Target.Cpu.Feature.Set.eql(set: Set, other_set: Set)`. The result type is `bool`.
        pub fn eql(set: Set, other_set: Set) bool { unreachable; }

        /// Call `std.Target.Cpu.Feature.Set.isSuperSetOf(set: Set, other_set: Set)`. The result type is `bool`.
        pub fn isSuperSetOf(set: Set, other_set: Set) bool { unreachable; }
      };

      /// Call `std.Target.Cpu.Feature.FeatureSetFns(comptime F: type)`. The result type is `type`.
      pub fn FeatureSetFns(comptime F: type) type { unreachable; }
    };

    /// The `std.Target.Cpu.Arch` enum in `std.Target.Cpu`.
    pub const Arch = enum {

      /// Use `.aarch64` when a `std.Target.Cpu.Arch` value is expected.
      aarch64,

      /// Use `.aarch64_be` when a `std.Target.Cpu.Arch` value is expected.
      aarch64_be,

      /// Use `.alpha` when a `std.Target.Cpu.Arch` value is expected.
      alpha,

      /// Use `.amdgcn` when a `std.Target.Cpu.Arch` value is expected.
      amdgcn,

      /// Use `.arc` when a `std.Target.Cpu.Arch` value is expected.
      arc,

      /// Use `.arceb` when a `std.Target.Cpu.Arch` value is expected.
      arceb,

      /// Use `.arm` when a `std.Target.Cpu.Arch` value is expected.
      arm,

      /// Use `.armeb` when a `std.Target.Cpu.Arch` value is expected.
      armeb,

      /// Use `.avr` when a `std.Target.Cpu.Arch` value is expected.
      avr,

      /// Use `.bpfeb` when a `std.Target.Cpu.Arch` value is expected.
      bpfeb,

      /// Use `.bpfel` when a `std.Target.Cpu.Arch` value is expected.
      bpfel,

      /// Use `.csky` when a `std.Target.Cpu.Arch` value is expected.
      csky,

      /// Use `.ez80` when a `std.Target.Cpu.Arch` value is expected.
      ez80,

      /// Use `.hexagon` when a `std.Target.Cpu.Arch` value is expected.
      hexagon,

      /// Use `.hppa` when a `std.Target.Cpu.Arch` value is expected.
      hppa,

      /// Use `.hppa64` when a `std.Target.Cpu.Arch` value is expected.
      hppa64,

      /// Use `.kalimba` when a `std.Target.Cpu.Arch` value is expected.
      kalimba,

      /// Use `.kvx` when a `std.Target.Cpu.Arch` value is expected.
      kvx,

      /// Use `.lanai` when a `std.Target.Cpu.Arch` value is expected.
      lanai,

      /// Use `.loongarch32` when a `std.Target.Cpu.Arch` value is expected.
      loongarch32,

      /// Use `.loongarch64` when a `std.Target.Cpu.Arch` value is expected.
      loongarch64,

      /// Use `.m68k` when a `std.Target.Cpu.Arch` value is expected.
      m68k,

      /// Use `.m88k` when a `std.Target.Cpu.Arch` value is expected.
      m88k,

      /// Use `.microblaze` when a `std.Target.Cpu.Arch` value is expected.
      microblaze,

      /// Use `.microblazeel` when a `std.Target.Cpu.Arch` value is expected.
      microblazeel,

      /// Use `.mips` when a `std.Target.Cpu.Arch` value is expected.
      mips,

      /// Use `.mipsel` when a `std.Target.Cpu.Arch` value is expected.
      mipsel,

      /// Use `.mips64` when a `std.Target.Cpu.Arch` value is expected.
      mips64,

      /// Use `.mips64el` when a `std.Target.Cpu.Arch` value is expected.
      mips64el,

      /// Use `.msp430` when a `std.Target.Cpu.Arch` value is expected.
      msp430,

      /// Use `.nvptx` when a `std.Target.Cpu.Arch` value is expected.
      nvptx,

      /// Use `.nvptx64` when a `std.Target.Cpu.Arch` value is expected.
      nvptx64,

      /// Use `.or1k` when a `std.Target.Cpu.Arch` value is expected.
      or1k,

      /// Use `.powerpc` when a `std.Target.Cpu.Arch` value is expected.
      powerpc,

      /// Use `.powerpcle` when a `std.Target.Cpu.Arch` value is expected.
      powerpcle,

      /// Use `.powerpc64` when a `std.Target.Cpu.Arch` value is expected.
      powerpc64,

      /// Use `.powerpc64le` when a `std.Target.Cpu.Arch` value is expected.
      powerpc64le,

      /// Use `.propeller` when a `std.Target.Cpu.Arch` value is expected.
      propeller,

      /// Use `.riscv32` when a `std.Target.Cpu.Arch` value is expected.
      riscv32,

      /// Use `.riscv32be` when a `std.Target.Cpu.Arch` value is expected.
      riscv32be,

      /// Use `.riscv64` when a `std.Target.Cpu.Arch` value is expected.
      riscv64,

      /// Use `.riscv64be` when a `std.Target.Cpu.Arch` value is expected.
      riscv64be,

      /// Use `.s390x` when a `std.Target.Cpu.Arch` value is expected.
      s390x,

      /// Use `.sh` when a `std.Target.Cpu.Arch` value is expected.
      sh,

      /// Use `.sheb` when a `std.Target.Cpu.Arch` value is expected.
      sheb,

      /// Use `.sparc` when a `std.Target.Cpu.Arch` value is expected.
      sparc,

      /// Use `.sparc64` when a `std.Target.Cpu.Arch` value is expected.
      sparc64,

      /// Use `.spork8` when a `std.Target.Cpu.Arch` value is expected.
      spork8,

      /// Use `.spirv32` when a `std.Target.Cpu.Arch` value is expected.
      spirv32,

      /// Use `.spirv64` when a `std.Target.Cpu.Arch` value is expected.
      spirv64,

      /// Use `.thumb` when a `std.Target.Cpu.Arch` value is expected.
      thumb,

      /// Use `.thumbeb` when a `std.Target.Cpu.Arch` value is expected.
      thumbeb,

      /// Use `.ve` when a `std.Target.Cpu.Arch` value is expected.
      ve,

      /// Use `.wasm32` when a `std.Target.Cpu.Arch` value is expected.
      wasm32,

      /// Use `.wasm64` when a `std.Target.Cpu.Arch` value is expected.
      wasm64,

      /// Use `.x86_16` when a `std.Target.Cpu.Arch` value is expected.
      x86_16,

      /// Use `.x86` when a `std.Target.Cpu.Arch` value is expected.
      x86,

      /// Use `.x86_64` when a `std.Target.Cpu.Arch` value is expected.
      x86_64,

      /// Use `.xcore` when a `std.Target.Cpu.Arch` value is expected.
      xcore,

      /// Use `.xtensa` when a `std.Target.Cpu.Arch` value is expected.
      xtensa,

      /// Use `.xtensaeb` when a `std.Target.Cpu.Arch` value is expected.
      xtensaeb,

      /// An architecture family can encompass multiple architectures as represented by `Arch`.
      /// For a given family tag, it is guaranteed that an `std.Target.<tag>` namespace exists
      /// containing CPU model and feature data.
      pub const Family = enum {

        /// Use `.aarch64` when a `std.Target.Cpu.Arch.Family` value is expected.
        aarch64,

        /// Use `.alpha` when a `std.Target.Cpu.Arch.Family` value is expected.
        alpha,

        /// Use `.amdgcn` when a `std.Target.Cpu.Arch.Family` value is expected.
        amdgcn,

        /// Use `.arc` when a `std.Target.Cpu.Arch.Family` value is expected.
        arc,

        /// Use `.arm` when a `std.Target.Cpu.Arch.Family` value is expected.
        arm,

        /// Use `.avr` when a `std.Target.Cpu.Arch.Family` value is expected.
        avr,

        /// Use `.bpf` when a `std.Target.Cpu.Arch.Family` value is expected.
        bpf,

        /// Use `.csky` when a `std.Target.Cpu.Arch.Family` value is expected.
        csky,

        /// Use `.hexagon` when a `std.Target.Cpu.Arch.Family` value is expected.
        hexagon,

        /// Use `.hppa` when a `std.Target.Cpu.Arch.Family` value is expected.
        hppa,

        /// Use `.kalimba` when a `std.Target.Cpu.Arch.Family` value is expected.
        kalimba,

        /// Use `.kvx` when a `std.Target.Cpu.Arch.Family` value is expected.
        kvx,

        /// Use `.lanai` when a `std.Target.Cpu.Arch.Family` value is expected.
        lanai,

        /// Use `.loongarch` when a `std.Target.Cpu.Arch.Family` value is expected.
        loongarch,

        /// Use `.m68k` when a `std.Target.Cpu.Arch.Family` value is expected.
        m68k,

        /// Use `.m88k` when a `std.Target.Cpu.Arch.Family` value is expected.
        m88k,

        /// Use `.microblaze` when a `std.Target.Cpu.Arch.Family` value is expected.
        microblaze,

        /// Use `.mips` when a `std.Target.Cpu.Arch.Family` value is expected.
        mips,

        /// Use `.msp430` when a `std.Target.Cpu.Arch.Family` value is expected.
        msp430,

        /// Use `.nvptx` when a `std.Target.Cpu.Arch.Family` value is expected.
        nvptx,

        /// Use `.or1k` when a `std.Target.Cpu.Arch.Family` value is expected.
        or1k,

        /// Use `.powerpc` when a `std.Target.Cpu.Arch.Family` value is expected.
        powerpc,

        /// Use `.propeller` when a `std.Target.Cpu.Arch.Family` value is expected.
        propeller,

        /// Use `.riscv` when a `std.Target.Cpu.Arch.Family` value is expected.
        riscv,

        /// Use `.s390x` when a `std.Target.Cpu.Arch.Family` value is expected.
        s390x,

        /// Use `.sh` when a `std.Target.Cpu.Arch.Family` value is expected.
        sh,

        /// Use `.sparc` when a `std.Target.Cpu.Arch.Family` value is expected.
        sparc,

        /// Use `.spirv` when a `std.Target.Cpu.Arch.Family` value is expected.
        spirv,

        /// Use `.ve` when a `std.Target.Cpu.Arch.Family` value is expected.
        ve,

        /// Use `.wasm` when a `std.Target.Cpu.Arch.Family` value is expected.
        wasm,

        /// Use `.x86` when a `std.Target.Cpu.Arch.Family` value is expected.
        x86,

        /// Use `.xcore` when a `std.Target.Cpu.Arch.Family` value is expected.
        xcore,

        /// Use `.xtensa` when a `std.Target.Cpu.Arch.Family` value is expected.
        xtensa,

        /// Use `.z80` when a `std.Target.Cpu.Arch.Family` value is expected.
        z80,

        /// Use `.spork8` when a `std.Target.Cpu.Arch.Family` value is expected.
        spork8,
      };

      /// Call `std.Target.Cpu.Arch.family(arch: Arch)`. The result type is `Family`.
      pub fn family(arch: Arch) Family { unreachable; }

      /// Call `std.Target.Cpu.Arch.isX86(arch: Arch)`. The result type is `bool`.
      pub fn isX86(arch: Arch) bool { unreachable; }

      /// Note that this includes Thumb.
      pub fn isArm(arch: Arch) bool { unreachable; }

      /// Call `std.Target.Cpu.Arch.isThumb(arch: Arch)`. The result type is `bool`.
      pub fn isThumb(arch: Arch) bool { unreachable; }

      /// Deprecated; to be removed in 0.18.0. Use `isAarch64` instead.
      pub const isAARCH64 = isAarch64;

      /// Call `std.Target.Cpu.Arch.isAarch64(arch: Arch)`. The result type is `bool`.
      pub fn isAarch64(arch: Arch) bool { unreachable; }

      /// Call `std.Target.Cpu.Arch.isArc(arch: Arch)`. The result type is `bool`.
      pub fn isArc(arch: Arch) bool { unreachable; }

      /// Call `std.Target.Cpu.Arch.isHppa(arch: Arch)`. The result type is `bool`.
      pub fn isHppa(arch: Arch) bool { unreachable; }

      /// Call `std.Target.Cpu.Arch.isWasm(arch: Arch)`. The result type is `bool`.
      pub fn isWasm(arch: Arch) bool { unreachable; }

      /// Deprecated; to be removed in 0.18.0. Use `isLoongarch` instead.
      pub const isLoongArch = isLoongarch;

      /// Call `std.Target.Cpu.Arch.isLoongarch(arch: Arch)`. The result type is `bool`.
      pub fn isLoongarch(arch: Arch) bool { unreachable; }

      /// Deprecated; to be removed in 0.18.0. Use `isRiscv` instead.
      pub const isRISCV = isRiscv;

      /// Call `std.Target.Cpu.Arch.isRiscv(arch: Arch)`. The result type is `bool`.
      pub fn isRiscv(arch: Arch) bool { unreachable; }

      /// Call `std.Target.Cpu.Arch.isRiscv32(arch: Arch)`. The result type is `bool`.
      pub fn isRiscv32(arch: Arch) bool { unreachable; }

      /// Call `std.Target.Cpu.Arch.isRiscv64(arch: Arch)`. The result type is `bool`.
      pub fn isRiscv64(arch: Arch) bool { unreachable; }

      /// Call `std.Target.Cpu.Arch.isMicroblaze(arch: Arch)`. The result type is `bool`.
      pub fn isMicroblaze(arch: Arch) bool { unreachable; }

      /// Deprecated; to be removed in 0.18.0. Use `isMips` instead.
      pub const isMIPS = isMips;

      /// Call `std.Target.Cpu.Arch.isMips(arch: Arch)`. The result type is `bool`.
      pub fn isMips(arch: Arch) bool { unreachable; }

      /// Deprecated; to be removed in 0.18.0. Use `isMips32` instead.
      pub const isMIPS32 = isMips32;

      /// Call `std.Target.Cpu.Arch.isMips32(arch: Arch)`. The result type is `bool`.
      pub fn isMips32(arch: Arch) bool { unreachable; }

      /// Deprecated; to be removed in 0.18.0. Use `isMips64` instead.
      pub const isMIPS64 = isMips64;

      /// Call `std.Target.Cpu.Arch.isMips64(arch: Arch)`. The result type is `bool`.
      pub fn isMips64(arch: Arch) bool { unreachable; }

      /// Deprecated; to be removed in 0.18.0. Use `isPowerpc` instead.
      pub const isPowerPC = isPowerpc;

      /// Call `std.Target.Cpu.Arch.isPowerpc(arch: Arch)`. The result type is `bool`.
      pub fn isPowerpc(arch: Arch) bool { unreachable; }

      /// Deprecated; to be removed in 0.18.0. Use `isPowerpc32` instead.
      pub const isPowerPC32 = isPowerpc32;

      /// Call `std.Target.Cpu.Arch.isPowerpc32(arch: Arch)`. The result type is `bool`.
      pub fn isPowerpc32(arch: Arch) bool { unreachable; }

      /// Deprecated; to be removed in 0.18.0. Use `isPowerpc64` instead.
      pub const isPowerPC64 = isPowerpc64;

      /// Call `std.Target.Cpu.Arch.isPowerpc64(arch: Arch)`. The result type is `bool`.
      pub fn isPowerpc64(arch: Arch) bool { unreachable; }

      /// Deprecated; to be removed in 0.18.0. Use `isSparc` instead.
      pub const isSPARC = isSparc;

      /// Call `std.Target.Cpu.Arch.isSparc(arch: Arch)`. The result type is `bool`.
      pub fn isSparc(arch: Arch) bool { unreachable; }

      /// Deprecated; to be removed in 0.18.0. Use `isSpirv` instead.
      pub const isSpirV = isSpirv;

      /// Call `std.Target.Cpu.Arch.isSpirv(arch: Arch)`. The result type is `bool`.
      pub fn isSpirv(arch: Arch) bool { unreachable; }

      /// Call `std.Target.Cpu.Arch.isSh(arch: Arch)`. The result type is `bool`.
      pub fn isSh(arch: Arch) bool { unreachable; }

      /// Call `std.Target.Cpu.Arch.isBpf(arch: Arch)`. The result type is `bool`.
      pub fn isBpf(arch: Arch) bool { unreachable; }

      /// Call `std.Target.Cpu.Arch.isNvptx(arch: Arch)`. The result type is `bool`.
      pub fn isNvptx(arch: Arch) bool { unreachable; }

      /// Call `std.Target.Cpu.Arch.isXtensa(arch: Arch)`. The result type is `bool`.
      pub fn isXtensa(arch: Arch) bool { unreachable; }

      /// Call `std.Target.Cpu.Arch.parseCpuModel(arch: Arch, cpu_name: []const u8)`. The result type is `?*const Cpu.Model`.
      pub fn parseCpuModel(arch: Arch, cpu_name: []const u8) ?*const Cpu.Model { unreachable; }

      /// Call `std.Target.Cpu.Arch.endian(arch: Arch)`. The result type is `std.builtin.Endian`.
      pub fn endian(arch: Arch) std.builtin.Endian { unreachable; }

      /// All CPU features Zig is aware of, sorted lexicographically by name.
      pub fn allFeaturesList(arch: Arch) []const Cpu.Feature { unreachable; }

      /// All processors Zig is aware of, sorted lexicographically by name.
      pub fn allCpuModels(arch: Arch) []const *const Cpu.Model { unreachable; }

      /// 0c spim    little-endian MIPS 3000 family
      /// 1c 68000   Motorola MC68000
      /// 2c 68020   Motorola MC68020
      /// 5c arm     little-endian ARM
      /// 6c amd64   AMD64 and compatibles (e.g., Intel EM64T)
      /// 7c arm64   ARM64 (ARMv8)
      /// 8c 386     Intel x86, i486, Pentium, etc.
      /// kc sparc   Sun SPARC
      /// qc power   Power PC
      /// vc mips    big-endian MIPS 3000 family
      pub fn plan9Ext(arch: Cpu.Arch) [:0]const u8 { unreachable; }

      /// Returns the array of `Arch` to which a specific `std.builtin.CallingConvention` applies.
      /// Asserts that `cc` is not `.auto`, `.@"async"`, `.naked`, or `.@"inline"`.
      pub fn fromCallingConvention(cc: std.builtin.CallingConvention.Tag) []const Arch { unreachable; }
    };

    /// The `std.Target.Cpu.Model` struct in `std.Target.Cpu`.
    pub const Model = struct {

      /// Field of `std.Target.Cpu.Model` with type `[]const u8`.
      name: []const u8,

      /// Field of `std.Target.Cpu.Model` with type `?[:0]const u8`.
      llvm_name: ?[:0]const u8,

      /// Field of `std.Target.Cpu.Model` with type `Feature.Set`.
      features: Feature.Set,

      /// Call `std.Target.Cpu.Model.toCpu(model: *const Model, arch: Arch)`. The result type is `Cpu`.
      pub fn toCpu(model: *const Model, arch: Arch) Cpu { unreachable; }

      /// Returns the most bare-bones CPU model that is valid for `arch`. Note that this function
      /// can return CPU models that are understood by LLVM, but *not* understood by Clang. If
      /// Clang compatibility is important, consider using `baseline` instead.
      pub fn generic(arch: Arch) *const Model { unreachable; }

      /// Returns a conservative CPU model for `arch` that is expected to be compatible with the
      /// vast majority of hardware available. This function is guaranteed to return CPU models
      /// that are understood by both LLVM and Clang, unlike `generic`.
      ///
      /// For certain `os` values, this function will additionally bump the baseline higher than
      /// the baseline would be for `arch` in isolation; for example, for `aarch64-macos`, the
      /// baseline is considered to be `apple_m1`. To avoid this behavior entirely, pass
      /// `Os.Tag.freestanding`.
      pub fn baseline(arch: Arch, os: Os) *const Model { unreachable; }
    };

    /// The "default" set of CPU features for cross-compiling. A conservative set
    /// of features that is expected to be supported on most available hardware.
    pub fn baseline(arch: Arch, os: Os) Cpu { unreachable; }

    /// Returns true if `feature` is enabled.
    pub fn has(cpu: Cpu, comptime family: Arch.Family, feature: @field(Target, @tagName(family)).Feature) bool { unreachable; }

    /// Returns true if any feature in `features` is enabled.
    pub fn hasAny(cpu: Cpu, comptime family: Arch.Family, features: []const @field(Target, @tagName(family)).Feature) bool { unreachable; }

    /// Returns true if all features in `features` are enabled.
    pub fn hasAll(cpu: Cpu, comptime family: Arch.Family, features: []const @field(Target, @tagName(family)).Feature) bool { unreachable; }
  };

  /// Call `std.Target.zigTriple(target: *const Target, allocator: Allocator)`. The result type is `Allocator.Error![]u8`.
  pub fn zigTriple(target: *const Target, allocator: Allocator) Allocator.Error![]u8 { unreachable; }

  /// Deprecated; to be removed in 0.18.0. Use `std.zig.target.hurdTupleSimple` instead.
  pub fn hurdTupleSimple(allocator: Allocator, arch: Cpu.Arch, abi: Abi) ![]u8 { unreachable; }

  /// Deprecated; to be removed in 0.18.0. Use `std.zig.target.hurdTuple` instead.
  pub fn hurdTuple(target: *const Target, allocator: Allocator) ![]u8 { unreachable; }

  /// Deprecated; to be removed in 0.18.0. Use `std.zig.target.linuxTripleSimple` instead.
  pub fn linuxTripleSimple(allocator: Allocator, arch: Cpu.Arch, os_tag: Os.Tag, abi: Abi) ![]u8 { unreachable; }

  /// Deprecated; to be removed in 0.18.0. Use `std.zig.target.linuxTriple` instead.
  pub fn linuxTriple(target: *const Target, allocator: Allocator) ![]u8 { unreachable; }

  /// Call `std.Target.exeFileExt(target: *const Target)`. The result type is `[:0]const u8`.
  pub fn exeFileExt(target: *const Target) [:0]const u8 { unreachable; }

  /// Call `std.Target.staticLibSuffix(target: *const Target)`. The result type is `[:0]const u8`.
  pub fn staticLibSuffix(target: *const Target) [:0]const u8 { unreachable; }

  /// Call `std.Target.dynamicLibSuffix(target: *const Target)`. The result type is `[:0]const u8`.
  pub fn dynamicLibSuffix(target: *const Target) [:0]const u8 { unreachable; }

  /// Call `std.Target.libPrefix(target: *const Target)`. The result type is `[:0]const u8`.
  pub fn libPrefix(target: *const Target) [:0]const u8 { unreachable; }

  /// Call `std.Target.isMinGW(target: *const Target)`. The result type is `bool`.
  pub fn isMinGW(target: *const Target) bool { unreachable; }

  /// Call `std.Target.isGnuLibC(target: *const Target)`. The result type is `bool`.
  pub fn isGnuLibC(target: *const Target) bool { unreachable; }

  /// Call `std.Target.isMuslLibC(target: *const Target)`. The result type is `bool`.
  pub fn isMuslLibC(target: *const Target) bool { unreachable; }

  /// Call `std.Target.isBionicLibC(target: *const Target)`. The result type is `bool`.
  pub fn isBionicLibC(target: *const Target) bool { unreachable; }

  /// Call `std.Target.isDarwinLibC(target: *const Target)`. The result type is `bool`.
  pub fn isDarwinLibC(target: *const Target) bool { unreachable; }

  /// Call `std.Target.isFreeBSDLibC(target: *const Target)`. The result type is `bool`.
  pub fn isFreeBSDLibC(target: *const Target) bool { unreachable; }

  /// Call `std.Target.isNetBSDLibC(target: *const Target)`. The result type is `bool`.
  pub fn isNetBSDLibC(target: *const Target) bool { unreachable; }

  /// Call `std.Target.isOpenBSDLibC(target: *const Target)`. The result type is `bool`.
  pub fn isOpenBSDLibC(target: *const Target) bool { unreachable; }

  /// Call `std.Target.isWasiLibC(target: *const Target)`. The result type is `bool`.
  pub fn isWasiLibC(target: *const Target) bool { unreachable; }

  /// Does this target require linking libc? This may be the case if the target has an unstable
  /// syscall interface, for example.
  pub fn requiresLibC(target: *const Target) bool { unreachable; }

  /// The places where a user can specify an address space attribute
  pub const AddressSpaceContext = enum {

    /// A function is specified to be placed in a certain address space.
    function,

    /// A (global) variable is specified to be placed in a certain address space. In contrast to
    /// `.constant`, these values (and thus the address space they will be placed in) are required
    /// to be mutable.
    variable,

    /// A (global) constant value is specified to be placed in a certain address space. In contrast
    /// to `.variable`, values placed in this address space are not required to be mutable.
    constant,

    /// A pointer is ascripted to point into a certain address space.
    pointer,
  };

  /// Returns whether this target supports `address_space`. If `context` is `null`, this
  /// function simply answers the general question of whether the target has any concept
  /// of `address_space`; if non-`null`, the function additionally checks whether
  /// `address_space` is valid in that context.
  pub fn supportsAddressSpace(target: Target, address_space: std.builtin.AddressSpace, context: ?AddressSpaceContext) bool { unreachable; }

  /// The `std.Target.DynamicLinker` struct in `std.Target`.
  pub const DynamicLinker = struct {

    /// Contains the memory used to store the dynamic linker path. This field
    /// should not be used directly. See `get` and `set`. This field exists so
    /// that this API requires no allocator.
    buffer: [255]u8,

    /// Used to construct the dynamic linker path. This field should not be used
    /// directly. See `get` and `set`.
    len: u8,

    /// Use `std.Target.DynamicLinker.none` from `std.Target.DynamicLinker`. Defined as `.{ .buffer = undefined, .len = 0 }`.
    pub const none: DynamicLinker = .{ .buffer = undefined, .len = 0 };

    /// Asserts that the length is less than or equal to 255 bytes.
    pub fn init(maybe_path: ?[]const u8) DynamicLinker { unreachable; }

    /// Call `std.Target.DynamicLinker.initFmt(comptime fmt_str: []const u8, args: anytype)`. The result type is `!DynamicLinker`.
    pub fn initFmt(comptime fmt_str: []const u8, args: anytype) !DynamicLinker { unreachable; }

    /// The returned memory has the same lifetime as the `DynamicLinker`.
    pub fn get(dl: *const DynamicLinker) ?[]const u8 { unreachable; }

    /// Asserts that the length is less than or equal to 255 bytes.
    pub fn set(dl: *DynamicLinker, maybe_path: ?[]const u8) void { unreachable; }

    /// Asserts that the length is less than or equal to 255 bytes.
    pub fn setFmt(dl: *DynamicLinker, comptime fmt_str: []const u8, args: anytype) !void { unreachable; }

    /// Call `std.Target.DynamicLinker.eql(lhs: DynamicLinker, rhs: DynamicLinker)`. The result type is `bool`.
    pub fn eql(lhs: DynamicLinker, rhs: DynamicLinker) bool { unreachable; }

    /// The `std.Target.DynamicLinker.Kind` enum in `std.Target.DynamicLinker`.
    pub const Kind = enum {

      /// No dynamic linker.
      none,

      /// Dynamic linker path is determined by the arch/OS components.
      arch_os,

      /// Dynamic linker path is determined by the arch/OS/ABI components.
      arch_os_abi,
    };

    /// Call `std.Target.DynamicLinker.kind(os: Os.Tag)`. The result type is `Kind`.
    pub fn kind(os: Os.Tag) Kind { unreachable; }

    /// The strictness of this function depends on the value of `kind(os.tag)`:
    ///
    /// * `.none`: Ignores all arguments and just returns `none`.
    /// * `.arch_os`: Ignores `abi` and returns the dynamic linker matching `cpu` and `os`.
    /// * `.arch_os_abi`: Returns the dynamic linker matching `cpu`, `os`, and `abi`.
    ///
    /// In the case of `.arch_os` in particular, callers should be aware that a valid dynamic linker
    /// being returned only means that the `cpu` + `os` combination represents a platform that
    /// actually exists and which has an established dynamic linker path that does not change with
    /// the ABI; it does not necessarily mean that `abi` makes any sense at all for that platform.
    /// The responsibility for determining whether `abi` is valid in this case rests with the
    /// caller. `Abi.default()` can be used to pick a best-effort default ABI for such platforms.
    pub fn standard(cpu: Cpu, os: Os.Tag, abi: Abi) DynamicLinker { unreachable; }
  };

  /// Call `std.Target.standardDynamicLinkerPath(target: *const Target)`. The result type is `DynamicLinker`.
  pub fn standardDynamicLinkerPath(target: *const Target) DynamicLinker { unreachable; }

  /// Call `std.Target.ptrBitWidth_cpu_abi(cpu: Cpu, abi: Abi)`. The result type is `u16`.
  pub fn ptrBitWidth_cpu_abi(cpu: Cpu, abi: Abi) u16 { unreachable; }

  /// Call `std.Target.ptrBitWidth_arch_abi(cpu_arch: Cpu.Arch, abi: Abi)`. The result type is `u16`.
  pub fn ptrBitWidth_arch_abi(cpu_arch: Cpu.Arch, abi: Abi) u16 { unreachable; }

  /// Call `std.Target.ptrBitWidth(target: *const Target)`. The result type is `u16`.
  pub fn ptrBitWidth(target: *const Target) u16 { unreachable; }

  /// Call `std.Target.stackAlignment(target: *const Target)`. The result type is `u16`.
  pub fn stackAlignment(target: *const Target) u16 { unreachable; }

  /// The `std.Target.StackGrowth` enum in `std.Target`.
  pub const StackGrowth = enum {

    /// Use `.down` when a `std.Target.StackGrowth` value is expected.
    down,

    /// Use `.up` when a `std.Target.StackGrowth` value is expected.
    up,
  };

  /// Call `std.Target.stackGrowth(target: *const Target)`. The result type is `StackGrowth`.
  pub fn stackGrowth(target: *const Target) StackGrowth { unreachable; }

  /// Default signedness of `char` for the native C compiler for this target
  /// Note that char signedness is implementation-defined and many compilers provide
  /// an option to override the default signedness e.g. GCC's -funsigned-char / -fsigned-char
  /// Returns `null` if no C ABI is defined for this target.
  pub fn cCharSignedness(target: *const Target) ?std.builtin.Signedness { unreachable; }

  /// The `std.Target.CType` enum in `std.Target`.
  pub const CType = enum {

    /// Use `.char` when a `std.Target.CType` value is expected.
    char,

    /// Use `.short` when a `std.Target.CType` value is expected.
    short,

    /// Use `.ushort` when a `std.Target.CType` value is expected.
    ushort,

    /// Use `.int` when a `std.Target.CType` value is expected.
    int,

    /// Use `.uint` when a `std.Target.CType` value is expected.
    uint,

    /// Use `.long` when a `std.Target.CType` value is expected.
    long,

    /// Use `.ulong` when a `std.Target.CType` value is expected.
    ulong,

    /// Use `.longlong` when a `std.Target.CType` value is expected.
    longlong,

    /// Use `.ulonglong` when a `std.Target.CType` value is expected.
    ulonglong,

    /// Use `.float` when a `std.Target.CType` value is expected.
    float,

    /// Use `.double` when a `std.Target.CType` value is expected.
    double,

    /// Use `.longdouble` when a `std.Target.CType` value is expected.
    longdouble,
  };

  /// Returns `null` if no C ABI is defined for this target.
  pub fn cTypeByteSize(t: *const Target, c_type: CType) ?u16 { unreachable; }

  /// Returns `null` if no C ABI is defined for this target.
  pub fn cTypeBitSize(target: *const Target, c_type: CType) ?u16 { unreachable; }

  /// Returns `null` if no C ABI is defined for this target.
  pub fn cTypeAlignment(target: *const Target, c_type: CType) ?u16 { unreachable; }

  /// Call `std.Target.cMaxIntAlignment(target: *const Target)`. The result type is `u16`.
  pub fn cMaxIntAlignment(target: *const Target) u16 { unreachable; }

  /// Call `std.Target.cCallingConvention(target: *const Target)`. The result type is `?std.builtin.CallingConvention`.
  pub fn cCallingConvention(target: *const Target) ?std.builtin.CallingConvention { unreachable; }
};
