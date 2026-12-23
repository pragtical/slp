import scala.collection.immutable.HashMap

/** Members of `scala.collection.immutable.HashMap` from the Scala standard library. */
class HashMap {

  /** Merges this HashMap with an other HashMap by combining all key-value pairs of both maps, and delegating to a merge function to resolve any key collisions between the two HashMaps. */
  def merged(that: HashMap[K, V1])(mergef: ((K, V), (K, V1)) => (K, V1)): HashMap[K, V1]

  /** Returns a MapNode with the passed key-value assignment added */
  def updated(key: K, value: V1, originalHash: Int, hash: Int, shift: Int, replaceValue: Boolean): MapNode[K, V1]

  /** Merges this node with that node, adding each resulting tuple to `builder` */
  def mergeInto(that: MapNode[K, V1], builder: HashMapBuilder[K, V1], shift: Int)(mergef: ((K, V), (K, V1)) => (K, V1)): Unit

  /** Returns the exact (equal by reference) key, and value, associated to a given key. If the key is not bound to a value, then an exception is thrown */
  def getTuple(key: K, originalHash: Int, hash: Int, shift: Int): (K, V)

  /** Adds all key-value pairs to a builder */
  def buildTo(builder: HashMapBuilder[K, V1]): Unit

  /** A variant of `updated` which performs shallow mutations on the root (`this`), and if possible, on immediately descendant child nodes (only one level beneath `this`) */
  def updateWithShallowMutations(key: K, value: V1, originalHash: Int, keyHash: Int, shift: Int, shallowlyMutableNodeMap: Int): Int

  /** Variant of `copyAndMigrateFromInlineToNode` which mutates `this` rather than returning a new node. */
  def migrateFromInlineToNodeInPlace(bitpos: Int, keyHash: Int, node: MapNode[K, V1]): this.type

  /** Returns the result of immutably removing all keys in `rootSetNode` from `rootMapNode` */
  def removeAll(rootMapNode: BitmapIndexedMapNode[K, V]): BitmapIndexedMapNode[K, V]

  /** Creates a new Builder which can be reused after calling `result()` without an intermediate call to `clear()` in order to build multiple related results. */
  def newBuilder(): ReusableBuilder[(K, V), HashMap[K, V]]

}
