package kotlin.time

/** Returns a Duration equal to this Long number of days.
 * @see kotlin.time.Duration.Companion.days */
val Long.days: Duration

/** Returns a Duration equal to this Long number of hours.
 * @see kotlin.time.Duration.Companion.hours */
val Long.hours: Duration

/** Returns a Duration equal to this Long number of microseconds.
 * @see kotlin.time.Duration.Companion.microseconds */
val Long.microseconds: Duration

/** Returns a Duration equal to this Long number of milliseconds.
 * @see kotlin.time.Duration.Companion.milliseconds */
val Long.milliseconds: Duration

/** Returns a Duration equal to this Long number of minutes.
 * @see kotlin.time.Duration.Companion.minutes */
val Long.minutes: Duration

/** Returns a Duration equal to this Long number of nanoseconds.
 * @see kotlin.time.Duration.Companion.nanoseconds */
val Long.nanoseconds: Duration

/** Returns a Duration equal to this Long number of seconds.
 * @see kotlin.time.Duration.Companion.seconds */
val Long.seconds: Duration

/** Returns a Duration equal to this Long number of the specified unit.
 * @see kotlin.time.toDuration */
fun Long.toDuration(unit: DurationUnit): Duration
