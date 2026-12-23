package kotlin.math

/** Returns the absolute value of this value.
 * @see kotlin.math.absoluteValue */
val Double.absoluteValue: Double

/** Use `Double.IEEErem(divisor: Double)` to obtain `Double`.
 * @see kotlin.math.IEEErem */
fun Double.IEEErem(divisor: Double): Double

/** Returns the Double value nearest to this value in a direction of negative infinity.
 * @see kotlin.math.nextDown */
fun Double.nextDown(): Double

/** Returns the Double value nearest to this value in a direction from this value towards the value to.
 * @see kotlin.math.nextTowards */
fun Double.nextTowards(to: Double): Double

/** Returns the Double value nearest to this value in a direction of positive infinity.
 * @see kotlin.math.nextUp */
fun Double.nextUp(): Double

/** Raises this value to the power x.
 * @see kotlin.math.pow */
fun Double.pow(x: Double): Double

/** Raises this value to the integer power n.
 * @see kotlin.math.pow */
fun Double.pow(n: Int): Double

/** Rounds this Double value to the nearest integer and converts the result to Int. Ties are rounded towards positive infinity.
 * @see kotlin.math.roundToInt */
fun Double.roundToInt(): Int

/** Rounds this Double value to the nearest integer and converts the result to Long. Ties are rounded towards positive infinity.
 * @see kotlin.math.roundToLong */
fun Double.roundToLong(): Long

/** Returns the sign of this value:
 * @see kotlin.math.sign */
val Double.sign: Double

/** Returns the ulp (unit in the last place) of this value.
 * @see kotlin.math.ulp */
val Double.ulp: Double

/** Returns this value with the sign bit same as of the sign value.
 * @see kotlin.math.withSign */
fun Double.withSign(sign: Double): Double

/** Returns this value with the sign bit same as of the sign value.
 * @see kotlin.math.withSign */
fun Double.withSign(sign: Int): Double
