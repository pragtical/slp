import scala.jdk.javaapi.FutureConverters

/** Members of `scala.jdk.javaapi.FutureConverters` from the Scala standard library. */
class FutureConverters {

  /** Returns a `java.util.concurrent.CompletionStage` that will be completed with the same value or exception as the given Scala `scala.concurrent.Future` when that completes. Since the Future is a read-only representation, this CompletionStage does not support the `toCompletableFuture` method. */
  def asJava(f: Future[T]): CompletionStage[T]

  /** Returns a Scala `scala.concurrent.Future` that will be completed with the same value or exception as the given `java.util.concurrent.CompletionStage` when that completes. Transformations of the returned Future are executed asynchronously as specified by the ExecutionContext that is given to the combinator methods. */
  def asScala(cs: CompletionStage[T]): Future[T]

}
