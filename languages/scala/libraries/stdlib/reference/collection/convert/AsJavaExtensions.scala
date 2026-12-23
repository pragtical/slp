import scala.collection.convert.AsJavaExtensions

/** Members of `scala.collection.convert.AsJavaExtensions` from the Scala standard library. */
class AsJavaExtensions {

  /** Converts a Scala `Iterator` to a Java `Iterator`, see [[AsJavaConverters.asJava[A](i:Iterator[A])* `scala.jdk.javaapi.CollectionConverters.asJava`]]. */
  def asJava(): ju.Iterator[A]

  /** Converts a Scala `Iterator` to a Java `Enumeration`, see `AsJavaConverters.asJavaEnumeration `scala.jdk.javaapi.CollectionConverters.asJavaEnumeration``. */
  def asJavaEnumeration(): ju.Enumeration[A]

  /** Converts a Scala `Iterable` to a Java `Iterable`, see [[AsJavaConverters.asJava[A](i:Iterable[A])* `scala.jdk.javaapi.CollectionConverters.asJava`]]. */
  def asJava(): jl.Iterable[A]

  /** Converts a Scala `Iterator` to a Java `Collection`, see `AsJavaConverters.asJavaCollection `scala.jdk.javaapi.CollectionConverters.asJavaCollection``. */
  def asJavaCollection(): ju.Collection[A]

  /** Converts a Scala `Buffer` to a Java `List`, see [[AsJavaConverters.asJava[A](b:scala\.collection\.mutable\.Buffer[A])* `scala.jdk.javaapi.CollectionConverters.asJava`]]. */
  def asJava(): ju.List[A]

  /** Converts a Scala `mutable.Set` to a Java `Set`, see [[AsJavaConverters.asJava[A](s:scala\.collection\.mutable\.Set[A])* `scala.jdk.javaapi.CollectionConverters.asJava`]]. */
  def asJava(): ju.Set[A]

  /** Converts a Scala `mutable.Map` to a Java `Map`, see [[AsJavaConverters.asJava[K,V](m:scala\.collection\.mutable\.Map[K,V])* `scala.jdk.javaapi.CollectionConverters.asJava`]]. */
  def asJava(): ju.Map[K, V]

  /** Converts a Scala `mutable.Map` to a Java `Map`, see `AsJavaConverters.asJavaDictionary `scala.jdk.javaapi.CollectionConverters.asJavaDictionary``. */
  def asJavaDictionary(): ju.Dictionary[K, V]

  /** Converts a Scala `concurrent.Map` to a Java `ConcurrentMap`, see [[AsJavaConverters.asJava[K,V](m:scala\.collection\.concurrent\.Map[K,V])* `scala.jdk.javaapi.CollectionConverters.asJava`]]. */
  def asJava(): juc.ConcurrentMap[K, V]

}
