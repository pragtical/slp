import scala.concurrent.Future

/** Members of `scala.concurrent.Future` from the Scala standard library. */
class Future {

  /** When this future is completed, either through an exception, or a value, apply the provided function. */
  def onComplete(f: Try[T] => U)(implicit executor: ExecutionContext): Unit

  /** Returns whether the future had already been completed with a value or an exception. */
  def isCompleted(): Boolean

  /** The current value of this `Future`. */
  def value(): Option[Try[T]]

  /** The returned `Future` will be successfully completed with the `Throwable` of the original `Future` if the original `Future` fails. */
  def failed(): Future[Throwable]

  /** Asynchronously processes the value in the future once the value becomes available. */
  def foreach(f: T => U)(implicit executor: ExecutionContext): Unit

  /** Creates a new future by applying the `s` function to the successful result of this future, or the `f` function to the failed result. If there is any non-fatal exception thrown when `s` or `f` is applied, that exception will be propagated to the resulting future. */
  def transform(s: T => S, f: Throwable => Throwable)(implicit executor: ExecutionContext): Future[S]

  /** Creates a new `Future` by applying the specified function to the result of this `Future`. If there is any non-fatal exception thrown when `f` is applied then that exception will be propagated to the resulting future. */
  def transform(f: Try[T] => Try[S])(implicit executor: ExecutionContext): Future[S]

  /** Creates a new `Future` by applying the specified function, which produces a `Future`, to the result of this `Future`. If there is any non-fatal exception thrown when `f` is applied then that exception will be propagated to the resulting future. */
  def transformWith(f: Try[T] => Future[S])(implicit executor: ExecutionContext): Future[S]

  /** Creates a new future by applying a function to the successful result of this future. If this future is completed with an exception then the new future will also contain this exception. */
  def map(f: T => S)(implicit executor: ExecutionContext): Future[S]

  /** Creates a new future by applying a function to the successful result of this future, and returns the result of the function as the new future. If this future is completed with an exception then the new future will also contain this exception. */
  def flatMap(f: T => Future[S])(implicit executor: ExecutionContext): Future[S]

  /** Creates a new future with one level of nesting flattened, this method is equivalent to `flatMap(identity)`. */
  def flatten(implicit ev: T <:< Future[S]): Future[S]

  /** Creates a new future by filtering the value of the current future with a predicate. */
  def filter(p: T => Boolean)(implicit executor: ExecutionContext): Future[T]

  /** Used by for-comprehensions. */
  def withFilter(p: T => Boolean)(implicit executor: ExecutionContext): Future[T]

  /** Creates a new future by mapping the value of the current future, if the given partial function is defined at that value. */
  def collect(pf: PartialFunction[T, S])(implicit executor: ExecutionContext): Future[S]

  /** Creates a new future that will handle any matching throwable that this future might contain. If there is no match, or if this future contains a valid result then the new future will contain the same. */
  def recover(pf: PartialFunction[Throwable, U])(implicit executor: ExecutionContext): Future[U]

  /** Creates a new future that will handle any matching throwable that this future might contain by assigning it a value of another future. */
  def recoverWith(pf: PartialFunction[Throwable, Future[U]])(implicit executor: ExecutionContext): Future[U]

  /** Zips the values of `this` and `that` future, and creates a new future holding the tuple of their results. */
  def zip(that: Future[U]): Future[(T, U)]

  /** Zips the values of `this` and `that` future using a function `f`, and creates a new future holding the result. */
  def zipWith(that: Future[U])(f: (T, U) => R)(implicit executor: ExecutionContext): Future[R]

  /** Creates a new future which holds the result of this future if it was completed successfully, or, if not, the result of the `that` future if `that` is completed successfully. If both futures are failed, the resulting future holds the throwable object of the first future. */
  def fallbackTo(that: Future[U]): Future[U]

  /** Creates a new `Future[S]` which is completed with this `Future`'s result if that conforms to `S`'s erased type or a `ClassCastException` otherwise. */
  def mapTo(implicit tag: ClassTag[S]): Future[S]

  /** Applies the side-effecting function to the result of this future, and returns a new future with the result of this future. */
  def andThen(pf: PartialFunction[Try[T], U])(implicit executor: ExecutionContext): Future[T]

  /** Creates an already completed Future with the specified exception. */
  def failed(exception: Throwable): Future[T]

  /** Creates an already completed Future with the specified result. */
  def successful(result: T): Future[T]

  /** Creates an already completed Future with the specified result or exception. */
  def fromTry(result: Try[T]): Future[T]

  /** Starts an asynchronous computation and returns a `Future` instance with the result of that computation. */
  def apply(body: => T)(implicit executor: ExecutionContext): Future[T]

  /** Starts an asynchronous computation and returns a `Future` instance with the result of that computation once it completes. */
  def delegate(body: => Future[T])(implicit executor: ExecutionContext): Future[T]

  /** Simple version of `Future.traverse`. Asynchronously and non-blockingly transforms, in essence, a `IterableOnce[Future[A]]` into a `Future[IterableOnce[A]]`. Useful for reducing many `Future`s into a single `Future`. */
  def sequence(in: CC[Future[A]])(implicit bf: BuildFrom[CC[Future[A]], A, To], executor: ExecutionContext): Future[To]

  /** Asynchronously and non-blockingly returns a new `Future` to the result of the first future in the list that is completed. This means no matter if it is completed as a success or as a failure. */
  def firstCompletedOf(futures: IterableOnce[Future[T]])(implicit executor: ExecutionContext): Future[T]

  /** Asynchronously and non-blockingly returns a `Future` that will hold the optional result of the first `Future` with a result that matches the predicate, failed `Future`s will be ignored. */
  def find(futures: scala.collection.immutable.Iterable[Future[T]])(p: T => Boolean)(implicit executor: ExecutionContext): Future[Option[T]]

  /** A non-blocking, asynchronous left fold over the specified futures, with the start value of the given zero. The fold is performed asynchronously in left-to-right order as the futures become completed. The result will be the first failure of any of the futures, or any failure in the actual fold, or the result of the fold. */
  def foldLeft(futures: scala.collection.immutable.Iterable[Future[T]])(zero: R)(op: (R, T) => R)(implicit executor: ExecutionContext): Future[R]

  /** Initiates a non-blocking, asynchronous, left reduction over the supplied futures where the zero is the result value of the first `Future`. */
  def reduceLeft(futures: scala.collection.immutable.Iterable[Future[T]])(op: (R, T) => R)(implicit executor: ExecutionContext): Future[R]

  /** Asynchronously and non-blockingly transforms a `IterableOnce[A]` into a `Future[IterableOnce[B]]` using the provided function `A => Future[B]`. This is useful for performing a parallel map. For example, to apply a function to all items of a list in parallel: */
  def traverse(in: M[A])(fn: A => Future[B])(implicit bf: BuildFrom[M[A], B, M[B]], executor: ExecutionContext): Future[M[B]]

}
