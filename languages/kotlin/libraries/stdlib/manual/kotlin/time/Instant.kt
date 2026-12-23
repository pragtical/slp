package kotlin.time

/** A moment in time. */
class Instant : Comparable<Instant> , Serializable {
}

/** Use `Instant.Companion` from `kotlin.time`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.time/-instant/-companion/index.html). */
object Instant.Companion {
}

/** Compares this instant with the other instant. */
fun Instant.compareTo(other: Instant): Int

/** The number of seconds from the epoch instant 1970-01-01T00:00:00Z rounded down to a Long number. */
val Instant.epochSeconds: Long

/** Indicates whether some other object is "equal to" this one. */
fun Instant.equals(other: Any?): Boolean

/** Returns a hash code value for the object. */
fun Instant.hashCode(): Int

/** Returns an instant that is the result of subtracting the specified duration from this instant. */
fun Instant.minus(duration: Duration): Instant

/** Returns the Duration between two instants: other and this. */
fun Instant.minus(other: Instant): Duration

/** The number of nanoseconds by which this instant is later than epochSeconds from the epoch instant. */
val Instant.nanosecondsOfSecond: Int

/** Returns an instant that is the result of adding the specified duration to this instant. */
fun Instant.plus(duration: Duration): Instant

/** Returns the number of milliseconds from the epoch instant 1970-01-01T00:00:00Z. */
fun Instant.toEpochMilliseconds(): Long

/** Converts this instant to the ISO 8601 string representation, for example, 2023-01-02T23:40:57.120Z. */
fun Instant.toString(): String

/** Returns true if the instant is Instant.DISTANT_FUTURE or later.
 * @see kotlin.time.isDistantFuture */
val Instant.isDistantFuture: Boolean

/** Returns true if the instant is Instant.DISTANT_PAST or earlier.
 * @see kotlin.time.isDistantPast */
val Instant.isDistantPast: Boolean

/** Converts this kotlin.time.Instant value to a java.time.Instant value.
 * @see kotlin.time.toJavaInstant */
fun Instant.toJavaInstant(): Instant

/** Converts the Instant to an instance of JS Date.
 * @see kotlin.time.toJSDate */
fun Instant.toJSDate(): Date

/** Converts this java.time.Instant value to a kotlin.time.Instant value.
 * @see kotlin.time.toKotlinInstant */
fun Instant.toKotlinInstant(): Instant
