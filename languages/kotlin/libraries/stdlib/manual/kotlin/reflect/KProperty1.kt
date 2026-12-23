package kotlin.reflect

/** Represents a property, operations on which take one receiver as a parameter. */
interface KProperty1<T, out V> : KProperty<V> , Function1<T, V> {
}

/** Returns the current value of the property. */
fun KProperty1.get(receiver: T): V

/** Returns the value of the delegate if this is a delegated property, or null if this property is not delegated. See the Kotlin language documentation for more information. */
fun KProperty1.getDelegate(receiver: T): Any?

/** Getter of the property is a get method declared alongside the property. */
interface KProperty1.Getter<T, out V> : KProperty.Getter<V> , Function1<T, V> {
}

/** The getter of this property, used to obtain the value of the property. */
val KProperty1.getter: KProperty1.Getter<T, V>

/** Use `KProperty1.invoke(p1: T)` to obtain `V`. */
fun KProperty1.invoke(p1: T): V
