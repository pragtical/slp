const std = @import("std");

/// Access `std.Target.spork8` after `const std = @import("std");`.
pub const spork8 = struct {

  /// Use `std.Target.spork8.Feature` from `std.Target.spork8`. Defined as `enum {}`.
  pub const Feature = enum {};

  /// Use `std.Target.spork8.featureSet` from `std.Target.spork8`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSet`.
  pub const featureSet = CpuFeature.FeatureSetFns(Feature).featureSet;

  /// Use `std.Target.spork8.featureSetHas` from `std.Target.spork8`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHas`.
  pub const featureSetHas = CpuFeature.FeatureSetFns(Feature).featureSetHas;

  /// Use `std.Target.spork8.featureSetHasAny` from `std.Target.spork8`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHasAny`.
  pub const featureSetHasAny = CpuFeature.FeatureSetFns(Feature).featureSetHasAny;

  /// Use `std.Target.spork8.featureSetHasAll` from `std.Target.spork8`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHasAll`.
  pub const featureSetHasAll = CpuFeature.FeatureSetFns(Feature).featureSetHasAll;

  /// Use `std.Target.spork8.all_features` from `std.Target.spork8`. Defined as `.{}`.
  pub const all_features: [0]CpuFeature = .{};

  /// The `std.Target.spork8.cpu` struct in `std.Target.spork8`.
  pub const cpu = struct {

    /// Use `std.Target.spork8.cpu.generic` from `std.Target.spork8.cpu`. See `generic.zig` for the target-specific definition.
    pub const generic: CpuModel = undefined;
  };
};
