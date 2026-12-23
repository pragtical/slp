package kotlin.native

/** Central Processor Unit architecture. */
class CpuArchitecture : Enum<CpuArchitecture> {
}

/** Use `CpuArchitecture.ARM32` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-cpu-architecture/-a-r-m32/index.html). */
const val CpuArchitecture.ARM32: CpuArchitecture

/** Use `CpuArchitecture.ARM64` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-cpu-architecture/-a-r-m64/index.html). */
const val CpuArchitecture.ARM64: CpuArchitecture

/** Use `CpuArchitecture.bitness` to obtain `Int`. */
val CpuArchitecture.bitness: Int

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val CpuArchitecture.entries: EnumEntries<CpuArchitecture>

/** Use `CpuArchitecture.MIPS32` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-cpu-architecture/-m-i-p-s32/index.html). */
const val CpuArchitecture.MIPS32: CpuArchitecture

/** Use `CpuArchitecture.MIPSEL32` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-cpu-architecture/-m-i-p-s-e-l32/index.html). */
const val CpuArchitecture.MIPSEL32: CpuArchitecture

/** Use `CpuArchitecture.UNKNOWN` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-cpu-architecture/-u-n-k-n-o-w-n/index.html). */
const val CpuArchitecture.UNKNOWN: CpuArchitecture

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun CpuArchitecture.valueOf(value: String): CpuArchitecture

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun CpuArchitecture.values(): Array<CpuArchitecture>

/** Use `CpuArchitecture.WASM32` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-cpu-architecture/-w-a-s-m32/index.html). */
const val CpuArchitecture.WASM32: CpuArchitecture

/** Use `CpuArchitecture.X64` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-cpu-architecture/-x64/index.html). */
const val CpuArchitecture.X64: CpuArchitecture

/** Use `CpuArchitecture.X86` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-cpu-architecture/-x86/index.html). */
const val CpuArchitecture.X86: CpuArchitecture
