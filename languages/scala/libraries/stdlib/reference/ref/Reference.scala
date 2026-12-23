import scala.ref.Reference

/** Members of `scala.ref.Reference` from the Scala standard library. */
class Reference {

  /** Returns the underlying value */
  def apply(): T

  /** Returns `Some` underlying if it hasn't been collected, otherwise `None` */
  def get(): Option[T]

}
