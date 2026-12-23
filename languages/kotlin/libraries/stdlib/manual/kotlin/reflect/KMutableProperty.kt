package kotlin.reflect

/** Represents a property declared as a var. */
interface KMutableProperty<V> : KProperty<V> {
}

/** Setter of the property is a set method declared alongside the property. */
interface KMutableProperty.Setter<V> : KProperty.Accessor<V> , KFunction<Unit> {
}

/** The setter of this mutable property, used to change the value of the property. */
val KMutableProperty.setter: KMutableProperty.Setter<V>
