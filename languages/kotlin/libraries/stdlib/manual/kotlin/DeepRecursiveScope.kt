package kotlin

/** A scope class for DeepRecursiveFunction function declaration that defines callRecursive methods to recursively call this function or another DeepRecursiveFunction putting the call activation frame on the heap. */
class DeepRecursiveScope<T, R> {
}

/** Makes recursive call to this DeepRecursiveFunction function putting the call activation frame on the heap, as opposed to the actual call stack that is used by a regular recursive call. */
fun DeepRecursiveScope.callRecursive(value: T): R

/** function parameter type. */
class DeepRecursiveScope() {
}
