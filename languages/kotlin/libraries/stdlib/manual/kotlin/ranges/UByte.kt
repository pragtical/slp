package kotlin.ranges

/** Use `UByte.coerceAtLeast(minimumValue: UByte)` to obtain `UByte`.
 * @see kotlin.ranges.coerceAtLeast */
fun UByte.coerceAtLeast(minimumValue: UByte): UByte

/** Use `UByte.coerceAtMost(maximumValue: UByte)` to obtain `UByte`.
 * @see kotlin.ranges.coerceAtMost */
fun UByte.coerceAtMost(maximumValue: UByte): UByte

/** Use `UByte.coerceIn(minimumValue: UByte, maximumValue: UByte)` to obtain `UByte`.
 * @see kotlin.ranges.coerceIn */
fun UByte.coerceIn(minimumValue: UByte, maximumValue: UByte): UByte

/** Use `UByte.downTo(to: UByte)` to obtain `UIntProgression`.
 * @see kotlin.ranges.downTo */
fun UByte.downTo(to: UByte): UIntProgression

/** Use `UByte.until(to: UByte)` to obtain `UIntRange`.
 * @see kotlin.ranges.until */
fun UByte.until(to: UByte): UIntRange
