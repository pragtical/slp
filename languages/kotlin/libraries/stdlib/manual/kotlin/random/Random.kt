package kotlin.random

/** Creates a java.util.Random instance that uses the specified Kotlin Random generator as a randomness source.
 * @see kotlin.random.asJavaRandom */
fun Random.asJavaRandom(): Random

/** Creates a Kotlin Random instance that uses the specified java.util.Random generator as a randomness source.
 * @see kotlin.random.asKotlinRandom */
fun Random.asKotlinRandom(): Random

/** Gets the next random Int from the random number generator in the specified range.
 * @see kotlin.random.nextInt */
fun Random.nextInt(range: IntRange): Int

/** Gets the next random Long from the random number generator in the specified range.
 * @see kotlin.random.nextLong */
fun Random.nextLong(range: LongRange): Long

/** Fills the specified unsigned byte array with random bytes and returns it.
 * @see kotlin.random.nextUBytes */
fun Random.nextUBytes(array: UByteArray): UByteArray

/** Creates an unsigned byte array of the specified size, filled with random bytes.
 * @see kotlin.random.nextUBytes */
fun Random.nextUBytes(size: Int): UByteArray

/** Fills a subrange of the specified UByte array starting from fromIndex inclusive and ending toIndex exclusive with random UBytes.
 * @see kotlin.random.nextUBytes */
fun Random.nextUBytes(array: UByteArray, fromIndex: Int = 0, toIndex: Int = array.size): UByteArray

/** Gets the next random UInt from the random number generator.
 * @see kotlin.random.nextUInt */
fun Random.nextUInt(): UInt

/** Gets the next random UInt from the random number generator less than the specified until bound.
 * @see kotlin.random.nextUInt */
fun Random.nextUInt(until: UInt): UInt

/** Gets the next random UInt from the random number generator in the specified range.
 * @see kotlin.random.nextUInt */
fun Random.nextUInt(from: UInt, until: UInt): UInt

/** Gets the next random UInt from the random number generator in the specified range.
 * @see kotlin.random.nextUInt */
fun Random.nextUInt(range: UIntRange): UInt

/** Gets the next random ULong from the random number generator.
 * @see kotlin.random.nextULong */
fun Random.nextULong(): ULong

/** Gets the next random ULong from the random number generator less than the specified until bound.
 * @see kotlin.random.nextULong */
fun Random.nextULong(until: ULong): ULong

/** Gets the next random ULong from the random number generator in the specified range.
 * @see kotlin.random.nextULong */
fun Random.nextULong(from: ULong, until: ULong): ULong

/** Gets the next random ULong from the random number generator in the specified range.
 * @see kotlin.random.nextULong */
fun Random.nextULong(range: ULongRange): ULong

/** An abstract class that is implemented by random number generator algorithms. */
class Random {
}

/** The default random number generator. */
object Random.Default {
}

/** Gets the next random bitCount number of bits. */
fun Random.nextBits(bitCount: Int): Int

/** Gets the next random Boolean value. */
fun Random.nextBoolean(): Boolean

/** Fills a subrange of the specified byte array starting from fromIndex inclusive and ending toIndex exclusive with random bytes. */
fun Random.nextBytes(array: ByteArray, fromIndex: Int = 0, toIndex: Int = array.size): ByteArray

/** Fills the specified byte array with random bytes and returns it. */
fun Random.nextBytes(array: ByteArray): ByteArray

/** Creates a byte array of the specified size, filled with random bytes. */
fun Random.nextBytes(size: Int): ByteArray

/** Gets the next random Double value uniformly distributed between 0 (inclusive) and 1 (exclusive). */
fun Random.nextDouble(): Double

/** Gets the next random non-negative Double from the random number generator less than the specified until bound. */
fun Random.nextDouble(until: Double): Double

/** Gets the next random Double from the random number generator in the specified range. */
fun Random.nextDouble(from: Double, until: Double): Double

/** Gets the next random Float value uniformly distributed between 0 (inclusive) and 1 (exclusive). */
fun Random.nextFloat(): Float

/** Gets the next random Int from the random number generator. */
fun Random.nextInt(): Int

/** Gets the next random non-negative Int from the random number generator less than the specified until bound. */
fun Random.nextInt(until: Int): Int

/** Gets the next random Int from the random number generator in the specified range. */
fun Random.nextInt(from: Int, until: Int): Int

/** Gets the next random Long from the random number generator. */
fun Random.nextLong(): Long

/** Gets the next random non-negative Long from the random number generator less than the specified until bound. */
fun Random.nextLong(until: Long): Long

/** Gets the next random Long from the random number generator in the specified range. */
fun Random.nextLong(from: Long, until: Long): Long

/** Construct `Random` with `Random()`. */
class Random() {
}
