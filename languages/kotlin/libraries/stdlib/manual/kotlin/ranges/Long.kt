package kotlin.ranges

/** Use `Long.coerceAtLeast(minimumValue: Long)` to obtain `Long`.
 * @see kotlin.ranges.coerceAtLeast */
fun Long.coerceAtLeast(minimumValue: Long): Long

/** Use `Long.coerceAtMost(maximumValue: Long)` to obtain `Long`.
 * @see kotlin.ranges.coerceAtMost */
fun Long.coerceAtMost(maximumValue: Long): Long

/** Use `Long.coerceIn(minimumValue: Long, maximumValue: Long)` to obtain `Long`.
 * @see kotlin.ranges.coerceIn */
fun Long.coerceIn(minimumValue: Long, maximumValue: Long): Long

/** Ensures that this value lies in the specified range.
 * @see kotlin.ranges.coerceIn */
fun Long.coerceIn(range: ClosedRange<Long>): Long

/** Use `Long.downTo(to: Byte)` to obtain `LongProgression`.
 * @see kotlin.ranges.downTo */
fun Long.downTo(to: Byte): LongProgression

/** Use `Long.downTo(to: Int)` to obtain `LongProgression`.
 * @see kotlin.ranges.downTo */
fun Long.downTo(to: Int): LongProgression

/** Use `Long.downTo(to: Long)` to obtain `LongProgression`.
 * @see kotlin.ranges.downTo */
fun Long.downTo(to: Long): LongProgression

/** Use `Long.downTo(to: Short)` to obtain `LongProgression`.
 * @see kotlin.ranges.downTo */
fun Long.downTo(to: Short): LongProgression

/** Use `Long.until(to: Byte)` to obtain `LongRange`.
 * @see kotlin.ranges.until */
fun Long.until(to: Byte): LongRange

/** Use `Long.until(to: Int)` to obtain `LongRange`.
 * @see kotlin.ranges.until */
fun Long.until(to: Int): LongRange

/** Use `Long.until(to: Long)` to obtain `LongRange`.
 * @see kotlin.ranges.until */
fun Long.until(to: Long): LongRange

/** Use `Long.until(to: Short)` to obtain `LongRange`.
 * @see kotlin.ranges.until */
fun Long.until(to: Short): LongRange
