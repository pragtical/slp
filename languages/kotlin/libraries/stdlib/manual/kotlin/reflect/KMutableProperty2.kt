package kotlin.reflect

/** Represents a var-property, operations on which take two receivers as parameters. */
interface KMutableProperty2<D, E, V> : KProperty2<D, E, V> , KMutableProperty<V> {
}

/** Modifies the value of the property. */
fun KMutableProperty2.set(receiver1: D, receiver2: E, value: V): Unit

/** The setter of this mutable property, used to change the value of the property. */
val KMutableProperty2.setter: KMutableProperty2.Setter<D, E, V>

/** Setter of the property is a set method declared alongside the property. */
interface KMutableProperty2.Setter<D, E, V> : KMutableProperty.Setter<V> , Function3<D, E, V, Unit> {
}
