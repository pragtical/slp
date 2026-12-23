package kotlin.uuid

/** Reads a Uuid value at this buffer's current position.
 * @see kotlin.uuid.getUuid */
fun ByteBuffer.getUuid(): Uuid

/** Reads a Uuid value at the specified index.
 * @see kotlin.uuid.getUuid */
fun ByteBuffer.getUuid(index: Int): Uuid

/** Writes the specified uuid value at this buffer's current position.
 * @see kotlin.uuid.putUuid */
fun ByteBuffer.putUuid(uuid: Uuid): ByteBuffer

/** Writes the specified uuid value at the specified index.
 * @see kotlin.uuid.putUuid */
fun ByteBuffer.putUuid(index: Int, uuid: Uuid): ByteBuffer
