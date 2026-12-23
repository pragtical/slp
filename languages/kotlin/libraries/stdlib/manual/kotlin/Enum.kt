package kotlin

/** The common base class of all enum classes. See the Kotlin language documentation for more information on enum classes. */
class Enum<E : Enum<E>> : Enum<E>>(name: String, ordinal: Int) : Comparable<E> {
}

/** Throws an exception since enum constants cannot be cloned. This method prevents enum classes from inheriting from Cloneable. */
fun Enum.clone(): Any

/** Use `Enum.Companion` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-enum/-companion/index.html). */
object Enum.Companion {
}

/** Compares this object with the specified object for order. Returns zero if this object is equal to the specified other object, a negative number if it's less than other, or a positive number if it's greater than other. */
fun Enum.compareTo(other: E): Int

/** Construct `Enum` with `Enum(name: String, ordinal: Int)`. */
class Enum(name: String, ordinal: Int) {
}

/** Indicates whether some other object is "equal to" this one. */
fun Enum.equals(other: Any?): Boolean

/** Returns a hash code value for the object. */
fun Enum.hashCode(): Int

/** Returns the name of this enum constant, exactly as declared in its enum declaration. */
val Enum.name: String

/** Returns the ordinal of this enumeration constant (its position in its enum declaration, where the initial constant is assigned an ordinal of zero). */
val Enum.ordinal: Int

/** Returns a string representation of the object. */
fun Enum.toString(): String
