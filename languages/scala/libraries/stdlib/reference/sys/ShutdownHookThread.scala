import scala.sys.ShutdownHookThread

/** Members of `scala.sys.ShutdownHookThread` from the Scala standard library. */
class ShutdownHookThread {

  /** Creates, names, and registers a shutdown hook to run the given code. */
  def apply(body: => Unit): ShutdownHookThread

}
