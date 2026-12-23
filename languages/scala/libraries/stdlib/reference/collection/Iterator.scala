import scala.collection.Iterator

/** Members of `scala.collection.Iterator` from the Scala standard library. */
class Iterator {

  /** Checks if there is a next element available. */
  def hasNext(): Boolean

  /** Wraps the value of `next()` in an option. */
  def nextOption(): Option[A]

  /** Tests whether this iterator contains a given value as an element. `mayNotTerminateInf` */
  def contains(elem: Any): Boolean

  /** Creates a buffered iterator from this iterator. */
  def buffered(): BufferedIterator[A]

  /** Specifies a fill element used to pad a partial segment so that all segments have the same size. */
  def withPadding(x: => B): this.type

  /** Specify whether to drop the last segment if it has less than `size` elements. */
  def withPartial(x: Boolean): this.type

  /** A copy of this Iterator with an element value appended until a given target length is reached. */
  def padTo(len: Int, elem: B): Iterator[B]

  /** Partitions this iterator in two iterators according to a predicate. */
  def partition(p: A => Boolean): (Iterator[A], Iterator[A])

  /** Returns an iterator which groups this iterator into fixed size blocks. Example usages: {{{ // Returns List(List(1, 2, 3), List(4, 5, 6), List(7))) (1 to 7).iterator.grouped(3).toList // Returns List(List(1, 2, 3), List(4, 5, 6)) (1 to 7).iterator.grouped(3).withPartial(false).toList // Returns List(List(1, 2, 3), List(4, 5, 6), List(7, 20, 25) // Illustrating that withPadding's argument is by-name. val it2 = Iterator.iterate(20)(_ + 5) (1 to 7).iterator.grouped(3).withPadding(it2.next).toList }}} */
  def grouped(size: Int): GroupedIterator[B]

  /** Returns an iterator which presents a "sliding window" view of this iterator. The first argument is the window size, and the second argument `step` is how far to advance the window on each iteration. The `step` defaults to `1`. */
  def sliding(size: Int, step: Int = 1): GroupedIterator[B]

  /** Finds index of the first element satisfying some predicate after or at some start index. */
  def indexWhere(p: A => Boolean, from: Int = 0): Int

  /** Returns the index of the first occurrence of the specified object in this iterable object. `mayNotTerminateInf` */
  def indexOf(elem: B): Int

  /** Returns the index of the first occurrence of the specified object in this iterable object after or at some start index. `mayNotTerminateInf` */
  def indexOf(elem: B, from: Int): Int

  /** Creates an iterator over all the elements of this iterator that satisfy the predicate `p`. The order of the elements is preserved. */
  def withFilter(p: A => Boolean): Iterator[A]

  /** Builds a new iterator from this one without any duplicated elements on it. @return iterator with distinct elements */
  def distinct(): Iterator[A]

  /** Builds a new iterator from this one without any duplicated elements as determined by `==` after applying the transforming function `f`. */
  def distinctBy(f: A => B): Iterator[A]

  /** Use `Iterator.span(p: A => Boolean)` from `scala.collection.Iterator`. */
  def span(p: A => Boolean): (Iterator[A], Iterator[A])

  /** The first element of the trailing iterator; called once, when that iterator returns it. */
  def trailer(): A

  /** Checks whether corresponding elements of the given iterable collection compare equal (with respect to `==`) to elements of this Iterator. */
  def sameElements(that: IterableOnce[B]): Boolean

  /** Creates two new iterators that both iterate over the same elements as this iterator (in the same order). The duplicate iterators are considered equal if they are positioned at the same element. */
  def duplicate(): (Iterator[A], Iterator[A])

  /** Returns this iterator with patched values. Patching at negative indices is the same as patching starting at 0. Patching at indices at or larger than the length of the original iterator appends the patch to the end. If more values are replaced than actually exist, the excess is ignored. */
  def patch(from: Int, patchElems: Iterator[B], replaced: Int): Iterator[B]

  /** Creates a target Iterator from an existing source collection */
  def from(source: IterableOnce[A]): Iterator[A]

  /** The iterator which produces no values. */
  def empty(): Iterator[T]

  /** Use `Iterator.newBuilder()` from `scala.collection.Iterator`. */
  def newBuilder(): Builder[A, Iterator[A]]

  /** Creates iterator that produces the results of some element computation a number of times. */
  def fill(len: Int)(elem: => A): Iterator[A]

  /** Creates an iterator producing the values of a given function over a range of integer values starting from 0. */
  def tabulate(end: Int)(f: Int => A): Iterator[A]

  /** Creates an infinite-length iterator which returns successive values from some start value. @param start the start value of the iterator @return the iterator producing the infinite sequence of values `start, start + 1, start + 2, ...` */
  def from(start: Int): Iterator[Int]

  /** Creates an infinite-length iterator returning values equally spaced apart. */
  def from(start: Int, step: Int): Iterator[Int]

  /** Creates nn iterator returning successive values in some integer interval. */
  def range(start: Int, end: Int): Iterator[Int]

  /** An iterator producing equally spaced values in some integer interval. */
  def range(start: Int, end: Int, step: Int): Iterator[Int]

  /** Creates an infinite iterator that repeatedly applies a given function to the previous result. */
  def iterate(start: T)(f: T => T): Iterator[T]

  /** Creates an `Iterator` that uses a function `f` to produce elements of type `A` and update an internal state of type `S`. */
  def unfold(init: S)(f: S => Option[(A, S)]): Iterator[A]

  /** Creates an infinite-length iterator returning the results of evaluating an expression. The expression is recomputed for every element. */
  def continually(elem: => A): Iterator[A]

}
