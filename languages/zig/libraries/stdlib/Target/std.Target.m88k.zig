const std = @import("std");

/// Access `std.Target.m88k` after `const std = @import("std");`.
pub const m88k = struct {

  /// Use `std.Target.m88k.Feature` from `std.Target.m88k`. Defined as `enum {}`.
  pub const Feature = enum {};

  /// Use `std.Target.m88k.featureSet` from `std.Target.m88k`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSet`.
  pub const featureSet = CpuFeature.FeatureSetFns(Feature).featureSet;

  /// Use `std.Target.m88k.featureSetHas` from `std.Target.m88k`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHas`.
  pub const featureSetHas = CpuFeature.FeatureSetFns(Feature).featureSetHas;

  /// Use `std.Target.m88k.featureSetHasAny` from `std.Target.m88k`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHasAny`.
  pub const featureSetHasAny = CpuFeature.FeatureSetFns(Feature).featureSetHasAny;

  /// Use `std.Target.m88k.featureSetHasAll` from `std.Target.m88k`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHasAll`.
  pub const featureSetHasAll = CpuFeature.FeatureSetFns(Feature).featureSetHasAll;

  /// Use `std.Target.m88k.all_features` from `std.Target.m88k`. Defined as `.{}`.
  pub const all_features: [0]CpuFeature = .{};

  /// The `std.Target.m88k.cpu` struct in `std.Target.m88k`.
  pub const cpu = struct {

    /// Use `std.Target.m88k.cpu.generic` from `std.Target.m88k.cpu`. See `generic.zig` for the target-specific definition.
    pub const generic: CpuModel = undefined;
  };
};
