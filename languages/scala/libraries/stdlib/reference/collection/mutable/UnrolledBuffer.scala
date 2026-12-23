import scala.collection.mutable.UnrolledBuffer

/** Members of `scala.collection.mutable.UnrolledBuffer` from the Scala standard library. */
class UnrolledBuffer {

  /** Specifies how the array lengths should vary. // * // * By default, `UnrolledBuffer` uses arrays of a fixed size. A length // * policy can be given that changes this scheme to, for instance, an // * exponential growth. // * // * @param nextLength computes the length of the next array from the length of the latest one // */
  def setLengthPolicy(nextLength: Int => Int): Unit

  /** Replaces the contents of this UnrolledBuffer with the mapped result. */
  def mapInPlace(f: T => T): this.type

}
