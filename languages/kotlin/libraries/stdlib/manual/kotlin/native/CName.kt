package kotlin.native

/** Makes top level function available from C/C++ code with the given name. */
class CName {
}

/** Use `CName.externName` to obtain `String`. */
val CName.externName: String

/** Use `CName.shortName` to obtain `String`. */
val CName.shortName: String
