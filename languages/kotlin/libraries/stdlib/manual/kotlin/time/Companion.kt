package kotlin.time

/** Converts the given time duration value expressed in the specified sourceUnit into the specified targetUnit. */
fun Duration.Companion.convert(value: Double, sourceUnit: DurationUnit, targetUnit: DurationUnit): Double

/** The duration whose value is positive infinity. It is useful for representing timeouts that should never expire. */
val Duration.Companion.INFINITE: Duration

/** Parses a string that represents a duration and returns the parsed Duration value. */
fun Duration.Companion.parse(value: String): Duration

/** Parses a string that represents a duration in a restricted ISO-8601 composite representation and returns the parsed Duration value. Composite representation is a relaxed version of ISO-8601 duration format that supports negative durations and negative values of individual components. */
fun Duration.Companion.parseIsoString(value: String): Duration

/** Parses a string that represents a duration in restricted ISO-8601 composite representation and returns the parsed Duration value or null if the string doesn't represent a duration in the format acceptable by parseIsoString. */
fun Duration.Companion.parseIsoStringOrNull(value: String): Duration?

/** Parses a string that represents a duration and returns the parsed Duration value, or null if the string doesn't represent a duration in any of the supported formats. */
fun Duration.Companion.parseOrNull(value: String): Duration?

/** The duration equal to exactly 0 seconds. */
val Duration.Companion.ZERO: Duration

/** An instant value that is far in the future. */
val Instant.Companion.DISTANT_FUTURE: Instant

/** An instant value that is far in the past. */
val Instant.Companion.DISTANT_PAST: Instant

/** Returns an Instant that is epochMilliseconds number of milliseconds from the epoch instant 1970-01-01T00:00:00Z. */
fun Instant.Companion.fromEpochMilliseconds(epochMilliseconds: Long): Instant

/** Use `Instant.Companion.fromEpochSeconds(epochSeconds: Long, nanosecondAdjustment: Long = 0)` to obtain `Instant`. */
fun Instant.Companion.fromEpochSeconds(epochSeconds: Long, nanosecondAdjustment: Long = 0): Instant

/** Returns an Instant that is the epochSeconds number of seconds from the epoch instant 1970-01-01T00:00:00Z and the nanosecondAdjustment number of nanoseconds. */
fun Instant.Companion.fromEpochSeconds(epochSeconds: Long, nanosecondAdjustment: Int): Instant

/** Use Clock.System.now() instead */
fun Instant.Companion.now(): Instant

/** Parses an ISO 8601 string that represents an instant (for example, 2020-08-30T18:43:00Z). */
fun Instant.Companion.parse(input: CharSequence): Instant

/** Parses an ISO 8601 string that represents an instant (for example, 2020-08-30T18:43:00Z), or returns null if the string cannot be parsed or the boundaries of Instant are exceeded. */
fun Instant.Companion.parseOrNull(input: CharSequence): Instant?
