package kotlin.collections

/** Provides a skeletal implementation of the read-only Set interface. */
class AbstractSet<out E> : AbstractCollection<E> , Set<E> {
}

/** the type of elements contained in the set. The set is covariant in its element type. */
class AbstractSet() {
}

/** Compares this set with other set instance with the unordered structural equality. */
fun AbstractSet.equals(other: Any?): Boolean

/** Returns the hash code value for this set. */
fun AbstractSet.hashCode(): Int
