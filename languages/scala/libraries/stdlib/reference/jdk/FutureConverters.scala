import scala.jdk.FutureConverters

/** Members of `scala.jdk.FutureConverters` from the Scala standard library. */
class FutureConverters {

  /** Convert a Scala Future to a Java CompletionStage, see `javaapi.FutureConverters.asJava`. */
  def asJava(): CompletionStage[T]

  /** Convert a Java CompletionStage to a Scala Future, see `javaapi.FutureConverters.asScala`. */
  def asScala(): Future[T]

}
