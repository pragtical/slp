import scala.sys.process.ProcessLogger

/** Members of `scala.sys.process.ProcessLogger` from the Scala standard library. */
class ProcessLogger {

  /** Will be called with each line read from the process output stream. */
  def out(s: => String): Unit

  /** Will be called with each line read from the process error stream. */
  def err(s: => String): Unit

  /** If a process is begun with one of these `ProcessBuilder` methods: {{{ def !(log: ProcessLogger): Int def !<(log: ProcessLogger): Int }}} The run will be wrapped in a call to buffer. This gives the logger an opportunity to set up and tear down buffering. At present the library implementations of `ProcessLogger` simply execute the body unbuffered. */
  def buffer(f: => T): T

  /** Returns a `scala.sys.process.ProcessLogger` that redirects output to a `java.io.File`. */
  def apply(file: File): FileProcessLogger

  /** Returns a `scala.sys.process.ProcessLogger` that sends all output, standard and error, to the passed function. */
  def apply(fn: String => Unit): ProcessLogger

  /** Returns a `scala.sys.process.ProcessLogger` that sends all output to the corresponding function. */
  def apply(fout: String => Unit, ferr: String => Unit): ProcessLogger

}
