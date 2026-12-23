package kotlinx.cinterop

/** Use `Pinned<ByteArray>.addressOf(index: Int)` to obtain `CPointer<ByteVar>`.
 * @see kotlinx.cinterop.addressOf */
fun Pinned<ByteArray>.addressOf(index: Int): CPointer<ByteVar>

/** Use `Pinned<String>.addressOf(index: Int)` to obtain `CPointer<COpaque>`.
 * @see kotlinx.cinterop.addressOf */
fun Pinned<String>.addressOf(index: Int): CPointer<COpaque>

/** Use `Pinned<CharArray>.addressOf(index: Int)` to obtain `CPointer<COpaque>`.
 * @see kotlinx.cinterop.addressOf */
fun Pinned<CharArray>.addressOf(index: Int): CPointer<COpaque>

/** Use `Pinned<ShortArray>.addressOf(index: Int)` to obtain `CPointer<ShortVar>`.
 * @see kotlinx.cinterop.addressOf */
fun Pinned<ShortArray>.addressOf(index: Int): CPointer<ShortVar>

/** Use `Pinned<IntArray>.addressOf(index: Int)` to obtain `CPointer<IntVar>`.
 * @see kotlinx.cinterop.addressOf */
fun Pinned<IntArray>.addressOf(index: Int): CPointer<IntVar>

/** Use `Pinned<LongArray>.addressOf(index: Int)` to obtain `CPointer<LongVar>`.
 * @see kotlinx.cinterop.addressOf */
fun Pinned<LongArray>.addressOf(index: Int): CPointer<LongVar>

/** Use `Pinned<UByteArray>.addressOf(index: Int)` to obtain `CPointer<UByteVar>`.
 * @see kotlinx.cinterop.addressOf */
fun Pinned<UByteArray>.addressOf(index: Int): CPointer<UByteVar>

/** Use `Pinned<UShortArray>.addressOf(index: Int)` to obtain `CPointer<UShortVar>`.
 * @see kotlinx.cinterop.addressOf */
fun Pinned<UShortArray>.addressOf(index: Int): CPointer<UShortVar>

/** Use `Pinned<UIntArray>.addressOf(index: Int)` to obtain `CPointer<UIntVar>`.
 * @see kotlinx.cinterop.addressOf */
fun Pinned<UIntArray>.addressOf(index: Int): CPointer<UIntVar>

/** Use `Pinned<ULongArray>.addressOf(index: Int)` to obtain `CPointer<ULongVar>`.
 * @see kotlinx.cinterop.addressOf */
fun Pinned<ULongArray>.addressOf(index: Int): CPointer<ULongVar>

/** Use `Pinned<FloatArray>.addressOf(index: Int)` to obtain `CPointer<FloatVar>`.
 * @see kotlinx.cinterop.addressOf */
fun Pinned<FloatArray>.addressOf(index: Int): CPointer<FloatVar>

/** Use `Pinned<DoubleArray>.addressOf(index: Int)` to obtain `CPointer<DoubleVar>`.
 * @see kotlinx.cinterop.addressOf */
fun Pinned<DoubleArray>.addressOf(index: Int): CPointer<DoubleVar>

/** Use `Pinned` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-pinned/index.html). */
class Pinned<T : Any> : Any> {
}

/** Returns the underlying pinned object. */
fun Pinned.get(): T

/** Disposes the handle. It must not be used after that. */
fun Pinned.unpin(): Unit
