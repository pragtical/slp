import scala.collection.concurrent.TrieMap

/** Members of `scala.collection.concurrent.TrieMap` from the Scala standard library. */
class TrieMap {

  /** Inserts a key value pair, overwriting the old pair if the keys match. */
  def rec_insert(k: K, v: V, hc: Int, lev: Int, parent: INode[K, V], startgen: Gen, ct: TrieMap[K, V]): Boolean

  /** Inserts a new key value pair, given that a specific condition is met. */
  def rec_insertif(k: K, v: V, hc: Int, cond: AnyRef, fullEquals: Boolean, lev: Int, parent: INode[K, V], startgen: Gen, ct: TrieMap[K, V]): Option[V]

  /** Looks up the value associated with the key. */
  def rec_lookup(k: K, hc: Int, lev: Int, parent: INode[K, V], startgen: Gen, ct: TrieMap[K, V]): AnyRef

  /** Returns a snapshot of this TrieMap. This operation is lock-free and linearizable. */
  def snapshot(): TrieMap[K, V]

  /** Returns a read-only snapshot of this TrieMap. This operation is lock-free and linearizable. */
  def readOnlySnapshot(): scala.collection.Map[K, V]

  /** If the specified key is not already in the map, computes its value using the given thunk `defaultValue` and enters it into the map. */
  def getOrElseUpdate(k: K, @deprecatedName("op", since="2.13.13") defaultValue: => V): V

}
