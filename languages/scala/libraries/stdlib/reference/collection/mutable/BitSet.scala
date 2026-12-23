import scala.collection.mutable.BitSet

/** Members of `scala.collection.mutable.BitSet` from the Scala standard library. */
class BitSet {

  /** A bitset containing all the bits in an array */
  def fromBitMask(elems: Array[Long]): BitSet

  /** A bitset containing all the bits in an array, wrapping the existing array without copying. */
  def fromBitMaskNoCopy(elems: Array[Long]): BitSet

}
