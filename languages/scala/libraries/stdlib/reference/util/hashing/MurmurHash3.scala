import scala.util.hashing.MurmurHash3

/** Members of `scala.util.hashing.MurmurHash3` from the Scala standard library. */
class MurmurHash3 {

  /** Mixes in a block of data into an intermediate hash value. */
  def mix(hash: Int, data: Int): Int

  /** May optionally be used as the last mixing step. Is a little bit faster than `mix`, as it does no further mixing of the resulting hash. For the last element this is not necessary as the hash is thoroughly mixed during finalization anyway. */
  def mixLast(hash: Int, data: Int): Int

  /** Finalizes a hash to incorporate the length and make sure all bits avalanche. */
  def finalizeHash(hash: Int, length: Int): Int

  /** See the `MurmurHash3.caseClassHash(x:Product,caseClassName:String)` overload */
  def caseClassHash(x: Product, seed: Int, caseClassName: String): Int

  /** Computes the hash of a string */
  def stringHash(str: String, seed: Int): Int

  /** Computes a hash that is symmetric in its arguments - that is a hash where the order of appearance of elements does not matter. This is useful for hashing sets, for example. */
  def unorderedHash(xs: IterableOnce[Any], seed: Int): Int

  /** Computes a hash that depends on the order of its arguments. Potential range hashes are recognized to produce a hash that is compatible with `rangeHash`. */
  def orderedHash(xs: IterableOnce[Any], seed: Int): Int

  /** Computes the hash of an array. Potential range hashes are recognized to produce a hash that is compatible with `rangeHash`. */
  def arrayHash(a: Array[T], seed: Int): Int

  /** Computes the hash of a `Range` with at least 2 elements. Ranges with fewer elements need to use `seqHash` instead. The `last` parameter must be the actual last element produced by a `Range`, not the nominal `end`. */
  def rangeHash(start: Int, step: Int, last: Int, seed: Int): Int

  /** Computes the hash of a `Byte` array. Faster than `arrayHash`, because it hashes 4 bytes at once. Note that the result is not compatible with `arrayHash`! */
  def bytesHash(data: Array[Byte], seed: Int): Int

  /** Computes the hash of an `IndexedSeq`. Potential range hashes are recognized to produce a hash that is compatible with `rangeHash`. */
  def indexedSeqHash(a: scala.collection.IndexedSeq[Any], seed: Int): Int

  /** Computes the hash of a `List`. Potential range hashes are recognized to produce a hash that is compatible with `rangeHash`. */
  def listHash(xs: scala.collection.immutable.List[_], seed: Int): Int

  /** Computes the `hashCode` of a case class instance. This method returns the same value as `x.hashCode` if `x` is an instance of a case class with the default, synthetic `hashCode`. */
  def caseClassHash(x: Product, caseClassName: String = null): Int

  /** To offer some potential for optimization. */
  def seqHash(xs: scala.collection.Seq[_]): Int

  /** All this trouble and foreach still appears faster. // * Leaving in place in case someone would like to investigate further. // */
  def linearSeqHash(xs: scala.collection.LinearSeq[_], seed: Int): Int

}
