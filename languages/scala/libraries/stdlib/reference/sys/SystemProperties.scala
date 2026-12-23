import scala.sys.SystemProperties

/** Members of `scala.sys.SystemProperties` from the Scala standard library. */
class SystemProperties {

  /** An unenforceable, advisory only place to do some synchronization when mutating system properties. */
  def exclusively(body: => T): T

}
