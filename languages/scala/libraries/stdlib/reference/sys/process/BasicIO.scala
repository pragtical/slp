import scala.sys.process.BasicIO

/** Members of `scala.sys.process.BasicIO` from the Scala standard library. */
class BasicIO {

  /** Returns a function `InputStream => Unit` that appends all data read to the provided `Appendable`. This function can be used to create a `scala.sys.process.ProcessIO`. The buffer will be appended line by line. */
  def processFully(buffer: Appendable): InputStream => Unit

  /** Returns a function `InputStream => Unit` that will call the passed function with all data read. This function can be used to create a `scala.sys.process.ProcessIO`. The `processLine` function will be called with each line read, and `Newline` will be appended after each line. */
  def processFully(processLine: String => Unit): InputStream => Unit

  /** Calls `processLine` with the result of `readLine` until the latter returns `null` or the current thread is interrupted. */
  def processLinesFully(processLine: String => Unit)(readLine: () => String): Unit

  /** Copies contents of stdin to the `OutputStream`. */
  def connectToIn(o: OutputStream): Unit

  /** Returns a function `OutputStream => Unit` that either reads the content from stdin or does nothing but close the stream. This function can be used by `scala.sys.process.ProcessIO`. */
  def input(connect: Boolean): OutputStream => Unit

  /** Returns a `ProcessIO` connected to stdout and stderr, and, optionally, stdin. */
  def standard(connectInput: Boolean): ProcessIO

  /** Returns a `ProcessIO` connected to stdout, stderr and the provided `in` */
  def standard(in: OutputStream => Unit): ProcessIO

  /** Copies all input from the input stream to the output stream. Closes the input stream once it's all read. */
  def transferFully(in: InputStream, out: OutputStream): Unit

}
