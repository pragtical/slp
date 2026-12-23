import scala.collection.immutable.Stream

/** Members of `scala.collection.immutable.Stream` from the Scala standard library. */
class Stream {

  /** Forces evaluation of the whole `Stream` and returns it. */
  def force(): this.type

  /** The stream resulting from the concatenation of this stream with the argument stream. */
  def lazyAppendedAll(suffix: => collection.IterableOnce[B]): Stream[B]

  /** Stream specialization of reduceLeft which allows GC to collect along the way. */
  def reduceLeft(f: (B, A) => B): B

  /** A `collection.WithFilter` which allows GC of the head of stream during processing */
  def withFilter(p: A => Boolean): collection.WithFilter[A, Stream]

  /** Appends all elements of this Stream to a string builder using start, end, and separator strings. The written text begins with the string `start` and ends with the string `end`. Inside, the string representations (w.r.t. the method `toString`) of all elements of this Stream are separated by the string `sep`. */
  def addString(sb: StringBuilder, start: String, sep: String, end: String): sb.type

  /** A stream consisting of a given first element and remaining elements @param hd The first element of the result stream @param tl The remaining elements of the result stream */
  def apply(hd: A, tl: => Stream[A]): Stream[A]

  /** Maps a stream to its head and tail */
  def unapply(xs: Stream[A]): Option[(A, Stream[A])]

  /** An infinite Stream that repeatedly applies a given function to a start value. */
  def iterate(start: A)(f: A => A): Stream[A]

  /** Creates an infinite Stream starting at `start` and incrementing by step `step`. */
  def from(start: Int, step: Int): Stream[Int]

  /** Creates an infinite Stream starting at `start` and incrementing by `1`. */
  def from(start: Int): Stream[Int]

  /** Creates an infinite Stream containing the given element expression (which is computed for each occurrence). */
  def continually(elem: => A): Stream[A]

}
