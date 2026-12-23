package kotlin.time

/** Returns a Duration equal to this Double number of days.
 * @see kotlin.time.Duration.Companion.days */
val Double.days: Duration

/** Returns a Duration equal to this Double number of hours.
 * @see kotlin.time.Duration.Companion.hours */
val Double.hours: Duration

/** Returns a Duration equal to this Double number of microseconds.
 * @see kotlin.time.Duration.Companion.microseconds */
val Double.microseconds: Duration

/** Returns a Duration equal to this Double number of milliseconds.
 * @see kotlin.time.Duration.Companion.milliseconds */
val Double.milliseconds: Duration

/** Returns a Duration equal to this Double number of minutes.
 * @see kotlin.time.Duration.Companion.minutes */
val Double.minutes: Duration

/** Returns a Duration equal to this Double number of nanoseconds.
 * @see kotlin.time.Duration.Companion.nanoseconds */
val Double.nanoseconds: Duration

/** Returns a Duration equal to this Double number of seconds.
 * @see kotlin.time.Duration.Companion.seconds */
val Double.seconds: Duration

/** Returns a duration whose value is the specified duration value multiplied by this number.
 * @see kotlin.time.times */
fun Double.times(duration: Duration): Duration

/** Returns a Duration equal to this Double number of the specified unit.
 * @see kotlin.time.toDuration */
fun Double.toDuration(unit: DurationUnit): Duration
