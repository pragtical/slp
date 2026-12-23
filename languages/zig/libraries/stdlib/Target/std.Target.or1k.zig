const std = @import("std");

/// Access `std.Target.or1k` after `const std = @import("std");`.
pub const or1k = struct {

  /// Use `std.Target.or1k.Feature` from `std.Target.or1k`. Defined as `enum {}`.
  pub const Feature = enum {};

  /// Use `std.Target.or1k.featureSet` from `std.Target.or1k`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSet`.
  pub const featureSet = CpuFeature.FeatureSetFns(Feature).featureSet;

  /// Use `std.Target.or1k.featureSetHas` from `std.Target.or1k`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHas`.
  pub const featureSetHas = CpuFeature.FeatureSetFns(Feature).featureSetHas;

  /// Use `std.Target.or1k.featureSetHasAny` from `std.Target.or1k`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHasAny`.
  pub const featureSetHasAny = CpuFeature.FeatureSetFns(Feature).featureSetHasAny;

  /// Use `std.Target.or1k.featureSetHasAll` from `std.Target.or1k`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHasAll`.
  pub const featureSetHasAll = CpuFeature.FeatureSetFns(Feature).featureSetHasAll;

  /// Use `std.Target.or1k.all_features` from `std.Target.or1k`. Defined as `.{}`.
  pub const all_features: [0]CpuFeature = .{};

  /// The `std.Target.or1k.cpu` struct in `std.Target.or1k`.
  pub const cpu = struct {

    /// Use `std.Target.or1k.cpu.generic` from `std.Target.or1k.cpu`. See `generic.zig` for the target-specific definition.
    pub const generic: CpuModel = undefined;
  };
};
