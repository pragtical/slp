package kotlin

/** Specifies a code fragment that can be used to replace a deprecated function, property or class. Tools such as IDEs can automatically apply the replacements specified through this annotation. */
class ReplaceWith {
}

/** Use `ReplaceWith.expression` to obtain `String`. */
val ReplaceWith.expression: String

/** Use `ReplaceWith.imports` to obtain `Array<out String>`. */
val ReplaceWith.imports: Array<out String>
