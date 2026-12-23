package kotlin.collections

/** A generic collection of elements. The interface allows iterating over contained elements and checking whether something is contained within the collection. Complex operations are built upon this functionality and provided in form of kotlin.collections extension functions. */
interface Collection<out E> : Iterable<E> {
}

/** Checks if the specified element is contained in this collection. */
fun Collection.contains(element: E): Boolean

/** Checks if all elements in the specified collection are contained in this collection. */
fun Collection.containsAll(elements: Collection<E>): Boolean

/** Returns true if the collection is empty (contains no elements), false otherwise. */
fun Collection.isEmpty(): Boolean

/** Returns an iterator over the elements of this object. */
fun Collection.iterator(): Iterator<E>

/** Returns the size of the collection. */
val Collection.size: Int

/** Checks if all elements in the specified collection are contained in this collection.
 * @see kotlin.collections.containsAll */
fun <T> Collection<T>.containsAll(elements: Collection<T>): Boolean

/** Returns the number of elements in this collection.
 * @see kotlin.collections.count */
fun <T> Collection<T>.count(): Int

/** Returns an IntRange of the valid indices for this collection.
 * @see kotlin.collections.indices */
val Collection<*>.indices: IntRange

/** Returns true if the collection is not empty.
 * @see kotlin.collections.isNotEmpty */
fun <T> Collection<T>.isNotEmpty(): Boolean

/** Returns true if this nullable collection is either null or empty.
 * @see kotlin.collections.isNullOrEmpty */
fun <T> Collection<T>?.isNullOrEmpty(): Boolean

/** Returns this Collection if it's not null and the empty list otherwise.
 * @see kotlin.collections.orEmpty */
fun <T> Collection<T>?.orEmpty(): Collection<T>

/** Returns a list containing all elements of the original collection and then the given element.
 * @see kotlin.collections.plus */
fun <T> Collection<T>.plus(element: T): List<T>

/** Returns a list containing all elements of the original collection and then all elements of the given elements array.
 * @see kotlin.collections.plus */
fun <T> Collection<T>.plus(elements: Array<out T>): List<T>

/** Returns a list containing all elements of the original collection and then all elements of the given elements collection.
 * @see kotlin.collections.plus */
fun <T> Collection<T>.plus(elements: Iterable<T>): List<T>

/** Returns a list containing all elements of the original collection and then all elements of the given elements sequence.
 * @see kotlin.collections.plus */
fun <T> Collection<T>.plus(elements: Sequence<T>): List<T>

/** Returns a list containing all elements of the original collection and then the given element.
 * @see kotlin.collections.plusElement */
fun <T> Collection<T>.plusElement(element: T): List<T>

/** Returns a random element from this collection.
 * @see kotlin.collections.random */
fun <T> Collection<T>.random(): T

/** Returns a random element from this collection using the specified source of randomness.
 * @see kotlin.collections.random */
fun <T> Collection<T>.random(random: Random): T

/** Returns a random element from this collection, or null if this collection is empty.
 * @see kotlin.collections.randomOrNull */
fun <T> Collection<T>.randomOrNull(): T?

/** Returns a random element from this collection using the specified source of randomness, or null if this collection is empty.
 * @see kotlin.collections.randomOrNull */
fun <T> Collection<T>.randomOrNull(random: Random): T?

/** Returns an array of Boolean containing all of the elements of this collection.
 * @see kotlin.collections.toBooleanArray */
fun Collection<Boolean>.toBooleanArray(): BooleanArray

/** Returns an array of Byte containing all of the elements of this collection.
 * @see kotlin.collections.toByteArray */
fun Collection<Byte>.toByteArray(): ByteArray

/** Returns an array of Char containing all of the elements of this collection.
 * @see kotlin.collections.toCharArray */
fun Collection<Char>.toCharArray(): CharArray

/** Returns an array of Double containing all of the elements of this collection.
 * @see kotlin.collections.toDoubleArray */
fun Collection<Double>.toDoubleArray(): DoubleArray

/** Returns an array of Float containing all of the elements of this collection.
 * @see kotlin.collections.toFloatArray */
fun Collection<Float>.toFloatArray(): FloatArray

/** Returns an array of Int containing all of the elements of this collection.
 * @see kotlin.collections.toIntArray */
fun Collection<Int>.toIntArray(): IntArray

/** Returns an array of Long containing all of the elements of this collection.
 * @see kotlin.collections.toLongArray */
fun Collection<Long>.toLongArray(): LongArray

/** Returns a new MutableList filled with all elements of this collection.
 * @see kotlin.collections.toMutableList */
fun <T> Collection<T>.toMutableList(): MutableList<T>

/** Returns an array of Short containing all of the elements of this collection.
 * @see kotlin.collections.toShortArray */
fun Collection<Short>.toShortArray(): ShortArray

/** Returns a typed array containing all the elements of this collection.
 * @see kotlin.collections.toTypedArray */
fun <reified T> Collection<T>.toTypedArray(): Array<T>

/** Returns a typed array containing all the elements of this collection.
 * @see kotlin.collections.toTypedArray */
fun <T> Collection<T>.toTypedArray(): Array<T>

/** Returns an array of UByte containing all of the elements of this collection.
 * @see kotlin.collections.toUByteArray */
fun Collection<UByte>.toUByteArray(): UByteArray

/** Returns an array of UInt containing all of the elements of this collection.
 * @see kotlin.collections.toUIntArray */
fun Collection<UInt>.toUIntArray(): UIntArray

/** Returns an array of ULong containing all of the elements of this collection.
 * @see kotlin.collections.toULongArray */
fun Collection<ULong>.toULongArray(): ULongArray

/** Returns an array of UShort containing all of the elements of this collection.
 * @see kotlin.collections.toUShortArray */
fun Collection<UShort>.toUShortArray(): UShortArray
