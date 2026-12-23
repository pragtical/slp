package kotlin.time

/** Executes the given function block and returns the duration of the elapsed time interval. */
fun measureTime(block: () -> Unit): Duration

/** Executes the given function block and returns an instance of TimedValue class, containing both the result of the function execution and the duration of the elapsed time interval. */
fun <T> measureTimedValue(block: () -> T): TimedValue<T>
