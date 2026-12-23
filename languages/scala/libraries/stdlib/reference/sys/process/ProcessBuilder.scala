import scala.sys.process.ProcessBuilder

/** Members of `scala.sys.process.ProcessBuilder` from the Scala standard library. */
class ProcessBuilder {

  /** Starts the process represented by this builder. The output is returned as a `LazyList` that blocks when lines are not available but the process has not completed. Standard error is sent to the console. If the process exits with a non-zero value, the `LazyList` will provide all lines up to termination and then throw an exception. */
  def lazyLines(): LazyList[String]

  /** Starts the process represented by this builder. The output is returned as a `LazyList` that blocks when lines are not available but the process has not completed. The producer process will block if the given capacity of lines if filled without being consumed from the `LazyList`. Standard error is sent to the console. If the process exits with a non-zero value, the `LazyList` will provide all lines up to termination and then throw an exception. */
  def lazyLines(capacity: Integer): LazyList[String]

  /** Starts the process represented by this builder. The output is returned as a `LazyList` that blocks when lines are not available but the process has not completed. Standard error is sent to the provided `ProcessLogger`. If the process exits with a non-zero value, the `LazyList` will provide all lines up to termination and then throw an exception. */
  def lazyLines(log: ProcessLogger): LazyList[String]

  /** Starts the process represented by this builder. The output is returned as a `LazyList` that blocks when lines are not available but the process has not completed. The producer process will block if the given capacity of lines if filled without being consumed from the `LazyList`. Standard error is sent to the provided `ProcessLogger`. If the process exits with a non-zero value, the `LazyList` will provide all lines up to termination and then throw an exception. */
  def lazyLines(log: ProcessLogger, capacity: Integer): LazyList[String]

  /** Starts the process represented by this builder. Standard output and error are sent to the console. */
  def run(): Process

  /** Starts the process represented by this builder. Standard output and error are sent to the given `ProcessLogger`. */
  def run(log: ProcessLogger): Process

  /** Starts the process represented by this builder. I/O is handled by the given `ProcessIO` instance. */
  def run(io: ProcessIO): Process

  /** Starts the process represented by this builder. Standard output and error are sent to the console. The newly started process reads from standard input of the current process if `connectInput` is `true`. */
  def run(connectInput: Boolean): Process

  /** Starts the process represented by this builder. Standard output and error are sent to the given `ProcessLogger`. The newly started process reads from standard input of the current process if `connectInput` is `true`. */
  def run(log: ProcessLogger, connectInput: Boolean): Process

  /** Returns `true` if this command can be the target of a pipe. */
  def canPipeTo(): Boolean

  /** Returns `true` if this command has an exit code which should be propagated to the user. Given a pipe between A and B, if `B.hasExitValue` is `true` then the exit code will be the one from B; if it is `false`, the one from A. This exists to prevent output redirections (implemented as pipes) from masking useful process error codes. */
  def hasExitValue(): Boolean

}
