package kotlin.time

/** Returns a Duration equal to this Int number of days.
 * @see kotlin.time.Duration.Companion.days */
val Int.days: Duration

/** Returns a Duration equal to this Int number of hours.
 * @see kotlin.time.Duration.Companion.hours */
val Int.hours: Duration

/** Returns a Duration equal to this Int number of microseconds.
 * @see kotlin.time.Duration.Companion.microseconds */
val Int.microseconds: Duration

/** Returns a Duration equal to this Int number of milliseconds.
 * @see kotlin.time.Duration.Companion.milliseconds */
val Int.milliseconds: Duration

/** Returns a Duration equal to this Int number of minutes.
 * @see kotlin.time.Duration.Companion.minutes */
val Int.minutes: Duration

/** Returns a Duration equal to this Int number of nanoseconds.
 * @see kotlin.time.Duration.Companion.nanoseconds */
val Int.nanoseconds: Duration

/** Returns a Duration equal to this Int number of seconds.
 * @see kotlin.time.Duration.Companion.seconds */
val Int.seconds: Duration

/** Returns a duration whose value is the specified duration value multiplied by this number.
 * @see kotlin.time.times */
fun Int.times(duration: Duration): Duration

/** Returns a Duration equal to this Int number of the specified unit.
 * @see kotlin.time.toDuration */
fun Int.toDuration(unit: DurationUnit): Duration
