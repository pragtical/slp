import scala.collection.JavaConverters

/** Members of `scala.collection.JavaConverters` from the Scala standard library. */
class JavaConverters {

  /** Adds an `asJava` method that implicitly converts a Scala `Iterator` to a Java `Iterator`. */
  def asJavaIteratorConverter(i : Iterator[A]): AsJava[ju.Iterator[A]]

  /** Adds an `asJavaEnumeration` method that implicitly converts a Scala `Iterator` to a Java `Enumeration`. */
  def asJavaEnumerationConverter(i : Iterator[A]): AsJavaEnumeration[A]

  /** Adds an `asJava` method that implicitly converts a Scala `Iterable` to a Java `Iterable`. */
  def asJavaIterableConverter(i : Iterable[A]): AsJava[jl.Iterable[A]]

  /** Adds an `asJavaCollection` method that implicitly converts a Scala `Iterable` to an immutable Java `Collection`. */
  def asJavaCollectionConverter(i : Iterable[A]): AsJavaCollection[A]

  /** Adds an `asJava` method that implicitly converts a Scala mutable `Buffer` to a Java `List`. */
  def bufferAsJavaListConverter(b : mutable.Buffer[A]): AsJava[ju.List[A]]

  /** Adds an `asJava` method that implicitly converts a Scala mutable `Seq` to a Java `List`. */
  def mutableSeqAsJavaListConverter(b : mutable.Seq[A]): AsJava[ju.List[A]]

  /** Adds an `asJava` method that implicitly converts a Scala `Seq` to a Java `List`. */
  def seqAsJavaListConverter(b : Seq[A]): AsJava[ju.List[A]]

  /** Adds an `asJava` method that implicitly converts a Scala mutable `Set` to a Java `Set`. */
  def mutableSetAsJavaSetConverter(s : mutable.Set[A]): AsJava[ju.Set[A]]

  /** Adds an `asJava` method that implicitly converts a Scala `Set` to a Java `Set`. */
  def setAsJavaSetConverter(s : Set[A]): AsJava[ju.Set[A]]

  /** Adds an `asJava` method that implicitly converts a Scala mutable `Map` to a Java `Map`. */
  def mutableMapAsJavaMapConverter(m : mutable.Map[K, V]): AsJava[ju.Map[K, V]]

  /** Adds an `asJavaDictionary` method that implicitly converts a Scala mutable `Map` to a Java `Dictionary`. */
  def asJavaDictionaryConverter(m : mutable.Map[K, V]): AsJavaDictionary[K, V]

  /** Adds an `asJava` method that implicitly converts a Scala `Map` to a Java `Map`. */
  def mapAsJavaMapConverter(m : Map[K, V]): AsJava[ju.Map[K, V]]

  /** Adds an `asJava` method that implicitly converts a Scala mutable `concurrent.Map` to a Java `ConcurrentMap`. */
  def mapAsJavaConcurrentMapConverter(m: concurrent.Map[K, V]): AsJava[juc.ConcurrentMap[K, V]]

  /** Adds an `asScala` method that implicitly converts a Java `Iterator` to a Scala `Iterator`. */
  def asScalaIteratorConverter(i : ju.Iterator[A]): AsScala[Iterator[A]]

  /** Adds an `asScala` method that implicitly converts a Java `Enumeration` to a Scala `Iterator`. */
  def enumerationAsScalaIteratorConverter(i : ju.Enumeration[A]): AsScala[Iterator[A]]

  /** Adds an `asScala` method that implicitly converts a Java `Iterable` to a Scala `Iterable`. */
  def iterableAsScalaIterableConverter(i : jl.Iterable[A]): AsScala[Iterable[A]]

  /** Adds an `asScala` method that implicitly converts a Java `Collection` to an Scala `Iterable`. */
  def collectionAsScalaIterableConverter(i : ju.Collection[A]): AsScala[Iterable[A]]

  /** Adds an `asScala` method that implicitly converts a Java `List` to a Scala mutable `Buffer`. */
  def asScalaBufferConverter(l : ju.List[A]): AsScala[mutable.Buffer[A]]

  /** Adds an `asScala` method that implicitly converts a Java `Set` to a Scala mutable `Set`. */
  def asScalaSetConverter(s : ju.Set[A]): AsScala[mutable.Set[A]]

  /** Adds an `asScala` method that implicitly converts a Java `Map` to a Scala mutable `Map`. */
  def mapAsScalaMapConverter(m : ju.Map[K, V]): AsScala[mutable.Map[K, V]]

  /** Adds an `asScala` method that implicitly converts a Java `ConcurrentMap` to a Scala mutable `concurrent.Map`. */
  def mapAsScalaConcurrentMapConverter(m: juc.ConcurrentMap[K, V]): AsScala[concurrent.Map[K, V]]

  /** Adds an `asScala` method that implicitly converts a Java `Dictionary` to a Scala mutable `Map`. */
  def dictionaryAsScalaMapConverter(p: ju.Dictionary[K, V]): AsScala[mutable.Map[K, V]]

  /** Adds an `asScala` method that implicitly converts a Java `Properties` to a Scala mutable `Map[String, String]`. */
  def propertiesAsScalaMapConverter(p: ju.Properties): AsScala[mutable.Map[String, String]]

  /** Converts a Scala collection to the corresponding Java collection */
  def asJava(): A

  /** Converts a Java collection to the corresponding Scala collection */
  def asScala(): A

  /** Converts a Scala `Iterable` to a Java `Collection` */
  def asJavaCollection(): ju.Collection[A]

  /** Converts a Scala `Iterator` to a Java `Enumeration` */
  def asJavaEnumeration(): ju.Enumeration[A]

  /** Converts a Scala `Map` to a Java `Dictionary` */
  def asJavaDictionary(): ju.Dictionary[K, V]

}
