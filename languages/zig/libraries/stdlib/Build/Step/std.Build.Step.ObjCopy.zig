const std = @import("std");

/// Access `std.Build.Step.ObjCopy` after `const std = @import("std");`.
pub const ObjCopy = struct {

  /// Use `std.Build.Step.ObjCopy.base_tag` from `std.Build.Step.ObjCopy`. Defined as `.obj_copy`.
  pub const base_tag: Step.Tag = .obj_copy;

  /// Use `std.Build.Step.ObjCopy.Format` from `std.Build.Step.ObjCopy`. Defined as `enum { binary, hex, elf }`.
  pub const Format = enum { binary, hex, elf };

  /// Use `std.Build.Step.ObjCopy.Strip` from `std.Build.Step.ObjCopy`. Defined as `Configuration.Step.ObjCopy.Strip`.
  pub const Strip = Configuration.Step.ObjCopy.Strip;

  /// Use `std.Build.Step.ObjCopy.SectionFlags` from `std.Build.Step.ObjCopy`. Defined as `Configuration.Step.ObjCopy.SectionFlags`.
  pub const SectionFlags = Configuration.Step.ObjCopy.SectionFlags;

  /// The `std.Build.Step.ObjCopy.AddSection` struct in `std.Build.Step.ObjCopy`.
  pub const AddSection = struct {

    /// Field of `std.Build.Step.ObjCopy.AddSection` with type `Configuration.String`.
    section_name: Configuration.String,

    /// Field of `std.Build.Step.ObjCopy.AddSection` with type `std.Build.LazyPath`.
    file_path: std.Build.LazyPath,
  };

  /// The `std.Build.Step.ObjCopy.DebugFile` struct in `std.Build.Step.ObjCopy`.
  pub const DebugFile = struct {

    /// Field of `std.Build.Step.ObjCopy.DebugFile` with type `Configuration.OptionalString`.
    basename: Configuration.OptionalString,

    /// Field of `std.Build.Step.ObjCopy.DebugFile` with type `Configuration.GeneratedFileIndex`.
    output_file: Configuration.GeneratedFileIndex,
  };

  /// The `std.Build.Step.ObjCopy.Options` struct in `std.Build.Step.ObjCopy`.
  pub const Options = struct {

    /// Field of `std.Build.Step.ObjCopy.Options` with type `?[]const u8`. Defaults to `null`.
    basename: ?[]const u8,

    /// Field of `std.Build.Step.ObjCopy.Options` with type `?Format`. Defaults to `null`.
    format: ?Format,

    /// Field of `std.Build.Step.ObjCopy.Options` with type `?[]const u8`. Defaults to `null`.
    only_section: ?[]const u8,

    /// Field of `std.Build.Step.ObjCopy.Options` with type `?u64`. Defaults to `null`.
    pad_to: ?u64,

    /// Field of `std.Build.Step.ObjCopy.Options` with type `bool`. Defaults to `false`.
    compress_debug: bool,

    /// Field of `std.Build.Step.ObjCopy.Options` with type `Strip`. Defaults to `.none`.
    strip: Strip,

    /// Put the stripped out debug sections in a separate file.
    /// note: the `basename` is baked into the elf file to specify the link to the separate debug file.
    /// see https://sourceware.org/gdb/onlinedocs/gdb/Separate-Debug-Files.html
    ///
    /// Makes `getOutputSeparatedDebug` return non-null.
    separate_debug_file: ?SeparateDebugFile,

    /// The `std.Build.Step.ObjCopy.Options.SeparateDebugFile` struct in `std.Build.Step.ObjCopy.Options`.
    pub const SeparateDebugFile = struct {

      /// Field of `std.Build.Step.ObjCopy.Options.SeparateDebugFile` with type `?[]const u8`.
      basename: ?[]const u8,
    };
  };

  /// Call `std.Build.Step.ObjCopy.create(owner: *std.Build, input_file: std.Build.LazyPath, options: Options)`. The result type is `*ObjCopy`.
  pub fn create(owner: *std.Build, input_file: std.Build.LazyPath, options: Options) *ObjCopy { unreachable; }

  /// The `std.Build.Step.ObjCopy.UpdateSectionOptions` struct in `std.Build.Step.ObjCopy`.
  pub const UpdateSectionOptions = struct {

    /// Field of `std.Build.Step.ObjCopy.UpdateSectionOptions` with type `?std.mem.Alignment`. Defaults to `null`.
    alignment: ?std.mem.Alignment,

    /// Field of `std.Build.Step.ObjCopy.UpdateSectionOptions` with type `SectionFlags`. Defaults to `.default`.
    flags: SectionFlags,
  };

  /// Call `std.Build.Step.ObjCopy.updateSection(oc: *ObjCopy, section_name: []const u8, options: UpdateSectionOptions)`. The result type is `void`.
  pub fn updateSection(oc: *ObjCopy, section_name: []const u8, options: UpdateSectionOptions) void { unreachable; }

  /// The `std.Build.Step.ObjCopy.AddSectionOptions` struct in `std.Build.Step.ObjCopy`.
  pub const AddSectionOptions = struct {

    /// Field of `std.Build.Step.ObjCopy.AddSectionOptions` with type `std.Build.LazyPath`.
    file_path: std.Build.LazyPath,
  };

  /// Call `std.Build.Step.ObjCopy.addSection(oc: *ObjCopy, section_name: []const u8, options: AddSectionOptions)`. The result type is `void`.
  pub fn addSection(oc: *ObjCopy, section_name: []const u8, options: AddSectionOptions) void { unreachable; }

  /// Call `std.Build.Step.ObjCopy.getOutput(oc: *const ObjCopy)`. The result type is `std.Build.LazyPath`.
  pub fn getOutput(oc: *const ObjCopy) std.Build.LazyPath { unreachable; }

  /// Call `std.Build.Step.ObjCopy.getOutputSeparatedDebug(oc: *const ObjCopy)`. The result type is `?std.Build.LazyPath`.
  pub fn getOutputSeparatedDebug(oc: *const ObjCopy) ?std.Build.LazyPath { unreachable; }
};
