package kotlin.contracts

/** Specifies the contract of a function. */
fun contract(builder: ContractBuilder.() -> Unit): Unit
