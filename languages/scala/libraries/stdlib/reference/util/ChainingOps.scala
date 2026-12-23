import scala.util.ChainingOps

/** Members of `scala.util.ChainingOps` from the Scala standard library. */
class ChainingOps {

  /** Applies `f` to the value for its side effects, and returns the original value. */
  def tap(f: A => U): A

  /** Converts the value by applying the function `f`. */
  def pipe(f: A => B): B

}
