const std = @import("std");

/// Access `std.time` after `const std = @import("std");`.
pub const time = struct {

  /// Use `std.time.ns_per_us` from `std.time`. Defined as `1000`.
  pub const ns_per_us = 1000;

  /// Use `std.time.ns_per_ms` from `std.time`. Defined as `1000 * ns_per_us`.
  pub const ns_per_ms = 1000 * ns_per_us;

  /// Use `std.time.ns_per_s` from `std.time`. Defined as `1000 * ns_per_ms`.
  pub const ns_per_s = 1000 * ns_per_ms;

  /// Use `std.time.ns_per_min` from `std.time`. Defined as `60 * ns_per_s`.
  pub const ns_per_min = 60 * ns_per_s;

  /// Use `std.time.ns_per_hour` from `std.time`. Defined as `60 * ns_per_min`.
  pub const ns_per_hour = 60 * ns_per_min;

  /// Use `std.time.ns_per_day` from `std.time`. Defined as `24 * ns_per_hour`.
  pub const ns_per_day = 24 * ns_per_hour;

  /// Use `std.time.ns_per_week` from `std.time`. Defined as `7 * ns_per_day`.
  pub const ns_per_week = 7 * ns_per_day;

  /// Use `std.time.us_per_ms` from `std.time`. Defined as `1000`.
  pub const us_per_ms = 1000;

  /// Use `std.time.us_per_s` from `std.time`. Defined as `1000 * us_per_ms`.
  pub const us_per_s = 1000 * us_per_ms;

  /// Use `std.time.us_per_min` from `std.time`. Defined as `60 * us_per_s`.
  pub const us_per_min = 60 * us_per_s;

  /// Use `std.time.us_per_hour` from `std.time`. Defined as `60 * us_per_min`.
  pub const us_per_hour = 60 * us_per_min;

  /// Use `std.time.us_per_day` from `std.time`. Defined as `24 * us_per_hour`.
  pub const us_per_day = 24 * us_per_hour;

  /// Use `std.time.us_per_week` from `std.time`. Defined as `7 * us_per_day`.
  pub const us_per_week = 7 * us_per_day;

  /// Use `std.time.ms_per_s` from `std.time`. Defined as `1000`.
  pub const ms_per_s = 1000;

  /// Use `std.time.ms_per_min` from `std.time`. Defined as `60 * ms_per_s`.
  pub const ms_per_min = 60 * ms_per_s;

  /// Use `std.time.ms_per_hour` from `std.time`. Defined as `60 * ms_per_min`.
  pub const ms_per_hour = 60 * ms_per_min;

  /// Use `std.time.ms_per_day` from `std.time`. Defined as `24 * ms_per_hour`.
  pub const ms_per_day = 24 * ms_per_hour;

  /// Use `std.time.ms_per_week` from `std.time`. Defined as `7 * ms_per_day`.
  pub const ms_per_week = 7 * ms_per_day;

  /// Use `std.time.s_per_min` from `std.time`. Defined as `60`.
  pub const s_per_min = 60;

  /// Use `std.time.s_per_hour` from `std.time`. Defined as `s_per_min * 60`.
  pub const s_per_hour = s_per_min * 60;

  /// Use `std.time.s_per_day` from `std.time`. Defined as `s_per_hour * 24`.
  pub const s_per_day = s_per_hour * 24;

  /// Use `std.time.s_per_week` from `std.time`. Defined as `s_per_day * 7`.
  pub const s_per_week = s_per_day * 7;
};
