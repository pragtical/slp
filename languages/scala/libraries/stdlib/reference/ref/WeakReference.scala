import scala.ref.WeakReference

/** Members of `scala.ref.WeakReference` from the Scala standard library. */
class WeakReference {

  /** Returns a weak reference pointing to `value` */
  def apply(value: T): WeakReference[T]

  /** Returns the referenced value, or `None` if that value no longer exists */
  def unapply(wr: WeakReference[T]): Option[T]

}
