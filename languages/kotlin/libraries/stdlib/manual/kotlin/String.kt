package kotlin

/** Concatenates this string with the string representation of the given other object. If either the receiver or the other object are null, they are represented as the string "null".
 * @see kotlin.plus */
fun String?.plus(other: Any?): String

/** The String class represents character strings. All string literals in Kotlin programs, such as "abc", are implemented as instances of this class. */
class String : Comparable<String> , CharSequence {
}

/** Use `String.Companion` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-string/-companion/index.html). */
object String.Companion {
}

/** Compares this object with the specified object for order. Returns zero if this object is equal to the specified other object, a negative number if it's less than other, or a positive number if it's greater than other. */
fun String.compareTo(other: String): Int

/** Indicates if other object is equal to this String. */
fun String.equals(other: Any?): Boolean

/** Returns the character of this string at the specified index. */
fun String.get(index: Int): Char

/** Returns a hash code value for the object. */
fun String.hashCode(): Int

/** Returns the length of this character sequence. */
val String.length: Int

/** Returns a string obtained by concatenating this string with the string representation of the given other object. */
fun String.plus(other: Any?): String

/** Construct `String` with `String()`. */
class String() {
}

/** Returns a new character sequence that is a subsequence of this character sequence, starting at the specified startIndex and ending right before the specified endIndex. */
fun String.subSequence(startIndex: Int, endIndex: Int): CharSequence

/** Returns a string representation of the object. */
fun String.toString(): String
