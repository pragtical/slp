import scala.concurrent.BlockContext

/** Members of `scala.concurrent.BlockContext` from the Scala standard library. */
class BlockContext {

  /** Used internally by the framework; Designates (and eventually executes) a thunk which potentially blocks the calling `java.lang.Thread`. */
  def blockOn(thunk: => T)(implicit permission: CanAwait): T

  /** The default block context will execute the supplied thunk immediately. */
  def defaultBlockContext(): BlockContext

  /** Use `BlockContext.current()` from `scala.concurrent.BlockContext`. */
  def current(): BlockContext

  /** Installs a current `BlockContext` around executing `body`. */
  def withBlockContext(blockContext: BlockContext)(body: => T): T

  /** Installs the `BlockContext` `blockContext` around the invocation to `f` and passes in the previously installed `BlockContext` to `f`. */
  def usingBlockContext(blockContext: BlockContext)(f: BlockContext => T): T

}
