import scala.util.control.NonFatal

/** Members of `scala.util.control.NonFatal` from the Scala standard library. */
class NonFatal {

  /** Returns `Some(t)` if `NonFatal(t) == true`, otherwise `None` */
  def unapply(t: Throwable): Option[Throwable]

}
