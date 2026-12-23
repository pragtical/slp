const std = @import("std");

/// Access `std.Target.kalimba` after `const std = @import("std");`.
pub const kalimba = struct {

  /// Use `std.Target.kalimba.Feature` from `std.Target.kalimba`. Defined as `enum {}`.
  pub const Feature = enum {};

  /// Use `std.Target.kalimba.featureSet` from `std.Target.kalimba`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSet`.
  pub const featureSet = CpuFeature.FeatureSetFns(Feature).featureSet;

  /// Use `std.Target.kalimba.featureSetHas` from `std.Target.kalimba`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHas`.
  pub const featureSetHas = CpuFeature.FeatureSetFns(Feature).featureSetHas;

  /// Use `std.Target.kalimba.featureSetHasAny` from `std.Target.kalimba`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHasAny`.
  pub const featureSetHasAny = CpuFeature.FeatureSetFns(Feature).featureSetHasAny;

  /// Use `std.Target.kalimba.featureSetHasAll` from `std.Target.kalimba`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHasAll`.
  pub const featureSetHasAll = CpuFeature.FeatureSetFns(Feature).featureSetHasAll;

  /// Use `std.Target.kalimba.all_features` from `std.Target.kalimba`. Defined as `.{}`.
  pub const all_features: [0]CpuFeature = .{};

  /// The `std.Target.kalimba.cpu` struct in `std.Target.kalimba`.
  pub const cpu = struct {

    /// Use `std.Target.kalimba.cpu.generic` from `std.Target.kalimba.cpu`. See `generic.zig` for the target-specific definition.
    pub const generic: CpuModel = undefined;
  };
};
