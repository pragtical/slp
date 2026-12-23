import scala.concurrent.impl.Promise

/** Members of `scala.concurrent.impl.Promise` from the Scala standard library. */
class Promise {

  /** Compresses this chain and returns the currently known root of this chain of `Link`s. */
  def promise(owner: DefaultPromise[T]): DefaultPromise[T]

  /** WARNING: the `resolved` value needs to have been pre-resolved using `resolve()` INTERNAL API */
  def apply(resolved: Try[T]): Unit

  /** Returns the associated `Future` with this `Promise` */
  def future(): Future[T]

}
