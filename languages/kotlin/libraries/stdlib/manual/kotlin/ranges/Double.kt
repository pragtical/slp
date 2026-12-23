package kotlin.ranges

/** Ensures that this value is not less than the specified minimumValue.
 * @see kotlin.ranges.coerceAtLeast */
fun Double.coerceAtLeast(minimumValue: Double): Double

/** Ensures that this value is not greater than the specified maximumValue.
 * @see kotlin.ranges.coerceAtMost */
fun Double.coerceAtMost(maximumValue: Double): Double

/** Ensures that this value lies in the specified range minimumValue..maximumValue.
 * @see kotlin.ranges.coerceIn */
fun Double.coerceIn(minimumValue: Double, maximumValue: Double): Double

/** Creates a range from this Double value to the specified that value.
 * @see kotlin.ranges.rangeTo */
fun Double.rangeTo(that: Double): ClosedFloatingPointRange<Double>

/** Creates an open-ended range from this Double value to the specified that value.
 * @see kotlin.ranges.rangeUntil */
fun Double.rangeUntil(that: Double): OpenEndRange<Double>
