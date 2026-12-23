package kotlin.time

/** Represents the amount of time one instant of time is away from another instant. */
class Duration : Comparable<Duration> {
}

/** Returns the absolute value of this value. The returned value is always non-negative. */
val Duration.absoluteValue: Duration

/** Use `Duration.Companion` from `kotlin.time`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.time/-duration/-companion/index.html). */
object Duration.Companion {
}

/** Compares this object with the specified object for order. Returns zero if this object is equal to the specified other object, a negative number if it's less than other, or a positive number if it's greater than other. */
fun Duration.compareTo(other: Duration): Int

/** Returns a duration whose value is this duration value divided by the given scale number. */
fun Duration.div(scale: Int): Duration

/** Returns a duration whose value is this duration value divided by the given scale number. */
fun Duration.div(scale: Double): Duration

/** Returns a number that is the ratio of this and other duration values. */
fun Duration.div(other: Duration): Double

/** The value of this duration expressed as a Long number of days. */
val Duration.inWholeDays: Long

/** The value of this duration expressed as a Long number of hours. */
val Duration.inWholeHours: Long

/** The value of this duration expressed as a Long number of microseconds. */
val Duration.inWholeMicroseconds: Long

/** The value of this duration expressed as a Long number of milliseconds. */
val Duration.inWholeMilliseconds: Long

/** The value of this duration expressed as a Long number of minutes. */
val Duration.inWholeMinutes: Long

/** The value of this duration expressed as a Long number of nanoseconds. */
val Duration.inWholeNanoseconds: Long

/** The value of this duration expressed as a Long number of seconds. */
val Duration.inWholeSeconds: Long

/** Returns true, if the duration value is finite. */
fun Duration.isFinite(): Boolean

/** Returns true, if the duration value is infinite. */
fun Duration.isInfinite(): Boolean

/** Returns true, if the duration value is less than zero. */
fun Duration.isNegative(): Boolean

/** Returns true, if the duration value is greater than zero. */
fun Duration.isPositive(): Boolean

/** Returns a duration whose value is the difference between this and other duration values. */
fun Duration.minus(other: Duration): Duration

/** Returns a duration whose value is the sum of this and other duration values. */
fun Duration.plus(other: Duration): Duration

/** Returns a duration whose value is this duration value multiplied by the given scale number. */
fun Duration.times(scale: Int): Duration

/** Returns a duration whose value is this duration value multiplied by the given scale number. */
fun Duration.times(scale: Double): Duration

/** Splits this duration into days, hours, minutes, seconds, and nanoseconds and executes the given action with these components. The result of action is returned as the result of this function. */
fun <T> Duration.toComponents(action: (days: Long, hours: Int, minutes: Int, seconds: Int, nanoseconds: Int) -> T): T

/** Splits this duration into hours, minutes, seconds, and nanoseconds and executes the given action with these components. The result of action is returned as the result of this function. */
fun <T> Duration.toComponents(action: (hours: Long, minutes: Int, seconds: Int, nanoseconds: Int) -> T): T

/** Splits this duration into minutes, seconds, and nanoseconds and executes the given action with these components. The result of action is returned as the result of this function. */
fun <T> Duration.toComponents(action: (minutes: Long, seconds: Int, nanoseconds: Int) -> T): T

/** Splits this duration into seconds, and nanoseconds and executes the given action with these components. The result of action is returned as the result of this function. */
fun <T> Duration.toComponents(action: (seconds: Long, nanoseconds: Int) -> T): T

/** Returns the value of this duration expressed as a Double number of the specified unit. */
fun Duration.toDouble(unit: DurationUnit): Double

/** Returns the value of this duration expressed as an Int number of the specified unit. */
fun Duration.toInt(unit: DurationUnit): Int

/** Returns an ISO-8601 based string representation of this duration. */
fun Duration.toIsoString(): String

/** Returns the value of this duration expressed as a Long number of the specified unit. */
fun Duration.toLong(unit: DurationUnit): Long

/** Returns a string representation of this duration value expressed as a combination of numeric components, each in its own unit. */
fun Duration.toString(): String

/** Returns a string representation of this duration value expressed in the given unit and formatted with the specified decimals number of digits after decimal point. */
fun Duration.toString(unit: DurationUnit, decimals: Int = 0): String

/** Returns the negative of this value. */
fun Duration.unaryMinus(): Duration

/** Converts kotlin.time.Duration value to java.time.Duration value.
 * @see kotlin.time.toJavaDuration */
fun Duration.toJavaDuration(): Duration

/** Converts java.time.Duration value to kotlin.time.Duration value.
 * @see kotlin.time.toKotlinDuration */
fun Duration.toKotlinDuration(): Duration
