import scala.util.Either

/** Members of `scala.util.Either` from the Scala standard library. */
class Either {

  /** Applies `fa` if this is a `Left` or `fb` if this is a `Right`. */
  def fold(fa: A => C, fb: B => C): C

  /** If this is a `Left`, then return the left value in `Right` or vice versa. */
  def swap(): Either[B, A]

  /** Joins an `Either` through `Right`. */
  def joinRight(implicit ev: B1 <:< Either[A1, C]): Either[A1, C]

  /** Joins an `Either` through `Left`. */
  def joinLeft(implicit ev: A1 <:< Either[C, B1]): Either[C, B1]

  /** Executes the given side-effecting function if this is a `Right`. */
  def foreach(f: B => U): Unit

  /** Returns the value from this `Right` or the given argument if this is a `Left`. */
  def getOrElse(or: => B1): B1

  /** Returns this `Right` or the given argument if this is a `Left`. */
  def orElse(or: => Either[A1, B1]): Either[A1, B1]

  /** Returns `true` if this is a `Right` and its value is equal to `elem` (as determined by `==`), returns `false` otherwise. */
  def contains(elem: B1): Boolean

  /** Returns `true` if `Left` or returns the result of the application of the given predicate to the `Right` value. */
  def forall(f: B => Boolean): Boolean

  /** Returns `false` if `Left` or returns the result of the application of the given predicate to the `Right` value. */
  def exists(p: B => Boolean): Boolean

  /** Binds the given function across `Right`. */
  def flatMap(f: B => Either[A1, B1]): Either[A1, B1]

  /** Returns the right value if this is right or this value if this is left */
  def flatten(implicit ev: B <:< Either[A1, B1]): Either[A1, B1]

  /** The given function is applied if this is a `Right`. */
  def map(f: B => B1): Either[A, B1]

  /** Returns `Right` with the existing value of `Right` if this is a `Right` and the given predicate `p` holds for the right value, or `Left(zero)` if this is a `Right` and the given predicate `p` does not hold for the right value, or `Left` with the existing value of `Left` if this is a `Left`. */
  def filterOrElse(p: B => Boolean, zero: => A1): Either[A1, B]

  /** Returns a `Seq` containing the `Right` value if it exists or an empty `Seq` if this is a `Left`. */
  def toSeq(): collection.immutable.Seq[B]

  /** Returns a `Some` containing the `Right` value if it exists or a `None` if this is a `Left`. */
  def toOption(): Option[B]

  /** Returns `true` if this is a `Left`, `false` otherwise. */
  def isLeft(): Boolean

  /** Returns `true` if this is a `Right`, `false` otherwise. */
  def isRight(): Boolean

  /** Upcasts this `Left[A, B]` to `Either[A, B1]` {{{ Left(1) // Either[Int, Nothing] Left(1).withRight[String] // Either[Int, String] }}} */
  def withRight(): Either[A, B1]

  /** Upcasts this `Right[A, B]` to `Either[A1, B]` {{{ Right("x") // Either[Nothing, String] Right("x").withLeft[Int] // Either[Int, String] }}} */
  def withLeft(): Either[A1, B]

  /** If the condition is satisfied, return the given `B` in `Right`, otherwise, return the given `A` in `Left`. */
  def cond(test: Boolean, right: => B, left: => A): Either[A, B]

  /** Executes the given side-effecting function if this is a `Left`. */
  def foreach(f: A => U): Unit

  /** Returns the value from this `Left` or the given argument if this is a `Right`. */
  def getOrElse(or: => A1): A1

  /** Returns `true` if `Right` or returns the result of the application of the given function to the `Left` value. */
  def forall(p: A => Boolean): Boolean

  /** Returns `false` if `Right` or returns the result of the application of the given function to the `Left` value. */
  def exists(p: A => Boolean): Boolean

  /** Binds the given function across `Left`. */
  def flatMap(f: A => Either[A1, B1]): Either[A1, B1]

  /** Maps the function argument through `Left`. */
  def map(f: A => A1): Either[A1, B]

  /** Returns `None` if this is a `Right` or if the given predicate `p` does not hold for the left value, otherwise, returns a `Left`. */
  def filterToOption(p: A => Boolean): Option[Either[A, B1]]

  /** Returns a `Seq` containing the `Left` value if it exists or an empty `Seq` if this is a `Right`. */
  def toSeq(): Seq[A]

  /** Returns a `Some` containing the `Left` value if it exists or a `None` if this is a `Right`. */
  def toOption(): Option[A]

  /** Returns `None` if this is a `Left` or if the given predicate `p` does not hold for the right value, otherwise, returns a `Right`. */
  def filterToOption(p: B => Boolean): Option[Either[A1, B]]

  /** Returns a `Seq` containing the `Right` value if it exists or an empty `Seq` if this is a `Left`. */
  def toSeq(): Seq[B]

}
