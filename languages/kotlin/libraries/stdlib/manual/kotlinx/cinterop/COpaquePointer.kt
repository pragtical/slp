package kotlinx.cinterop

/** The pointer with an opaque type. */
typealias COpaquePointer = CPointer<out CPointed>

/** Use `COpaquePointer.readBytes(count: Int)` to obtain `ByteArray`.
 * @see kotlinx.cinterop.readBytes */
fun COpaquePointer.readBytes(count: Int): ByteArray
