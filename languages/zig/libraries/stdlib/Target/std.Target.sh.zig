const std = @import("std");

/// Access `std.Target.sh` after `const std = @import("std");`.
pub const sh = struct {

  /// Use `std.Target.sh.Feature` from `std.Target.sh`. Defined as `enum {}`.
  pub const Feature = enum {};

  /// Use `std.Target.sh.featureSet` from `std.Target.sh`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSet`.
  pub const featureSet = CpuFeature.FeatureSetFns(Feature).featureSet;

  /// Use `std.Target.sh.featureSetHas` from `std.Target.sh`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHas`.
  pub const featureSetHas = CpuFeature.FeatureSetFns(Feature).featureSetHas;

  /// Use `std.Target.sh.featureSetHasAny` from `std.Target.sh`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHasAny`.
  pub const featureSetHasAny = CpuFeature.FeatureSetFns(Feature).featureSetHasAny;

  /// Use `std.Target.sh.featureSetHasAll` from `std.Target.sh`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHasAll`.
  pub const featureSetHasAll = CpuFeature.FeatureSetFns(Feature).featureSetHasAll;

  /// Use `std.Target.sh.all_features` from `std.Target.sh`. Defined as `.{}`.
  pub const all_features: [0]CpuFeature = .{};

  /// The `std.Target.sh.cpu` struct in `std.Target.sh`.
  pub const cpu = struct {

    /// Use `std.Target.sh.cpu.generic` from `std.Target.sh.cpu`. See `generic.zig` for the target-specific definition.
    pub const generic: CpuModel = undefined;
  };
};
