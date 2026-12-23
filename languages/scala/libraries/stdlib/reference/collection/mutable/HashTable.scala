import scala.collection.mutable.HashTable

/** Members of `scala.collection.mutable.HashTable` from the Scala standard library. */
class HashTable {

  /** Finds entry with given key in table, null if not found. */
  def findEntry(key: A): Entry

  /** Finds entry with given key in table, or adds new one if not found. May be somewhat faster then `findEntry`/`addEntry` pair as it computes entry's hash index only once. Returns entry found in table or null. New entries are created by calling `createNewEntry` method. */
  def findOrAddEntry(key: A, value: B): Entry

  /** Creates new entry to be immediately inserted into the hashtable. This method is guaranteed to be called only once and in case that the entry will be added. In other words, an implementation may be side-effecting. */
  def createNewEntry(key: A, value: B): Entry

  /** Removes entry from table if present. */
  def removeEntry(key: A): Entry

  /** An iterator returning all entries. */
  def entriesIterator(): Iterator[Entry]

  /** Avoid iterator for a 2x faster traversal. */
  def foreachEntry(f: Entry => U): Unit

  /** Removes all entries from table */
  def clearTable(): Unit

}
