const std = @import("std");

/// Epoch reference times in terms of their difference from
/// UTC 1970-01-01 in seconds.
pub const epoch = struct {

  /// Jan 01, 1970 AD
  pub const posix = 0;

  /// Jan 01, 1980 AD
  pub const dos = 315532800;

  /// Jan 01, 2001 AD
  pub const ios = 978307200;

  /// Nov 17, 1858 AD
  pub const openvms = -3506716800;

  /// Jan 01, 1900 AD
  pub const zos = -2208988800;

  /// Jan 01, 1601 AD
  pub const windows = -11644473600;

  /// Jan 01, 1978 AD
  pub const amiga = 252460800;

  /// Dec 31, 1967 AD
  pub const pickos = -63244800;

  /// Jan 06, 1980 AD
  pub const gps = 315964800;

  /// Jan 01, 0001 AD
  pub const clr = -62135769600;

  /// Use `std.time.epoch.unix` from `std.time.epoch`. Defined as `posix`.
  pub const unix = posix;

  /// Use `std.time.epoch.android` from `std.time.epoch`. Defined as `posix`.
  pub const android = posix;

  /// Use `std.time.epoch.os2` from `std.time.epoch`. Defined as `dos`.
  pub const os2 = dos;

  /// Use `std.time.epoch.bios` from `std.time.epoch`. Defined as `dos`.
  pub const bios = dos;

  /// Use `std.time.epoch.vfat` from `std.time.epoch`. Defined as `dos`.
  pub const vfat = dos;

  /// Use `std.time.epoch.ntfs` from `std.time.epoch`. Defined as `windows`.
  pub const ntfs = windows;

  /// Use `std.time.epoch.ntp` from `std.time.epoch`. Defined as `zos`.
  pub const ntp = zos;

  /// Use `std.time.epoch.jbase` from `std.time.epoch`. Defined as `pickos`.
  pub const jbase = pickos;

  /// Use `std.time.epoch.aros` from `std.time.epoch`. Defined as `amiga`.
  pub const aros = amiga;

  /// Use `std.time.epoch.morphos` from `std.time.epoch`. Defined as `amiga`.
  pub const morphos = amiga;

  /// Use `std.time.epoch.brew` from `std.time.epoch`. Defined as `gps`.
  pub const brew = gps;

  /// Use `std.time.epoch.atsc` from `std.time.epoch`. Defined as `gps`.
  pub const atsc = gps;

  /// Use `std.time.epoch.go` from `std.time.epoch`. Defined as `clr`.
  pub const go = clr;

  /// The type that holds the current year, i.e. 2016
  pub const Year = u16;

  /// Use `std.time.epoch.epoch_year` from `std.time.epoch`. Defined as `1970`.
  pub const epoch_year = 1970;

  /// Use `std.time.epoch.secs_per_day` from `std.time.epoch`. Defined as `24 * 60 * 60`.
  pub const secs_per_day: u17 = 24 * 60 * 60;

  /// Call `std.time.epoch.isLeapYear(year: Year)`. The result type is `bool`.
  pub fn isLeapYear(year: Year) bool { unreachable; }

  /// Call `std.time.epoch.getDaysInYear(year: Year)`. The result type is `u9`.
  pub fn getDaysInYear(year: Year) u9 { unreachable; }

  /// The `std.time.epoch.Month` enum in `std.time.epoch`.
  pub const Month = enum {

    /// Use `.jan` when a `std.time.epoch.Month` value is expected.
    jan,

    /// Use `.feb` when a `std.time.epoch.Month` value is expected.
    feb,

    /// Use `.mar` when a `std.time.epoch.Month` value is expected.
    mar,

    /// Use `.apr` when a `std.time.epoch.Month` value is expected.
    apr,

    /// Use `.may` when a `std.time.epoch.Month` value is expected.
    may,

    /// Use `.jun` when a `std.time.epoch.Month` value is expected.
    jun,

    /// Use `.jul` when a `std.time.epoch.Month` value is expected.
    jul,

    /// Use `.aug` when a `std.time.epoch.Month` value is expected.
    aug,

    /// Use `.sep` when a `std.time.epoch.Month` value is expected.
    sep,

    /// Use `.oct` when a `std.time.epoch.Month` value is expected.
    oct,

    /// Use `.nov` when a `std.time.epoch.Month` value is expected.
    nov,

    /// Use `.dec` when a `std.time.epoch.Month` value is expected.
    dec,

    /// return the numeric calendar value for the given month
    /// i.e. jan=1, feb=2, etc
    pub fn numeric(self: Month) u4 { unreachable; }
  };

  /// Get the number of days in the given month and year
  pub fn getDaysInMonth(year: Year, month: Month) u5 { unreachable; }

  /// The `std.time.epoch.YearAndDay` struct in `std.time.epoch`.
  pub const YearAndDay = struct {

    /// Field of `std.time.epoch.YearAndDay` with type `Year`.
    year: Year,

    /// The number of days into the year (0 to 365)
    day: u9,

    /// Call `std.time.epoch.YearAndDay.calculateMonthDay(self: YearAndDay)`. The result type is `MonthAndDay`.
    pub fn calculateMonthDay(self: YearAndDay) MonthAndDay { unreachable; }
  };

  /// The `std.time.epoch.MonthAndDay` struct in `std.time.epoch`.
  pub const MonthAndDay = struct {

    /// Field of `std.time.epoch.MonthAndDay` with type `Month`.
    month: Month,
  };

  /// days since epoch Jan 1, 1970
  pub const EpochDay = struct {

    /// Call `std.time.epoch.EpochDay.calculateYearDay(self: EpochDay)`. The result type is `YearAndDay`.
    pub fn calculateYearDay(self: EpochDay) YearAndDay { unreachable; }
  };

  /// seconds since start of day
  pub const DaySeconds = struct {

    /// the number of hours past the start of the day (0 to 23)
    pub fn getHoursIntoDay(self: DaySeconds) u5 { unreachable; }

    /// the number of minutes past the hour (0 to 59)
    pub fn getMinutesIntoHour(self: DaySeconds) u6 { unreachable; }

    /// the number of seconds past the start of the minute (0 to 59)
    pub fn getSecondsIntoMinute(self: DaySeconds) u6 { unreachable; }
  };

  /// seconds since epoch Jan 1, 1970 at 12:00 AM
  pub const EpochSeconds = struct {

    /// Field of `std.time.epoch.EpochSeconds` with type `u64`.
    secs: u64,

    /// Returns the number of days since the epoch as an EpochDay.
    /// Use EpochDay to get information about the day of this time.
    pub fn getEpochDay(self: EpochSeconds) EpochDay { unreachable; }

    /// Returns the number of seconds into the day as DaySeconds.
    /// Use DaySeconds to get information about the time.
    pub fn getDaySeconds(self: EpochSeconds) DaySeconds { unreachable; }
  };
};
