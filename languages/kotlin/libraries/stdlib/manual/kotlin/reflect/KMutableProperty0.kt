package kotlin.reflect

/** Represents a var-property without any kind of receiver. */
interface KMutableProperty0<V> : KProperty0<V> , KMutableProperty<V> {
}

/** Modifies the value of the property. */
fun KMutableProperty0.set(value: V): Unit

/** The setter of this mutable property, used to change the value of the property. */
val KMutableProperty0.setter: KMutableProperty0.Setter<V>

/** Setter of the property is a set method declared alongside the property. */
interface KMutableProperty0.Setter<V> : KMutableProperty.Setter<V> , Function1<V, Unit> {
}
