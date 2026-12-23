package kotlin

/** Represents a value which is either true or false. */
class Boolean : Comparable<Boolean> {
}

/** Performs a logical and operation between this Boolean and the other one. Unlike the && operator, this function does not perform short-circuit evaluation. Both this and other will always be evaluated. */
fun Boolean.and(other: Boolean): Boolean

/** Use `Boolean.Companion` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-boolean/-companion/index.html). */
object Boolean.Companion {
}

/** Compares this Boolean with the specified Boolean for order. Returns zero if both are equal to each other, a negative number if this is false and other is true, or a positive number if this is true and other is false. */
fun Boolean.compareTo(other: Boolean): Int

/** Indicates whether some other object is "equal to" this one. */
fun Boolean.equals(other: Any?): Boolean

/** Returns a hash code value for the object. */
fun Boolean.hashCode(): Int

/** Returns the inverse of this boolean. */
fun Boolean.not(): Boolean

/** Performs a logical or operation between this Boolean and the other one. Unlike the || operator, this function does not perform short-circuit evaluation. Both this and other will always be evaluated. */
fun Boolean.or(other: Boolean): Boolean

/** Returns a string representation of the object. */
fun Boolean.toString(): String

/** Performs a logical xor operation between this Boolean and the other one. */
fun Boolean.xor(other: Boolean): Boolean

/** Performs the given action if this Boolean is false. Returns the original Boolean unchanged.
 * @see kotlin.onFalse */
fun Boolean.onFalse(action: () -> Unit): Boolean

/** Performs the given action if this Boolean is true. Returns the original Boolean unchanged.
 * @see kotlin.onTrue */
fun Boolean.onTrue(action: () -> Unit): Boolean
