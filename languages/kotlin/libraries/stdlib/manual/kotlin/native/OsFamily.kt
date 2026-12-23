package kotlin.native

/** Operating system family. */
class OsFamily : Enum<OsFamily> {
}

/** Use `OsFamily.ANDROID` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-os-family/-a-n-d-r-o-i-d/index.html). */
const val OsFamily.ANDROID: OsFamily

/** Returns an immutable kotlin.enums.EnumEntries list containing the constants of this enum type, in the order they're declared. */
val OsFamily.entries: EnumEntries<OsFamily>

/** Use `OsFamily.IOS` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-os-family/-i-o-s/index.html). */
const val OsFamily.IOS: OsFamily

/** Use `OsFamily.LINUX` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-os-family/-l-i-n-u-x/index.html). */
const val OsFamily.LINUX: OsFamily

/** Use `OsFamily.MACOSX` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-os-family/-m-a-c-o-s-x/index.html). */
const val OsFamily.MACOSX: OsFamily

/** Use `OsFamily.TVOS` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-os-family/-t-v-o-s/index.html). */
const val OsFamily.TVOS: OsFamily

/** Use `OsFamily.UNKNOWN` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-os-family/-u-n-k-n-o-w-n/index.html). */
const val OsFamily.UNKNOWN: OsFamily

/** Returns the enum constant of this type with the specified name. The string must match exactly an identifier used to declare an enum constant in this type. (Extraneous whitespace characters are not permitted.) */
fun OsFamily.valueOf(value: String): OsFamily

/** Returns an array containing the constants of this enum type, in the order they're declared. */
fun OsFamily.values(): Array<OsFamily>

/** Use `OsFamily.WASM` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-os-family/-w-a-s-m/index.html). */
const val OsFamily.WASM: OsFamily

/** Use `OsFamily.WATCHOS` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-os-family/-w-a-t-c-h-o-s/index.html). */
const val OsFamily.WATCHOS: OsFamily

/** Use `OsFamily.WINDOWS` from `kotlin.native`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin.native/-os-family/-w-i-n-d-o-w-s/index.html). */
const val OsFamily.WINDOWS: OsFamily
