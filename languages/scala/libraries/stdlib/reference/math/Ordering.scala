import scala.math.Ordering

/** Members of `scala.math.Ordering` from the Scala standard library. */
class Ordering {

  /** Returns whether a comparison between `x` and `y` is defined, and if so the result of `compare(x, y)`. */
  def tryCompare(x: T, y: T): Some[Int]

  /** Returns an integer whose sign communicates how x compares to y. */
  def compare(x: T, y: T): Int

  /** Returns `true` if `x` <= `y` in the ordering. */
  def lteq(x: T, y: T): Boolean

  /** Returns `true` if `x` >= `y` in the ordering. */
  def gteq(x: T, y: T): Boolean

  /** Returns `true` if `x` < `y` in the ordering. */
  def lt(x: T, y: T): Boolean

  /** Returns `true` if `x` > `y` in the ordering. */
  def gt(x: T, y: T): Boolean

  /** Returns `true` if `x` == `y` in the ordering. */
  def equiv(x: T, y: T): Boolean

  /** Returns `x` if `x` >= `y`, otherwise `y`. */
  def max(x: U, y: U): U

  /** Returns `x` if `x` <= `y`, otherwise `y`. */
  def min(x: U, y: U): U

  /** Returns the opposite ordering of this one. */
  def reverse(): Ordering[T]

  /** Returns whether or not the other ordering is the opposite ordering of this one. */
  def isReverseOf(other: Ordering[_]): Boolean

  /** Given f, a function from U into T, creates an Ordering[U] whose compare function is equivalent to: */
  def on(f: U => T): Ordering[U]

  /** Creates an Ordering[T] whose compare function returns the result of this Ordering's compare function, if it is non-zero, or else the result of `other`s compare function. */
  def orElse(other: Ordering[T]): Ordering[T]

  /** Given f, a function from T into S, creates an Ordering[T] whose compare function returns the result of this Ordering's compare function, if it is non-zero, or else a result equivalent to: */
  def orElseBy(f: T => S)(implicit ord: Ordering[S]): Ordering[T]

  /** This implicit method augments `T` with the comparison operators defined in `scala.math.Ordering.Ops`. */
  def mkOrderingOps(lhs: T): OrderingOps

  /** This would conflict with all the nice implicit Orderings available, but thanks to the magic of prioritized implicits via subclassing we can make `Ordered[A] => Ordering[A]` only turn up if nothing else works. Since `Ordered[A]` extends `Comparable[A]` anyway, we can throw in some Java interop too. */
  def ordered(implicit asComparable: AsComparable[A]): Ordering[A]

  /** Not in the standard scope due to the potential for divergence: For instance `implicitly[Ordering[Any]]` diverges in its presence. */
  def seqOrdering(implicit ord: Ordering[T]): Ordering[CC[T]]

  /** This implicit creates a conversion from any value for which an implicit `Ordering` exists to the class which creates infix operations. With it imported, you can write methods as follows: */
  def infixOrderingOps(x: T)(implicit ord: Ordering[T]): Ordering[T]#OrderingOps

  /** Construct an Ordering[T] given a function `lt`. */
  def fromLessThan(cmp: (T, T) => Boolean): Ordering[T]

  /** Given f, a function from T into S, creates an Ordering[T] whose compare function is equivalent to: */
  def by(f: T => S)(implicit ord: Ordering[S]): Ordering[T]

}
