package kotlin.properties

/** Base interface that can be used for implementing property delegates of read-only properties. */
interface ReadOnlyProperty<in T, out V> {
}

/** Returns the value of the property for the given object. */
fun ReadOnlyProperty.getValue(thisRef: T, property: KProperty<*>): V
