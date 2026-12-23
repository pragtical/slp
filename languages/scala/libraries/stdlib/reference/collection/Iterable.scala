import scala.collection.Iterable

/** Members of `scala.collection.Iterable` from the Scala standard library. */
class Iterable {

  /** Analogous to `zip` except that the elements in each collection are not consumed until a strict operation is invoked on the returned `LazyZip2` decorator. */
  def lazyZip(that: Iterable[B]): LazyZip2[A, B, this.type]

  /** The companion object of this ${coll}, providing various factory methods. */
  def iterableFactory(): IterableFactory[CC]

  /** The empty Iterable. */
  def empty(): C

  /** Selects the first element of this Iterable. `orderDependent` @return the first element of this Iterable. @throws NoSuchElementException if the Iterable is empty. */
  def head(): A

  /** Optionally selects the first element. `orderDependent` @return the first element of this Iterable if it is nonempty, `None` if it is empty. */
  def headOption(): Option[A]

  /** Selects the last element. `orderDependent` */
  def last(): A

  /** Optionally selects the last element. `orderDependent` @return the last element of this Iterable if it is nonempty, `None` if it is empty. */
  def lastOption(): Option[A]

  /** A view over the elements of this collection. */
  def view(): View[A]

  /** Compares the size of this Iterable to a test value. */
  def sizeCompare(otherSize: Int): Int

  /** Returns a value class containing operations for comparing the size of this Iterable to a test value. */
  def sizeIs(): IterableOps.SizeCompareOps

  /** Compares the size of this Iterable to the size of another `Iterable`. */
  def sizeCompare(that: Iterable[_]): Int

  /** Transposes this Iterable of iterable collections into a Iterable of ${coll}s. */
  def transpose(implicit asIterable: A => /*<:<!!!*/ Iterable[B]): CC[CC[B] @uncheckedVariance]

  /** Creates a non-strict filter of this Iterable. */
  def withFilter(p: A => Boolean): collection.WithFilter[A, CC]

  /** A pair of, first, all elements that satisfy predicate `p` and, second, all elements that do not. */
  def partition(p: A => Boolean): (C, C)

  /** Selects the last ''n'' elements. `orderDependent` @param n the number of elements to take from this Iterable. @return a Iterable consisting only of the last `n` elements of this Iterable, or else the whole Iterable, if it has less than `n` elements. If `n` is negative, returns an empty Iterable. */
  def takeRight(n: Int): C

  /** Takes longest prefix of elements that satisfy a predicate. `orderDependent` @param p The predicate used to test elements. @return the longest prefix of this Iterable whose elements all satisfy the predicate `p`. */
  def takeWhile(p: A => Boolean): C

  /** Selects all elements except last ''n'' ones. `orderDependent` @param n the number of elements to drop from this Iterable. @return a Iterable consisting of all elements of this Iterable except the last `n` ones, or else the empty Iterable, if this Iterable has less than `n` elements. If `n` is negative, don't drop any elements. */
  def dropRight(n: Int): C

  /** Partitions elements in fixed size ${coll}s. @see `scala.collection.Iterator`, method `grouped` */
  def grouped(size: Int): Iterator[C]

  /** Groups elements in fixed size blocks by passing a "sliding window" over them (as opposed to partitioning them, as is done in `grouped`). */
  def sliding(size: Int): Iterator[C]

  /** Groups elements in fixed size blocks by passing a "sliding window" over them (as opposed to partitioning them, as is done in `grouped`). */
  def sliding(size: Int, step: Int): Iterator[C]

  /** The rest of the collection without its first element. */
  def tail(): C

  /** The initial part of the collection without its last element. `willForceEvaluation` */
  def init(): C

  /** Partitions this Iterable into a map of ${coll}s according to some discriminator function. */
  def groupBy(f: A => K): immutable.Map[K, C]

  /** Partitions this Iterable into a map of ${coll}s according to a discriminator function `key`. Each element in a group is transformed into a value of type `B` using the `value` function. */
  def groupMap(key: A => K)(f: A => B): immutable.Map[K, CC[B]]

  /** Partitions this Iterable into a map according to a discriminator function `key`. All the values that have the same discriminator are then transformed by the `f` function and then reduced into a single value with the `reduce` function. */
  def groupMapReduce(key: A => K)(f: A => B)(reduce: (B, B) => B): immutable.Map[K, B]

  /** Computes a prefix scan of the elements of the collection. */
  def scan(z: B)(op: (B, B) => B): CC[B]

  /** Produces a collection containing cumulative results of applying the operator going right to left. The head of the collection is the last cumulative result. `willNotTerminateInf` `orderDependent` `willForceEvaluation` */
  def scanRight(z: B)(op: (A, B) => B): CC[B]

  /** Applies a function `f` to each element of the Iterable and returns a pair of ${coll}s: the first one made of those values returned by `f` that were wrapped in `scala.util.Left`, and the second one made of those wrapped in `scala.util.Right`. */
  def partitionMap(f: A => Either[A1, A2]): (CC[A1], CC[A2])

  /** Returns a new `ccoll` containing the elements from the left hand operand followed by the elements from the right hand operand. The element type of the `ccoll` is the most specific superclass encompassing the element types of the two operands. */
  def concat(suffix: IterableOnce[B]): CC[B]

  /** Returns a `ccoll` formed from this Iterable and another iterable collection by combining corresponding elements in pairs. If one of the two collections is longer than the other, its remaining elements are ignored. */
  def zip(that: IterableOnce[B]): CC[(A @uncheckedVariance, B)]

  /** Returns a Iterable formed from this Iterable and another iterable collection by combining corresponding elements in pairs. If one of the two collections is shorter than the other, placeholder elements are used to extend the shorter collection to the length of the longer. */
  def zipAll(that: Iterable[B], thisElem: A1, thatElem: B): CC[(A1, B)]

  /** Converts this Iterable of pairs into two collections of the first and second half of each pair. */
  def unzip(implicit asPair: A => (A1, A2)): (CC[A1], CC[A2])

  /** Converts this Iterable of triples into three collections of the first, second, and third element of each triple. */
  def unzip3(implicit asTriple: A => (A1, A2, A3)): (CC[A1], CC[A2], CC[A3])

  /** Iterates over the tails of this Iterable. The first value will be this Iterable and the final one will be an empty Iterable, with the intervening values the results of successive applications of `tail`. */
  def tails(): Iterator[C]

  /** Iterates over the inits of this Iterable. The first value will be this Iterable and the final one will be an empty Iterable, with the intervening values the results of successive applications of `init`. */
  def inits(): Iterator[C]

}
