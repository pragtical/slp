package kotlin.reflect

/** Represents a property, operations on which take two receivers as parameters, such as an extension property declared in a class. */
interface KProperty2<D, E, out V> : KProperty<V> , Function2<D, E, V> {
}

/** Returns the current value of the property. In case of the extension property in a class, the instance of the class should be passed first and the instance of the extension receiver second. */
fun KProperty2.get(receiver1: D, receiver2: E): V

/** Returns the value of the delegate if this is a delegated property, or null if this property is not delegated. See the Kotlin language documentation for more information. */
fun KProperty2.getDelegate(receiver1: D, receiver2: E): Any?

/** Getter of the property is a get method declared alongside the property. */
interface KProperty2.Getter<D, E, out V> : KProperty.Getter<V> , Function2<D, E, V> {
}

/** The getter of this property, used to obtain the value of the property. */
val KProperty2.getter: KProperty2.Getter<D, E, V>

/** Use `KProperty2.invoke(p1: D, p2: E)` to obtain `V`. */
fun KProperty2.invoke(p1: D, p2: E): V
