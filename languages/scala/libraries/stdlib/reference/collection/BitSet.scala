import scala.collection.BitSet

/** Members of `scala.collection.BitSet` from the Scala standard library. */
class BitSet {

  /** Creates a bit mask for this set as a new array of longs */
  def toBitMask(): Array[Long]

  /** Computes the symmetric difference of this bitset and another bitset by performing a bitwise "exclusive-or". */
  def xor(other: BitSet): C

  /** Builds a new bitset by applying a function to all elements of this bitset. */
  def map(f: Int => Int): C

}
