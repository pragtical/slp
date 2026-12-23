import scala.collection.IterableOnce

/** Members of `scala.collection.IterableOnce` from the Scala standard library. */
class IterableOnce {

  /** An `scala.collection.Iterator` over the elements of this IterableOnce. */
  def iterator(): Iterator[A]

  /** Returns a `scala.collection.Stepper` for the elements of this collection. */
  def stepper(implicit shape: StepperShape[A, S]): S

  /** The number of elements in this IterableOnce, if it can be cheaply computed, -1 otherwise. Cheaply usually means: Not requiring a collection traversal. */
  def knownSize(): Int

  /** Produces a IterableOnce containing cumulative results of applying the operator going left to right, including the initial value. */
  def scanLeft(z: B)(op: (B, A) => B): CC[B]

  /** Selects all elements of this IterableOnce which satisfy a predicate. */
  def filter(p: A => Boolean): C

  /** Selects all elements of this IterableOnce which do not satisfy a predicate. */
  def filterNot(pred: A => Boolean): C

  /** Selects the first `n` elements. `orderDependent` @param n the number of elements to take from this IterableOnce. @return a IterableOnce consisting only of the first `n` elements of this IterableOnce, or else the whole IterableOnce, if it has less than `n` elements. If `n` is negative, returns an empty IterableOnce. */
  def take(n: Int): C

  /** Selects the longest prefix of elements that satisfy a predicate. */
  def takeWhile(p: A => Boolean): C

  /** Selects all elements except the first `n` ones. `orderDependent` @param n the number of elements to drop from this IterableOnce. @return a IterableOnce consisting of all elements of this IterableOnce except the first `n` ones, or else the empty IterableOnce, if this IterableOnce has less than `n` elements. If `n` is negative, don't drop any elements. */
  def drop(n: Int): C

  /** Selects all elements except the longest prefix that satisfies a predicate. */
  def dropWhile(p: A => Boolean): C

  /** Selects an interval of elements. The returned IterableOnce is made up of all elements `x` which satisfy the invariant: {{{ from <= indexOf(x) < until }}} `orderDependent` */
  def slice(from: Int, until: Int): C

  /** Builds a new `ccoll` by applying a function to all elements of this IterableOnce. */
  def map(f: A => B): CC[B]

  /** Builds a new `ccoll` by applying a function to all elements of this IterableOnce and using the elements of the resulting collections. */
  def flatMap(f: A => IterableOnce[B]): CC[B]

  /** Given that the elements of this collection are themselves iterable collections, converts this IterableOnce into a `ccoll` comprising the elements of these iterable collections. */
  def flatten(implicit asIterable: A => IterableOnce[B]): CC[B]

  /** Builds a new `ccoll` by applying a partial function to all elements of this IterableOnce on which the function is defined. */
  def collect(pf: PartialFunction[A, B]): CC[B]

  /** Zips this IterableOnce with its indices. */
  def zipWithIndex(): CC[(A @uncheckedVariance, Int)]

  /** Splits this IterableOnce into a prefix/suffix pair according to a predicate. */
  def span(p: A => Boolean): (C, C)

  /** Splits this IterableOnce into a prefix/suffix pair at a given position. */
  def splitAt(n: Int): (C, C)

  /** Applies a side-effecting function to each element in this collection. Strict collections will apply `f` to their elements immediately, while lazy collections like Views and LazyLists will only apply `f` on each element if and when that element is evaluated, and each time that element is evaluated. */
  def tapEach(f: A => U): C

  /** Tests whether this IterableOnce can be repeatedly traversed. Always true for Iterables and false for Iterators unless overridden. */
  def isTraversableAgain(): Boolean

  /** Applies `f` to each element for its side effects. Note: `U` parameter needed to help scalac's type inference. */
  def foreach(f: A => U): Unit

  /** Tests whether a predicate holds for all elements of this IterableOnce. */
  def forall(p: A => Boolean): Boolean

  /** Tests whether a predicate holds for at least one element of this IterableOnce. */
  def exists(p: A => Boolean): Boolean

  /** Counts the number of elements in the IterableOnce which satisfy a predicate. */
  def count(p: A => Boolean): Int

  /** Finds the first element of the IterableOnce satisfying a predicate, if any. */
  def find(p: A => Boolean): Option[A]

  /** Applies the given binary operator `op` to the given initial value `z` and all elements of this IterableOnce, going left to right. Returns the initial value if this IterableOnce is empty. */
  def foldLeft(z: B)(op: (B, A) => B): B

  /** Applies the given binary operator `op` to all elements of this IterableOnce and the given initial value `z`, going right to left. Returns the initial value if this IterableOnce is empty. */
  def foldRight(z: B)(op: (A, B) => B): B

  /** Applies the given binary operator `op` to the given initial value `z` and all elements of this IterableOnce. */
  def fold(z: A1)(op: (A1, A1) => A1): A1

  /** Applies the given binary operator `op` to all elements of this IterableOnce. */
  def reduce(op: (B, B) => B): B

  /** If this IterableOnce is nonempty, reduces it with the given binary operator `op`. */
  def reduceOption(op: (B, B) => B): Option[B]

  /** Applies the given binary operator `op` to all elements of this IterableOnce, going left to right. */
  def reduceLeft(op: (B, A) => B): B

  /** Applies the given binary operator `op` to all elements of this IterableOnce, going right to left. */
  def reduceRight(op: (A, B) => B): B

  /** If this IterableOnce is nonempty, reduces it with the given binary operator `op`, going left to right. */
  def reduceLeftOption(op: (B, A) => B): Option[B]

  /** If this IterableOnce is nonempty, reduces it with the given binary operator `op`, going right to left. */
  def reduceRightOption(op: (A, B) => B): Option[B]

  /** Tests whether the IterableOnce is empty. */
  def isEmpty(): Boolean

  /** The size of this IterableOnce. */
  def size(): Int

  /** Sums the elements of this collection. */
  def sum(implicit num: Numeric[B]): B

  /** Multiplies together the elements of this collection. */
  def product(implicit num: Numeric[B]): B

  /** Finds the smallest element. */
  def min(implicit ord: Ordering[B]): A

  /** Finds the smallest element. */
  def minOption(implicit ord: Ordering[B]): Option[A]

  /** Finds the largest element. */
  def max(implicit ord: Ordering[B]): A

  /** Finds the largest element. */
  def maxOption(implicit ord: Ordering[B]): Option[A]

  /** Finds the first element which yields the largest value measured by function `f`. */
  def maxBy(f: A => B)(implicit ord: Ordering[B]): A

  /** Finds the first element which yields the largest value measured by function `f`. */
  def maxByOption(f: A => B)(implicit ord: Ordering[B]): Option[A]

  /** Finds the first element which yields the smallest value measured by function `f`. */
  def minBy(f: A => B)(implicit ord: Ordering[B]): A

  /** Finds the first element which yields the smallest value measured by function `f`. */
  def minByOption(f: A => B)(implicit ord: Ordering[B]): Option[A]

  /** Finds the first element of the IterableOnce for which the given partial function is defined, and applies the partial function to it. */
  def collectFirst(pf: PartialFunction[A, B]): Option[B]

  /** Tests whether every element of this collection's iterator relates to the corresponding element of another collection by satisfying a test predicate. */
  def corresponds(that: IterableOnce[B])(p: (A, B) => Boolean): Boolean

  /** Displays all elements of this IterableOnce in a string using start, end, and separator strings. */
  def mkString(start: String, sep: String, end: String): String

  /** Displays all elements of this IterableOnce in a string using a separator string. */
  def mkString(sep: String): String

  /** Displays all elements of this IterableOnce in a string. */
  def mkString(): String

  /** Appends all elements of this IterableOnce to a string builder using start, end, and separator strings. The written text begins with the string `start` and ends with the string `end`. Inside, the string representations (w.r.t. the method `toString`) of all elements of this IterableOnce are separated by the string `sep`. */
  def addString(b: StringBuilder, start: String, sep: String, end: String): b.type

  /** Appends all elements of this IterableOnce to a string builder using a separator string. The written text consists of the string representations (w.r.t. the method `toString`) of all elements of this IterableOnce, separated by the string `sep`. */
  def addString(b: StringBuilder, sep: String): b.type

  /** Appends all elements of this IterableOnce to a string builder. The written text consists of the string representations (w.r.t. the method `toString`) of all elements of this IterableOnce without any separator string. */
  def addString(b: StringBuilder): b.type

  /** Given a collection factory `factory`, converts this IterableOnce to the appropriate representation for the current element type `A`. Example uses: */
  def to(factory: Factory[A, C1]): C1

  /** Converts this IterableOnce to a `List`. */
  def toList(): immutable.List[A]

  /** Converts this IterableOnce to a `Vector`. */
  def toVector(): immutable.Vector[A]

  /** Converts this IterableOnce to a `Map`, given an implicit coercion from the IterableOnce's type to a key-value tuple. */
  def toMap(implicit ev: A <:< (K, V)): immutable.Map[K, V]

  /** Converts this IterableOnce to a `Set`. */
  def toSet(): immutable.Set[B]

  /** Use `IterableOnce.toSeq()` from `scala.collection.IterableOnce`. */
  def toSeq(): immutable.Seq[A]

  /** Converts this IterableOnce to an `IndexedSeq`. */
  def toIndexedSeq(): immutable.IndexedSeq[A]

  /** Converts this IterableOnce to a `Buffer`. */
  def toBuffer(): mutable.Buffer[B]

  /** Converts this IterableOnce to an `Array`. */
  def toArray(): Array[B]

}
