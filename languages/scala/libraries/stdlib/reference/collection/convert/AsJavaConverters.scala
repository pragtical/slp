import scala.collection.convert.AsJavaConverters

/** Members of `scala.collection.convert.AsJavaConverters` from the Scala standard library. */
class AsJavaConverters {

  /** Converts a Scala `Iterator` to a Java `Iterator`. */
  def asJava(i: Iterator[A]): ju.Iterator[A]

  /** Converts a Scala `Iterator` to a Java `Enumeration`. */
  def asJavaEnumeration(i: Iterator[A]): ju.Enumeration[A]

  /** Converts a Scala `Iterable` to a Java `Iterable`. */
  def asJava(i: Iterable[A]): jl.Iterable[A]

  /** Converts a Scala `Iterable` to an immutable Java `Collection`. */
  def asJavaCollection(i: Iterable[A]): ju.Collection[A]

  /** Converts a Scala mutable `Buffer` to a Java List. */
  def asJava(b: mutable.Buffer[A]): ju.List[A]

  /** Converts a Scala mutable `Seq` to a Java `List`. */
  def asJava(s: mutable.Seq[A]): ju.List[A]

  /** Converts a Scala `Seq` to a Java `List`. */
  def asJava(s: Seq[A]): ju.List[A]

  /** Converts a Scala mutable `Set` to a Java `Set`. */
  def asJava(s: mutable.Set[A]): ju.Set[A]

  /** Converts a Scala `Set` to a Java `Set`. */
  def asJava(s: Set[A]): ju.Set[A]

  /** Converts a Scala mutable `Map` to a Java `Map`. */
  def asJava(m: mutable.Map[K, V]): ju.Map[K, V]

  /** Converts a Scala mutable `Map` to a Java `Dictionary`. */
  def asJavaDictionary(m: mutable.Map[K, V]): ju.Dictionary[K, V]

  /** Converts a Scala `Map` to a Java `Map`. */
  def asJava(m: Map[K, V]): ju.Map[K, V]

  /** Converts a Scala mutable `concurrent.Map` to a Java `ConcurrentMap`. */
  def asJava(m: concurrent.Map[K, V]): juc.ConcurrentMap[K, V]

}
