package kotlin.reflect

/** Returns a runtime representation of the given reified type T as an instance of KType. */
fun <reified T> typeOf(): KType
