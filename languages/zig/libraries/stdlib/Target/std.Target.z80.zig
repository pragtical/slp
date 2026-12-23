const std = @import("std");

/// Access `std.Target.z80` after `const std = @import("std");`.
pub const z80 = struct {

  /// Use `std.Target.z80.Feature` from `std.Target.z80`. Defined as `enum {}`.
  pub const Feature = enum {};

  /// Use `std.Target.z80.featureSet` from `std.Target.z80`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSet`.
  pub const featureSet = CpuFeature.FeatureSetFns(Feature).featureSet;

  /// Use `std.Target.z80.featureSetHas` from `std.Target.z80`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHas`.
  pub const featureSetHas = CpuFeature.FeatureSetFns(Feature).featureSetHas;

  /// Use `std.Target.z80.featureSetHasAny` from `std.Target.z80`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHasAny`.
  pub const featureSetHasAny = CpuFeature.FeatureSetFns(Feature).featureSetHasAny;

  /// Use `std.Target.z80.featureSetHasAll` from `std.Target.z80`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHasAll`.
  pub const featureSetHasAll = CpuFeature.FeatureSetFns(Feature).featureSetHasAll;

  /// Use `std.Target.z80.all_features` from `std.Target.z80`. Defined as `.{}`.
  pub const all_features: [0]CpuFeature = .{};

  /// The `std.Target.z80.cpu` struct in `std.Target.z80`.
  pub const cpu = struct {

    /// Use `std.Target.z80.cpu.generic` from `std.Target.z80.cpu`. See `generic.zig` for the target-specific definition.
    pub const generic: CpuModel = undefined;
  };
};
