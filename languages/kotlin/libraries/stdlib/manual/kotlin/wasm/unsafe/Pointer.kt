package kotlin.wasm.unsafe

/** Linear memory pointer type. Corresponds to i32 type on 32-bit Wasm architecture. */
class Pointer {
}

/** Use `Pointer.address` to obtain `UInt`. */
val Pointer.address: UInt

/** Load a Byte (8 bit) value */
fun Pointer.loadByte(): Byte

/** Load an Int (32 bit) value */
fun Pointer.loadInt(): Int

/** Load a Long (64 bit) value */
fun Pointer.loadLong(): Long

/** Load a Short (16 bit) value */
fun Pointer.loadShort(): Short

/** Subtracts an Int from the address of this Pointer */
fun Pointer.minus(other: Int): Pointer

/** Subtracts an UInt from the address of this Pointer */
fun Pointer.minus(other: UInt): Pointer

/** Adds an Int to the address of this Pointer */
fun Pointer.plus(other: Int): Pointer

/** Adds an UInt to the address of this Pointer */
fun Pointer.plus(other: UInt): Pointer

/** Construct `Pointer` with `Pointer(address: UInt)`. */
class Pointer(address: UInt) {
}

/** Store a Byte (8 bit) value */
fun Pointer.storeByte(value: Byte): Unit

/** Store an Int (32 bit) value */
fun Pointer.storeInt(value: Int): Unit

/** Store a Long (64 bit) value */
fun Pointer.storeLong(value: Long): Unit

/** Store a Short (16 bit) value */
fun Pointer.storeShort(value: Short): Unit
