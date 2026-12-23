package kotlin

/** This annotation can only be applied to a value parameter of an equals operator. Annotating any other parameters with it results in a compilation error. */
class EqualityBound {
}

/** Use `EqualityBound.bound` to obtain `KClass<*>`. */
val EqualityBound.bound: KClass<*>
