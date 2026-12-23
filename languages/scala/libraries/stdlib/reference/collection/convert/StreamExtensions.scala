import scala.collection.convert.StreamExtensions

/** Members of `scala.collection.convert.StreamExtensions` from the Scala standard library. */
class StreamExtensions {

  /** Creates a sequential `java.util.stream.Stream Java Stream` for this collection. If the collection contains primitive values, a corresponding specialized Stream is returned (e.g., `java.util.stream.IntStream `IntStream``). */
  def asJavaSeqStream(implicit s: StreamShape[A, S, St], st: StepperShape[A, St]): S

  /** Creates a sequential `java.util.stream.Stream Java Stream` for the keys of this map. If the keys are primitive values, a corresponding specialized Stream is returned (e.g., `java.util.stream.IntStream `IntStream``). */
  def asJavaSeqKeyStream(implicit s: StreamShape[K, S, St], st: StepperShape[K, St]): S

  /** Creates a sequential `java.util.stream.Stream Java Stream` for the values of this map. If the values are primitives, a corresponding specialized Stream is returned (e.g., `java.util.stream.IntStream `IntStream``). */
  def asJavaSeqValueStream(implicit s: StreamShape[V, S, St], st: StepperShape[V, St]): S

  /** Creates a sequential `java.util.stream.Stream Java Stream` for the `(key, value)` pairs of this map. */
  def asJavaSeqStream(implicit s: StreamShape[(K, V), S, St], st: StepperShape[(K, V), St]): S

  /** Creates a parallel `java.util.stream.Stream Java Stream` for this stepper. If the stepper yields primitive values, a corresponding specialized Stream is returned (e.g., `java.util.stream.IntStream `IntStream``). */
  def asJavaParStream(implicit s: StreamShape[A, S, St], st: StepperShape[A, St]): S

  /** Creates a sequential `java.util.stream.DoubleStream Java DoubleStream` for this array. */
  def asJavaSeqStream(): DoubleStream

  /** Creates a parallel `java.util.stream.DoubleStream Java DoubleStream` for this array. */
  def asJavaParStream(): DoubleStream

  /** Creates a sequential `java.util.stream.IntStream Java IntStream` for this array. */
  def asJavaSeqStream(): IntStream

  /** Creates a parallel `java.util.stream.IntStream Java IntStream` for this array. */
  def asJavaParStream(): IntStream

  /** Creates a sequential `java.util.stream.LongStream Java LongStream` for this array. */
  def asJavaSeqStream(): LongStream

  /** Creates a parallel `java.util.stream.LongStream Java LongStream` for this array. */
  def asJavaParStream(): LongStream

  /** Creates a sequential `java.util.stream.Stream Java Stream` for this array. */
  def asJavaSeqStream(): Stream[A]

  /** Creates a parallel `java.util.stream.Stream Java Stream` for this array. */
  def asJavaParStream(): Stream[A]

  /** A sequential stream on the characters of a string. See also `asJavaSeqCodePointStream`. */
  def asJavaSeqCharStream(): IntStream

  /** A parallel stream on the characters of a string. See also `asJavaParCodePointStream`. */
  def asJavaParCharStream(): IntStream

  /** A sequential stream on the code points of a string. See also `asJavaSeqCharStream`. */
  def asJavaSeqCodePointStream(): IntStream

  /** A parallel stream on the code points of a string. See also `asJavaParCharStream`. */
  def asJavaParCodePointStream(): IntStream

  /** Copy the elements of this stream into a Scala collection. */
  def toScala(factory: collection.Factory[A, C1])(implicit info: AccumulatorFactoryInfo[A, C1]): C1

  /** Converts a generic Java Stream wrapping a primitive type to a corresponding primitive Stream. */
  def asJavaPrimitiveStream(implicit unboxer: StreamUnboxer[A, S]): S

  /** Copy the elements of this stream into a Scala collection. */
  def toScala(factory: collection.Factory[Int, C1])(implicit info: AccumulatorFactoryInfo[Int, C1]): C1

  /** Copy the elements of this stream into a Scala collection. */
  def toScala(factory: collection.Factory[Long, C1])(implicit info: AccumulatorFactoryInfo[Long, C1]): C1

  /** Copy the elements of this stream into a Scala collection. */
  def toScala(factory: collection.Factory[Double, C1])(implicit info: AccumulatorFactoryInfo[Double, C1]): C1

}
