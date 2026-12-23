import scala.jdk.LongAccumulator

/** Members of `scala.jdk.LongAccumulator` from the Scala standard library. */
class LongAccumulator {

  /** Appends an element to this `LongAccumulator`. */
  def addOne(a: Long): this.type

  /** Result collection consisting of all elements appended so far. */
  def result(): LongAccumulator

  /** Removes all elements from `that` and appends them to this `LongAccumulator`. */
  def drain(that: LongAccumulator): Unit

  /** Retrieves the `ix`th element. */
  def apply(ix: Long): Long

  /** Retrieves the `ix`th element, using an `Int` index. */
  def apply(i: Int): Long

  /** Returns an `Iterator` over the contents of this `LongAccumulator`. The `Iterator` is not specialized. */
  def iterator(): Iterator[Long]

  /** Copies the elements in this `LongAccumulator` to a `List` */
  def toList(): List[Long]

  /** Copy the elements in this `LongAccumulator` to a specified collection. Note that the target collection is not specialized. Usage example: `acc.to(Vector)` */
  def to(factory: Factory[Long, C1]): C1

  /** A `Supplier` of `LongAccumulator`s, suitable for use with `java.util.stream.LongStream`'s `collect` method. Suitable for `Stream[Long]` also. */
  def supplier(): jf.Supplier[LongAccumulator]

  /** A `BiConsumer` that adds an element to an `LongAccumulator`, suitable for use with `java.util.stream.LongStream`'s `collect` method. */
  def adder(): jf.ObjLongConsumer[LongAccumulator]

  /** A `BiConsumer` that adds a boxed `Long` to an `LongAccumulator`, suitable for use with `java.util.stream.Stream`'s `collect` method. */
  def boxedAdder(): jf.BiConsumer[LongAccumulator, Long]

  /** A `BiConsumer` that merges `LongAccumulator`s, suitable for use with `java.util.stream.LongStream`'s `collect` method. Suitable for `Stream[Long]` also. */
  def merger(): jf.BiConsumer[LongAccumulator, LongAccumulator]

}
