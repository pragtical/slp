package kotlin.native

/** Object describing the current platform program executes upon. */
object Platform {
}

/** Check if current architecture allows unaligned access to wider than byte locations. */
val Platform.canAccessUnaligned: Boolean

/** Architecture of the CPU program executes upon. */
val Platform.cpuArchitecture: CpuArchitecture

/** The number of logical processors available. */
fun Platform.getAvailableProcessors(): Int

/** Cleaners leak checking is deprecated and should not be relied upon anymore */
var Platform.isCleanersLeakCheckerActive: Boolean

/** If binary was compiled in debug mode. */
val Platform.isDebugBinary: Boolean

/** Error since 2.1 */
val Platform.isFreezingEnabled: Boolean

/** Check if byte order of the current platform is least significant byte (LSB) first, aka little endian. */
val Platform.isLittleEndian: Boolean

/** Memory leak checking is deprecated */
var Platform.isMemoryLeakCheckerActive: Boolean

/** This property always returns MemoryModel.EXPERIMENTAL, its usages can be safely removed. */
val Platform.memoryModel: MemoryModel

/** Operating system family program executes upon. */
val Platform.osFamily: OsFamily

/** Representation of the name used to invoke the program executable. null if the Kotlin code was compiled to a native library and the executable is not a Kotlin program. */
val Platform.programName: String?
