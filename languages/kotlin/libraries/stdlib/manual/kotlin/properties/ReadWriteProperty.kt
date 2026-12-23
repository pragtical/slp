package kotlin.properties

/** Base interface that can be used for implementing property delegates of read-write properties. */
interface ReadWriteProperty<in T, V> : ReadOnlyProperty<T, V> {
}

/** Returns the value of the property for the given object. */
fun ReadWriteProperty.getValue(thisRef: T, property: KProperty<*>): V

/** Sets the value of the property for the given object. */
fun ReadWriteProperty.setValue(thisRef: T, property: KProperty<*>, value: V): Unit
