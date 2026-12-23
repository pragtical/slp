import scala.collection.mutable.ArraySeq

/** Members of `scala.collection.mutable.ArraySeq` from the Scala standard library. */
class ArraySeq {

  /** The tag of the element type. This does not have to be equal to the element type of this ArraySeq. A primitive ArraySeq can be backed by an array of boxed values and a reference ArraySeq can be backed by an array of a supertype or subtype of the element type. */
  def elemTag(): ClassTag[_]

  /** Updates element at given index */
  def update(@deprecatedName("idx", "2.13.0") index: Int, elem: T): Unit

  /** The underlying array. Its element type does not have to be equal to the element type of this ArraySeq. A primitive ArraySeq can be backed by an array of boxed values and a reference ArraySeq can be backed by an array of a supertype or subtype of the element type. */
  def array(): Array[_]

  /** Clones this object, including the underlying Array. */
  def clone(): ArraySeq[T]

  /** Wraps an existing `Array` into a `ArraySeq` of the proper primitive specialization type without copying. */
  def make(x: Array[T]): ArraySeq[T]

}
