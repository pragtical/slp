package kotlin.time

/** Creates a Clock that uses the time mark at the moment of creation to determine how far the current moment is from the origin.
 * @see kotlin.time.asClock */
fun TimeSource.asClock(origin: Instant): Clock

/** Executes the given function block and returns the duration of the elapsed time interval.
 * @see kotlin.time.measureTime */
fun TimeSource.measureTime(block: () -> Unit): Duration

/** Executes the given function block and returns an instance of TimedValue class, containing both the result of function execution and the duration of the elapsed time interval.
 * @see kotlin.time.measureTimedValue */
fun <T> TimeSource.measureTimedValue(block: () -> T): TimedValue<T>

/** A source of time for measuring time intervals. */
interface TimeSource {
}

/** Use `TimeSource.Companion` from `kotlin.time`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.time/-time-source/-companion/index.html). */
object TimeSource.Companion {
}

/** Marks a point in time on this time source. */
fun TimeSource.markNow(): TimeMark

/** The most precise time source available in the platform. */
object TimeSource.Monotonic {
}

/** A TimeSource that returns time marks that can be compared for difference with each other. */
interface TimeSource.WithComparableMarks : TimeSource {
}
