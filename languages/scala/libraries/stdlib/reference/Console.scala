import scala.Console

/** Members of `scala.Console` from the Scala standard library. */
class Console {

  /** The default output, can be overridden by `withOut`. @group io-default */
  def out(): PrintStream

  /** The default error, can be overridden by `withErr`. @group io-default */
  def err(): PrintStream

  /** The default input, can be overridden by `withIn`. @group io-default */
  def in(): BufferedReader

  /** Sets the default output stream for the duration of execution of one thunk. */
  def withOut(out: PrintStream)(thunk: => T): T

  /** Sets the default output stream for the duration of execution of one thunk. */
  def withOut(out: OutputStream)(thunk: => T): T

  /** Sets the default error stream for the duration of execution of one thunk. @example {{{ withErr(Console.out) { err.println("This goes to default _out_") } }}} */
  def withErr(err: PrintStream)(thunk: => T): T

  /** Sets the default error stream for the duration of execution of one thunk. */
  def withErr(err: OutputStream)(thunk: => T): T

  /** Sets the default input stream for the duration of execution of one thunk. */
  def withIn(reader: Reader)(thunk: => T): T

  /** Sets the default input stream for the duration of execution of one thunk. */
  def withIn(in: InputStream)(thunk: => T): T

  /** Prints an object to `out` using its `toString` method. */
  def print(obj: Any): Unit

  /** Flushes the output stream. This function is required when partial output (i.e. output not terminated by a newline character) has to be made visible on the terminal. */
  def flush(): Unit

  /** Prints a newline character on the default output. */
  def println(): Unit

  /** Prints out an object to the default output, followed by a newline character. */
  def println(x: Any): Unit

  /** Prints its arguments as a formatted string to the default output, based on a string pattern (in a fashion similar to printf in C). */
  def printf(text: String, args: Any*): Unit

}
