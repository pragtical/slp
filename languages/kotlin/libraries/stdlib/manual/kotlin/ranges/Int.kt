package kotlin.ranges

/** Use `Int.coerceAtLeast(minimumValue: Int)` to obtain `Int`.
 * @see kotlin.ranges.coerceAtLeast */
fun Int.coerceAtLeast(minimumValue: Int): Int

/** Use `Int.coerceAtMost(maximumValue: Int)` to obtain `Int`.
 * @see kotlin.ranges.coerceAtMost */
fun Int.coerceAtMost(maximumValue: Int): Int

/** Use `Int.coerceIn(minimumValue: Int, maximumValue: Int)` to obtain `Int`.
 * @see kotlin.ranges.coerceIn */
fun Int.coerceIn(minimumValue: Int, maximumValue: Int): Int

/** Use `Int.coerceIn(range: ClosedRange<Int>)` to obtain `Int`.
 * @see kotlin.ranges.coerceIn */
fun Int.coerceIn(range: ClosedRange<Int>): Int

/** Use `Int.downTo(to: Byte)` to obtain `IntProgression`.
 * @see kotlin.ranges.downTo */
fun Int.downTo(to: Byte): IntProgression

/** Use `Int.downTo(to: Int)` to obtain `IntProgression`.
 * @see kotlin.ranges.downTo */
fun Int.downTo(to: Int): IntProgression

/** Use `Int.downTo(to: Long)` to obtain `LongProgression`.
 * @see kotlin.ranges.downTo */
fun Int.downTo(to: Long): LongProgression

/** Use `Int.downTo(to: Short)` to obtain `IntProgression`.
 * @see kotlin.ranges.downTo */
fun Int.downTo(to: Short): IntProgression

/** Use `Int.until(to: Byte)` to obtain `IntRange`.
 * @see kotlin.ranges.until */
fun Int.until(to: Byte): IntRange

/** Use `Int.until(to: Int)` to obtain `IntRange`.
 * @see kotlin.ranges.until */
fun Int.until(to: Int): IntRange

/** Use `Int.until(to: Long)` to obtain `LongRange`.
 * @see kotlin.ranges.until */
fun Int.until(to: Long): LongRange

/** Use `Int.until(to: Short)` to obtain `IntRange`.
 * @see kotlin.ranges.until */
fun Int.until(to: Short): IntRange
