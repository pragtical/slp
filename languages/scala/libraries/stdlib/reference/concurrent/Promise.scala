import scala.concurrent.Promise

/** Members of `scala.concurrent.Promise` from the Scala standard library. */
class Promise {

  /** `Future` containing the value of this promise. */
  def future(): Future[T]

  /** Returns whether the promise has already been completed with a value or an exception. */
  def isCompleted(): Boolean

  /** Completes the promise with either an exception or a value. */
  def complete(result: Try[T]): this.type

  /** Tries to complete the promise with either a value or the exception. */
  def tryComplete(result: Try[T]): Boolean

  /** Completes this promise with the specified future, once that future is completed. */
  def completeWith(other: Future[T]): this.type

  /** Completes the promise with a value. */
  def success(value: T): this.type

  /** Tries to complete the promise with a value. */
  def trySuccess(value: T): Boolean

  /** Completes the promise with an exception. */
  def failure(cause: Throwable): this.type

  /** Tries to complete the promise with an exception. */
  def tryFailure(cause: Throwable): Boolean

  /** Creates a promise object which can be completed with a value. */
  def apply(): Promise[T]

  /** Creates an already completed `Promise` with the specified exception. */
  def failed(exception: Throwable): Promise[T]

  /** Creates an already completed `Promise` with the specified result. */
  def successful(result: T): Promise[T]

  /** Creates an already completed `Promise` with the specified result or exception. */
  def fromTry(result: Try[T]): Promise[T]

}
