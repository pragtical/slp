package kotlin.ranges

/** Ensures that this value is not less than the specified minimumValue.
 * @see kotlin.ranges.coerceAtLeast */
fun UShort.coerceAtLeast(minimumValue: UShort): UShort

/** Ensures that this value is not greater than the specified maximumValue.
 * @see kotlin.ranges.coerceAtMost */
fun UShort.coerceAtMost(maximumValue: UShort): UShort

/** Ensures that this value lies in the specified range minimumValue..maximumValue.
 * @see kotlin.ranges.coerceIn */
fun UShort.coerceIn(minimumValue: UShort, maximumValue: UShort): UShort

/** Returns a progression from this value down to and including the specified to value with the step -1.
 * @see kotlin.ranges.downTo */
fun UShort.downTo(to: UShort): UIntProgression

/** Returns a range from this value up to but excluding the specified to value.
 * @see kotlin.ranges.until */
fun UShort.until(to: UShort): UIntRange
