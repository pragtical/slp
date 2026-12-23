package kotlin.ranges

/** Use `UInt.coerceAtLeast(minimumValue: UInt)` to obtain `UInt`.
 * @see kotlin.ranges.coerceAtLeast */
fun UInt.coerceAtLeast(minimumValue: UInt): UInt

/** Use `UInt.coerceAtMost(maximumValue: UInt)` to obtain `UInt`.
 * @see kotlin.ranges.coerceAtMost */
fun UInt.coerceAtMost(maximumValue: UInt): UInt

/** Use `UInt.coerceIn(minimumValue: UInt, maximumValue: UInt)` to obtain `UInt`.
 * @see kotlin.ranges.coerceIn */
fun UInt.coerceIn(minimumValue: UInt, maximumValue: UInt): UInt

/** Use `UInt.coerceIn(range: ClosedRange<UInt>)` to obtain `UInt`.
 * @see kotlin.ranges.coerceIn */
fun UInt.coerceIn(range: ClosedRange<UInt>): UInt

/** Use `UInt.downTo(to: UInt)` to obtain `UIntProgression`.
 * @see kotlin.ranges.downTo */
fun UInt.downTo(to: UInt): UIntProgression

/** Use `UInt.until(to: UInt)` to obtain `UIntRange`.
 * @see kotlin.ranges.until */
fun UInt.until(to: UInt): UIntRange
