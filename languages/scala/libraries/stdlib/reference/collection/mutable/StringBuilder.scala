import scala.collection.mutable.StringBuilder

/** Members of `scala.collection.mutable.StringBuilder` from the Scala standard library. */
class StringBuilder {

  /** Overloaded version of `addAll` that takes a string */
  def addAll(s: String): this.type

  /** Returns the contents of this `StringBuilder` as an `Array[Char]`. */
  def toCharArray(): Array[Char]

  /** Appends the string representation of the given argument, which is converted to a `String` with `String.valueOf`. */
  def append(x: Any): this.type

  /** Appends the given `String` to this sequence. */
  def append(s: String): this.type

  /** Appends the given `CharSequence` to this sequence. */
  def append(cs: java.lang.CharSequence): this.type

  /** Appends the specified string builder to this sequence. */
  def append(s: StringBuilder): this.type

  /** Appends all the `Char`s in the given `IterableOnce[Char]` to this sequence. */
  def appendAll(xs: IterableOnce[Char]): this.type

  /** Appends all the `Char`s in the given `Array[Char]` to this sequence. */
  def appendAll(xs: Array[Char]): this.type

  /** Appends a portion of the given `Array[Char]` to this sequence. */
  def appendAll(xs: Array[Char], offset: Int, len: Int): this.type

  /** Appends the `String` representation of the given primitive type to this sequence. The argument is converted to a `String` with `String.valueOf`. */
  def append(x: Boolean): this.type

  /** Removes a subsequence of Chars from this sequence, starting at the given start index (inclusive) and extending to the end index (exclusive) or to the end of the String, whichever comes first. */
  def delete(start: Int, end: Int): this.type

  /** Replaces a subsequence of `Char`s with the given `String`. The semantics are as in delete, with the `String` argument then inserted at index `start`. */
  def replace(start: Int, end: Int, str: String): this.type

  /** Inserts a subarray of the given `Array[Char]` at the given index of this sequence. */
  def insertAll(index: Int, str: Array[Char], offset: Int, len: Int): this.type

  /** Inserts the `String` representation (via `String.valueOf`) of the given argument into this sequence at the given index. */
  def insert(index: Int, x: Any): this.type

  /** Inserts the `String` into this character sequence. */
  def insert(index: Int, x: String): this.type

  /** Inserts the given `Seq[Char]` into this sequence at the given index. */
  def insertAll(index: Int, xs: IterableOnce[Char]): this.type

  /** Inserts the given `Array[Char]` into this sequence at the given index. */
  def insertAll(index: Int, xs: Array[Char]): this.type

  /** Calls `String.valueOf` on the given primitive value, and inserts the `String` at the given index. */
  def insert(index: Int, x: Boolean): this.type

  /** Sets the length of the character sequence. If the current sequence is shorter than the given length, it is padded with nulls; if it is longer, it is truncated. */
  def setLength(len: Int): Unit

  /** Like reverse, but destructively updates the target StringBuilder. */
  def reverseInPlace(): this.type

  /** Returns the current capacity, which is the size of the underlying array. A new array will be allocated if the current capacity is exceeded. */
  def capacity(): Int

  /** Ensures that the capacity is at least the given argument. If the argument is greater than the current capacity, new storage will be allocated with size equal to the given argument or to `(2 * capacity + 2)`, whichever is larger. */
  def ensureCapacity(newCapacity: Int): Unit

  /** Returns the Char at the specified index, counting from 0 as in Arrays. */
  def charAt(index: Int): Char

  /** Removes the Char at the specified index. The sequence is shortened by one. */
  def deleteCharAt(index: Int): this.type

  /** Updates the sequence at the given index to hold the specified Char. */
  def setCharAt(index: Int, ch: Char): this.type

  /** Returns a new String made up of a subsequence of this sequence, beginning at the given index and extending to the end of the sequence. */
  def substring(start: Int): String

  /** Returns a new String made up of a subsequence of this sequence, beginning at the start index (inclusive) and extending to the end index (exclusive). */
  def substring(start: Int, end: Int): String

  /** For implementing CharSequence. */
  def subSequence(start: Int, end: Int): java.lang.CharSequence

  /** Finds the index of the first occurrence of the specified substring. */
  def indexOf(str: String): Int

  /** Finds the index of the first occurrence of the specified substring. */
  def indexOf(str: String, fromIndex: Int): Int

  /** Finds the index of the last occurrence of the specified substring. */
  def lastIndexOf(str: String): Int

  /** Finds the index of the last occurrence of the specified substring. */
  def lastIndexOf(str: String, fromIndex: Int): Int

  /** Tests whether this builder is empty. */
  def isEmpty(): Boolean

}
