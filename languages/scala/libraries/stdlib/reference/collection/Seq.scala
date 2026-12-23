import scala.collection.Seq

/** Members of `scala.collection.Seq` from the Scala standard library. */
class Seq {

  /** The length (number of elements) of the Seq. `size` is an alias for `length` in `Seq` collections. */
  def length(): Int

  /** A copy of the Seq with an element prepended. */
  def prepended(elem: B): CC[B]

  /** A copy of this Seq with an element appended. */
  def appended(elem: B): CC[B]

  /** As with `:++`, returns a new collection containing the elements from the left operand followed by the elements from the right operand. */
  def prependedAll(prefix: IterableOnce[B]): CC[B]

  /** Returns a new Seq containing the elements from the left hand operand followed by the elements from the right hand operand. The element type of the Seq is the most specific superclass encompassing the element types of the two operands. */
  def appendedAll(suffix: IterableOnce[B]): CC[B]

  /** Selects all the elements of this Seq ignoring the duplicates. */
  def distinct(): C

  /** Selects all the elements of this Seq ignoring the duplicates as determined by `==` after applying the transforming function `f`. */
  def distinctBy(f: A => B): C

  /** Returns a new Seq with the elements of this Seq in reverse order. */
  def reverse(): C

  /** An iterator yielding the elements of this Seq in reverse order. */
  def reverseIterator(): Iterator[A]

  /** Tests whether this Seq contains the given sequence at a given index. */
  def startsWith(that: IterableOnce[B], offset: Int = 0): Boolean

  /** Tests whether this Seq ends with the given sequence. `willNotTerminateInf` @param that the sequence to test @return `true` if this Seq has `that` as a suffix, `false` otherwise. */
  def endsWith(that: Iterable[B]): Boolean

  /** Tests whether this Seq contains given index. */
  def isDefinedAt(idx: Int): Boolean

  /** A copy of this Seq with an element value appended until a given target length is reached. */
  def padTo(len: Int, elem: B): CC[B]

  /** Computes the length of the longest segment that starts from the first element and whose elements all satisfy some predicate. */
  def segmentLength(p: A => Boolean): Int

  /** Computes the length of the longest segment that starts from some index and whose elements all satisfy some predicate. */
  def segmentLength(p: A => Boolean, from: Int): Int

  /** Finds index of the first element satisfying some predicate after or at some start index. */
  def indexWhere(p: A => Boolean, from: Int): Int

  /** Finds index of first occurrence of some value in this Seq after or at some start index. */
  def indexOf(elem: B, from: Int): Int

  /** Finds index of last occurrence of some value in this Seq before or at a given end index. */
  def lastIndexOf(elem: B, end: Int = length - 1): Int

  /** Finds index of last element satisfying some predicate before or at given end index. */
  def lastIndexWhere(p: A => Boolean, end: Int): Int

  /** Finds first index at or after a start index where this Seq contains a given sequence as a slice. `mayNotTerminateInf` @param that the pattern sequence to search for, must be finite @param from the start index @return the first index `>= from` such that the elements of this Seq starting at this index match the elements of sequence `that`, or `-1` if no such subsequence exists. */
  def indexOfSlice(that: Seq[B], from: Int): Int

  /** Finds last index before or at a given end index where this Seq contains a given sequence as a slice. */
  def lastIndexOfSlice(that: Seq[B], end: Int): Int

  /** Finds the last element of the Seq satisfying a predicate, if any. */
  def findLast(p: A => Boolean): Option[A]

  /** Tests whether this Seq contains a given sequence as a slice. `mayNotTerminateInf` @param that the sequence to test, must be finite @return `true` if this Seq contains a slice with the same elements as `that`, otherwise `false`. */
  def containsSlice(that: Seq[B]): Boolean

  /** Tests whether this Seq contains a given value as an element. `mayNotTerminateInf` */
  def contains(elem: A1): Boolean

  /** Iterates over distinct permutations of elements. */
  def permutations(): Iterator[C]

  /** Iterates over combinations of elements. */
  def combinations(n: Int): Iterator[C]

  /** Sorts this Seq according to an `Ordering`. */
  def sorted(implicit ord: Ordering[B]): C

  /** Sorts this Seq according to a comparison function. `willNotTerminateInf` `willForceEvaluation` */
  def sortWith(lt: (A, A) => Boolean): C

  /** Sorts this Seq according to the Ordering which results from transforming an implicitly given Ordering with a transformation function. `willNotTerminateInf` `willForceEvaluation` */
  def sortBy(f: A => B)(implicit ord: Ordering[B]): C

  /** Produces the range of all indices of this sequence. `willForceEvaluation` */
  def indices(): Range

  /** Compares the length of this Seq to a test value. */
  def lengthCompare(len: Int): Int

  /** Compares the length of this Seq to the size of another `Iterable`. */
  def lengthCompare(that: Iterable[_]): Int

  /** Returns a value class containing operations for comparing the length of this Seq to a test value. */
  def lengthIs(): IterableOps.SizeCompareOps

  /** Checks whether corresponding elements of the given iterable collection compare equal (with respect to `==`) to elements of this Seq. */
  def sameElements(that: IterableOnce[B]): Boolean

  /** Tests whether every element of this Seq relates to the corresponding element of another sequence by satisfying a test predicate. */
  def corresponds(that: Seq[B])(p: (A, B) => Boolean): Boolean

  /** Computes the multiset difference between this Seq and another sequence. */
  def diff(that: Seq[B]): C

  /** Computes the multiset intersection between this Seq and another sequence. */
  def intersect(that: Seq[B]): C

  /** Produces a new Seq where a slice of elements in this Seq is replaced by another sequence. */
  def patch(from: Int, other: IterableOnce[B], replaced: Int): CC[B]

  /** A copy of this Seq with one single replaced element. @param index the position of the replacement @param elem the replacing element @tparam B the element type of the returned Seq. @return a new Seq which is a copy of this Seq with the element at position `index` replaced by `elem`. @throws IndexOutOfBoundsException if `index` does not satisfy `0 <= index < length`. In case of a lazy collection this exception may be thrown at a later time or not at all (if the end of the collection is never evaluated). */
  def updated(index: Int, elem: B): CC[B]

  /** Searches this sorted sequence for a specific element. If the sequence is an `IndexedSeq`, a binary search is used. Otherwise, a linear search is used. */
  def search(elem: B)(implicit ord: Ordering[B]): SearchResult

  /** Searches within an interval in this sorted sequence for a specific element. If this sequence is an `IndexedSeq`, a binary search is used. Otherwise, a linear search is used. */
  def search(elem: B, from: Int, to: Int)(implicit ord: Ordering[B]): SearchResult

  /** Makes sure a target sequence has fast, correctly-ordered indexing for KMP. */
  def kmpOptimizeWord(W: Seq[B], n0: Int, n1: Int, forward: Boolean): IndexedSeqView[B]

}
