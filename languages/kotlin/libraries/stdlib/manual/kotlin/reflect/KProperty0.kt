package kotlin.reflect

/** Represents a property without any kind of receiver. Such property is either originally declared in a receiverless context such as a package, or has the receiver bound to it. */
interface KProperty0<out V> : KProperty<V> , Function0<V> {
}

/** Returns the current value of the property. */
fun KProperty0.get(): V

/** Returns the value of the delegate if this is a delegated property, or null if this property is not delegated. See the Kotlin language documentation for more information. */
fun KProperty0.getDelegate(): Any?

/** The getter of this property, used to obtain the value of the property. */
val KProperty0.getter: KProperty0.Getter<V>

/** Getter of the property is a get method declared alongside the property. */
interface KProperty0.Getter<out V> : KProperty.Getter<V> , Function0<V> {
}

/** Use `KProperty0.invoke()` to obtain `V`. */
fun KProperty0.invoke(): V
