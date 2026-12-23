package kotlin.time

/** Executes the given function block and returns the duration of the elapsed time interval.
 * @see kotlin.time.measureTime */
fun TimeSource.Monotonic.measureTime(block: () -> Unit): Duration

/** Executes the given function block and returns an instance of TimedValue class, containing both the result of function execution and the duration of the elapsed time interval.
 * @see kotlin.time.measureTimedValue */
fun <T> TimeSource.Monotonic.measureTimedValue(block: () -> T): TimedValue<T>

/** Marks a point in time on this time source. */
fun TimeSource.Monotonic.markNow(): TimeSource.Monotonic.ValueTimeMark

/** Returns a string representation of the object. */
fun TimeSource.Monotonic.toString(): String
