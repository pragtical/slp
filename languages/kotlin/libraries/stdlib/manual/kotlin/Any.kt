package kotlin

/** The root of the Kotlin class hierarchy. Every Kotlin class has Any as a superclass. */
class Any {
}

/** Construct `Any` with `Any()`. */
class Any() {
}

/** Indicates whether some other object is "equal to" this one. */
fun Any.equals(other: Any?): Boolean

/** Returns a hash code value for the object. */
fun Any.hashCode(): Int

/** Returns a string representation of the object. */
fun Any.toString(): String

/** Returns a hash code value for the object or zero if the object is null.
 * @see kotlin.hashCode */
fun Any?.hashCode(): Int

/** Returns a string representation of the object. Can be called with a null receiver, in which case it returns the string "null".
 * @see kotlin.toString */
fun Any?.toString(): String
