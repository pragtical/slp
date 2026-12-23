package kotlin.contracts

/** Provides a scope, where the functions of the contract DSL, such as returns, callsInPlace, etc., can be used to describe the contract of a function. */
interface ContractBuilder {
}

/** Specifies that the function parameter lambda is invoked in place. */
fun <R> ContractBuilder.callsInPlace(lambda: Function<R>, kind: InvocationKind = InvocationKind.UNKNOWN): CallsInPlace

/** Describes a situation when a function returns normally, without any exceptions thrown. */
fun ContractBuilder.returns(): Returns

/** Describes a situation when a function returns normally with the specified return value. */
fun ContractBuilder.returns(value: Any?): Returns

/** Describes a situation when a function returns normally with any value that is not null. */
fun ContractBuilder.returnsNotNull(): ReturnsNotNull

/** Specifies that the function returns the value passed as one of its parameters (or its receiver) as-is. */
fun <R> ContractBuilder.returnsParameter(value: R): Unit

/** Specifies that the function returns the result of the invocation of the function parameter lambda. */
fun <R> ContractBuilder.returnsResultOf(lambda: Function<R>): Unit
