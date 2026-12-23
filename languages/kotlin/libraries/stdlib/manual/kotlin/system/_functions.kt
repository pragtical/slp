package kotlin.system

/** Terminates the currently running process. */
fun exitProcess(status: Int): Nothing

/** Warning since 1.9 */
fun getTimeMicros(): Long

/** Warning since 1.9 */
fun getTimeMillis(): Long

/** Warning since 1.9 */
fun getTimeNanos(): Long

/** Executes the given block and returns elapsed time in nanoseconds. For a more human-readable and typed output, measureTime can be used instead. */
fun measureNanoTime(block: () -> Unit): Long

/** Warning since 1.9 */
fun measureTimeMicros(block: () -> Unit): Long

/** Executes the given block and returns elapsed time in milliseconds. */
fun measureTimeMillis(block: () -> Unit): Long
