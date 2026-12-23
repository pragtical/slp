import scala.jdk.AnyAccumulator

/** Members of `scala.jdk.AnyAccumulator` from the Scala standard library. */
class AnyAccumulator {

  /** Appends an element to this `AnyAccumulator`. */
  def addOne(a: A): this.type

  /** Result collection consisting of all elements appended so far. */
  def result(): AnyAccumulator[A]

  /** Removes all elements from `that` and appends them to this `AnyAccumulator`. */
  def drain(that: AnyAccumulator[A1]): Unit

  /** Retrieves the `ix`th element. */
  def apply(ix: Long): A

  /** Retrieves the `ix`th element, using an `Int` index. */
  def apply(i: Int): A

  /** Returns an `Iterator` over the contents of this `AnyAccumulator`. */
  def iterator(): Iterator[A]

  /** Copy the elements in this `AnyAccumulator` into an `Array` */
  def toArray(): Array[B]

  /** Copies the elements in this `AnyAccumulator` to a `List` */
  def toList(): List[A]

  /** Copy the elements in this `AnyAccumulator` to a specified collection. Example use: `acc.to(Vector)`. */
  def to(factory: Factory[A, C1]): C1

  /** A `Supplier` of `AnyAccumulator`s, suitable for use with `java.util.stream.Stream`'s `collect` method. */
  def supplier(): jf.Supplier[AnyAccumulator[A]]

  /** A `BiConsumer` that adds an element to an `AnyAccumulator`, suitable for use with `java.util.stream.Stream`'s `collect` method. */
  def adder(): jf.BiConsumer[AnyAccumulator[A], A]

  /** A `BiConsumer` that adds an `Int` to an `AnyAccumulator`, suitable for use with `java.util.stream.Stream`'s `collect` method. */
  def unboxedIntAdder(): jf.ObjIntConsumer[AnyAccumulator[Int]]

  /** A `BiConsumer` that adds a `Long` to an `AnyAccumulator`, suitable for use with `java.util.stream.Stream`'s `collect` method. */
  def unboxedLongAdder(): jf.ObjLongConsumer[AnyAccumulator[Long]]

  /** A `BiConsumer` that adds a `Double` to an `AnyAccumulator`, suitable for use with `java.util.stream.Stream`'s `collect` method. */
  def unboxedDoubleAdder(): jf.ObjDoubleConsumer[AnyAccumulator[Double]]

  /** A `BiConsumer` that merges `AnyAccumulator`s, suitable for use with `java.util.stream.Stream`'s `collect` method. */
  def merger(): jf.BiConsumer[AnyAccumulator[A], AnyAccumulator[A]]

}
