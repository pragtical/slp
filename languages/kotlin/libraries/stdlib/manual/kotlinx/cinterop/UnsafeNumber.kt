package kotlinx.cinterop

/** Marker for declarations that depend on numeric types of different bit width on at least two platforms. */
class UnsafeNumber {
}

/** Contains platform types represented as {konanTarget}: {type fqn} e.g. "linux_x64: kotlin.Int", "linux_arm64: kotlin.Long" */
val UnsafeNumber.actualPlatformTypes: Array<String>
