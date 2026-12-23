package kotlin.native

/** Warning since 1.9
 * @see kotlin.native.asCPointer */
fun ImmutableBlob.asCPointer(offset: Int = 0): CPointer<ByteVar>

/** Warning since 1.9
 * @see kotlin.native.asUCPointer */
fun ImmutableBlob.asUCPointer(offset: Int = 0): CPointer<UByteVar>

/** Warning since 1.9 */
class ImmutableBlob {
}

/** Use `ImmutableBlob.get(index: Int)` to obtain `Byte`. */
fun ImmutableBlob.get(index: Int): Byte

/** Creates an iterator over the elements of the array. */
fun ImmutableBlob.iterator(): ByteIterator

/** Use `ImmutableBlob.size` to obtain `Int`. */
val ImmutableBlob.size: Int

/** Warning since 1.9
 * @see kotlin.native.toByteArray */
fun ImmutableBlob.toByteArray(startIndex: Int = 0, endIndex: Int = size): ByteArray

/** Warning since 1.9
 * @see kotlin.native.toUByteArray */
fun ImmutableBlob.toUByteArray(startIndex: Int = 0, endIndex: Int = size): UByteArray
