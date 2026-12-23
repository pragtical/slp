// Package time provides functionality for measuring and displaying time.
package time // import "time"

// The reference time, in numerical order.
const Layout

// These are predefined layouts for use in [Time.Format] and [time.Parse]. The reference time used in these layouts is the specific time stamp:
const ANSIC

// These are predefined layouts for use in [Time.Format] and [time.Parse]. The reference time used in these layouts is the specific time stamp:
const UnixDate

// These are predefined layouts for use in [Time.Format] and [time.Parse]. The reference time used in these layouts is the specific time stamp:
const RubyDate

// These are predefined layouts for use in [Time.Format] and [time.Parse]. The reference time used in these layouts is the specific time stamp:
const RFC822

// RFC822 with numeric zone
const RFC822Z

// These are predefined layouts for use in [Time.Format] and [time.Parse]. The reference time used in these layouts is the specific time stamp:
const RFC850

// These are predefined layouts for use in [Time.Format] and [time.Parse]. The reference time used in these layouts is the specific time stamp:
const RFC1123

// RFC1123 with numeric zone
const RFC1123Z

// These are predefined layouts for use in [Time.Format] and [time.Parse]. The reference time used in these layouts is the specific time stamp:
const RFC3339

// These are predefined layouts for use in [Time.Format] and [time.Parse]. The reference time used in these layouts is the specific time stamp:
const RFC3339Nano

// These are predefined layouts for use in [Time.Format] and [time.Parse]. The reference time used in these layouts is the specific time stamp:
const Kitchen

// Handy time stamps.
const Stamp

// These are predefined layouts for use in [Time.Format] and [time.Parse]. The reference time used in these layouts is the specific time stamp:
const StampMilli

// These are predefined layouts for use in [Time.Format] and [time.Parse]. The reference time used in these layouts is the specific time stamp:
const StampMicro

// These are predefined layouts for use in [Time.Format] and [time.Parse]. The reference time used in these layouts is the specific time stamp:
const StampNano

// These are predefined layouts for use in [Time.Format] and [time.Parse]. The reference time used in these layouts is the specific time stamp:
const DateTime

// These are predefined layouts for use in [Time.Format] and [time.Parse]. The reference time used in these layouts is the specific time stamp:
const DateOnly

// These are predefined layouts for use in [Time.Format] and [time.Parse]. The reference time used in these layouts is the specific time stamp:
const TimeOnly

// A Time represents an instant in time with nanosecond precision.
type Time struct{}

  // String returns the time formatted using the format string
  func (v Time) String() string

  // GoString implements [fmt.GoStringer] and formats t to be printed in Go source code.
  func (v Time) GoString() string

  // Format returns a textual representation of the time value formatted according to the layout defined by the argument. See the documentation for the constant called [Layout] to see how to represent the layout format.
  func (v Time) Format(layout string) string

  // AppendFormat is like [Time.Format] but appends the textual representation to b and returns the extended buffer.
  func (v Time) AppendFormat(b []byte, layout string) []byte

  // IsZero reports whether t represents the zero time instant, January 1, year 1, 00:00:00 UTC.
  func (v Time) IsZero() bool

  // After reports whether the time instant t is after u.
  func (v Time) After(u Time) bool

  // Before reports whether the time instant t is before u.
  func (v Time) Before(u Time) bool

  // Compare compares the time instant t with u. If t is before u, it returns -1; if t is after u, it returns +1; if they're the same, it returns 0.
  func (v Time) Compare(u Time) int

  // Equal reports whether t and u represent the same time instant. Two times can be equal even if they are in different locations. For example, 6:00 +0200 and 4:00 UTC are Equal. See the documentation on the Time type for the pitfalls of using == with Time values; most code should use Equal instead.
  func (v Time) Equal(u Time) bool

  // Date returns the year, month, and day in which t occurs.
  func (v Time) Date() (year int, month Month, day int)

  // Year returns the year in which t occurs.
  func (v Time) Year() int

  // Month returns the month of the year specified by t.
  func (v Time) Month() Month

  // Day returns the day of the month specified by t.
  func (v Time) Day() int

  // Weekday returns the day of the week specified by t.
  func (v Time) Weekday() Weekday

  // ISOWeek returns the ISO 8601 year and week number in which t occurs. Week ranges from 1 to 53. Jan 01 to Jan 03 of year n might belong to week 52 or 53 of year n-1, and Dec 29 to Dec 31 might belong to week 1 of year n+1.
  func (v Time) ISOWeek() (year, week int)

  // Clock returns the hour, minute, and second within the day specified by t.
  func (v Time) Clock() (hour, min, sec int)

  // Hour returns the hour within the day specified by t, in the range [0, 23].
  func (v Time) Hour() int

  // Minute returns the minute offset within the hour specified by t, in the range [0, 59].
  func (v Time) Minute() int

  // Second returns the second offset within the minute specified by t, in the range [0, 59].
  func (v Time) Second() int

  // Nanosecond returns the nanosecond offset within the second specified by t, in the range [0, 999999999].
  func (v Time) Nanosecond() int

  // YearDay returns the day of the year specified by t, in the range [1,365] for non-leap years, and [1,366] in leap years.
  func (v Time) YearDay() int

  // Add returns the time t+d.
  func (v Time) Add(d Duration) Time

  // Sub returns the duration t-u. If the result exceeds the maximum (or minimum) value that can be stored in a [Duration], the maximum (or minimum) duration will be returned. To compute t-d for a duration d, use t.Add(-d).
  func (v Time) Sub(u Time) Duration

  // AddDate returns the time corresponding to adding the given number of years, months, and days to t. For example, AddDate(-1, 2, 3) applied to January 1, 2011 returns March 4, 2010.
  func (v Time) AddDate(years int, months int, days int) Time

  // UTC returns t with the location set to UTC.
  func (v Time) UTC() Time

  // Local returns t with the location set to local time.
  func (v Time) Local() Time

  // In returns a copy of t representing the same time instant, but with the copy's location information set to loc for display purposes.
  func (v Time) In(loc *Location) Time

  // Location returns the time zone information associated with t.
  func (v Time) Location() *Location

  // Zone computes the time zone in effect at time t, returning the abbreviated name of the zone (such as "CET") and its offset in seconds east of UTC.
  func (v Time) Zone() (name string, offset int)

  // ZoneBounds returns the bounds of the time zone in effect at time t. The zone begins at start and the next zone begins at end. If the zone begins at the beginning of time, start will be returned as a zero Time. If the zone goes on forever, end will be returned as a zero Time. The Location of the returned times will be the same as t.
  func (v Time) ZoneBounds() (start, end Time)

  // Unix returns t as a Unix time, the number of seconds elapsed since January 1, 1970 UTC. The result does not depend on the location associated with t. Unix-like operating systems often record time as a 32-bit count of seconds, but since the method here returns a 64-bit value it is valid for billions of years into the past or future.
  func (v Time) Unix() int64

  // UnixMilli returns t as a Unix time, the number of milliseconds elapsed since January 1, 1970 UTC. The result is undefined if the Unix time in milliseconds cannot be represented by an int64 (a date more than 292 million years before or after 1970). The result does not depend on the location associated with t.
  func (v Time) UnixMilli() int64

  // UnixMicro returns t as a Unix time, the number of microseconds elapsed since January 1, 1970 UTC. The result is undefined if the Unix time in microseconds cannot be represented by an int64 (a date before year -290307 or after year 294246). The result does not depend on the location associated with t.
  func (v Time) UnixMicro() int64

  // UnixNano returns t as a Unix time, the number of nanoseconds elapsed since January 1, 1970 UTC. The result is undefined if the Unix time in nanoseconds cannot be represented by an int64 (a date before the year 1678 or after 2262). Note that this means the result of calling UnixNano on the zero Time is undefined. The result does not depend on the location associated with t.
  func (v Time) UnixNano() int64

  // AppendBinary implements the [encoding.BinaryAppender] interface.
  func (v Time) AppendBinary(b []byte) ([]byte, error)

  // MarshalBinary implements the [encoding.BinaryMarshaler] interface.
  func (v Time) MarshalBinary() ([]byte, error)

  // UnmarshalBinary implements the [encoding.BinaryUnmarshaler] interface.
  func (v Time) UnmarshalBinary(data []byte) error

  // GobEncode implements the gob.GobEncoder interface.
  func (v Time) GobEncode() ([]byte, error)

  // GobDecode implements the gob.GobDecoder interface.
  func (v Time) GobDecode(data []byte) error

  // MarshalJSON implements the [encoding/json.Marshaler] interface. The time is a quoted string in the RFC 3339 format with sub-second precision. If the timestamp cannot be represented as valid RFC 3339 (e.g., the year is out of range), then an error is reported.
  func (v Time) MarshalJSON() ([]byte, error)

  // UnmarshalJSON implements the [encoding/json.Unmarshaler] interface. The time must be a quoted string in the RFC 3339 format.
  func (v Time) UnmarshalJSON(data []byte) error

  // AppendText implements the [encoding.TextAppender] interface. The time is formatted in RFC 3339 format with sub-second precision. If the timestamp cannot be represented as valid RFC 3339 (e.g., the year is out of range), then an error is returned.
  func (v Time) AppendText(b []byte) ([]byte, error)

  // MarshalText implements the [encoding.TextMarshaler] interface. The output matches that of calling the [Time.AppendText] method.
  func (v Time) MarshalText() ([]byte, error)

  // UnmarshalText implements the [encoding.TextUnmarshaler] interface. The time must be in the RFC 3339 format.
  func (v Time) UnmarshalText(data []byte) error

  // IsDST reports whether the time in the configured location is in Daylight Savings Time.
  func (v Time) IsDST() bool

  // Truncate returns the result of rounding t down to a multiple of d (since the zero time). If d <= 0, Truncate returns t stripped of any monotonic clock reading but otherwise unchanged.
  func (v Time) Truncate(d Duration) Time

  // Round returns the result of rounding t to the nearest multiple of d (since the zero time). The rounding behavior for halfway values is to round up. If d <= 0, Round returns t stripped of any monotonic clock reading but otherwise unchanged.
  func (v Time) Round(d Duration) Time

// ParseError describes a problem parsing a time string.
type ParseError struct{}

  // Layout recorded by `ParseError`. Access this field on the time package’s `ParseError` value.
  Layout string

  // Value recorded by `ParseError`. Access this field on the time package’s `ParseError` value.
  Value string

  // Layout elem recorded by `ParseError`. Access this field on the time package’s `ParseError` value.
  LayoutElem string

  // Value elem recorded by `ParseError`. Access this field on the time package’s `ParseError` value.
  ValueElem string

  // Message recorded by `ParseError`. Access this field on the time package’s `ParseError` value.
  Message string

  // Error returns the string representation of a ParseError.
  func (v ParseError) Error() string

// Parse parses a formatted string and returns the time value it represents. See the documentation for the constant called [Layout] to see how to represent the format. The second argument must be parseable using the format string (layout) provided as the first argument.
func Parse(layout, value string) (Time, error)

// ParseInLocation is like Parse but differs in two important ways. First, in the absence of time zone information, Parse interprets a time as UTC; ParseInLocation interprets the time as in the given location. Second, when given a zone offset or abbreviation, Parse tries to match it against the Local location; ParseInLocation uses the given location.
func ParseInLocation(layout, value string, loc *Location) (Time, error)

// ParseDuration parses a duration string. A duration string is a possibly signed sequence of decimal numbers, each with optional fraction and a unit suffix, such as "300ms", "-1.5h" or "2h45m". Valid time units are "ns", "us" (or "µs"), "ms", "s", "m", "h".
func ParseDuration(s string) (Duration, error)

// Sleep pauses the current goroutine for at least the duration d. A negative or zero duration causes Sleep to return immediately.
func Sleep(d Duration)

// The Timer type represents a single event. When the Timer expires, the current time will be sent on C, unless the Timer was created by [AfterFunc]. A Timer must be created with [NewTimer] or AfterFunc.
type Timer struct{}

  // C recorded by `Timer`. Access this field on the time package’s `Timer` value.
  C <-chan Time

  // Stop prevents the [Timer] from firing. It returns true if the call stops the timer, false if the timer has already expired or been stopped.
  func (v Timer) Stop() bool

  // Reset changes the timer to expire after duration d. It returns true if the timer had been active, false if the timer had expired or been stopped.
  func (v Timer) Reset(d Duration) bool

// NewTimer creates a new Timer that will send the current time on its channel after at least duration d.
func NewTimer(d Duration) *Timer

// After waits for the duration to elapse and then sends the current time on the returned channel. It is equivalent to [NewTimer](d).C.
func After(d Duration) <-chan Time

// AfterFunc waits for the duration to elapse and then calls f in its own goroutine. It returns a [Timer] that can be used to cancel the call using its Stop method. The returned Timer's C field is not used and will be nil.
func AfterFunc(d Duration, f func()) *Timer

// A Ticker holds a channel that delivers “ticks” of a clock at intervals.
type Ticker struct{}

  // The channel on which the ticks are delivered.
  C <-chan Time

  // Stop turns off a ticker. After Stop, no more ticks will be sent. Stop does not close the channel, to permit calling [Ticker.Reset], and to prevent a concurrent goroutine reading from the channel from seeing an erroneous "tick".
  func (v Ticker) Stop()

  // Reset stops a ticker and resets its period to the specified duration. The next tick will arrive after the new period elapses. The duration d must be greater than zero; if not, Reset will panic.
  func (v Ticker) Reset(d Duration)

// NewTicker returns a new [Ticker] containing a channel that will send the current time on the channel after each tick. The period of the ticks is specified by the duration argument. The ticker will adjust the time interval or drop ticks to make up for slow receivers. The duration d must be greater than zero; if not, NewTicker will panic.
func NewTicker(d Duration) *Ticker

// Tick is a convenience wrapper for [NewTicker] providing access to the ticking channel only. Unlike NewTicker, Tick will return nil if d <= 0.
func Tick(d Duration) <-chan Time

// A Month specifies a month of the year (January = 1, ...).
type Month struct{}

  // String returns the English name of the month ("January", "February", ...).
  func (v Month) String() string

// Value `1 + 0` of type `Month`. Compare against `time.January`.
const January Month

// Value `1 + 1` of type `Month`. Compare against `time.February`.
const February Month

// Value `1 + 2` of type `Month`. Compare against `time.March`.
const March Month

// Value `1 + 3` of type `Month`. Compare against `time.April`.
const April Month

// Value `1 + 4` of type `Month`. Compare against `time.May`.
const May Month

// Value `1 + 5` of type `Month`. Compare against `time.June`.
const June Month

// Value `1 + 6` of type `Month`. Compare against `time.July`.
const July Month

// Value `1 + 7` of type `Month`. Compare against `time.August`.
const August Month

// Value `1 + 8` of type `Month`. Compare against `time.September`.
const September Month

// Value `1 + 9` of type `Month`. Compare against `time.October`.
const October Month

// Value `1 + 10` of type `Month`. Compare against `time.November`.
const November Month

// Value `1 + 11` of type `Month`. Compare against `time.December`.
const December Month

// A Weekday specifies a day of the week (Sunday = 0, ...).
type Weekday struct{}

  // String returns the English name of the day ("Sunday", "Monday", ...).
  func (v Weekday) String() string

// Value `0` of type `Weekday`. Compare against `time.Sunday`.
const Sunday Weekday

// Value `1` of type `Weekday`. Compare against `time.Monday`.
const Monday Weekday

// Value `2` of type `Weekday`. Compare against `time.Tuesday`.
const Tuesday Weekday

// Value `3` of type `Weekday`. Compare against `time.Wednesday`.
const Wednesday Weekday

// Value `4` of type `Weekday`. Compare against `time.Thursday`.
const Thursday Weekday

// Value `5` of type `Weekday`. Compare against `time.Friday`.
const Friday Weekday

// Value `6` of type `Weekday`. Compare against `time.Saturday`.
const Saturday Weekday

// A Duration represents the elapsed time between two instants as an int64 nanosecond count. The representation limits the largest representable duration to approximately 290 years.
type Duration struct{}

  // String returns a string representing the duration in the form "72h3m0.5s". Leading zero units are omitted. As a special case, durations less than one second format use a smaller unit (milli-, micro-, or nanoseconds) to ensure that the leading digit is non-zero. The zero duration formats as 0s.
  func (v Duration) String() string

  // Nanoseconds returns the duration as an integer nanosecond count.
  func (v Duration) Nanoseconds() int64

  // Microseconds returns the duration as an integer microsecond count.
  func (v Duration) Microseconds() int64

  // Milliseconds returns the duration as an integer millisecond count.
  func (v Duration) Milliseconds() int64

  // Seconds returns the duration as a floating point number of seconds.
  func (v Duration) Seconds() float64

  // Minutes returns the duration as a floating point number of minutes.
  func (v Duration) Minutes() float64

  // Hours returns the duration as a floating point number of hours.
  func (v Duration) Hours() float64

  // Truncate returns the result of rounding d toward zero to a multiple of m. If m <= 0, Truncate returns d unchanged.
  func (v Duration) Truncate(m Duration) Duration

  // Round returns the result of rounding d to the nearest multiple of m. The rounding behavior for halfway values is to round away from zero. If the result exceeds the maximum (or minimum) value that can be stored in a [Duration], Round returns the maximum (or minimum) duration. If m <= 0, Round returns d unchanged.
  func (v Duration) Round(m Duration) Duration

  // Abs returns the absolute value of d. As a special case, Duration([math.MinInt64]) is converted to Duration([math.MaxInt64]), reducing its magnitude by 1 nanosecond.
  func (v Duration) Abs() Duration

// Common durations. There is no definition for units of Day or larger to avoid confusion across daylight savings time zone transitions.
const Nanosecond Duration

// Common durations. There is no definition for units of Day or larger to avoid confusion across daylight savings time zone transitions.
const Microsecond

// Common durations. There is no definition for units of Day or larger to avoid confusion across daylight savings time zone transitions.
const Millisecond

// Common durations. There is no definition for units of Day or larger to avoid confusion across daylight savings time zone transitions.
const Second

// Common durations. There is no definition for units of Day or larger to avoid confusion across daylight savings time zone transitions.
const Minute

// Common durations. There is no definition for units of Day or larger to avoid confusion across daylight savings time zone transitions.
const Hour

// Since returns the time elapsed since t. It is shorthand for time.Now().Sub(t).
func Since(t Time) Duration

// Until returns the duration until t. It is shorthand for t.Sub(time.Now()).
func Until(t Time) Duration

// Now returns the current local time.
func Now() Time

// Unix returns the local Time corresponding to the given Unix time, sec seconds and nsec nanoseconds since January 1, 1970 UTC. It is valid to pass nsec outside the range [0, 999999999]. Not all sec values have a corresponding time value. One such value is 1<<63-1 (the largest int64 value).
func Unix(sec int64, nsec int64) Time

// UnixMilli returns the local Time corresponding to the given Unix time, msec milliseconds since January 1, 1970 UTC.
func UnixMilli(msec int64) Time

// UnixMicro returns the local Time corresponding to the given Unix time, usec microseconds since January 1, 1970 UTC.
func UnixMicro(usec int64) Time

// Date returns the Time corresponding to
func Date(year int, month Month, day, hour, min, sec, nsec int, loc *Location) Time

// A Location maps time instants to the zone in use at that time. Typically, the Location represents the collection of time offsets in use in a geographical area. For many Locations the time offset varies depending on whether daylight savings time is in use at the time instant.
type Location struct{}

  // String returns a descriptive name for the time zone information, corresponding to the name argument to [LoadLocation] or [FixedZone].
  func (v Location) String() string

// UTC represents Universal Coordinated Time (UTC).
var UTC *Location

// Local represents the system's local time zone. On Unix systems, Local consults the TZ environment variable to find the time zone to use. No TZ means use the system default /etc/localtime. TZ="" means use UTC. TZ="foo" means use file foo in the system timezone directory.
var Local *Location

// FixedZone returns a [Location] that always uses the given zone name and offset (seconds east of UTC).
func FixedZone(name string, offset int) *Location

// LoadLocation returns a [Location] with the given name.
func LoadLocation(name string) (*Location, error)

// LoadLocationFromTZData returns a new [Location] with the given name initialized from the IANA Time Zone database-formatted data. The data should be in the format of a standard IANA time zone file (for example, the content of /etc/localtime on Unix systems).
func LoadLocationFromTZData(name string, data []byte) (*Location, error)
