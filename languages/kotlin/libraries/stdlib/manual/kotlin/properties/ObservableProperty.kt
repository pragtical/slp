package kotlin.properties

/** Implements the core logic of a property delegate for a read/write property that calls callback functions when changed. */
class ObservableProperty<V> {
}

/** The callback which is called after the change of the property is made. The value of the property has already been changed when this callback is invoked. */
fun ObservableProperty.afterChange(property: KProperty<*>, oldValue: V, newValue: V): Unit

/** The callback which is called before a change to the property value is attempted. The value of the property hasn't been changed yet, when this callback is invoked. If the callback returns true the value of the property is being set to the new value, and if the callback returns false the new value is discarded and the property remains its old value. */
fun ObservableProperty.beforeChange(property: KProperty<*>, oldValue: V, newValue: V): Boolean

/** Returns the value of the property for the given object. */
fun ObservableProperty.getValue(thisRef: Any?, property: KProperty<*>): V

/** the initial value of the property. */
class ObservableProperty(initialValue: V) {
}

/** Sets the value of the property for the given object. */
fun ObservableProperty.setValue(thisRef: Any?, property: KProperty<*>, value: V): Unit

/** Returns a string representation of the object. */
fun ObservableProperty.toString(): String
