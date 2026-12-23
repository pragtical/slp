package kotlinx.cinterop

/** Use `Vector128` from `kotlinx.cinterop`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlinx.cinterop/-vector128/index.html). */
class Vector128 {
}

/** Indicates whether some other object is "equal to" this one. */
fun Vector128.equals(other: Any?): Boolean

/** Use `Vector128.getByteAt(index: Int)` to obtain `Byte`. */
fun Vector128.getByteAt(index: Int): Byte

/** Use `Vector128.getDoubleAt(index: Int)` to obtain `Double`. */
fun Vector128.getDoubleAt(index: Int): Double

/** Use `Vector128.getFloatAt(index: Int)` to obtain `Float`. */
fun Vector128.getFloatAt(index: Int): Float

/** Use `Vector128.getIntAt(index: Int)` to obtain `Int`. */
fun Vector128.getIntAt(index: Int): Int

/** Use `Vector128.getLongAt(index: Int)` to obtain `Long`. */
fun Vector128.getLongAt(index: Int): Long

/** Use `Vector128.getUByteAt(index: Int)` to obtain `UByte`. */
fun Vector128.getUByteAt(index: Int): UByte

/** Use `Vector128.getUIntAt(index: Int)` to obtain `UInt`. */
fun Vector128.getUIntAt(index: Int): UInt

/** Use `Vector128.getULongAt(index: Int)` to obtain `ULong`. */
fun Vector128.getULongAt(index: Int): ULong

/** Returns a hash code value for the object. */
fun Vector128.hashCode(): Int

/** Returns a string representation of the object. */
fun Vector128.toString(): String
