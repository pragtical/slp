package kotlin.native

/** Instructs the Kotlin compiler to use a custom Objective-C and/or Swift name for this class, property, parameter or function. */
class ObjCName {
}

/** specifies if the name of a class should be interpreted as the exact name. E.g. the compiler won't add a top level prefix or the outer class names to exact names. */
val ObjCName.exact: Boolean

/** Use `ObjCName.name` to obtain `String`. */
val ObjCName.name: String

/** Use `ObjCName.swiftName` to obtain `String`. */
val ObjCName.swiftName: String
