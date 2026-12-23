import scala.sys.process.ProcessIO

/** Members of `scala.sys.process.ProcessIO` from the Scala standard library. */
class ProcessIO {

  /** Returns a new `ProcessIO` with a different handler for the process input. */
  def withInput(write: OutputStream => Unit): ProcessIO

  /** Returns a new `ProcessIO` with a different handler for the normal output. */
  def withOutput(process: InputStream => Unit): ProcessIO

  /** Returns a new `ProcessIO` with a different handler for the error output. */
  def withError(process: InputStream => Unit): ProcessIO

  /** Returns a new `ProcessIO`, with `daemonizeThreads` `true`. */
  def daemonized(): ProcessIO

}
