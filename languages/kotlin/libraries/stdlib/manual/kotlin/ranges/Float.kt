package kotlin.ranges

/** Use `Float.coerceAtLeast(minimumValue: Float)` to obtain `Float`.
 * @see kotlin.ranges.coerceAtLeast */
fun Float.coerceAtLeast(minimumValue: Float): Float

/** Use `Float.coerceAtMost(maximumValue: Float)` to obtain `Float`.
 * @see kotlin.ranges.coerceAtMost */
fun Float.coerceAtMost(maximumValue: Float): Float

/** Use `Float.coerceIn(minimumValue: Float, maximumValue: Float)` to obtain `Float`.
 * @see kotlin.ranges.coerceIn */
fun Float.coerceIn(minimumValue: Float, maximumValue: Float): Float

/** Creates a range from this Float value to the specified that value.
 * @see kotlin.ranges.rangeTo */
fun Float.rangeTo(that: Float): ClosedFloatingPointRange<Float>

/** Creates an open-ended range from this Float value to the specified that value.
 * @see kotlin.ranges.rangeUntil */
fun Float.rangeUntil(that: Float): OpenEndRange<Float>
