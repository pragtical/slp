package kotlin.reflect

/** Represents a var-property, operations on which take one receiver as a parameter. */
interface KMutableProperty1<T, V> : KProperty1<T, V> , KMutableProperty<V> {
}

/** Modifies the value of the property. */
fun KMutableProperty1.set(receiver: T, value: V): Unit

/** Setter of the property is a set method declared alongside the property. */
interface KMutableProperty1.Setter<T, V> : KMutableProperty.Setter<V> , Function2<T, V, Unit> {
}

/** The setter of this mutable property, used to change the value of the property. */
val KMutableProperty1.setter: KMutableProperty1.Setter<T, V>
