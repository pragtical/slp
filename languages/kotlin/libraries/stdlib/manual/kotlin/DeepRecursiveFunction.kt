package kotlin

/** Defines deep recursive function that keeps its stack on the heap, which allows very deep recursive computations that do not use the actual call stack. To initiate a call to this deep recursive function use its invoke function. As a rule of thumb, it should be used if recursion goes deeper than a thousand calls. */
class DeepRecursiveFunction<T, R> {
}

/** the function body. */
class DeepRecursiveFunction(block: suspend DeepRecursiveScope<T, R>.(T) -> R) {
}

/** Makes call to the specified DeepRecursiveFunction function putting the call activation frame on the heap, as opposed to the actual call stack that is used by a regular call.
 * @see kotlin.DeepRecursiveScope.callRecursive */
fun <U, S> DeepRecursiveFunction<U, S>.callRecursive(value: U): S

/** 'invoke' should not be called from DeepRecursiveScope. Use 'callRecursive' to do recursion in the heap instead of the call stack.
 * @see kotlin.DeepRecursiveScope.invoke */
fun DeepRecursiveFunction<*, *>.invoke(value: Any?): Nothing

/** Initiates a call to this deep recursive function, forming a root of the call tree.
 * @see kotlin.invoke */
fun <T, R> DeepRecursiveFunction<T, R>.invoke(value: T): R
