import scala.collection.convert.AsScalaConverters

/** Members of `scala.collection.convert.AsScalaConverters` from the Scala standard library. */
class AsScalaConverters {

  /** Converts a Java `Iterator` to a Scala `Iterator`. */
  def asScala(i: ju.Iterator[A]): Iterator[A]

  /** Converts a Java `Enumeration` to a Scala `Iterator`. */
  def asScala(e: ju.Enumeration[A]): Iterator[A]

  /** Converts a Java `Iterable` to a Scala `Iterable`. */
  def asScala(i: jl.Iterable[A]): Iterable[A]

  /** Converts a Java `Collection` to a Scala `Iterable`. */
  def asScala(c: ju.Collection[A]): Iterable[A]

  /** Converts a Java `List` to a Scala mutable `Buffer`. */
  def asScala(l: ju.List[A]): mutable.Buffer[A]

  /** Converts a Java `Set` to a Scala mutable `Set`. */
  def asScala(s: ju.Set[A]): mutable.Set[A]

  /** Converts a Java `Map` to a Scala mutable `Map`. */
  def asScala(m: ju.Map[K, V]): mutable.Map[K, V]

  /** Converts a Java `ConcurrentMap` to a Scala mutable `ConcurrentMap`. */
  def asScala(m: juc.ConcurrentMap[K, V]): concurrent.Map[K, V]

  /** Converts a Java `Dictionary` to a Scala mutable `Map`. */
  def asScala(d: ju.Dictionary[K, V]): mutable.Map[K, V]

  /** Converts a Java `Properties` to a Scala mutable `Map[String, String]`. */
  def asScala(p: ju.Properties): mutable.Map[String, String]

}
