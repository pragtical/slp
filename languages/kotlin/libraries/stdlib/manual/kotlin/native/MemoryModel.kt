package kotlin.native

/** The only possible value returned in runtime is MemoryModel.EXPERIMENTAL now. The usages of this enum can be safely removed. */
class MemoryModel : Enum<MemoryModel> {
}

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val MemoryModel.entries: EnumEntries<MemoryModel>

/** Use `MemoryModel.EXPERIMENTAL` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-memory-model/-e-x-p-e-r-i-m-e-n-t-a-l/index.html). */
const val MemoryModel.EXPERIMENTAL: MemoryModel

/** Use `MemoryModel.RELAXED` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-memory-model/-r-e-l-a-x-e-d/index.html). */
const val MemoryModel.RELAXED: MemoryModel

/** Use `MemoryModel.STRICT` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-memory-model/-s-t-r-i-c-t/index.html). */
const val MemoryModel.STRICT: MemoryModel

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun MemoryModel.valueOf(value: String): MemoryModel

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun MemoryModel.values(): Array<MemoryModel>
