import scala.concurrent.ExecutionContext

/** Members of `scala.concurrent.ExecutionContext` from the Scala standard library. */
class ExecutionContext {

  /** Runs a block of code on this execution context. */
  def execute(runnable: Runnable): Unit

  /** Reports that an asynchronous computation failed. */
  def reportFailure(@deprecatedName("t") cause: Throwable): Unit

  /** An accessor that can be used to import the global `ExecutionContext` into the implicit scope, see `ExecutionContext.global`. */
  def global(): ExecutionContext

  /** Creates an `ExecutionContext` from the given `ExecutorService`. */
  def fromExecutorService(e: ExecutorService, reporter: Throwable => Unit): ExecutionContextExecutorService

  /** Creates an `ExecutionContext` from the given `ExecutorService` with the `scala.concurrent.ExecutionContext$.defaultReporter default reporter`. */
  def fromExecutorService(e: ExecutorService): ExecutionContextExecutorService

  /** Creates an `ExecutionContext` from the given `Executor`. */
  def fromExecutor(e: Executor, reporter: Throwable => Unit): ExecutionContextExecutor

  /** Creates an `ExecutionContext` from the given `Executor` with the `scala.concurrent.ExecutionContext$.defaultReporter default reporter`. */
  def fromExecutor(e: Executor): ExecutionContextExecutor

}
