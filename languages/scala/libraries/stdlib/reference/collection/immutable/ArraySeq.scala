import scala.collection.immutable.ArraySeq

/** Members of `scala.collection.immutable.ArraySeq` from the Scala standard library. */
class ArraySeq {

  /** The wrapped mutable `Array` that backs this `ArraySeq`. Any changes to this array will break the expected immutability. Its element type does not have to be equal to the element type of this ArraySeq. A primitive ArraySeq can be backed by an array of boxed values and a reference ArraySeq can be backed by an array of a supertype or subtype of the element type. */
  def unsafeArray(): Array[_]

  /** Wraps an existing `Array` into an `ArraySeq` of the proper primitive specialization type without copying. Any changes to wrapped array will break the expected immutability. */
  def unsafeWrapArray(x: Array[T]): ArraySeq[T]

}
