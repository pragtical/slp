/**
 * Store values by key. Check membership first when an absent key needs different handling
 * from a stored empty value.
 */
class Map {
  /**
   * Return the number of elements. The final valid zero-based index of a nonempty sequence
   * is one less than its length.
   */
  val size: Int
  /**
   * Enumerate dictionary keys or values. Iterate over entries when both halves of each pair
   * are needed.
   */
  val keys: Set<K>
  /**
   * Enumerate dictionary keys or values. Iterate over entries when both halves of each pair
   * are needed.
   */
  val values: Collection<V>
  /**
   * Retrieve a value by key. Supply a fallback when missing keys are expected.
   */
  fun get(key: K): V?
  /**
   * Check membership without inserting a missing entry.
   */
  fun containsKey(key: K): Boolean
}
