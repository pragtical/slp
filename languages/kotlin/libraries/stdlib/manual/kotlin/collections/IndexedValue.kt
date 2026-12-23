package kotlin.collections

/** Data class representing a value from a collection or sequence, along with its index in that collection or sequence. */
class IndexedValue<out T> {
}

/** Use `IndexedValue.index` to obtain `Int`. */
val IndexedValue.index: Int

/** Construct `IndexedValue` with `IndexedValue(index: Int, value: T)`. */
class IndexedValue(index: Int, value: T) {
}

/** Use `IndexedValue.value` to obtain `T`. */
val IndexedValue.value: T
