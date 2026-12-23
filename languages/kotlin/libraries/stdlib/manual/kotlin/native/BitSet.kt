package kotlin.native

/** A vector of bits growing if necessary and allowing one to set/clear/read bits from it by a bit index. */
class BitSet {
}

/** Performs a logical and operation over corresponding bits of this and another BitSets. The result is saved in this BitSet. */
fun BitSet.and(another: BitSet): Unit

/** Performs a logical and + not operations over corresponding bits of this and another BitSets. The result is saved in this BitSet. */
fun BitSet.andNot(another: BitSet): Unit

/** creates an empty bit set with the specified size */
class BitSet(size: Int = ELEMENT_SIZE) {
}

/** Creates a bit set of given length filling elements using initializer */
class BitSet(length: Int, initializer: (Int) -> Boolean) {
}

/** Use `BitSet.clear(index: Int)` for its side effects. */
fun BitSet.clear(index: Int): Unit

/** Clears the bit specified */
fun BitSet.clear(range: IntRange): Unit

/** Clears the bits with indices between from (inclusive) and to (exclusive) to the specified value. */
fun BitSet.clear(from: Int, to: Int): Unit

/** Sets all bits in the BitSet to false. */
fun BitSet.clear(): Unit

/** Use `BitSet.Companion` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-bit-set/-companion/index.html). */
object BitSet.Companion {
}

/** Indicates whether some other object is "equal to" this one. */
fun BitSet.equals(other: Any?): Boolean

/** Reverses the bit specified. */
fun BitSet.flip(index: Int): Unit

/** Reverses the bits with indices between from (inclusive) and to (exclusive). */
fun BitSet.flip(from: Int, to: Int): Unit

/** Reverses the bits from the range specified. */
fun BitSet.flip(range: IntRange): Unit

/** Returns a value of a bit with the index specified. */
fun BitSet.get(index: Int): Boolean

/** Returns a hash code value for the object. */
fun BitSet.hashCode(): Int

/** Returns true if the specified BitSet has any bits set to true that are also set to true in this BitSet. */
fun BitSet.intersects(another: BitSet): Boolean

/** True if this BitSet contains no bits set to true. */
val BitSet.isEmpty: Boolean

/** Returns an index of the last bit that has true value. Returns -1 if the set is empty. */
val BitSet.lastTrueIndex: Int

/** Returns an index of a next bit which value is false after startIndex (inclusive). Returns size if there is no such bits between startIndex and size - 1 assuming that the set has an infinite sequence of false bits after (size - 1)-th. */
fun BitSet.nextClearBit(startIndex: Int = 0): Int

/** Returns an index of a next bit which value is true after startIndex (inclusive). Returns -1 if there is no such bits after startIndex. */
fun BitSet.nextSetBit(startIndex: Int = 0): Int

/** Performs a logical or operation over corresponding bits of this and another BitSets. The result is saved in this BitSet. */
fun BitSet.or(another: BitSet): Unit

/** Returns the biggest index of a bit which value is lookFor before startIndex (inclusive). Returns -1 if there is no such bits before startIndex. If startIndex>= size returns -1 */
fun BitSet.previousBit(startIndex: Int, lookFor: Boolean): Int

/** Returns the biggest index of a bit which value is false before startIndex (inclusive). Returns -1 if there is no such bits before startIndex or if startIndex == -1. If startIndex>= size will return startIndex assuming that the set has an infinite sequence of false bits after (size - 1)-th. */
fun BitSet.previousClearBit(startIndex: Int): Int

/** Returns the biggest index of a bit which value is true before startIndex (inclusive). Returns -1 if there is no such bits before startIndex or if startIndex == -1. If startIndex>= size will search from (size - 1)-th bit. */
fun BitSet.previousSetBit(startIndex: Int): Int

/** Set the bit specified to the specified value. */
fun BitSet.set(index: Int, value: Boolean = true): Unit

/** Sets the bits with indices between from (inclusive) and to (exclusive) to the specified value. */
fun BitSet.set(from: Int, to: Int, value: Boolean = true): Unit

/** Sets the bits from the range specified to the specified value. */
fun BitSet.set(range: IntRange, value: Boolean = true): Unit

/** Actual number of bits available in the set. All bits with indices >= size assumed to be 0 */
var BitSet.size: Int

/** Returns a string representation of the object. */
fun BitSet.toString(): String

/** Performs a logical xor operation over corresponding bits of this and another BitSets. The result is saved in this BitSet. */
fun BitSet.xor(another: BitSet): Unit
