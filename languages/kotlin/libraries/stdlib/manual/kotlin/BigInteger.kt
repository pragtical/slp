package kotlin

/** Performs a bitwise AND operation between the two values.
 * @see kotlin.and */
fun BigInteger.and(other: BigInteger): BigInteger

/** Enables the use of the -- operator for BigInteger instances.
 * @see kotlin.dec */
fun BigInteger.dec(): BigInteger

/** Enables the use of the / operator for BigInteger instances.
 * @see kotlin.div */
fun BigInteger.div(other: BigInteger): BigInteger

/** Enables the use of the ++ operator for BigInteger instances.
 * @see kotlin.inc */
fun BigInteger.inc(): BigInteger

/** Inverts the bits including the sign bit in this value.
 * @see kotlin.inv */
fun BigInteger.inv(): BigInteger

/** Enables the use of the - operator for BigInteger instances.
 * @see kotlin.minus */
fun BigInteger.minus(other: BigInteger): BigInteger

/** Performs a bitwise OR operation between the two values.
 * @see kotlin.or */
fun BigInteger.or(other: BigInteger): BigInteger

/** Enables the use of the + operator for BigInteger instances.
 * @see kotlin.plus */
fun BigInteger.plus(other: BigInteger): BigInteger

/** Enables the use of the % operator for BigInteger instances.
 * @see kotlin.rem */
fun BigInteger.rem(other: BigInteger): BigInteger

/** Shifts this value left by the n number of bits.
 * @see kotlin.shl */
fun BigInteger.shl(n: Int): BigInteger

/** Shifts this value right by the n number of bits, filling the leftmost bits with copies of the sign bit.
 * @see kotlin.shr */
fun BigInteger.shr(n: Int): BigInteger

/** Enables the use of the * operator for BigInteger instances.
 * @see kotlin.times */
fun BigInteger.times(other: BigInteger): BigInteger

/** Returns the value of this BigInteger number as a BigDecimal.
 * @see kotlin.toBigDecimal */
fun BigInteger.toBigDecimal(): BigDecimal

/** Returns the value of this BigInteger number as a BigDecimal scaled according to the specified scale and rounded according to the settings specified with mathContext.
 * @see kotlin.toBigDecimal */
fun BigInteger.toBigDecimal(scale: Int = 0, mathContext: MathContext = MathContext.UNLIMITED): BigDecimal

/** Enables the use of the unary - operator for BigInteger instances.
 * @see kotlin.unaryMinus */
fun BigInteger.unaryMinus(): BigInteger

/** Performs a bitwise XOR operation between the two values.
 * @see kotlin.xor */
fun BigInteger.xor(other: BigInteger): BigInteger
