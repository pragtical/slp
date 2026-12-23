package kotlin.ranges

/** Use `Byte.coerceAtLeast(minimumValue: Byte)` to obtain `Byte`.
 * @see kotlin.ranges.coerceAtLeast */
fun Byte.coerceAtLeast(minimumValue: Byte): Byte

/** Use `Byte.coerceAtMost(maximumValue: Byte)` to obtain `Byte`.
 * @see kotlin.ranges.coerceAtMost */
fun Byte.coerceAtMost(maximumValue: Byte): Byte

/** Use `Byte.coerceIn(minimumValue: Byte, maximumValue: Byte)` to obtain `Byte`.
 * @see kotlin.ranges.coerceIn */
fun Byte.coerceIn(minimumValue: Byte, maximumValue: Byte): Byte

/** Use `Byte.downTo(to: Byte)` to obtain `IntProgression`.
 * @see kotlin.ranges.downTo */
fun Byte.downTo(to: Byte): IntProgression

/** Use `Byte.downTo(to: Int)` to obtain `IntProgression`.
 * @see kotlin.ranges.downTo */
fun Byte.downTo(to: Int): IntProgression

/** Use `Byte.downTo(to: Long)` to obtain `LongProgression`.
 * @see kotlin.ranges.downTo */
fun Byte.downTo(to: Long): LongProgression

/** Use `Byte.downTo(to: Short)` to obtain `IntProgression`.
 * @see kotlin.ranges.downTo */
fun Byte.downTo(to: Short): IntProgression

/** Use `Byte.until(to: Byte)` to obtain `IntRange`.
 * @see kotlin.ranges.until */
fun Byte.until(to: Byte): IntRange

/** Use `Byte.until(to: Int)` to obtain `IntRange`.
 * @see kotlin.ranges.until */
fun Byte.until(to: Int): IntRange

/** Use `Byte.until(to: Long)` to obtain `LongRange`.
 * @see kotlin.ranges.until */
fun Byte.until(to: Long): LongRange

/** Use `Byte.until(to: Short)` to obtain `IntRange`.
 * @see kotlin.ranges.until */
fun Byte.until(to: Short): IntRange
