package kotlin.random

/** Gets the next random bitCount number of bits. */
fun Random.Default.nextBits(bitCount: Int): Int

/** Gets the next random Boolean value. */
fun Random.Default.nextBoolean(): Boolean

/** Fills the specified byte array with random bytes and returns it. */
fun Random.Default.nextBytes(array: ByteArray): ByteArray

/** Creates a byte array of the specified size, filled with random bytes. */
fun Random.Default.nextBytes(size: Int): ByteArray

/** Fills a subrange of the specified byte array starting from fromIndex inclusive and ending toIndex exclusive with random bytes. */
fun Random.Default.nextBytes(array: ByteArray, fromIndex: Int = 0, toIndex: Int = array.size): ByteArray

/** Gets the next random Double value uniformly distributed between 0 (inclusive) and 1 (exclusive). */
fun Random.Default.nextDouble(): Double

/** Gets the next random non-negative Double from the random number generator less than the specified until bound. */
fun Random.Default.nextDouble(until: Double): Double

/** Gets the next random Double from the random number generator in the specified range. */
fun Random.Default.nextDouble(from: Double, until: Double): Double

/** Gets the next random Float value uniformly distributed between 0 (inclusive) and 1 (exclusive). */
fun Random.Default.nextFloat(): Float

/** Gets the next random Int from the random number generator. */
fun Random.Default.nextInt(): Int

/** Gets the next random non-negative Int from the random number generator less than the specified until bound. */
fun Random.Default.nextInt(until: Int): Int

/** Gets the next random Int from the random number generator in the specified range. */
fun Random.Default.nextInt(from: Int, until: Int): Int

/** Gets the next random Long from the random number generator. */
fun Random.Default.nextLong(): Long

/** Gets the next random non-negative Long from the random number generator less than the specified until bound. */
fun Random.Default.nextLong(until: Long): Long

/** Gets the next random Long from the random number generator in the specified range. */
fun Random.Default.nextLong(from: Long, until: Long): Long
