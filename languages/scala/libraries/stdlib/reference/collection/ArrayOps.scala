import scala.collection.ArrayOps

/** Members of `scala.collection.ArrayOps` from the Scala standard library. */
class ArrayOps {

  /** Applies `f` to each element for its side effects. Note: [U] parameter needed to help scalac's type inference. */
  def foreach(f: A => U): Unit

  /** Builds a new array by applying a function to all elements of this array. */
  def map(f: A => B): Array[B]

  /** Builds a new array by applying a function to all elements of this array and using the elements of the resulting collections. */
  def flatMap(f: A => IterableOnce[B]): Array[B]

  /** Creates a new non-strict filter which combines this filter with the given predicate. */
  def withFilter(q: A => Boolean): WithFilter[A]

  /** The size of this array. */
  def size(): Int

  /** The size of this array. */
  def knownSize(): Int

  /** Tests whether the array is empty. */
  def isEmpty(): Boolean

  /** Tests whether the array is not empty. */
  def nonEmpty(): Boolean

  /** Selects the first element of this array. */
  def head(): A

  /** Selects the last element. */
  def last(): A

  /** Optionally selects the first element. */
  def headOption(): Option[A]

  /** Optionally selects the last element. */
  def lastOption(): Option[A]

  /** Compares the size of this array to a test value. */
  def sizeCompare(otherSize: Int): Int

  /** Compares the length of this array to a test value. */
  def lengthCompare(len: Int): Int

  /** Method mirroring `SeqOps.sizeIs` for consistency, except it returns an `Int` because `size` is known and comparison is constant-time. */
  def sizeIs(): Int

  /** Method mirroring `SeqOps.lengthIs` for consistency, except it returns an `Int` because `length` is known and comparison is constant-time. */
  def lengthIs(): Int

  /** Selects an interval of elements. The returned array is made up of all elements `x` which satisfy the invariant: {{{ from <= indexOf(x) < until }}} */
  def slice(from: Int, until: Int): Array[A]

  /** The rest of the array without its first element. */
  def tail(): Array[A]

  /** The initial part of the array without its last element. */
  def init(): Array[A]

  /** Iterates over the tails of this array. The first value will be this array and the final one will be an empty array, with the intervening values the results of successive applications of `tail`. */
  def tails(): Iterator[Array[A]]

  /** Iterates over the inits of this array. The first value will be this array and the final one will be an empty array, with the intervening values the results of successive applications of `init`. */
  def inits(): Iterator[Array[A]]

  /** An array containing the first `n` elements of this array. */
  def take(n: Int): Array[A]

  /** The rest of the array without its `n` first elements. */
  def drop(n: Int): Array[A]

  /** An array containing the last `n` elements of this array. */
  def takeRight(n: Int): Array[A]

  /** The rest of the array without its `n` last elements. */
  def dropRight(n: Int): Array[A]

  /** Takes longest prefix of elements that satisfy a predicate. */
  def takeWhile(p: A => Boolean): Array[A]

  /** Drops longest prefix of elements that satisfy a predicate. */
  def dropWhile(p: A => Boolean): Array[A]

  /** Partitions elements in fixed size arrays. @see `scala.collection.Iterator`, method `grouped` */
  def grouped(size: Int): Iterator[Array[A]]

  /** Splits this array into a prefix/suffix pair according to a predicate. */
  def span(p: A => Boolean): (Array[A], Array[A])

  /** Splits this array into two at a given position. Note: `c splitAt n` is equivalent to `(c take n, c drop n)`. */
  def splitAt(n: Int): (Array[A], Array[A])

  /** A pair of, first, all elements that satisfy predicate `p` and, second, all elements that do not. */
  def partition(p: A => Boolean): (Array[A], Array[A])

  /** Applies a function `f` to each element of the array and returns a pair of arrays: the first one made of those values returned by `f` that were wrapped in `scala.util.Left`, and the second one made of those wrapped in `scala.util.Right`. */
  def partitionMap(f: A => Either[A1, A2]): (Array[A1], Array[A2])

  /** Returns a new array with the elements in reversed order. */
  def reverse(): Array[A]

  /** An iterator yielding elements in reversed order. */
  def reverseIterator(): Iterator[A]

  /** Selects all elements of this array which satisfy a predicate. */
  def filter(p: A => Boolean): Array[A]

  /** Selects all elements of this array which do not satisfy a predicate. */
  def filterNot(p: A => Boolean): Array[A]

  /** Sorts this array according to an `Ordering`. */
  def sorted(implicit ord: Ordering[B]): Array[A]

  /** Sorts this array according to a comparison function. */
  def sortWith(lt: (A, A) => Boolean): Array[A]

  /** Sorts this array according to the Ordering which results from transforming an implicitly given Ordering with a transformation function. */
  def sortBy(f: A => B)(implicit ord: Ordering[B]): Array[A]

  /** Creates a non-strict filter of this array. */
  def withFilter(p: A => Boolean): ArrayOps.WithFilter[A]

  /** Finds index of first occurrence of some value in this array after or at some start index. */
  def indexOf(elem: A, from: Int = 0): Int

  /** Finds index of the first element satisfying some predicate after or at some start index. */
  def indexWhere(@deprecatedName("f", "2.13.3") p: A => Boolean, from: Int = 0): Int

  /** Finds index of last occurrence of some value in this array before or at a given end index. */
  def lastIndexOf(elem: A, end: Int = xs.length - 1): Int

  /** Finds index of last element satisfying some predicate before or at given end index. */
  def lastIndexWhere(p: A => Boolean, end: Int = xs.length - 1): Int

  /** Finds the first element of the array satisfying a predicate, if any. */
  def find(@deprecatedName("f", "2.13.3") p: A => Boolean): Option[A]

  /** Tests whether a predicate holds for at least one element of this array. */
  def exists(@deprecatedName("f", "2.13.3") p: A => Boolean): Boolean

  /** Tests whether a predicate holds for all elements of this array. */
  def forall(@deprecatedName("f", "2.13.3") p: A => Boolean): Boolean

  /** Applies the given binary operator `op` to the given initial value `z` and all elements of this array, going left to right. Returns the initial value if this array is empty. */
  def foldLeft(z: B)(op: (B, A) => B): B

  /** Produces an array containing cumulative results of applying the binary operator going left to right. */
  def scanLeft(z: B)(op: (B, A) => B): Array[B]

  /** Computes a prefix scan of the elements of the array. */
  def scan(z: B)(op: (B, B) => B): Array[B]

  /** Produces an array containing cumulative results of applying the binary operator going right to left. */
  def scanRight(z: B)(op: (A, B) => B): Array[B]

  /** Applies the given binary operator `op` to all elements of this array and the given initial value `z`, going right to left. Returns the initial value if this array is empty. */
  def foldRight(z: B)(op: (A, B) => B): B

  /** Alias for `foldLeft`. */
  def fold(z: A1)(op: (A1, A1) => A1): A1

  /** Builds a new array by applying a function to all elements of this array. */
  def map(f: A => B)(implicit ct: ClassTag[B]): Array[B]

  /** Flattens a two-dimensional array by concatenating all its rows into a single array. */
  def flatten(implicit asIterable: A => IterableOnce[B], m: ClassTag[B]): Array[B]

  /** Builds a new array by applying a partial function to all elements of this array on which the function is defined. */
  def collect(pf: PartialFunction[A, B]): Array[B]

  /** Finds the first element of the array for which the given partial function is defined, and applies the partial function to it. */
  def collectFirst(@deprecatedName("f","2.13.9") pf: PartialFunction[A, B]): Option[B]

  /** Returns an array formed from this array and another iterable collection by combining corresponding elements in pairs. If one of the two collections is longer than the other, its remaining elements are ignored. */
  def zip(that: IterableOnce[B]): Array[(A, B)]

  /** Analogous to `zip` except that the elements in each collection are not consumed until a strict operation is invoked on the returned `LazyZip2` decorator. */
  def lazyZip(that: Iterable[B]): LazyZip2[A, B, Array[A]]

  /** Returns an array formed from this array and another iterable collection by combining corresponding elements in pairs. If one of the two collections is shorter than the other, placeholder elements are used to extend the shorter collection to the length of the longer. */
  def zipAll(that: Iterable[B], thisElem: A1, thatElem: B): Array[(A1, B)]

  /** Zips this array with its indices. */
  def zipWithIndex(): Array[(A, Int)]

  /** A copy of this array with an element appended. */
  def appended(x: B): Array[B]

  /** A copy of this array with an element prepended. */
  def prepended(x: B): Array[B]

  /** A copy of this array with all elements of a collection prepended. */
  def prependedAll(prefix: IterableOnce[B]): Array[B]

  /** A copy of this array with all elements of an array prepended. */
  def prependedAll(prefix: Array[_ <: B]): Array[B]

  /** A copy of this array with all elements of a collection appended. */
  def appendedAll(suffix: IterableOnce[B]): Array[B]

  /** A copy of this array with all elements of an array appended. */
  def appendedAll(suffix: Array[_ <: B]): Array[B]

  /** Tests whether this array contains a given value as an element. */
  def contains(elem: A): Boolean

  /** Returns a copy of this array with patched values. Patching at negative indices is the same as patching starting at 0. Patching at indices at or larger than the length of the original array appends the patch to the end. If more values are replaced than actually exist, the excess is ignored. */
  def patch(from: Int, other: IterableOnce[B], replaced: Int): Array[B]

  /** Converts an array of pairs into an array of first elements and an array of second elements. */
  def unzip(implicit asPair: A => (A1, A2), ct1: ClassTag[A1], ct2: ClassTag[A2]): (Array[A1], Array[A2])

  /** Transposes a two-dimensional array. */
  def transpose(implicit asArray: A => Array[B]): Array[Array[B]]

  /** Selects all the elements of this array ignoring the duplicates. */
  def distinct(): Array[A]

  /** Selects all the elements of this array ignoring the duplicates as determined by `==` after applying the transforming function `f`. */
  def distinctBy(f: A => B): Array[A]

  /** A copy of this array with an element value appended until a given target length is reached. */
  def padTo(len: Int, elem: B): Array[B]

  /** Produces the range of all indices of this sequence. */
  def indices(): Range

  /** Partitions this array into a map of arrays according to some discriminator function. */
  def groupBy(f: A => K): immutable.Map[K, Array[A]]

  /** Partitions this array into a map of arrays according to a discriminator function `key`. Each element in a group is transformed into a value of type `B` using the `value` function. */
  def groupMap(key: A => K)(f: A => B): immutable.Map[K, Array[B]]

  /** Copy elements of this array to another array. Fills the given array `xs` starting at index 0. Copying will stop once either all the elements of this array have been copied, or the end of the array is reached. */
  def copyToArray(xs: Array[B]): Int

  /** Copy elements of this array to another array. Fills the given array `xs` starting at index `start`. Copying will stop once either all the elements of this array have been copied, or the end of the array is reached. */
  def copyToArray(xs: Array[B], start: Int): Int

  /** Copy elements of this array to another array. Fills the given array `xs` starting at index `start` with at most `len` values. Copying will stop once either all the elements of this array have been copied, or the end of the array is reached, or `len` elements have been copied. */
  def copyToArray(xs: Array[B], start: Int, len: Int): Int

  /** Creates a copy of this array with the specified element type. */
  def toArray(): Array[B]

  /** Counts the number of elements in this array which satisfy a predicate */
  def count(p: A => Boolean): Int

  /** Tests whether this array starts with the given array. */
  def startsWith(that: Array[B]): Boolean

  /** Tests whether this array contains the given array at a given index. */
  def startsWith(that: Array[B], offset: Int): Boolean

  /** Tests whether this array ends with the given array. */
  def endsWith(that: Array[B]): Boolean

  /** A copy of this array with one single replaced element. @param index the position of the replacement @param elem the replacing element @return a new array which is a copy of this array with the element at position `index` replaced by `elem`. @throws IndexOutOfBoundsException if `index` does not satisfy `0 <= index < length`. */
  def updated(index: Int, elem: B): Array[B]

  /** Computes the multiset difference between this array and another sequence. */
  def diff(that: Seq[B]): Array[A]

  /** Computes the multiset intersection between this array and another sequence. */
  def intersect(that: Seq[B]): Array[A]

  /** Groups elements in fixed size blocks by passing a "sliding window" over them (as opposed to partitioning them, as is done in grouped.) @see `scala.collection.Iterator`, method `sliding` */
  def sliding(size: Int, step: Int = 1): Iterator[Array[A]]

  /** Iterates over combinations of elements. */
  def combinations(n: Int): Iterator[Array[A]]

  /** Iterates over distinct permutations of elements. */
  def permutations(): Iterator[Array[A]]

  /** Tests whether this array contains the given sequence at a given index. */
  def startsWith(that: IterableOnce[B], offset: Int = 0): Boolean

  /** Tests whether this array ends with the given sequence. */
  def endsWith(that: Iterable[B]): Boolean

}
