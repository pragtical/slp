import scala.collection.StrictOptimizedIterableOps

/** Members of `scala.collection.StrictOptimizedIterableOps` from the Scala standard library. */
class StrictOptimizedIterableOps {

  /** A collection containing the last `n` elements of this collection. `willForceEvaluation` */
  def takeRight(n: Int): C

  /** The rest of the collection without its `n` last elements. For linear, immutable collections this should avoid making a copy. `willForceEvaluation` */
  def dropRight(n: Int): C

}
