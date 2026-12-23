import scala.jdk.DoubleAccumulator

/** Members of `scala.jdk.DoubleAccumulator` from the Scala standard library. */
class DoubleAccumulator {

  /** Appends an element to this `DoubleAccumulator`. */
  def addOne(a: Double): this.type

  /** Result collection consisting of all elements appended so far. */
  def result(): DoubleAccumulator

  /** Removes all elements from `that` and appends them to this `DoubleAccumulator`. */
  def drain(that: DoubleAccumulator): Unit

  /** Retrieves the `ix`th element. */
  def apply(ix: Long): Double

  /** Retrieves the `ix`th element, using an `Int` index. */
  def apply(i: Int): Double

  /** Returns an `Iterator` over the contents of this `DoubleAccumulator`. The `Iterator` is not specialized. */
  def iterator(): Iterator[Double]

  /** Copies the elements in this `DoubleAccumulator` to a `List` */
  def toList(): List[Double]

  /** Copy the elements in this `DoubleAccumulator` to a specified collection. Note that the target collection is not specialized. Usage example: `acc.to(Vector)` */
  def to(factory: Factory[Double, C1]): C1

  /** A `Supplier` of `DoubleAccumulator`s, suitable for use with `java.util.stream.DoubleStream`'s `collect` method. Suitable for `Stream[Double]` also. */
  def supplier(): jf.Supplier[DoubleAccumulator]

  /** A `BiConsumer` that adds an element to an `DoubleAccumulator`, suitable for use with `java.util.stream.DoubleStream`'s `collect` method. */
  def adder(): jf.ObjDoubleConsumer[DoubleAccumulator]

  /** A `BiConsumer` that adds a boxed `Double` to an `DoubleAccumulator`, suitable for use with `java.util.stream.Stream`'s `collect` method. */
  def boxedAdder(): jf.BiConsumer[DoubleAccumulator, Double]

  /** A `BiConsumer` that merges `DoubleAccumulator`s, suitable for use with `java.util.stream.DoubleStream`'s `collect` method. Suitable for `Stream[Double]` also. */
  def merger(): jf.BiConsumer[DoubleAccumulator, DoubleAccumulator]

}
