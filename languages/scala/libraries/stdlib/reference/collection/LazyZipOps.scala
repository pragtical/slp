import scala.collection.LazyZipOps

/** Members of `scala.collection.LazyZipOps` from the Scala standard library. */
class LazyZipOps {

  /** Zips `that` iterable collection with an existing `LazyZip2`. The elements in each collection are not consumed until a strict operation is invoked on the returned `LazyZip3` decorator. */
  def lazyZip(that: Iterable[B]): LazyZip3[El1, El2, B, C1]

  /** Zips `that` iterable collection with an existing `LazyZip3`. The elements in each collection are not consumed until a strict operation is invoked on the returned `LazyZip4` decorator. */
  def lazyZip(that: Iterable[B]): LazyZip4[El1, El2, El3, B, C1]

}
