import scala.concurrent.SyncVar

/** Members of `scala.concurrent.SyncVar` from the Scala standard library. */
class SyncVar {

  /** Wait for this `SyncVar` to become defined and then get the stored value without modifying it. */
  def get(): A

  /** Wait at least `timeout` milliseconds (possibly more) for this `SyncVar` to become defined and then get its value. */
  def get(timeout: Long): Option[A]

  /** Wait for this `SyncVar` to become defined and then get the stored value, unsetting it as a side effect. */
  def take(): A

  /** Wait at least `timeout` milliseconds (possibly more) for this `SyncVar` to become defined and then get the stored value, unsetting it as a side effect. */
  def take(timeout: Long): A

  /** Place a value in the `SyncVar`. If the `SyncVar` already has a stored value, wait until another thread takes it. */
  def put(x: A): Unit

  /** Checks whether a value is stored in the synchronized variable. */
  def isSet(): Boolean

}
