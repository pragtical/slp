import scala.ref.SoftReference

/** Members of `scala.ref.SoftReference` from the Scala standard library. */
class SoftReference {

  /** Returns a `SoftReference` pointing to `value` */
  def apply(value: T): SoftReference[T]

  /** Returns the referenced value, or `None` if that value no longer exists */
  def unapply(sr: SoftReference[T]): Option[T]

}
