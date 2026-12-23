package kotlin

/** Signifies that the annotated functional type has the prefix of size count for context receivers. Thus, @ContextFunctionTypeParams(2) @ExtensionFunctionType Function4<String, Int, Double, Byte, Unit> is a normalized representation of context(String, Int) Double.(Byte) -> Unit. */
class ContextFunctionTypeParams {
}

/** Use `ContextFunctionTypeParams.count` to obtain `Int`. */
val ContextFunctionTypeParams.count: Int
