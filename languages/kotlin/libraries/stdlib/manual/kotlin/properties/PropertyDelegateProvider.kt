package kotlin.properties

/** Base interface that can be used for implementing property delegate providers. */
interface PropertyDelegateProvider<in T, out D> {
}

/** Returns the delegate of the property for the given object. */
fun PropertyDelegateProvider.provideDelegate(thisRef: T, property: KProperty<*>): D
