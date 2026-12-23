import scala.collection.StringOps

/** Members of `scala.collection.StringOps` from the Scala standard library. */
class StringOps {

  /** Applies `f` to each element for its side effects. Note: [U] parameter needed to help scalac's type inference. */
  def foreach(f: Char => U): Unit

  /** Builds a new collection by applying a function to all chars of this filtered string. */
  def map(f: Char => B): immutable.IndexedSeq[B]

  /** Builds a new string by applying a function to all chars of this filtered string. */
  def map(f: Char => Char): String

  /** Builds a new collection by applying a function to all chars of this filtered string and using the elements of the resulting collections. */
  def flatMap(f: Char => IterableOnce[B]): immutable.IndexedSeq[B]

  /** Builds a new string by applying a function to all chars of this filtered string and using the elements of the resulting Strings. */
  def flatMap(f: Char => String): String

  /** Creates a new non-strict filter which combines this filter with the given predicate. */
  def withFilter(q: Char => Boolean): WithFilter

  /** Gets the char at the specified index. */
  def apply(i: Int): Char

  /** Builds a new `String` by applying a partial function to all chars of this `String` on which the function is defined. */
  def collect(pf: PartialFunction[Char, Char]): String

  /** Builds a new collection by applying a partial function to all chars of this `String` on which the function is defined. */
  def collect(pf: PartialFunction[Char, B]): immutable.IndexedSeq[B]

  /** Returns a new collection containing the chars from this string followed by the elements from the right hand operand. */
  def concat(suffix: IterableOnce[B]): immutable.IndexedSeq[B]

  /** Returns a new string containing the chars from this string followed by the chars from the right hand operand. */
  def concat(suffix: IterableOnce[Char]): String

  /** Returns a new string containing the chars from this string followed by the chars from the right hand operand. */
  def concat(suffix: String): String

  /** Returns a collection with an element appended until a given target length is reached. */
  def padTo(len: Int, elem: B): immutable.IndexedSeq[B]

  /** Returns a string with a char appended until a given target length is reached. */
  def padTo(len: Int, elem: Char): String

  /** A copy of the string with an element prepended */
  def prepended(elem: B): immutable.IndexedSeq[B]

  /** A copy of the string with an char prepended */
  def prepended(c: Char): String

  /** A copy of the string with all elements from a collection prepended */
  def prependedAll(prefix: IterableOnce[B]): immutable.IndexedSeq[B]

  /** A copy of the string with another string prepended */
  def prependedAll(prefix: String): String

  /** A copy of the string with an element appended */
  def appended(elem: B): immutable.IndexedSeq[B]

  /** A copy of the string with an element appended */
  def appended(c: Char): String

  /** A copy of the string with all elements from a collection appended */
  def appendedAll(suffix: IterableOnce[B]): immutable.IndexedSeq[B]

  /** A copy of the string with another string appended */
  def appendedAll(suffix: String): String

  /** Produces a new collection where a slice of characters in this string is replaced by another collection. */
  def patch(from: Int, other: IterableOnce[B], replaced: Int): immutable.IndexedSeq[B]

  /** Produces a new collection where a slice of characters in this string is replaced by another collection. */
  def patch(from: Int, other: IterableOnce[Char], replaced: Int): String

  /** Produces a new string where a slice of characters in this string is replaced by another string. */
  def patch(from: Int, other: String, replaced: Int): String

  /** A copy of this string with one single replaced element. @param index the position of the replacement @param elem the replacing element @return a new string which is a copy of this string with the element at position `index` replaced by `elem`. @throws IndexOutOfBoundsException if `index` does not satisfy `0 <= index < length`. @note `unicodeunaware` */
  def updated(index: Int, elem: Char): String

  /** Tests whether this string contains the given character. */
  def contains(elem: Char): Boolean

  /** Displays all elements of this string in a string using start, end, and separator strings. */
  def mkString(start: String, sep: String, end: String): String

  /** Displays all elements of this string in a string using a separator string. */
  def mkString(sep: String): String

  /** Returns this string */
  def mkString(): String

  /** Appends this string to a string builder. */
  def addString(b: StringBuilder): b.type

  /** Appends this string to a string builder using a separator string. */
  def addString(b: StringBuilder, sep: String): b.type

  /** Appends this string to a string builder using start, end and separator strings. */
  def addString(b: StringBuilder, start: String, sep: String, end: String): b.type

  /** Selects an interval of elements. The returned string is made up of all elements `x` which satisfy the invariant: {{{ from <= indexOf(x) < until }}} */
  def slice(from: Int, until: Int): String

  /** Strip the trailing line separator from this string if there is one. The line separator is taken as `"\n"`, `"\r"`, or `"\r\n"`. */
  def stripLineEnd(): String

  /** Returns an iterator of all lines embedded in this string, including trailing line separator characters. */
  def linesWithSeparators(): Iterator[String]

  /** Lines in this string, where a line is terminated by `"\n"`, `"\r"`, `"\r\n"`, or the end of the string. A line may be empty. Line terminators are removed. */
  def linesIterator(): Iterator[String]

  /** Returns this string with first character converted to upper case. If the first character of the string is capitalized, it is returned unchanged. This method does not convert characters outside the Basic Multilingual Plane (BMP). */
  def capitalize(): String

  /** For every line in this string: */
  def stripMargin(marginChar: Char): String

  /** For every line in this string: */
  def stripMargin(): String

  /** Splits this string around the separator character */
  def split(separator: Char): Array[String]

  /** You can follow a string with `.r`, turning it into a `Regex`. E.g. */
  def r(): Regex

  /** Use `StringOps.toBoolean()` from `scala.collection.StringOps`. */
  def toBoolean(): Boolean

  /** Try to parse as a `Boolean`. */
  def toBooleanOption(): Option[Boolean]

  /** Parse as a `Byte` (string must contain only decimal digits and optional leading `-` or `+`). */
  def toByte(): Byte

  /** Try to parse as a `Byte`. */
  def toByteOption(): Option[Byte]

  /** Parse as a `Short` (string must contain only decimal digits and optional leading `-` or `+`). */
  def toShort(): Short

  /** Try to parse as a `Short`. */
  def toShortOption(): Option[Short]

  /** Parse as an `Int` (string must contain only decimal digits and optional leading `-` or `+`). */
  def toInt(): Int

  /** Try to parse as an `Int`. */
  def toIntOption(): Option[Int]

  /** Parse as a `Long` (string must contain only decimal digits and optional leading `-` or `+`). */
  def toLong(): Long

  /** Try to parse as a `Long`. */
  def toLongOption(): Option[Long]

  /** Parse as a `Float` (surrounding whitespace is removed with a `trim`). */
  def toFloat(): Float

  /** Try to parse as a `Float`. */
  def toFloatOption(): Option[Float]

  /** Parse as a `Double` (surrounding whitespace is removed with a `trim`). */
  def toDouble(): Double

  /** Try to parse as a `Double`. */
  def toDoubleOption(): Option[Double]

  /** Uses the underlying string as a pattern (in a fashion similar to printf in C), and uses the supplied arguments to fill in the holes. */
  def format(args: Any*): String

  /** Like `format(args*)` but takes an initial `Locale` parameter which influences formatting as in `java.lang.String`'s format. */
  def formatLocal(l: java.util.Locale, args: Any*): String

  /** Counts the number of chars in this string which satisfy a predicate */
  def count(p: (Char) => Boolean): Int

  /** Tests whether a predicate holds for all chars of this string. */
  def forall(@deprecatedName("f", "2.13.3") p: Char => Boolean): Boolean

  /** Applies the given binary operator `op` to the given initial value `z` and all chars in this string, going left to right. Returns the initial value if this string is empty. */
  def foldLeft(z: B)(op: (B, Char) => B): B

  /** Applies the given binary operator `op` to all chars in this string and the given initial value `z`, going right to left. Returns the initial value if this string is empty. */
  def foldRight(z: B)(op: (Char, B) => B): B

  /** Alias for `foldLeft`. */
  def fold(z: A1)(op: (A1, A1) => A1): A1

  /** Selects the first char of this string. @return the first char of this string. @throws NoSuchElementException if the string is empty. */
  def head(): Char

  /** Optionally selects the first char. @return the first char of this string if it is nonempty, `None` if it is empty. */
  def headOption(): Option[Char]

  /** Selects the last char of this string. @return the last char of this string. @throws NoSuchElementException if the string is empty. */
  def last(): Char

  /** Optionally selects the last char. @return the last char of this string if it is nonempty, `None` if it is empty. */
  def lastOption(): Option[Char]

  /** Produces the range of all indices of this string. */
  def indices(): Range

  /** Iterator can be used only once */
  def iterator(): Iterator[Char]

  /** Stepper can be used with Java 8 Streams. This method is equivalent to a call to `charStepper`. See also `codePointStepper`. */
  def stepper(): IntStepper with EfficientSplit

  /** Steps over characters in this string. Values are packed in `Int` for efficiency and compatibility with Java 8 Streams which have an efficient specialization for `Int`. */
  def charStepper(): IntStepper with EfficientSplit

  /** Steps over code points in this string. */
  def codePointStepper(): IntStepper with EfficientSplit

  /** Tests whether the string is not empty. */
  def nonEmpty(): Boolean

  /** Returns new sequence with elements in reversed order. */
  def reverse(): String

  /** An iterator yielding chars in reversed order. */
  def reverseIterator(): Iterator[Char]

  /** Creates a non-strict filter of this string. */
  def withFilter(p: Char => Boolean): StringOps.WithFilter

  /** The rest of the string without its first char. @throws UnsupportedOperationException if the string is empty. @note `unicodeunaware` */
  def tail(): String

  /** The initial part of the string without its last char. @throws UnsupportedOperationException if the string is empty. */
  def init(): String

  /** A string containing the first `n` chars of this string. */
  def take(n: Int): String

  /** The rest of the string without its `n` first chars. */
  def drop(n: Int): String

  /** A string containing the last `n` chars of this string. */
  def takeRight(n: Int): String

  /** The rest of the string without its `n` last chars. */
  def dropRight(n: Int): String

  /** Iterates over the tails of this string. The first value will be this string and the final one will be an empty string, with the intervening values the results of successive applications of `tail`. */
  def tails(): Iterator[String]

  /** Iterates over the inits of this string. The first value will be this string and the final one will be an empty string, with the intervening values the results of successive applications of `init`. */
  def inits(): Iterator[String]

  /** Selects all chars of this string which satisfy a predicate. */
  def filter(pred: Char => Boolean): String

  /** Selects all chars of this string which do not satisfy a predicate. */
  def filterNot(pred: Char => Boolean): String

  /** Copy chars of this string to an array. Fills the given array `xs` starting at index 0. Copying will stop once either the entire string has been copied or the end of the array is reached */
  def copyToArray(xs: Array[Char]): Int

  /** Copy chars of this string to an array. Fills the given array `xs` starting at index `start`. Copying will stop once either the entire string has been copied or the end of the array is reached */
  def copyToArray(xs: Array[Char], start: Int): Int

  /** Copy chars of this string to an array. Fills the given array `xs` starting at index `start` with at most `len` chars. Copying will stop once either the entire string has been copied, or the end of the array is reached or `len` chars have been copied. */
  def copyToArray(xs: Array[Char], start: Int, len: Int): Int

  /** Finds index of the first char satisfying some predicate after or at some start index. */
  def indexWhere(p: Char => Boolean, from: Int = 0): Int

  /** Finds index of the last char satisfying some predicate before or at some end index. */
  def lastIndexWhere(p: Char => Boolean, end: Int = Int.MaxValue): Int

  /** Tests whether a predicate holds for at least one char of this string. */
  def exists(p: Char => Boolean): Boolean

  /** Finds the first char of the string satisfying a predicate, if any. */
  def find(p: Char => Boolean): Option[Char]

  /** Drops longest prefix of chars that satisfy a predicate. */
  def dropWhile(p: Char => Boolean): String

  /** Takes longest prefix of chars that satisfy a predicate. */
  def takeWhile(p: Char => Boolean): String

  /** Splits this string into two at a given position. Note: `c splitAt n` is equivalent to `(c take n, c drop n)`. */
  def splitAt(n: Int): (String, String)

  /** Splits this string into a prefix/suffix pair according to a predicate. */
  def span(p: Char => Boolean): (String, String)

  /** Partitions elements in fixed size strings. @see `scala.collection.Iterator`, method `grouped` */
  def grouped(size: Int): Iterator[String]

  /** A pair of, first, all chars that satisfy predicate `p` and, second, all chars that do not. */
  def partition(p: Char => Boolean): (String, String)

  /** Applies a function `f` to each character of the string and returns a pair of strings: the first one made of those characters returned by `f` that were wrapped in `scala.util.Left`, and the second one made of those wrapped in `scala.util.Right`. */
  def partitionMap(f: Char => Either[Char,Char]): (String, String)

  /** Analogous to `zip` except that the elements in each collection are not consumed until a strict operation is invoked on the returned `LazyZip2` decorator. */
  def lazyZip(that: Iterable[B]): LazyZip2[Char, B, String]

  /** Computes the multiset difference between this string and another sequence. */
  def diff(that: Seq[B]): String

  /** Computes the multiset intersection between this string and another sequence. */
  def intersect(that: Seq[B]): String

  /** Selects all distinct chars of this string ignoring the duplicates. */
  def distinct(): String

  /** Selects all distinct chars of this string ignoring the duplicates as determined by `==` after applying the transforming function `f`. */
  def distinctBy(f: Char => B): String

  /** Sorts the characters of this string according to an `Ordering`. */
  def sorted(implicit ord: Ordering[B]): String

  /** Sorts this string according to a comparison function. */
  def sortWith(lt: (Char, Char) => Boolean): String

  /** Sorts this string according to the Ordering which results from transforming an implicitly given Ordering with a transformation function. */
  def sortBy(f: Char => B)(implicit ord: Ordering[B]): String

  /** Partitions this string into a map of strings according to some discriminator function. */
  def groupBy(f: Char => K): immutable.Map[K, String]

  /** Groups chars in fixed size blocks by passing a "sliding window" over them (as opposed to partitioning them, as is done in grouped.) @see `scala.collection.Iterator`, method `sliding` */
  def sliding(size: Int, step: Int = 1): Iterator[String]

  /** Iterates over combinations of elements. */
  def combinations(n: Int): Iterator[String]

  /** Iterates over distinct permutations of elements. */
  def permutations(): Iterator[String]

}
