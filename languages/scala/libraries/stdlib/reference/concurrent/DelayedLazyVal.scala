import scala.concurrent.DelayedLazyVal

/** Members of `scala.concurrent.DelayedLazyVal` from the Scala standard library. */
class DelayedLazyVal {

  /** Whether the computation is complete. */
  def isDone(): Boolean

  /** The current result of `f()`, or the final result if complete. */
  def apply(): T

}
