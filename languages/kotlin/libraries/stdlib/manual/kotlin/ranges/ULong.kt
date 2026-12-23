package kotlin.ranges

/** Use `ULong.coerceAtLeast(minimumValue: ULong)` to obtain `ULong`.
 * @see kotlin.ranges.coerceAtLeast */
fun ULong.coerceAtLeast(minimumValue: ULong): ULong

/** Use `ULong.coerceAtMost(maximumValue: ULong)` to obtain `ULong`.
 * @see kotlin.ranges.coerceAtMost */
fun ULong.coerceAtMost(maximumValue: ULong): ULong

/** Use `ULong.coerceIn(minimumValue: ULong, maximumValue: ULong)` to obtain `ULong`.
 * @see kotlin.ranges.coerceIn */
fun ULong.coerceIn(minimumValue: ULong, maximumValue: ULong): ULong

/** Ensures that this value lies in the specified range.
 * @see kotlin.ranges.coerceIn */
fun ULong.coerceIn(range: ClosedRange<ULong>): ULong

/** Use `ULong.downTo(to: ULong)` to obtain `ULongProgression`.
 * @see kotlin.ranges.downTo */
fun ULong.downTo(to: ULong): ULongProgression

/** Use `ULong.until(to: ULong)` to obtain `ULongRange`.
 * @see kotlin.ranges.until */
fun ULong.until(to: ULong): ULongRange
