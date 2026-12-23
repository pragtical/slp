package kotlin.jvm

/** Instructs the Kotlin compiler to treat annotated Java class as pure implementation of given Kotlin interface. "Pure" means here that each type parameter of class becomes non-platform type argument of that interface. */
class PurelyImplements {
}

/** Use `PurelyImplements.value` to obtain `String`. */
val PurelyImplements.value: String
