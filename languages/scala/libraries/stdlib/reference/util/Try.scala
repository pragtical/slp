import scala.util.Try

/** Members of `scala.util.Try` from the Scala standard library. */
class Try {

  /** Returns `true` if the `Try` is a `Failure`, `false` otherwise. */
  def isFailure(): Boolean

  /** Returns `true` if the `Try` is a `Success`, `false` otherwise. */
  def isSuccess(): Boolean

  /** Returns the value from this `Success` or the given `default` argument if this is a `Failure`. */
  def getOrElse(default: => U): U

  /** Returns this `Try` if it's a `Success` or the given `default` argument if this is a `Failure`. */
  def orElse(default: => Try[U]): Try[U]

  /** Returns the value from this `Success` or throws the exception if this is a `Failure`. */
  def get(): T

  /** Applies the given function `f` if this is a `Success`, otherwise returns `Unit` if this is a `Failure`. */
  def foreach(f: T => U): Unit

  /** Returns the given function applied to the value from this `Success` or returns this if this is a `Failure`. */
  def flatMap(f: T => Try[U]): Try[U]

  /** Maps the given function to the value from this `Success` or returns this if this is a `Failure`. */
  def map(f: T => U): Try[U]

  /** Applies the given partial function to the value from this `Success` or returns this if this is a `Failure`. */
  def collect(pf: PartialFunction[T, U]): Try[U]

  /** Converts this to a `Failure` if the predicate is not satisfied. */
  def filter(p: T => Boolean): Try[T]

  /** Creates a non-strict filter, which eventually converts this to a `Failure` if the predicate is not satisfied. */
  def withFilter(p: T => Boolean): WithFilter

  /** Applies the given function `f` if this is a `Failure`, otherwise returns this if this is a `Success`. This is like `flatMap` for the exception. */
  def recoverWith(pf: PartialFunction[Throwable, Try[U]]): Try[U]

  /** Applies the given function `f` if this is a `Failure`, otherwise returns this if this is a `Success`. This is like `map` for the exception. */
  def recover(pf: PartialFunction[Throwable, U]): Try[U]

  /** Returns `None` if this is a `Failure` or a `Some` containing the value if this is a `Success`. */
  def toOption(): Option[T]

  /** Transforms a nested `Try`, ie, a `Try` of type `Try[Try[T]]`, into an un-nested `Try`, ie, a `Try` of type `Try[T]`. */
  def flatten(implicit ev: T <:< Try[U]): Try[U]

  /** Inverts this `Try`. If this is a `Failure`, returns its exception wrapped in a `Success`. If this is a `Success`, returns a `Failure` containing an `UnsupportedOperationException`. */
  def failed(): Try[Throwable]

  /** Completes this `Try` by applying the function `f` to this if this is of type `Failure`, or conversely, by applying `s` if this is a `Success`. */
  def transform(s: T => Try[U], f: Throwable => Try[U]): Try[U]

  /** Returns `Left` with `Throwable` if this is a `Failure`, otherwise returns `Right` with `Success` value. */
  def toEither(): Either[Throwable, T]

  /** Applies `fa` if this is a `Failure` or `fb` if this is a `Success`. If `fb` is initially applied and throws an exception, then `fa` is applied with this exception. */
  def fold(fa: Throwable => U, fb: T => U): U

  /** Constructs a `Try` using the by-name parameter as a result value. */
  def apply(r: => T): Try[T]

}
