import scala.collection.immutable.LazyList

/** Members of `scala.collection.immutable.LazyList` from the Scala standard library. */
class LazyList {

  /** Use `LazyList.knownSize()` from `scala.collection.immutable.LazyList`. */
  def knownSize(): Int

  /** Evaluates all undefined elements of the lazy list. */
  def force(): this.type

  /** Use `LazyList.iterator()` from `scala.collection.immutable.LazyList`. */
  def iterator(): Iterator[A]

  /** The lazy list resulting from the concatenation of this lazy list with the argument lazy list. */
  def lazyAppendedAll(suffix: => collection.IterableOnce[B]): LazyList[B]

  /** Use `LazyList.appendedAll(suffix: IterableOnce[B])` from `scala.collection.immutable.LazyList`. */
  def appendedAll(suffix: IterableOnce[B]): LazyList[B]

  /** Use `LazyList.appended(elem: B)` from `scala.collection.immutable.LazyList`. */
  def appended(elem: B): LazyList[B]

  /** Use `LazyList.scanLeft(z: B)(op: (B, A) => B)` from `scala.collection.immutable.LazyList`. */
  def scanLeft(z: B)(op: (B, A) => B): LazyList[B]

  /** LazyList specialization of reduceLeft which allows GC to collect along the way. */
  def reduceLeft(f: (B, A) => B): B

  /** Use `LazyList.partition(p: A => Boolean)` from `scala.collection.immutable.LazyList`. */
  def partition(p: A => Boolean): (LazyList[A], LazyList[A])

  /** Use `LazyList.partitionMap(f: A => Either[A1, A2])` from `scala.collection.immutable.LazyList`. */
  def partitionMap(f: A => Either[A1, A2]): (LazyList[A1], LazyList[A2])

  /** Use `LazyList.filter(pred: A => Boolean)` from `scala.collection.immutable.LazyList`. */
  def filter(pred: A => Boolean): LazyList[A]

  /** Use `LazyList.filterNot(pred: A => Boolean)` from `scala.collection.immutable.LazyList`. */
  def filterNot(pred: A => Boolean): LazyList[A]

  /** A `collection.WithFilter` which allows GC of the head of lazy list during processing. */
  def withFilter(p: A => Boolean): collection.WithFilter[A, LazyList]

  /** Use `LazyList.prepended(elem: B)` from `scala.collection.immutable.LazyList`. */
  def prepended(elem: B): LazyList[B]

  /** Use `LazyList.prependedAll(prefix: collection.IterableOnce[B])` from `scala.collection.immutable.LazyList`. */
  def prependedAll(prefix: collection.IterableOnce[B]): LazyList[B]

  /** Use `LazyList.map(f: A => B)` from `scala.collection.immutable.LazyList`. */
  def map(f: A => B): LazyList[B]

  /** Use `LazyList.tapEach(f: A => U)` from `scala.collection.immutable.LazyList`. */
  def tapEach(f: A => U): LazyList[A]

  /** Use `LazyList.collect(pf: PartialFunction[A, B])` from `scala.collection.immutable.LazyList`. */
  def collect(pf: PartialFunction[A, B]): LazyList[B]

  /** Use `LazyList.flatten(implicit asIterable: A => IterableOnce[B])` from `scala.collection.immutable.LazyList`. */
  def flatten(implicit asIterable: A => IterableOnce[B]): LazyList[B]

  /** Use `LazyList.zip(that: collection.IterableOnce[B])` from `scala.collection.immutable.LazyList`. */
  def zip(that: collection.IterableOnce[B]): LazyList[(A, B)]

  /** Use `LazyList.zipWithIndex()` from `scala.collection.immutable.LazyList`. */
  def zipWithIndex(): LazyList[(A, Int)]

  /** Use `LazyList.zipAll(that: collection.Iterable[B], thisElem: A1, thatElem: B)` from `scala.collection.immutable.LazyList`. */
  def zipAll(that: collection.Iterable[B], thisElem: A1, thatElem: B): LazyList[(A1, B)]

  /** Use `LazyList.unzip(implicit asPair: A => (A1, A2))` from `scala.collection.immutable.LazyList`. */
  def unzip(implicit asPair: A => (A1, A2)): (LazyList[A1], LazyList[A2])

  /** Use `LazyList.unzip3(implicit asTriple: A => (A1, A2, A3))` from `scala.collection.immutable.LazyList`. */
  def unzip3(implicit asTriple: A => (A1, A2, A3)): (LazyList[A1], LazyList[A2], LazyList[A3])

  /** Use `LazyList.drop(n: Int)` from `scala.collection.immutable.LazyList`. */
  def drop(n: Int): LazyList[A]

  /** Use `LazyList.dropWhile(p: A => Boolean)` from `scala.collection.immutable.LazyList`. */
  def dropWhile(p: A => Boolean): LazyList[A]

  /** Use `LazyList.dropRight(n: Int)` from `scala.collection.immutable.LazyList`. */
  def dropRight(n: Int): LazyList[A]

  /** Use `LazyList.take(n: Int)` from `scala.collection.immutable.LazyList`. */
  def take(n: Int): LazyList[A]

  /** Use `LazyList.takeWhile(p: A => Boolean)` from `scala.collection.immutable.LazyList`. */
  def takeWhile(p: A => Boolean): LazyList[A]

  /** Use `LazyList.takeRight(n: Int)` from `scala.collection.immutable.LazyList`. */
  def takeRight(n: Int): LazyList[A]

  /** Use `LazyList.slice(from: Int, until: Int)` from `scala.collection.immutable.LazyList`. */
  def slice(from: Int, until: Int): LazyList[A]

  /** Use `LazyList.reverse()` from `scala.collection.immutable.LazyList`. */
  def reverse(): LazyList[A]

  /** Use `LazyList.diff(that: collection.Seq[B])` from `scala.collection.immutable.LazyList`. */
  def diff(that: collection.Seq[B]): LazyList[A]

  /** Use `LazyList.intersect(that: collection.Seq[B])` from `scala.collection.immutable.LazyList`. */
  def intersect(that: collection.Seq[B]): LazyList[A]

  /** Use `LazyList.grouped(size: Int)` from `scala.collection.immutable.LazyList`. */
  def grouped(size: Int): Iterator[LazyList[A]]

  /** Use `LazyList.sliding(size: Int, step: Int)` from `scala.collection.immutable.LazyList`. */
  def sliding(size: Int, step: Int): Iterator[LazyList[A]]

  /** Use `LazyList.padTo(len: Int, elem: B)` from `scala.collection.immutable.LazyList`. */
  def padTo(len: Int, elem: B): LazyList[B]

  /** Use `LazyList.patch(from: Int, other: IterableOnce[B], replaced: Int)` from `scala.collection.immutable.LazyList`. */
  def patch(from: Int, other: IterableOnce[B], replaced: Int): LazyList[B]

  /** Use `LazyList.updated(index: Int, elem: B)` from `scala.collection.immutable.LazyList`. */
  def updated(index: Int, elem: B): LazyList[B]

  /** Appends all elements of this LazyList to a string builder using start, end, and separator strings. The written text begins with the string `start` and ends with the string `end`. Inside, the string representations (w.r.t. the method `toString`) of all elements of this LazyList are separated by the string `sep`. */
  def addString(sb: StringBuilder, start: String, sep: String, end: String): sb.type

  /** `preservesLaziness` */
  def toString(): String

  /** A lazy list consisting of a given first element and remaining elements @param hd The first element of the result lazy list @param tl The remaining elements of the result lazy list */
  def apply(hd: => A, tl: => LazyList[A]): LazyList[A]

  /** Maps a lazy list to its head and tail */
  def unapply(xs: LazyList[A]): Option[(A, LazyList[A])]

  /** An infinite LazyList that repeatedly applies a given function to a start value. */
  def iterate(start: => A)(f: A => A): LazyList[A]

  /** Creates an infinite LazyList starting at `start` and incrementing by step `step`. */
  def from(start: Int, step: Int): LazyList[Int]

  /** Creates an infinite LazyList starting at `start` and incrementing by `1`. */
  def from(start: Int): LazyList[Int]

  /** Creates an infinite LazyList containing the given element expression (which is computed for each occurrence). */
  def continually(elem: => A): LazyList[A]

  /** The builder returned by this method only evaluates elements of collections added to it as needed. */
  def newBuilder(): Builder[A, LazyList[A]]

}
