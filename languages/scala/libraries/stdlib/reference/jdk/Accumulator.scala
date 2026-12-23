import scala.jdk.Accumulator

/** Members of `scala.jdk.Accumulator` from the Scala standard library. */
class Accumulator {

  /** Size of the accumulated collection, as a `Long` */
  def sizeLong(): Long

  /** Removes all accumulated elements from this accumulator. */
  def clear(): Unit

  /** Creates a target Accumulator from an existing source collection */
  def from(source: IterableOnce[A])(implicit canAccumulate: AccumulatorFactoryShape[A, C]): C

  /** An empty collection */
  def empty(implicit canAccumulate: AccumulatorFactoryShape[A, C]): C

  /** Creates an Accumulator with the specified elements. */
  def apply(elems: A*)(implicit canAccumulate: AccumulatorFactoryShape[A, C]): C

  /** Produces an Accumulator containing repeated applications of a function to a start value. */
  def iterate(start: A, len: Int)(f: A => A)(implicit canAccumulate: AccumulatorFactoryShape[A, C]): C

  /** Produces an Accumulator that uses a function `f` to produce elements of type `A` and update an internal state of type `S`. */
  def unfold(init: S)(f: S => Option[(A, S)])(implicit canAccumulate: AccumulatorFactoryShape[A, C]): C

  /** Produces an Accumulator containing a sequence of increasing of integers. */
  def range(start: A, end: A)(implicit canAccumulate: AccumulatorFactoryShape[A, C]): C

  /** Produces an Accumulator containing equally spaced values in some integer interval. @param start the start value of the Accumulator @param end the end value of the Accumulator (the first value NOT contained) @param step the difference between successive elements of the Accumulator (must be positive or negative) @return an Accumulator with values `start, start + step, ...` up to, but excluding `end` */
  def range(start: A, end: A, step: A)(implicit canAccumulate: AccumulatorFactoryShape[A, C]): C

  /** Use `Accumulator.newBuilder(implicit canAccumulate: AccumulatorFactoryShape[A, C])` from `scala.jdk.Accumulator`. */
  def newBuilder(implicit canAccumulate: AccumulatorFactoryShape[A, C]): collection.mutable.Builder[A, C]

  /** Produces an Accumulator containing the results of some element computation a number of times. @param n the number of elements contained in the Accumulator. @param elem the element computation @return An Accumulator that contains the results of `n` evaluations of `elem`. */
  def fill(n: Int)(elem: => A)(implicit canAccumulate: AccumulatorFactoryShape[A, C]): C

  /** Produces a two-dimensional Accumulator containing the results of some element computation a number of times. @param n1 the number of elements in the 1st dimension @param n2 the number of elements in the 2nd dimension @param elem the element computation @return An Accumulator that contains the results of `n1 x n2` evaluations of `elem`. */
  def fill(n1: Int, n2: Int)(elem: => A)(implicit canAccumulate: AccumulatorFactoryShape[A, C]): AnyAccumulator[C]

  /** Produces a three-dimensional Accumulator containing the results of some element computation a number of times. @param n1 the number of elements in the 1st dimension @param n2 the number of elements in the 2nd dimension @param n3 the number of elements in the 3rd dimension @param elem the element computation @return An Accumulator that contains the results of `n1 x n2 x n3` evaluations of `elem`. */
  def fill(n1: Int, n2: Int, n3: Int)(elem: => A)(implicit canAccumulate: AccumulatorFactoryShape[A, C]): AnyAccumulator[AnyAccumulator[C]]

  /** Produces a four-dimensional Accumulator containing the results of some element computation a number of times. @param n1 the number of elements in the 1st dimension @param n2 the number of elements in the 2nd dimension @param n3 the number of elements in the 3rd dimension @param n4 the number of elements in the 4th dimension @param elem the element computation @return An Accumulator that contains the results of `n1 x n2 x n3 x n4` evaluations of `elem`. */
  def fill(n1: Int, n2: Int, n3: Int, n4: Int)(elem: => A)(implicit canAccumulate: AccumulatorFactoryShape[A, C]): AnyAccumulator[AnyAccumulator[AnyAccumulator[C]]]

  /** Produces a five-dimensional Accumulator containing the results of some element computation a number of times. @param n1 the number of elements in the 1st dimension @param n2 the number of elements in the 2nd dimension @param n3 the number of elements in the 3rd dimension @param n4 the number of elements in the 4th dimension @param n5 the number of elements in the 5th dimension @param elem the element computation @return An Accumulator that contains the results of `n1 x n2 x n3 x n4 x n5` evaluations of `elem`. */
  def fill(n1: Int, n2: Int, n3: Int, n4: Int, n5: Int)(elem: => A)(implicit canAccumulate: AccumulatorFactoryShape[A, C]): AnyAccumulator[AnyAccumulator[AnyAccumulator[AnyAccumulator[C]]]]

  /** Produces an Accumulator containing values of a given function over a range of integer values starting from 0. @param n The number of elements in the Accumulator @param f The function computing element values @return An Accumulator consisting of elements `f(0), ..., f(n -1)` */
  def tabulate(n: Int)(f: Int => A)(implicit canAccumulate: AccumulatorFactoryShape[A, C]): C

  /** Produces a two-dimensional Accumulator containing values of a given function over ranges of integer values starting from 0. @param n1 the number of elements in the 1st dimension @param n2 the number of elements in the 2nd dimension @param f The function computing element values @return An Accumulator consisting of elements `f(i1, i2)` for `0 <= i1 < n1` and `0 <= i2 < n2`. */
  def tabulate(n1: Int, n2: Int)(f: (Int, Int) => A)(implicit canAccumulate: AccumulatorFactoryShape[A, C]): AnyAccumulator[C]

  /** Produces a three-dimensional Accumulator containing values of a given function over ranges of integer values starting from 0. @param n1 the number of elements in the 1st dimension @param n2 the number of elements in the 2nd dimension @param n3 the number of elements in the 3rd dimension @param f The function computing element values @return An Accumulator consisting of elements `f(i1, i2, i3)` for `0 <= i1 < n1`, `0 <= i2 < n2`, and `0 <= i3 < n3`. */
  def tabulate(n1: Int, n2: Int, n3: Int)(f: (Int, Int, Int) => A)(implicit canAccumulate: AccumulatorFactoryShape[A, C]): AnyAccumulator[AnyAccumulator[C]]

  /** Produces a four-dimensional Accumulator containing values of a given function over ranges of integer values starting from 0. @param n1 the number of elements in the 1st dimension @param n2 the number of elements in the 2nd dimension @param n3 the number of elements in the 3rd dimension @param n4 the number of elements in the 4th dimension @param f The function computing element values @return An Accumulator consisting of elements `f(i1, i2, i3, i4)` for `0 <= i1 < n1`, `0 <= i2 < n2`, `0 <= i3 < n3`, and `0 <= i4 < n4`. */
  def tabulate(n1: Int, n2: Int, n3: Int, n4: Int)(f: (Int, Int, Int, Int) => A)(implicit canAccumulate: AccumulatorFactoryShape[A, C]): AnyAccumulator[AnyAccumulator[AnyAccumulator[C]]]

  /** Produces a five-dimensional Accumulator containing values of a given function over ranges of integer values starting from 0. */
  def tabulate(n1: Int, n2: Int, n3: Int, n4: Int, n5: Int)(f: (Int, Int, Int, Int, Int) => A)(implicit canAccumulate: AccumulatorFactoryShape[A, C]): AnyAccumulator[AnyAccumulator[AnyAccumulator[AnyAccumulator[C]]]]

  /** Concatenates all argument collections into a single Accumulator. */
  def concat(xss: Iterable[A]*)(implicit canAccumulate: AccumulatorFactoryShape[A, C]): C

}
