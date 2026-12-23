package kotlin.uuid

/** Converts this kotlin.uuid.Uuid value to the corresponding java.util.UUID value.
 * @see kotlin.uuid.toJavaUuid */
fun Uuid.toJavaUuid(): UUID

/** Represents a Universally Unique Identifier (UUID), also known as a Globally Unique Identifier (GUID). */
class Uuid : Comparable<Uuid> , Serializable {
}

/** Use `Uuid.Companion` from `kotlin.uuid`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.uuid/-uuid/-companion/index.html). */
object Uuid.Companion {
}

/** Compares this uuid with the other uuid for lexical order. */
fun Uuid.compareTo(other: Uuid): Int

/** Checks whether this uuid is equal to the specified other object. */
fun Uuid.equals(other: Any?): Boolean

/** Returns a hash code value for the object. */
fun Uuid.hashCode(): Int

/** Returns a byte array representation of this uuid. */
fun Uuid.toByteArray(): ByteArray

/** Returns the standard hex-and-dash string representation of this uuid. */
fun Uuid.toHexDashString(): String

/** Returns the hexadecimal string representation of this uuid without hyphens. */
fun Uuid.toHexString(): String

/** Executes the specified block of code, providing access to the uuid's bits in the form of two Long values. */
fun <T> Uuid.toLongs(action: (mostSignificantBits: Long, leastSignificantBits: Long) -> T): T

/** Returns the standard string representation of this uuid. */
fun Uuid.toString(): String

/** Returns an unsigned byte array representation of this uuid. */
fun Uuid.toUByteArray(): UByteArray

/** Executes a specified block of code, providing access to the uuid's bits in the form of two ULong values. */
fun <T> Uuid.toULongs(action: (mostSignificantBits: ULong, leastSignificantBits: ULong) -> T): T
