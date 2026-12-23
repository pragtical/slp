import scala.collection.mutable.MultiMap

/** Members of `scala.collection.mutable.MultiMap` from the Scala standard library. */
class MultiMap {

  /** Assigns the specified `value` to a specified `key`. If the key already has a binding to equal to `value`, nothing is changed; otherwise a new binding is added for that `key`. */
  def addBinding(key: K, value: V): this.type

  /** Removes the binding of `value` to `key` if it exists, otherwise this operation doesn't have any effect. */
  def removeBinding(key: K, value: V): this.type

  /** Checks if there exists a binding to `key` such that it satisfies the predicate `p`. */
  def entryExists(key: K, p: V => Boolean): Boolean

}
