package kotlin.ranges

/** Ensures that this value is not less than the specified minimumValue.
 * @see kotlin.ranges.coerceAtLeast */
fun <T : Comparable<T>> T.coerceAtLeast(minimumValue: T): T

/** Ensures that this value is not greater than the specified maximumValue.
 * @see kotlin.ranges.coerceAtMost */
fun <T : Comparable<T>> T.coerceAtMost(maximumValue: T): T

/** Ensures that this value lies in the specified range minimumValue..maximumValue.
 * @see kotlin.ranges.coerceIn */
fun <T : Comparable<T>> T.coerceIn(minimumValue: T?, maximumValue: T?): T

/** Ensures that this value lies in the specified range.
 * @see kotlin.ranges.coerceIn */
fun <T : Comparable<T>> T.coerceIn(range: ClosedFloatingPointRange<T>): T

/** Ensures that this value lies in the specified range.
 * @see kotlin.ranges.coerceIn */
fun <T : Comparable<T>> T.coerceIn(range: ClosedRange<T>): T

/** Creates a range from this Comparable value to the specified that value.
 * @see kotlin.ranges.rangeTo */
fun <T : Comparable<T>> T.rangeTo(that: T): ClosedRange<T>

/** Creates an open-ended range from this Comparable value to the specified that value.
 * @see kotlin.ranges.rangeUntil */
fun <T : Comparable<T>> T.rangeUntil(that: T): OpenEndRange<T>
