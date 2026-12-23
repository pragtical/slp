/** Use `Date` from the ReScript standard library. */
module Date: {

  /** `make()` */
  let make: (unit) => t

  /** `fromString(dateTimeString)` */
  let fromString: (string) => t

  /** `fromTime(msSinceEpoch)` */
  let fromTime: (msSinceEpoch) => t

  /** Creates a date object with the given year and month. Be aware of using a value for year \< 100, because it behaves inconsistent (see https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global\_Objects/Date\#interpretation\_of\_two-digit\_years). Months are 0-indexed (0 = January, 11 = December). Values, which are out of range, will be carried over to the next bigger unit (s. example). */
  let makeWithYM: (~year: int, ~month: int) => t

  /** Creates a date object with the given year, month and date (day of month). Be aware of using a value for year \< 100, because it behaves inconsistent (see https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global\_Objects/Date\#interpretation\_of\_two-digit\_years). Months are 0-indexed (0 = January, 11 = December). Values, which are out of range, will be carried over to the next bigger unit (s. example). */
  let makeWithYMD: (~year: int, ~month: int, ~day: int) => t

  /** Creates a date object with the given year, month, date (day of month) and hours. Be aware of using a value for year \< 100, because it behaves inconsistent (see https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global\_Objects/Date\#interpretation\_of\_two-digit\_years). Months are 0-indexed (0 = January, 11 = December). Values, which are out of range, will be carried over to the next bigger unit (s. example). */
  let makeWithYMDH: (~year: int, ~month: int, ~day: int, ~hours: int) => t

  /** Creates a date object with the given year, month, date (day of month), hours and minutes. Be aware of using a value for year \< 100, because it behaves inconsistent (see https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global\_Objects/Date\#interpretation\_of\_two-digit\_years). Months are 0-indexed (0 = January, 11 = December). Values, which are out of range, will be carried over to the next bigger unit (s. example). */
  let makeWithYMDHM: (~year: int, ~month: int, ~day: int, ~hours: int, ~minutes: int) => t =

  /** Returns the time, in milliseconds, since UNIX epoch (January 1, 1970 00:00:00 UTC). Be aware of using a value for year \< 100, because it behaves inconsistent (see https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global\_Objects/Date\#interpretation\_of\_two-digit\_years). Months are 0-indexed (0 = January, 11 = December). Values, which are out of range, will be carried over to the next bigger unit (s. example). */
  let makeWithYM: (~year: int, ~month: int) => msSinceEpoch

  /** Returns the time, in milliseconds, since UNIX epoch (January 1, 1970 00:00:00 UTC). Be aware of using a value for year \< 100, because it behaves inconsistent (see https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global\_Objects/Date\#interpretation\_of\_two-digit\_years). Months are 0-indexed (0 = January, 11 = December). Values, which are out of range, will be carried over to the next bigger unit (s. example). */
  let makeWithYMD: (~year: int, ~month: int, ~day: int) => msSinceEpoch

  /** Returns the time, in milliseconds, since UNIX epoch (January 1, 1970 00:00:00 UTC). Be aware of using a value for year \< 100, because it behaves inconsistent (see https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global\_Objects/Date\#interpretation\_of\_two-digit\_years). Months are 0-indexed (0 = January, 11 = December). Values, which are out of range, will be carried over to the next bigger unit (s. example). */
  let makeWithYMDH: (~year: int, ~month: int, ~day: int, ~hours: int) => msSinceEpoch =

  /** `now()` */
  let now: (unit) => msSinceEpoch

  /** `equal(date1, date2)` checks if two dates represent the same point in time. */
  let equal: (t, t) => bool

  /** `compare(date1, date2)` compares two dates chronologically, returns an `Ordering.t` value. */
  let compare: (t, t) => Stdlib_Ordering.t

  /** `getTime(date)` */
  let getTime: (t) => msSinceEpoch

  /** `getTimezoneOffset(date)` */
  let getTimezoneOffset: (t) => int

  /** `getFullYear(date)` */
  let getFullYear: (t) => int

  /** `getMonth(date)` */
  let getMonth: (t) => int

  /** `getDate(date)` */
  let getDate: (t) => int

  /** `getHours(date)` */
  let getHours: (t) => int

  /** `getMinutes(date)` */
  let getMinutes: (t) => int

  /** `getSeconds(date)` */
  let getSeconds: (t) => int

  /** `getMilliseconds(date)` */
  let getMilliseconds: (t) => int

  /** `getDay(date)` */
  let getDay: (t) => int

  /** `setFullYear(date, year)` */
  let setFullYear: (t, int) => unit

  /** `setFullYearM(date, ~year, ~month)` */
  let setFullYearM: (t, ~year: int, ~month: int) => unit

  /** `setFullYearMD(date, ~year, ~month, ~day)` */
  let setFullYearMD: (t, ~year: int, ~month: int, ~day: int) => unit

  /** `setMonth(date, month)` */
  let setMonth: (t, int) => unit

  /** `setDate(date, day)` */
  let setDate: (t, int) => unit

  /** `setHours(date, hours)` */
  let setHours: (t, int) => unit

  /** `setHoursM(date, ~hours, ~minutes)` */
  let setHoursM: (t, ~hours: int, ~minutes: int) => unit

  /** `setHoursMS(date, ~hours, ~minutes, ~seconds)` */
  let setHoursMS: (t, ~hours: int, ~minutes: int, ~seconds: int) => unit

  /** `setHoursMSMs(date, ~hours, ~minutes, ~seconds, ~milliseconds)` */
  let setHoursMSMs: (t, ~hours: int, ~minutes: int, ~seconds: int, ~milliseconds: int) => unit =

  /** `setMinutes(date, minutes)` */
  let setMinutes: (t, int) => unit

  /** `setMinutesS(date, ~minutes, ~seconds)` */
  let setMinutesS: (t, ~minutes: int, ~seconds: int) => unit

  /** `setMinutesSMs(date, ~minutes, ~seconds, ~milliseconds)` */
  let setMinutesSMs: (t, ~minutes: int, ~seconds: int, ~milliseconds: int) => unit

  /** `setSeconds(date, seconds)` */
  let setSeconds: (t, int) => unit

  /** `setSecondsMs(date, ~seconds, ~milliseconds)` */
  let setSecondsMs: (t, ~seconds: int, ~milliseconds: int) => unit

  /** `setMilliseconds(date, milliseconds)` */
  let setMilliseconds: (t, int) => unit

  /** `getUTCFullYear(date)` */
  let getUTCFullYear: (t) => int

  /** `getUTCMonth(date)` */
  let getUTCMonth: (t) => int

  /** `getUTCDate(date)` */
  let getUTCDate: (t) => int

  /** `getUTCHours(date)` */
  let getUTCHours: (t) => int

  /** `getUTCMinutes(date)` */
  let getUTCMinutes: (t) => int

  /** `getUTCSeconds(date)` */
  let getUTCSeconds: (t) => int

  /** `getUTCMilliseconds(date)` */
  let getUTCMilliseconds: (t) => int

  /** `getUTCDay(date)` */
  let getUTCDay: (t) => int

  /** `setUTCFullYear(date, year)` */
  let setUTCFullYear: (t, int) => unit

  /** `setUTCFullYearM(date, ~year, ~month)` */
  let setUTCFullYearM: (t, ~year: int, ~month: int) => unit

  /** `setUTCFullYearMD(date, ~year, ~month, ~day)` */
  let setUTCFullYearMD: (t, ~year: int, ~month: int, ~day: int) => unit

  /** `setUTCMonth(date, month)` */
  let setUTCMonth: (t, int) => unit

  /** `setDate(date, day)` */
  let setUTCDate: (t, int) => unit

  /** `setUTCHours(date, hours)` */
  let setUTCHours: (t, int) => unit

  /** `setHoursM(date, ~hours, ~minutes)` */
  let setUTCHoursM: (t, ~hours: int, ~minutes: int) => unit

  /** `setUTCHoursMS(date, ~hours, ~minutes, ~seconds)` */
  let setUTCHoursMS: (t, ~hours: int, ~minutes: int, ~seconds: int) => unit

  /** `setUTCMinutes(date, minutes)` */
  let setUTCMinutes: (t, int) => unit

  /** `setUTCMinutesS(date, ~minutes, ~seconds)` */
  let setUTCMinutesS: (t, ~minutes: int, ~seconds: int) => unit

  /** `setUTCMinutesSMs(date, ~minutes, ~seconds, ~milliseconds)` */
  let setUTCMinutesSMs: (t, ~minutes: int, ~seconds: int, ~milliseconds: int) => unit =

  /** `setUTCSeconds(date, seconds)` */
  let setUTCSeconds: (t, int) => unit

  /** `setUTCSecondsMs(date, ~seconds, ~milliseconds)` */
  let setUTCSecondsMs: (t, ~seconds: int, ~milliseconds: int) => unit

  /** `setUTCMilliseconds(date, milliseconds)` */
  let setUTCMilliseconds: (t, int) => unit

  /** `toDateString(date)` */
  let toDateString: (t) => string

  /** `toString(date)` */
  let toString: (t) => string

  /** `toTimeString(date)` */
  let toTimeString: (t) => string

  /** `toLocaleDateString(date)` */
  let toLocaleDateString: (t) => string

  /** `toLocaleDateStringWithLocale(date, locale)` */
  let toLocaleDateStringWithLocale: (t, string) => string

  /** `toLocaleDateStringWithLocaleAndOptions(date, locale, options)` */
  let toLocaleDateStringWithLocaleAndOptions: (t, string, localeOptions) => string =

  /** `toLocaleString(date)` */
  let toLocaleString: (t) => string

  /** `toLocaleStringWithLocale(date, locale)` */
  let toLocaleStringWithLocale: (t, string) => string

  /** `toLocaleStringWithLocaleAndOptions(date, locale, options)` */
  let toLocaleStringWithLocaleAndOptions: (t, string, localeOptions) => string

  /** `toLocaleTimeString(date)` */
  let toLocaleTimeString: (t) => string

  /** `toLocaleTimeStringWithLocale(date, locale)` */
  let toLocaleTimeStringWithLocale: (t, string) => string

  /** `toLocaleTimeStringWithLocaleAndOptions(date, locale, options)` */
  let toLocaleTimeStringWithLocaleAndOptions: (t, string, localeOptions) => string =

  /** `toISOString(date)` */
  let toISOString: (t) => string

  /** `toUTCString(date)` */
  let toUTCString: (t) => string

  /** `toJSON(date)` */
  let toJSON: (t) => option<string>

  /** `toTemporalInstant(date)` */
  let toTemporalInstant: (t) => Stdlib_Temporal_Common.instant

  /** `ignore(date)` ignores the provided date and returns unit. */
  let ignore: (t) => unit

}
