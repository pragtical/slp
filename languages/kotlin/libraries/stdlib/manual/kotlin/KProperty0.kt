package kotlin

/** An extension operator that allows delegating a read-only property of type V to a property reference to a property of type V or its subtype.
 * @see kotlin.getValue */
fun <V> KProperty0<V>.getValue(thisRef: Any?, property: KProperty<*>): V

/** Returns true if this lateinit property has been assigned a value, and false otherwise.
 * @see kotlin.isInitialized */
val KProperty0<*>.isInitialized: Boolean
