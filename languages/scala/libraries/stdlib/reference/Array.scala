import scala.Array

/** Members of `scala.Array` from the Scala standard library. */
class Array {

  /** Provides an implicit conversion from the Array object to a collection Factory. */
  def toFactory(dummy: Array.type): Factory[A, Array[A]]

  /** Returns a new `scala.collection.mutable.ArrayBuilder`. */
  def newBuilder(implicit t: ClassTag[T]): ArrayBuilder[T]

  /** Builds an array from the iterable collection. */
  def from(it: IterableOnce[A]): Array[A]

  /** Copies one array to another. Equivalent to Java's `System.arraycopy(src, srcPos, dest, destPos, length)`, except that this also works for polymorphic and boxed arrays. */
  def copy(src: AnyRef, srcPos: Int, dest: AnyRef, destPos: Int, length: Int): Unit

  /** Copies one array to another, truncating or padding with default values (if necessary) so the copy has the specified length. */
  def copyOf(original: Array[A], newLength: Int): Array[A]

  /** Copies one array to another, truncating or padding with default values (if necessary) so the copy has the specified length. The new array can have a different type than the original one as long as the values are assignment-compatible. When copying between primitive and object arrays, boxing and unboxing are supported. */
  def copyAs(original: Array[_], newLength: Int)(implicit ct: ClassTag[A]): Array[A]

  /** Returns an array of length 0. */
  def empty(): Array[T]

  /** Creates an array of `Unit` objects. */
  def apply(x: Unit, xs: Unit*): Array[Unit]

  /** Creates array with given dimensions. */
  def ofDim(n1: Int): Array[T]

  /** Creates a 2-dimensional array. */
  def ofDim(n1: Int, n2: Int): Array[Array[T]]

  /** Creates a 3-dimensional array. */
  def ofDim(n1: Int, n2: Int, n3: Int): Array[Array[Array[T]]]

  /** Creates a 4-dimensional array. */
  def ofDim(n1: Int, n2: Int, n3: Int, n4: Int): Array[Array[Array[Array[T]]]]

  /** Creates a 5-dimensional array. */
  def ofDim(n1: Int, n2: Int, n3: Int, n4: Int, n5: Int): Array[Array[Array[Array[Array[T]]]]]

  /** Concatenates all arrays into a single array. */
  def concat(xss: Array[T]*): Array[T]

  /** Returns an array that contains the results of some element computation a number of times. */
  def fill(n: Int)(elem: => T): Array[T]

  /** Returns a two-dimensional array that contains the results of some element computation a number of times. */
  def fill(n1: Int, n2: Int)(elem: => T): Array[Array[T]]

  /** Returns a three-dimensional array that contains the results of some element computation a number of times. */
  def fill(n1: Int, n2: Int, n3: Int)(elem: => T): Array[Array[Array[T]]]

  /** Returns a four-dimensional array that contains the results of some element computation a number of times. */
  def fill(n1: Int, n2: Int, n3: Int, n4: Int)(elem: => T): Array[Array[Array[Array[T]]]]

  /** Returns a five-dimensional array that contains the results of some element computation a number of times. */
  def fill(n1: Int, n2: Int, n3: Int, n4: Int, n5: Int)(elem: => T): Array[Array[Array[Array[Array[T]]]]]

  /** Returns an array containing values of a given function over a range of integer values starting from 0. */
  def tabulate(n: Int)(f: Int => T): Array[T]

  /** Returns a two-dimensional array containing values of a given function over ranges of integer values starting from `0`. */
  def tabulate(n1: Int, n2: Int)(f: (Int, Int) => T): Array[Array[T]]

  /** Returns a three-dimensional array containing values of a given function over ranges of integer values starting from `0`. */
  def tabulate(n1: Int, n2: Int, n3: Int)(f: (Int, Int, Int) => T): Array[Array[Array[T]]]

  /** Returns a four-dimensional array containing values of a given function over ranges of integer values starting from `0`. */
  def tabulate(n1: Int, n2: Int, n3: Int, n4: Int)(f: (Int, Int, Int, Int) => T): Array[Array[Array[Array[T]]]]

  /** Returns a five-dimensional array containing values of a given function over ranges of integer values starting from `0`. */
  def tabulate(n1: Int, n2: Int, n3: Int, n4: Int, n5: Int)(f: (Int, Int, Int, Int, Int) => T): Array[Array[Array[Array[Array[T]]]]]

  /** Returns an array containing a sequence of increasing integers in a range. */
  def range(start: Int, end: Int): Array[Int]

  /** Returns an array containing equally spaced values in some integer interval. */
  def range(start: Int, end: Int, step: Int): Array[Int]

  /** Returns an array containing repeated applications of a function to a start value. */
  def iterate(start: T, len: Int)(f: T => T): Array[T]

  /** Compares two arrays per element. */
  def equals(xs: Array[AnyRef], ys: Array[AnyRef]): Boolean

  /** Called in a pattern match like `{ case Array(x,y,z) => println('3 elements')}`. */
  def unapplySeq(x: Array[T]): UnapplySeqWrapper[T]

  /** The length of the array. */
  def length(): Int

  /** The element at given index. */
  def apply(i: Int): T

  /** Updates the element at given index. */
  def update(i: Int, x: T): Unit

  /** Clones the Array. */
  def clone(): Array[T]

}
