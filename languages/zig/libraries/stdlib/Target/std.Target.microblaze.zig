const std = @import("std");

/// Access `std.Target.microblaze` after `const std = @import("std");`.
pub const microblaze = struct {

  /// Use `std.Target.microblaze.Feature` from `std.Target.microblaze`. Defined as `enum {}`.
  pub const Feature = enum {};

  /// Use `std.Target.microblaze.featureSet` from `std.Target.microblaze`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSet`.
  pub const featureSet = CpuFeature.FeatureSetFns(Feature).featureSet;

  /// Use `std.Target.microblaze.featureSetHas` from `std.Target.microblaze`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHas`.
  pub const featureSetHas = CpuFeature.FeatureSetFns(Feature).featureSetHas;

  /// Use `std.Target.microblaze.featureSetHasAny` from `std.Target.microblaze`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHasAny`.
  pub const featureSetHasAny = CpuFeature.FeatureSetFns(Feature).featureSetHasAny;

  /// Use `std.Target.microblaze.featureSetHasAll` from `std.Target.microblaze`. Defined as `CpuFeature.FeatureSetFns(Feature).featureSetHasAll`.
  pub const featureSetHasAll = CpuFeature.FeatureSetFns(Feature).featureSetHasAll;

  /// Use `std.Target.microblaze.all_features` from `std.Target.microblaze`. Defined as `.{}`.
  pub const all_features: [0]CpuFeature = .{};

  /// The `std.Target.microblaze.cpu` struct in `std.Target.microblaze`.
  pub const cpu = struct {

    /// Use `std.Target.microblaze.cpu.generic` from `std.Target.microblaze.cpu`. See `generic.zig` for the target-specific definition.
    pub const generic: CpuModel = undefined;
  };
};
