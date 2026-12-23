/**
 * Ordered list that supports insertion, removal and replacement. Create one with
 * `mutableListOf()`.
 */
class MutableList : List {
  /**
   * Add one value to the collection. Use the bulk insertion operation for a sequence.
   */
  fun add(element: T): Boolean
  /**
   * Remove by position. Elements after the selected index move down by one.
   */
  fun removeAt(index: Int): T
  /**
   * Discard all elements while retaining the collection itself.
   */
  fun clear(): Unit
}
