package kotlin.native.concurrent

/** Error since 2.1 */
class MutableData {
}

/** Appends data to the buffer. */
fun MutableData.append(data: MutableData): Unit

/** Appends byte array to the buffer. */
fun MutableData.append(data: ByteArray, fromIndex: Int = 0, toIndex: Int = data.size): Unit

/** Appends C data to the buffer, if data is null or count is non-positive - return. */
fun MutableData.append(data: COpaquePointer?, count: Int): Unit

/** Copies range of mutable data to the byte array. */
fun MutableData.copyInto(output: ByteArray, destinationIndex: Int, startIndex: Int, endIndex: Int): Unit

/** Get a byte from the mutable data. */
fun MutableData.get(index: Int): Byte

/** Construct `MutableData` with `MutableData(capacity: Int = 16)`. */
class MutableData(capacity: Int = 16) {
}

/** Reset the data buffer, makings its size 0. */
fun MutableData.reset(): Unit

/** Current data size, may concurrently change later on. */
val MutableData.size: Int

/** Executes provided block under lock with the raw data buffer. Block is executed under the spinlock, and must be short. */
fun <R> MutableData.withBufferLocked(block: (array: ByteArray, dataSize: Int) -> R): R

/** Executes provided block under lock with raw pointer to the data stored in the buffer. Block is executed under the spinlock, and must be short. */
fun <R> MutableData.withPointerLocked(block: (COpaquePointer, dataSize: Int) -> R): R
