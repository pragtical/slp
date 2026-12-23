package kotlin.ranges

/** Use `Short.coerceAtLeast(minimumValue: Short)` to obtain `Short`.
 * @see kotlin.ranges.coerceAtLeast */
fun Short.coerceAtLeast(minimumValue: Short): Short

/** Use `Short.coerceAtMost(maximumValue: Short)` to obtain `Short`.
 * @see kotlin.ranges.coerceAtMost */
fun Short.coerceAtMost(maximumValue: Short): Short

/** Use `Short.coerceIn(minimumValue: Short, maximumValue: Short)` to obtain `Short`.
 * @see kotlin.ranges.coerceIn */
fun Short.coerceIn(minimumValue: Short, maximumValue: Short): Short

/** Use `Short.downTo(to: Byte)` to obtain `IntProgression`.
 * @see kotlin.ranges.downTo */
fun Short.downTo(to: Byte): IntProgression

/** Use `Short.downTo(to: Int)` to obtain `IntProgression`.
 * @see kotlin.ranges.downTo */
fun Short.downTo(to: Int): IntProgression

/** Use `Short.downTo(to: Long)` to obtain `LongProgression`.
 * @see kotlin.ranges.downTo */
fun Short.downTo(to: Long): LongProgression

/** Returns a progression from this value down to and including the specified to value with the step -1.
 * @see kotlin.ranges.downTo */
fun Short.downTo(to: Short): IntProgression

/** Use `Short.until(to: Byte)` to obtain `IntRange`.
 * @see kotlin.ranges.until */
fun Short.until(to: Byte): IntRange

/** Use `Short.until(to: Int)` to obtain `IntRange`.
 * @see kotlin.ranges.until */
fun Short.until(to: Int): IntRange

/** Use `Short.until(to: Long)` to obtain `LongRange`.
 * @see kotlin.ranges.until */
fun Short.until(to: Long): LongRange

/** Returns a range from this value up to but excluding the specified to value.
 * @see kotlin.ranges.until */
fun Short.until(to: Short): IntRange
