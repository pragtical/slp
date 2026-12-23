package kotlin.math

/** Returns the absolute value of this value.
 * @see kotlin.math.absoluteValue */
val Float.absoluteValue: Float

/** Computes the remainder of division of this value by the divisor value according to the IEEE 754 standard.
 * @see kotlin.math.IEEErem */
fun Float.IEEErem(divisor: Float): Float

/** Returns the Float value nearest to this value in a direction of negative infinity.
 * @see kotlin.math.nextDown */
fun Float.nextDown(): Float

/** Returns the Float value nearest to this value in direction from this value towards the value to.
 * @see kotlin.math.nextTowards */
fun Float.nextTowards(to: Float): Float

/** Returns the Float value nearest to this value in a direction of positive infinity.
 * @see kotlin.math.nextUp */
fun Float.nextUp(): Float

/** Raises this value to the power x.
 * @see kotlin.math.pow */
fun Float.pow(x: Float): Float

/** Raises this value to the integer power n.
 * @see kotlin.math.pow */
fun Float.pow(n: Int): Float

/** Rounds this Float value to the nearest integer and converts the result to Int. Ties are rounded towards positive infinity.
 * @see kotlin.math.roundToInt */
fun Float.roundToInt(): Int

/** Rounds this Float value to the nearest integer and converts the result to Long. Ties are rounded towards positive infinity.
 * @see kotlin.math.roundToLong */
fun Float.roundToLong(): Long

/** Returns the sign of this value:
 * @see kotlin.math.sign */
val Float.sign: Float

/** Returns the ulp of this value.
 * @see kotlin.math.ulp */
val Float.ulp: Float

/** Returns this value with the sign bit same as of the sign value.
 * @see kotlin.math.withSign */
fun Float.withSign(sign: Float): Float

/** Returns this value with the sign bit same as of the sign value.
 * @see kotlin.math.withSign */
fun Float.withSign(sign: Int): Float
