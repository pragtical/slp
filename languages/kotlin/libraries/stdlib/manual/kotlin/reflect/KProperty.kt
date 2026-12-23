package kotlin.reflect

/** Represents a property, such as a named val or var declaration. Instances of this class are obtainable by the :: operator. */
interface KProperty<out V> : KCallable<V> {
}

/** Represents a property accessor, which is a get or set method declared alongside the property. See the Kotlin language documentation for more information. */
interface KProperty.Accessor<out V> {
}

/** The getter of this property, used to obtain the value of the property. */
val KProperty.getter: KProperty.Getter<V>

/** Getter of the property is a get method declared alongside the property. */
interface KProperty.Getter<out V> : KProperty.Accessor<V> , KFunction<V> {
}

/** true if this property is const. See the Kotlin language documentation for more information. */
val KProperty.isConst: Boolean

/** true if this property is lateinit. See the Kotlin language documentation for more information. */
val KProperty.isLateinit: Boolean
