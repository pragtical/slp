import scala.collection.mutable.LongMap

/** Members of `scala.collection.mutable.LongMap` from the Scala standard library. */
class LongMap {

  /** Retrieves the value associated with a key, or the default for that type if none exists (null for AnyRef, 0 for floats and integers). */
  def getOrNull(key: Long): V

  /** Retrieves the value associated with a key. If the key does not exist in the map, the `defaultEntry` for that key will be returned instead. */
  def apply(key: Long): V

  /** Repacks the contents of this `LongMap` for maximum efficiency of lookup. */
  def repack(): Unit

  /** Updates the map to include a new key-value pair. */
  def update(key: Long, value: V): Unit

  /** Adds a new key/value pair to this map and returns the map. */
  def addOne(key: Long, value: V): this.type

  /** Applies a function to all keys of this map. */
  def foreachKey(f: Long => A): Unit

  /** Applies a function to all values of this map. */
  def foreachValue(f: V => A): Unit

  /** Creates a new `LongMap` with different values. Unlike `mapValues`, this method generates a new collection immediately. */
  def mapValuesNow(f: V => V1): LongMap[V1]

  /** Applies a transformation function to all values stored in this map. Note: the default, if any, is not transformed. */
  def transformValuesInPlace(f: V => V): this.type

  /** An overload of `map` which produces a `LongMap`. */
  def map(f: ((Long, V)) => (Long, V2)): LongMap[V2]

  /** An overload of `flatMap` which produces a `LongMap`. */
  def flatMap(f: ((Long, V)) => IterableOnce[(Long, V2)]): LongMap[V2]

  /** An overload of `collect` which produces a `LongMap`. */
  def collect(pf: PartialFunction[(Long, V), (Long, V2)]): LongMap[V2]

  /** Creates a new `LongMap` with zero or more key/value pairs. */
  def apply(elems: (Long, V)*): LongMap[V]

  /** Creates a new empty `LongMap`. */
  def empty(): LongMap[V]

  /** Creates a new empty `LongMap` with the supplied default */
  def withDefault(default: Long => V): LongMap[V]

  /** Creates a new `LongMap` from an existing source collection. A source collection which is already a `LongMap` gets cloned. */
  def from(source: IterableOnce[(Long, V)]): LongMap[V]

  /** Creates a new `LongMap` from arrays of keys and values. Equivalent to but more efficient than `LongMap((keys zip values): _*)`. */
  def fromZip(keys: Array[Long], values: Array[V]): LongMap[V]

  /** Creates a new `LongMap` from keys and values. Equivalent to but more efficient than `LongMap((keys zip values): _*)`. */
  def fromZip(keys: scala.collection.Iterable[Long], values: scala.collection.Iterable[V]): LongMap[V]

}
