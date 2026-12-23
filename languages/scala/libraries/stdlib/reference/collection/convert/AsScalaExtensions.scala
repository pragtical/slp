import scala.collection.convert.AsScalaExtensions

/** Members of `scala.collection.convert.AsScalaExtensions` from the Scala standard library. */
class AsScalaExtensions {

  /** Converts a Java `Iterator` to a Scala `Iterator`, see [[AsScalaConverters.asScala[A](i:java\.util\.Iterator[A])* `scala.jdk.javaapi.CollectionConverters.asScala`]]. */
  def asScala(): Iterator[A]

  /** Converts a Java `Iterable` to a Scala `Iterable`, see [[AsScalaConverters.asScala[A](i:Iterable[A])* `scala.jdk.javaapi.CollectionConverters.asScala`]]. */
  def asScala(): Iterable[A]

  /** Converts a Java `List` to a Scala `Buffer`, see [[AsScalaConverters.asScala[A](l:java\.util\.List[A])* `scala.jdk.javaapi.CollectionConverters.asScala`]]. */
  def asScala(): mutable.Buffer[A]

  /** Converts a Java `Set` to a Scala `Set`, see [[AsScalaConverters.asScala[A](s:java\.util\.Set[A])* `scala.jdk.javaapi.CollectionConverters.asScala`]]. */
  def asScala(): mutable.Set[A]

  /** Converts a Java `Map` to a Scala `Map`, see [[AsScalaConverters.asScala[A,B](m:java\.util\.Map[A,B])* `scala.jdk.javaapi.CollectionConverters.asScala`]]. */
  def asScala(): mutable.Map[K, V]

  /** Converts a Java `ConcurrentMap` to a Scala `concurrent.Map`, see [[AsScalaConverters.asScala[A,B](m:java\.util\.concurrent\.ConcurrentMap[A,B])* `scala.jdk.javaapi.CollectionConverters.asScala`]]. */
  def asScala(): concurrent.Map[K, V]

  /** Converts a Java `Properties` to a Scala `Map`, see `AsScalaConverters.asScala(p:java\.util\.Properties)* `scala.jdk.javaapi.CollectionConverters.asScala``. */
  def asScala(): mutable.Map[String, String]

}
