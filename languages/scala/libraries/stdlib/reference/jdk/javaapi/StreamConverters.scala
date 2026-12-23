import scala.jdk.javaapi.StreamConverters

/** Members of `scala.jdk.javaapi.StreamConverters` from the Scala standard library. */
class StreamConverters {

  /** Create a sequential `java.util.stream.Stream Java Stream` for a Scala collection. */
  def asJavaSeqStream(cc: IterableOnce[A]): Stream[A]

  /** Create a sequential `java.util.stream.IntStream Java IntStream` for a Scala collection. */
  def asJavaSeqIntStream(cc: IterableOnce[jl.Integer]): IntStream

  /** Create a sequential `java.util.stream.IntStream Java IntStream` for a Scala collection. */
  def asJavaSeqIntStreamFromByte(cc: IterableOnce[jl.Byte]): IntStream

  /** Create a sequential `java.util.stream.IntStream Java IntStream` for a Scala collection. */
  def asJavaSeqIntStreamFromShort(cc: IterableOnce[jl.Short]): IntStream

  /** Create a sequential `java.util.stream.IntStream Java IntStream` for a Scala collection. */
  def asJavaSeqIntStreamFromChar(cc: IterableOnce[jl.Character]): IntStream

  /** Create a sequential `java.util.stream.DoubleStream Java DoubleStream` for a Scala collection. */
  def asJavaSeqDoubleStream(cc: IterableOnce[jl.Double]): DoubleStream

  /** Create a sequential `java.util.stream.DoubleStream Java DoubleStream` for a Scala collection. */
  def asJavaSeqDoubleStreamFromFloat(cc: IterableOnce[jl.Float]): DoubleStream

  /** Create a sequential `java.util.stream.LongStream Java LongStream` for a Scala collection. */
  def asJavaSeqLongStream(cc: IterableOnce[jl.Long]): LongStream

  /** Create a sequential `java.util.stream.Stream Java Stream` for the keys of a Scala Map. */
  def asJavaSeqKeyStream(m: collection.Map[K, V]): Stream[K]

  /** Create a sequential `java.util.stream.IntStream Java IntStream` for the keys of a Scala Map. */
  def asJavaSeqKeyIntStream(m: collection.Map[jl.Integer, V]): IntStream

  /** Create a sequential `java.util.stream.IntStream Java IntStream` for the keys of a Scala Map. */
  def asJavaSeqKeyIntStreamFromByte(m: collection.Map[jl.Byte, V]): IntStream

  /** Create a sequential `java.util.stream.IntStream Java IntStream` for the keys of a Scala Map. */
  def asJavaSeqKeyIntStreamFromShort(m: collection.Map[jl.Short, V]): IntStream

  /** Create a sequential `java.util.stream.IntStream Java IntStream` for the keys of a Scala Map. */
  def asJavaSeqKeyIntStreamFromChar(m: collection.Map[jl.Character, V]): IntStream

  /** Create a sequential `java.util.stream.DoubleStream Java DoubleStream` for the keys of a Scala Map. */
  def asJavaSeqKeyDoubleStream(m: collection.Map[jl.Double, V]): DoubleStream

  /** Create a sequential `java.util.stream.DoubleStream Java DoubleStream` for the keys of a Scala Map. */
  def asJavaSeqKeyDoubleStreamFromFloat(m: collection.Map[jl.Float, V]): DoubleStream

  /** Create a sequential `java.util.stream.LongStream Java LongStream` for the keys of a Scala Map. */
  def asJavaSeqKeyLongStream(m: collection.Map[jl.Long, V]): LongStream

  /** Create a sequential `java.util.stream.Stream Java Stream` for the values of a Scala Map. */
  def asJavaSeqValueStream(m: collection.Map[K, V]): Stream[V]

  /** Create a sequential `java.util.stream.IntStream Java IntStream` for the values of a */
  def asJavaSeqValueIntStream(m: collection.Map[K, jl.Integer]): IntStream

  /** Create a sequential `java.util.stream.IntStream Java IntStream` for the values of a */
  def asJavaSeqValueIntStreamFromByte(m: collection.Map[K, jl.Byte]): IntStream

  /** Create a sequential `java.util.stream.IntStream Java IntStream` for the values of a */
  def asJavaSeqValueIntStreamFromShort(m: collection.Map[K, jl.Short]): IntStream

  /** Create a sequential `java.util.stream.IntStream Java IntStream` for the values of a */
  def asJavaSeqValueIntStreamFromChar(m: collection.Map[K, jl.Character]): IntStream

  /** Create a sequential `java.util.stream.DoubleStream Java DoubleStream` for the values of a */
  def asJavaSeqValueDoubleStream(m: collection.Map[K, jl.Double]): DoubleStream

  /** Create a sequential `java.util.stream.DoubleStream Java DoubleStream` for the values of a */
  def asJavaSeqValueDoubleStreamFromFloat(m: collection.Map[K, jl.Float]): DoubleStream

  /** Create a sequential `java.util.stream.LongStream Java LongStream` for the values of a */
  def asJavaSeqValueLongStream(m: collection.Map[K, jl.Long]): LongStream

  /** Create a parallel `java.util.stream.Stream Java Stream` for a Scala collection. */
  def asJavaParStream(cc: IterableOnce[A]): Stream[A]

  /** Create a parallel `java.util.stream.IntStream Java IntStream` for a Scala collection. */
  def asJavaParIntStream(cc: IterableOnce[jl.Integer]): IntStream

  /** Create a parallel `java.util.stream.IntStream Java IntStream` for a Scala collection. */
  def asJavaParIntStreamFromByte(cc: IterableOnce[jl.Byte]): IntStream

  /** Create a parallel `java.util.stream.IntStream Java IntStream` for a Scala collection. */
  def asJavaParIntStreamFromShort(cc: IterableOnce[jl.Short]): IntStream

  /** Create a parallel `java.util.stream.IntStream Java IntStream` for a Scala collection. */
  def asJavaParIntStreamFromChar(cc: IterableOnce[jl.Character]): IntStream

  /** Create a parallel `java.util.stream.DoubleStream Java DoubleStream` for a Scala collection. */
  def asJavaParDoubleStream(cc: IterableOnce[jl.Double]): DoubleStream

  /** Create a parallel `java.util.stream.DoubleStream Java DoubleStream` for a Scala collection. */
  def asJavaParDoubleStreamFromFloat(cc: IterableOnce[jl.Float]): DoubleStream

  /** Create a parallel `java.util.stream.LongStream Java LongStream` for a Scala collection. */
  def asJavaParLongStream(cc: IterableOnce[jl.Long]): LongStream

  /** Create a parallel `java.util.stream.Stream Java Stream` for the keys of a Scala Map. */
  def asJavaParKeyStream(m: collection.Map[K, V]): Stream[K]

  /** Create a parallel `java.util.stream.IntStream Java IntStream` for the keys of a Scala Map. */
  def asJavaParKeyIntStream(m: collection.Map[jl.Integer, V]): IntStream

  /** Create a parallel `java.util.stream.IntStream Java IntStream` for the keys of a Scala Map. */
  def asJavaParKeyIntStreamFromByte(m: collection.Map[jl.Byte, V]): IntStream

  /** Create a parallel `java.util.stream.IntStream Java IntStream` for the keys of a Scala Map. */
  def asJavaParKeyIntStreamFromShort(m: collection.Map[jl.Short, V]): IntStream

  /** Create a parallel `java.util.stream.IntStream Java IntStream` for the keys of a Scala Map. */
  def asJavaParKeyIntStreamFromChar(m: collection.Map[jl.Character, V]): IntStream

  /** Create a parallel `java.util.stream.DoubleStream Java DoubleStream` for the keys of a Scala Map. */
  def asJavaParKeyDoubleStream(m: collection.Map[jl.Double, V]): DoubleStream

  /** Create a parallel `java.util.stream.DoubleStream Java DoubleStream` for the keys of a Scala Map. */
  def asJavaParKeyDoubleStreamFromFloat(m: collection.Map[jl.Float, V]): DoubleStream

  /** Create a parallel `java.util.stream.LongStream Java LongStream` for the keys of a Scala Map. */
  def asJavaParKeyLongStream(m: collection.Map[jl.Long, V]): LongStream

  /** Create a parallel `java.util.stream.Stream Java Stream` for the values of a Scala Map. */
  def asJavaParValueStream(m: collection.Map[K, V]): Stream[V]

  /** Create a parallel `java.util.stream.IntStream Java IntStream` for the values of a Scala Map. */
  def asJavaParValueIntStream(m: collection.Map[K, jl.Integer]): IntStream

  /** Create a parallel `java.util.stream.IntStream Java IntStream` for the values of a Scala Map. */
  def asJavaParValueIntStreamFromByte(m: collection.Map[K, jl.Byte]): IntStream

  /** Create a parallel `java.util.stream.IntStream Java IntStream` for the values of a Scala Map. */
  def asJavaParValueIntStreamFromShort(m: collection.Map[K, jl.Short]): IntStream

  /** Create a parallel `java.util.stream.IntStream Java IntStream` for the values of a Scala Map. */
  def asJavaParValueIntStreamFromChar(m: collection.Map[K, jl.Character]): IntStream

  /** Create a parallel `java.util.stream.DoubleStream Java DoubleStream` for the values of a Scala Map. */
  def asJavaParValueDoubleStream(m: collection.Map[K, jl.Double]): DoubleStream

  /** Create a parallel `java.util.stream.DoubleStream Java DoubleStream` for the values of a Scala Map. */
  def asJavaParValueDoubleStreamFromFloat(m: collection.Map[K, jl.Float]): DoubleStream

  /** Create a parallel `java.util.stream.LongStream Java LongStream` for the values of a Scala Map. */
  def asJavaParValueLongStream(m: collection.Map[K, jl.Long]): LongStream

}
