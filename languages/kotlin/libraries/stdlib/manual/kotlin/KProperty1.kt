package kotlin

/** An extension operator that allows delegating a read-only member or extension property of type V to a property reference to a member or extension property of type V or its subtype.
 * @see kotlin.getValue */
fun <T, V> KProperty1<T, V>.getValue(thisRef: T, property: KProperty<*>): V
