import scala.collection.BuildFrom

/** Members of `scala.collection.BuildFrom` from the Scala standard library. */
class BuildFrom {

  /** Gets a Builder for the collection. For non-strict collection types this will use an intermediate buffer. Building collections with `fromSpecific` is preferred because it can be lazy for lazy collections. */
  def newBuilder(from: From): Builder[A, C]

  /** Partially apply a BuildFrom to a Factory */
  def toFactory(from: From): Factory[A, C]

  /** Builds the source collection type from a `MapOps`. */
  def buildFromMapOps(): BuildFrom[CC[K0, V0] with Map[K0, V0], (K, V), CC[K, V] with Map[K, V]]

  /** Builds the source collection type from a `SortedMapOps`. */
  def buildFromSortedMapOps(): BuildFrom[CC[K0, V0] with SortedMap[K0, V0], (K, V), CC[K, V] with SortedMap[K, V]]

  /** Builds the source collection type from an `IterableOps`. */
  def buildFromIterableOps(): BuildFrom[CC[A0], A, CC[A]]

}
