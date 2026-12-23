import scala.collection.immutable.HashSet

/** Members of `scala.collection.immutable.HashSet` from the Scala standard library. */
class HashSet {

  /** A variant of `updated` which performs shallow mutations on the root (`this`), and if possible, on immediately descendant child nodes (only one level beneath `this`) */
  def updateWithShallowMutations(element: A, originalHash: Int, elementHash: Int, shift: Int, shallowlyMutableNodeMap: Int): Int

  /** Variant of `removed` which will perform mutation on only the top-level node (`this`), rather than return a new node */
  def removeWithShallowMutations(element: A, originalHash: Int, elementHash: Int): this.type

  /** Variant of `copyAndMigrateFromInlineToNode` which mutates `this` rather than returning a new node. */
  def migrateFromInlineToNodeInPlace(bitpos: Int, keyHash: Int, node: SetNode[A]): this.type

  /** Variant of `copyAndMigrateFromNodeToInline` which mutates `this` rather than returning a new node. */
  def migrateFromNodeToInlineInPlace(bitpos: Int, originalHash: Int, elementHash: Int, oldNode: SetNode[A], node: SetNode[A]): Unit

  /** Removes an element from the hash collision node. */
  def removed(element: A, originalHash: Int, hash: Int, shift: Int): SetNode[A]

  /** Creates a new Builder which can be reused after calling `result()` without an intermediate call to `clear()` in order to build multiple related results. */
  def newBuilder(): ReusableBuilder[A, HashSet[A]]

}
