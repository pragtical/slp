import scala.util.control.Exception

/** Members of `scala.util.control.Exception` from the Scala standard library. */
class Exception {

  /** !!! Not at all sure of every factor which goes into this, and/or whether we need multiple standard variations. @return `true` if `x` is `protectedExceptions` otherwise `false`. */
  def shouldRethrow(x: Throwable): Boolean

  /** Creates a new `Catch` with additional exception handling logic. */
  def or(pf2: Catcher[U]): Catch[U]

  /** Applies this catch logic to the supplied body. */
  def apply(body: => U): U

  /** Creates a new `Catch` container from this object and the supplied finally body. @param body The additional logic to apply after all existing finally bodies */
  def andFinally(body: => Unit): Catch[T]

  /** Applies this catch logic to the supplied body, mapping the result into `Option[T]` - `None` if any exception was caught, `Some(T)` otherwise. */
  def opt(body: => U): Option[U]

  /** Applies this catch logic to the supplied body, mapping the result into `Either[Throwable, T]` - `Left(exception)` if an exception was caught, `Right(T)` otherwise. */
  def either(body: => U): Either[Throwable, U]

  /** Applies this catch logic to the supplied body, mapping the result into `Try[T]` - `Failure` if an exception was caught, `Success(T)` otherwise. */
  def withTry(body: => U): scala.util.Try[U]

  /** Creates a `Catch` object with the same `isDefinedAt` logic as this one, but with the supplied `apply` method replacing the current one. */
  def withApply(f: Throwable => U): Catch[U]

  /** Convenience methods. */
  def toOption(): Catch[Option[T]]

  /** A `Catch` object which catches everything. @group canned-behavior */
  def allCatch(): Catch[T]

  /** A `Catch` object which catches non-fatal exceptions. @group canned-behavior */
  def nonFatalCatch(): Catch[T]

  /** Creates a `Catch` object which will catch any of the supplied exceptions. Since the returned `Catch` object has no specific logic defined and will simply rethrow the exceptions it catches, you will typically want to call `opt`, `either` or `withTry` on the return value, or assign custom logic by calling "withApply". */
  def catching(exceptions: Class[_]*): Catch[T]

  /** Creates a `Catch` object which will catch any of the supplied exceptions. Unlike `catching`, which filters out those in `shouldRethrow`, this one will catch whatever you ask of it including `protectedExceptions`. @group composition-catch-promiscuously */
  def catchingPromiscuously(exceptions: Class[_]*): Catch[T]

  /** Creates a `Catch` object which catches and ignores any of the supplied exceptions. @group composition-catch */
  def ignoring(exceptions: Class[_]*): Catch[Unit]

  /** Creates a `Catch` object which maps all the supplied exceptions to `None`. @group composition-catch */
  def failing(exceptions: Class[_]*): Catch[Option[T]]

  /** Creates a `Catch` object which maps all the supplied exceptions to the given value. @group composition-catch */
  def failAsValue(exceptions: Class[_]*)(value: => T): Catch[T]

  /** Returns a partially constructed `Catch` object, which you must give an exception handler function as an argument to `by`. */
  def handling(exceptions: Class[_]*): By[Throwable => T, Catch[T]]

  /** Returns a `Catch` object with no catch logic and the argument as the finally logic. @group composition-finally */
  def ultimately(body: => Unit): Catch[T]

  /** Creates a `Catch` object which unwraps any of the supplied exceptions. @group composition-catch */
  def unwrapping(exceptions: Class[_]*): Catch[T]

}
