package kotlin

/** An extension operator that allows delegating a mutable property of type V to a property reference to a mutable property of the same type V.
 * @see kotlin.setValue */
fun <V> KMutableProperty0<V>.setValue(thisRef: Any?, property: KProperty<*>, value: V): Unit
