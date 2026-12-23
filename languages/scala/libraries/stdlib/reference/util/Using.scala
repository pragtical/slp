import scala.util.Using

/** Members of `scala.util.Using` from the Scala standard library. */
class Using {

  /** Performs an operation using a resource, and then releases the resource, even if the operation throws an exception. */
  def apply(resource: => R)(f: R => A): Try[A]

  /** Registers the specified resource with this manager, so that the resource is released when the manager is closed, and then returns the (unmodified) resource. */
  def apply(resource: R): resource.type

  /** Registers the specified resource with this manager, so that the resource is released when the manager is closed. */
  def acquire(resource: R): Unit

  /** Performs an operation using a `Manager`, then closes the `Manager`, releasing its resources (in reverse order of acquisition). */
  def apply(op: Manager => A): Try[A]

  /** Performs an operation using a resource, and then releases the resource, even if the operation throws an exception. This method behaves similarly to Java's try-with-resources. */
  def resource(resource: R)(body: R => A)(implicit releasable: Releasable[R]): A

  /** Releases the specified resource. */
  def release(resource: R): Unit

}
