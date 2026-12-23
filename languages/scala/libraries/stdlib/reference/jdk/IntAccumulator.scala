import scala.jdk.IntAccumulator

/** Members of `scala.jdk.IntAccumulator` from the Scala standard library. */
class IntAccumulator {

  /** Appends an element to this `IntAccumulator`. */
  def addOne(a: Int): this.type

  /** Result collection consisting of all elements appended so far. */
  def result(): IntAccumulator

  /** Removes all elements from `that` and appends them to this `IntAccumulator`. */
  def drain(that: IntAccumulator): Unit

  /** Retrieves the `ix`th element. */
  def apply(ix: Long): Int

  /** Retrieves the `ix`th element, using an `Int` index. */
  def apply(i: Int): Int

  /** Returns an `Iterator` over the contents of this `IntAccumulator`. The `Iterator` is not specialized. */
  def iterator(): Iterator[Int]

  /** Copies the elements in this `IntAccumulator` to a `List` */
  def toList(): List[Int]

  /** Copy the elements in this `IntAccumulator` to a specified collection. Note that the target collection is not specialized. Usage example: `acc.to(Vector)` */
  def to(factory: Factory[Int, C1]): C1

  /** A `Supplier` of `IntAccumulator`s, suitable for use with `java.util.stream.IntStream`'s `collect` method. Suitable for `Stream[Int]` also. */
  def supplier(): jf.Supplier[IntAccumulator]

  /** A `BiConsumer` that adds an element to an `IntAccumulator`, suitable for use with `java.util.stream.IntStream`'s `collect` method. */
  def adder(): jf.ObjIntConsumer[IntAccumulator]

  /** A `BiConsumer` that adds a boxed `Int` to an `IntAccumulator`, suitable for use with `java.util.stream.Stream`'s `collect` method. */
  def boxedAdder(): jf.BiConsumer[IntAccumulator, Int]

  /** A `BiConsumer` that merges `IntAccumulator`s, suitable for use with `java.util.stream.IntStream`'s `collect` method. Suitable for `Stream[Int]` also. */
  def merger(): jf.BiConsumer[IntAccumulator, IntAccumulator]

}
