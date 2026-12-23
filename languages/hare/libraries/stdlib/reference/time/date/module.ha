use time::date;

// Import `time::date` to use these exported functions.
export namespace date {

  // Creates a new `date`. Accepts a `locality`, a zone-offset, and up to
  // seven chronological fields applied in the following order:
  //
  // - year
  // - month
  // - day
  // - hour
  // - minute
  // - second
  // - nanosecond
  //
  // 8 or more fields causes an abort. If omitted, the month and day default to 1,
  // and the rest default to 0.
  //
  // If the desired zone-offset is known, it can be given as a `time::duration`.
  // Otherwise, use a zflag. See `zflag` on its effects to the result.
  //
  // An invalid combination of provided date/time/zoff values returns `invalid`.
  //
  // Examples:
  //
  // // 0000-01-01 00:00:00.000000000 +0000 UTC UTC
  // date::new(date::UTC, date::zflag::CONTIG);
  //
  // // 2000-01-02 15:04:05.600000000 +0000 UTC UTC
  // date::new(date::UTC, 0,
  // 2000,  1,  2,  15,  4,  5, 600000000);
  //
  // // 2000-01-02 15:00:00.000000000 +0100 CET Europe/Amsterdam
  // date::new(date::tzdb("Europe/Amsterdam")!,
  // 1 * time::HOUR, // standard time in January
  // 2000,  1,  2,  15);
  //
  // // Could return `zfunresolved` by encountering a timezone transition.
  // date::new(date::tzdb("Europe/Amsterdam")!,
  // date::zflag::CONTIG,
  // fields...);
  //
  // // Will never return `zfunresolved`.
  // date::new(date::tzdb("Europe/Amsterdam")!,
  // date::zflag::LAP_EARLY | date::zflag::GAP_END,
  // fields...);
  //
  // // On this day in Amsterdam, the clock jumped +1 hour at 02:00.
  // // 02:30 is never observed. Note the difference in zone-offset.
  // //
  // // 2000-03-26 01:59:59.999999999 +0100 CET Europe/Amsterdam
  // date::new(date::tzdb("Europe/Amsterdam")!,
  // date::zflag::GAP_START,
  // 2000,  3, 26,   2, 30);
  // //
  // // 2000-03-26 03:00:00.000000000 +0200 CET Europe/Amsterdam
  // date::new(date::tzdb("Europe/Amsterdam")!,
  // date::zflag::GAP_END,
  // 2000,  3, 26,   2, 30);
  //
  // // On this day in Amsterdam, the clock jumped -1 hour at 03:00.
  // // 02:30 is observed twice. Note the difference in zone-offset.
  // //
  // // 2000-10-29 02:30:00.000000000 +0200 CET Europe/Amsterdam
  // date::new(date::tzdb("Europe/Amsterdam")!,
  // date::zflag::LAP_EARLY,
  // 2000, 10, 29,   2, 30);
  // //
  // // 2000-10-29 02:30:00.000000000 +0100 CET Europe/Amsterdam
  // date::new(date::tzdb("Europe/Amsterdam")!,
  // date::zflag::LAP_LATE,
  // 2000, 10, 29,   2, 30);
  export fn new(loc: locality, zoff: (time::duration | zflag), fields: int...) (date | invalid | zfunresolved);

  // Returns a `date` of the current system time using
  // `time::clock::REALTIME`, in the `UTC` locality.
  export fn now() date;

  // Returns a `date` of the current system time using
  // `time::clock::REALTIME`, in the `LOCAL` locality.
  export fn localnow() date;

  // Creates a `date` from a `time::chrono::moment`.
  //
  // `time::chrono::tscmismatch` is returned if the `time::chrono::timescale`s
  // of the moment and the target `locality` are different.
  export fn from_moment(loc: locality, m: chrono::moment) (date | chrono::tscmismatch);

  // Creates a `date` from a `time::instant` in a `locality`.
  export fn from_instant(loc: locality, t: time::instant) date;

  // Creates a `date` from a given `locality`, zone-offset, daydate, and
  // time-of-day.
  export fn from_datetime(loc: locality, zo: time::duration, dd: i64, dt: i64) date;

  // Creates a `date` from a string, parsed according to a layout format.
  // See `parse` and `format`. Example:
  //
  // let new = date::from_str(
  // date::STAMPLOC,
  // "2000-01-02 15:04:05.600000000 +0100 CET Europe/Amsterdam",
  // chrono::tz("Europe/Amsterdam")!
  // )!;
  //
  // At least a complete calendar date has to be provided. If the hour, minute,
  // second, or nanosecond values are not provided, they default to 0.
  // If the zone-offset or zone-abbreviation are not provided, the `zflag`s
  // LAP_EARLY and GAP_END are used.
  //
  // The date's `locality` will be selected from the provided locality
  // arguments. The 'name' field of these localities will be matched against the
  // parsed result of the %L specifier. If %L is not specified, or if no locality
  // is provided, `UTC` is used.
  export fn from_str(layout: str, s: str, locs: locality...) (date | parsefail | insufficient | invalid);

  // Extracts the `time::chrono::moment` of the given `date`.
  export fn to_moment(d: date) chrono::moment;

  // Extracts the `time::instant` of the given `date`.
  export fn to_instant(d: date) time::instant;

  // Returns true if two `date`s represent the same time in the same locality,
  // which is to say that their `locality` and `time::instant` are both equal.
  // Their observed chronological values should be the same in all cases.
  //
  // See `time::chrono::compare`.
  export fn coincident(a: *date, b: *date) bool;

  // Calculates whether a year is a leap year.
  export fn isleapyear(y: int) bool;

  // Adds a `time::duration` to a `date` with `time::add`. This is a
  // timescalar aritmetic operation.
  //
  // See `reckon`.
  export fn add(d: date, x: time::duration) date;

  // Converts an `error` into a human-friendly string. The result may be
  // statically allocated.
  export fn strerror(err: error) const str;

  // Formats a `date` and writes it into a caller supplied buffer. The returned
  // string is borrowed from this buffer. If the resulting string does not fit
  // into 'buf', nomem is returned.
  export fn bsformat(buf: []u8, layout: str, d: *date) (str | nomem);

  // Formats a `date` and writes it into a heap-allocated string.
  // The caller must free the return value.
  export fn asformat(layout: str, d: *date) (str | nomem);

  // Formats a `date` according to a layout and writes to an `io::handle`.
  //
  // The layout may contain any of the following format specifiers listed below.
  // These specifiers emit 2 digit zero-padded decimals unless stated otherwise.
  // Use of unimplemented specifiers or an invalid layout will cause an abort.
  //
  // - %% : A single literal '%' character.
  // - %a : The day of the week, abbreviated name. ("Sun").
  // - %A : The day of the week, full name. ("Sunday").
  // - %b : The month, abbreviated name. ("Jan").
  // - %B : The month, full name. ("January").
  // - %C : The century (the year without the last 2 digits). ("20").
  // - %d : The day of the month. Range 01 to 31. ("02").
  // - %e : The day of the month. Range  1 to 31,
  // right-aligned, space-padded. (" 2").
  // - %F : The full Gregorian calendar date.
  // Alias for "%Y-%m-%d". ("2000-01-02").
  // - %G : The ISO week-numbering year. At least 4 digits.
  // ISO-years before the Common Era have a minus sign prefix. ("1999").
  // - %H : The hour of the day of a 24-hour clock. Range 00 to 23. ("15").
  // - %I : The hour of the day of a 12-hour clock. Range 01 to 12. ("03").
  // - %j : The ordinal day of the year. 3 digits, range 001 to 366. ("002").
  // - %L : The locality's name (the timezone identifier). ("Europe/Amsterdam").
  // - %m : The month of the year. Range 01 to 12. ("01").
  // - %M : The minute of the hour. Range 00 to 59. ("04").
  // - %N : The nanosecond of the second. 9 digits,
  // range 000000000 to 999999999. ("600000000").
  // - %p : The meridian indicator, either "AM" or "PM".
  // "AM" includes midnight, and "PM" includes noon.
  // - %s : The number of seconds since the locality's epoch. ("946821845").
  // - %S : The second of the minute. Range 00 to 59. ("05").
  // - %T : The wall-time of a 24-hour clock without nanoseconds.
  // Alias for "%H:%M:%S". ("15:04:05").
  // - %u : The day of the week. 1 digit, range 1 to 7, Monday to Sunday. ("7").
  // - %U : The sunday-week of the year. Range 00 to 53.
  // The year's first Sunday is the first day of week 01. ("01").
  // - %V : The week of the ISO week-numbering year. Range 01 to 53. ("52").
  // - %w : The day of the sunday-week.
  // 1 digit, range 0 to 6, Sunday to Saturday. ("0").
  // - %W : The week of the year. Range 00 to 53.
  // The year's first Monday is the first day of week 01. ("00").
  // - %y : The year's last 2 digits, no century digits. Range 00 to 99. ("00").
  // - %Y : The year. At least 4 digits.
  // Years before the Common Era have a minus sign prefix. ("2000").
  // - %z : The observed zone offset. ("+0100").
  // - %Z : The observed zone abbreviation. ("CET").
  export fn format(h: io::handle, layout: str, d: *date) (size | io::error);

  // Calculates the nominal `step` difference between two `date`s.
  //
  // `locmismatch` is returned if the dates do not share a `locality`.
  export fn hop(a: date, b: date, u: step) (i64 | locmismatch);

  // Creates a simultaneous `date` with a different `locality`.
  //
  // `time::chrono::tscmismatch` is returned if the `time::chrono::timescale`s
  // of the given moment and the target `locality` are different.
  export fn in(loc: locality, d: date) (date | chrono::tscmismatch);

  // Observes a `date`'s `zonephase`.
  export fn zone(d: *date) zonephase;

  // Observes a `date`'s observed daydate (day number since epoch).
  //
  // For dates with a `locality` based on the UTC, TAI, GPS, and similar
  // `time::chrono::timescale`s, their epoch date should be interpreted as the
  // Unix epoch (1970 Janurary 1st). Other timescales may suggest their own
  // interpretations applicable to other chronologies.
  export fn daydate(d: *date) i64;

  // Observes a `date`'s observed time-of-day (amount of daytime progressed in
  // a day) as nanoseconds.
  export fn daytime(d: *date) i64;

  // Observes a `date`'s era.
  export fn era(d: *date) int;

  // Observes a `date`'s year.
  export fn year(d: *date) int;

  // Observes a `date`'s month of the year. Range January=1 to December=12.
  export fn month(d: *date) int;

  // Observes a `date`'s day of the month. Range 1 to 31.
  export fn day(d: *date) int;

  // Observes a `date`'s day of the week. Range Monday=0 to Sunday=6.
  export fn weekday(d: *date) int;

  // Observes a `date`'s ordinal day of the year. Range 1 to 366.
  export fn yearday(d: *date) int;

  // Observes a `date`'s ISO week-numbering year.
  export fn isoweekyear(d: *date) int;

  // Observes a `date`'s Gregorian week starting Monday. Range 0 to 53.
  // All days in a year before the year's first Monday belong to week 0.
  export fn week(d: *date) int;

  // Observes a `date`'s Gregorian week starting Sunday. Range 0 to 53.
  // All days in a year before the year's first Sunday belong to week 0.
  export fn sundayweek(d: *date) int;

  // Observes a `date`'s ISO week-numbering week. Range 0 to 53.
  export fn isoweek(d: *date) int;

  // Observes a `date`'s hour of the day.
  export fn hour(d: *date) int;

  // Observes a `date`'s minute of the hour.
  export fn minute(d: *date) int;

  // Observes a `date`'s second of the minute.
  export fn second(d: *date) int;

  // Observes a `date`'s nanosecond of the second.
  export fn nanosecond(d: *date) int;

  // Parses date information from a string into a `virtual` date, according to a
  // layout with specifiers as documented under `format`. Partial, sequential,
  // aggregative parsing is possible.
  //
  // date::parse(&v, "%Y-%m-%d",    "2019-12-27")!;
  // date::parse(&v, "%H:%M:%S.%N", "22:07:08.000000000")!;
  // date::parse(&v, "%z %Z %L",    "+0100 CET Europe/Amsterdam")!;
  //
  // Note: %L and %Z currently only parse ASCII printable characters.
  //
  // Parse will return `parsefail` if an invalid layout format specifier is
  // encountered or if given info string does not match the layout.
  export fn parse(v: *virtual, layout: str, info: str) (void | parsefail);

  // Reckons from a given `date` to a new one, via a given set of `span`s.
  // This is a chronological arithmetic operation. Each span is reckoned
  // independently in succession, applying (adding) their units from most to least
  // significant.
  //
  // The `rflag` parameter handles field overflows and other behaviours.
  // The `zflag` parameter affects the final result. Example:
  //
  // // 2000-02-29 00:00:00.000000000 -1100 -11 Pacific/Apia
  // let a = date::new(chrono::tz("Pacific/Apia")!, -11 * time::HOUR,
  // 2000,  2, 29)!;
  //
  // let b = date::reckon(a,    // starts as: 2000-Feb-29 00:00 -1100
  // date::zflag::GAP_END,
  // date::rflag::DEFAULT,
  // date::span {
  // years  = 11, // becomes: 2011-Feb-28 00:00 -1100
  // months = 10, // becomes: 2011-Dec-28 00:00 -1100
  // days   =  1, // becomes: 2011-Dec-29 00:00 -1100
  // hours  = 36, // becomes: 2011-Dec-30 12:00 -1100
  // },
  // // In Samoa, Apia, the day 2011-Dec-30 was skipped entirely.
  // // Thus, after applying date::zflag::GAP_END for adjustment,
  // // we arrive at the final date, time, and zone-offset:
  // // 2011-12-31 00:00:00.000000000 +1400 +14 Pacific/Apia
  // );
  //
  // See `add`.
  export fn reckon(d: date, zoff: (time::duration | zflag), rf: rflag, spans: span...) (date | invalid | zfunresolved);

  // Returns true if two `span`s are numerically equal, false otherwise.
  export fn equalspan(x: span, y: span) bool;

  // Returns the sum `span` of a set of spans.
  export fn sum(spans: span...) span;

  // Returns a `span` with its fields negated.
  export fn neg(x: span) span;

  // Returns a `span` with its fields made absolute and positive.
  export fn abs(x: span) span;

  // Formats a `span` and writes it into an internal static buffer. The returned
  // string is borrowed from this buffer. The following layout is used:
  //
  // "?Y ?M ?W ?D ?h ?m ?s ?n"
  //
  // where each '?' is replaced with the appopriate span field values in order of
  // decreasing significance, and the inbetween spaces are replaced with the given
  // sep argument.
  export fn formatspan(s: span, sep: rune = ' ') str;

  // Frees a `timezone`. A `locality` argument can be passed.
  export fn timezone_free(tz: *timezone) void;

  // Frees resources associated with a `zonephase`.
  export fn zone_finish(z: *zonephase) void;

  // Creates a `timezone` with a single `zonephase`. Useful for fixed offsets.
  // The caller must free the return value with `timezone_free`. An example,
  // replicate the civil time Hawaii timezone on Earth:
  //
  // let hawaii = chrono::fixedzone(
  // &chrono::utc,
  // "Custom/Hawaiian_Reef",
  // chrono::EARTH_DAY,
  // chrono::zonephase {
  // zoff = -10 * time::HOUR,
  // abbr = "HARE",
  // dst = false,
  // ...
  // },
  // );
  export fn fixedzone(tsc: *chrono::timescale, name: str, daylen: time::duration, z: zonephase) (*timezone | nomem);

  // Calculates the `span` between two `date`s, from A to B.
  //
  // The returned span, provided to `reckon` with `rflag`::DEFAULT and date A,
  // will produce B. The span's fields will all be the same sign.
  //
  // `locmismatch` is returned if the dates do not share a `locality`.
  export fn traverse(a: date, b: date) (span | locmismatch);

  // Truncates the given `date` at the provided nominal `step`.
  // The `zflag` parameter affects the final result. Example:
  //
  // // On this day in Sao Paulo, a +1 hour jump occurs at 00:00.
  // // The time range 00:00..00:59 is never observed.
  // //
  // // 2000-10-08 12:00:00.000000000 -0200 -02 America/Sao_Paulo
  // let a = date::new(chrono::tz("America/Sao_Paulo")!, -2 * time::HOUR,
  // 2000, 10,  8, 12)!
  // //
  // // 2000-10-08 01:00:00.000000000 -0200 -02 America/Sao_Paulo
  // let b = date::truncate(a, date::zflag::GAP_END, date::step::DAY)!;
  export fn truncate(d: date, zf: zflag, u: step) (date | invalid | zfunresolved);

  // Loads a `timezone` from the system's TZDB (Timezone Database) as a
  // `locality`. Each call returns a new instance. The caller must free the
  // return value. See `timezone_free`.
  //
  // The given "TZID" shall be a TZDB identifier and acts as the relative filepath
  // to a TZif (Time Zone Information Format) file under `TZDB_PATH`.
  // For example, "Europe/Amsterdam" for "/usr/share/zoneinfo/Europe/Amsterdam".
  //
  // The loaded timezones are assigned the TZID as its name, the
  // `time::chrono::utc` timescale, and the `EARTH_DAY` day-length
  export fn tzdb(tzid: str) (locality | tzdberror | nomem);

  // Loads TZif (Time Zone Information Format) data onto a given `timezone`,
  // initializing the fields ".phases", ".transitions", and ".petz".
  //
  // Refer to "RFC 8536" for the TZif format.
  export fn load_tzif(h: io::handle, tz: *timezone) (void | invalidtzif | io::error | nomem);

  // Creates a new `virtual` date. All its fields are voided or nulled.
  export fn newvirtual() virtual;

  // Realizes a valid `date` from a `virtual` date, or fails appropriately.
  //
  // The virtual date must hold enough valid date information to calculate a
  // resulting date. A valid combination of "inputs" (filled in, non-void fields)
  // must be provided. For example:
  //
  // let v = date::newvirtual();
  // v.locname = "Europe/Amsterdam";
  // v.zoff = date::zflag::LAP_EARLY | date::zflag::GAP_END;
  // date::parse(&v, // fills-in .year .month .day
  // "Date: %Y-%m-%d", "Date: 2038-01-19")!;
  // v.hour = 4;
  // v.minute = 14;
  // v.second = 7;
  // v.nanosecond = 0;
  // let d = date::realize(v, date::tzdb("Europe/Amsterdam")!)!;
  //
  // A fixed algorithm is used to ascertain the given input combination.
  // Combinations are attempted in a particular order listed below.
  // Inputs marked with '*' can be substituted with further combinations.
  // The algorithm is as follows:
  //
  // The resultant date is made from a `locality` and `time::instant`.
  //
  // The locality is derived from one of:
  //
  // - .vloc
  // - .locname : This is compared to the .name field of each locality
  // provided via the locs parameter, or "UTC" if none are provided.
  // The first matching locality is used.
  //
  // The instant is derived from one of:
  //
  // - .vsec, .vnsec
  // - .daydate*, .daytime*, .zoff : See `zflag` for its effects here.
  //
  // A void .daydate may be substituted with one of:
  //
  // - .year*, .month, .day
  // - .year*, .yearday
  // - .year*, .week, .weekday
  // - .isoweekyear, .isoweek, .weekday
  //
  // A void .daytime may be substituted with:
  //
  // - .hour*, .minute, .second, .nanosecond
  //
  // A void .year may be substituted with:
  //
  // - .century, .year100
  //
  // A void .hour may be substituted with:
  //
  // - .hour12, .ampm
  //
  // If an insufficient combination was provided, `insufficient` is returned.
  // If invalid values were provided, `invalid` is returned.
  // Any `zflag`s assigned to the .zoff field affect the final result.
  export fn realize(v: virtual, locs: locality...) (date | insufficient | invalid | zfunresolved | nomem);

}
