package kotlin

/** Represents a version of the Kotlin standard library. */
class KotlinVersion {
}

/** Use `KotlinVersion.Companion` from `kotlin`. See the [Kotlin reference](https://kotlinlang.org/api/core/kotlin-stdlib/kotlin/-kotlin-version/-companion/index.html). */
object KotlinVersion.Companion {
}

/** Compares this object with the specified object for order. Returns zero if this object is equal to the specified other object, a negative number if it's less than other, or a positive number if it's greater than other. */
fun KotlinVersion.compareTo(other: KotlinVersion): Int

/** Indicates whether some other object is "equal to" this one. */
fun KotlinVersion.equals(other: Any?): Boolean

/** Returns a hash code value for the object. */
fun KotlinVersion.hashCode(): Int

/** Returns true if this version is not less than the version specified with the provided major and minor components. */
fun KotlinVersion.isAtLeast(major: Int, minor: Int): Boolean

/** Returns true if this version is not less than the version specified with the provided major, minor and patch components. */
fun KotlinVersion.isAtLeast(major: Int, minor: Int, patch: Int): Boolean

/** Creates a version from all three components. */
class KotlinVersion(major: Int, minor: Int, patch: Int) {
}

/** Creates a version from major and minor components, leaving patch component zero. */
class KotlinVersion(major: Int, minor: Int) {
}

/** Use `KotlinVersion.major` to obtain `Int`. */
val KotlinVersion.major: Int

/** Use `KotlinVersion.minor` to obtain `Int`. */
val KotlinVersion.minor: Int

/** Use `KotlinVersion.patch` to obtain `Int`. */
val KotlinVersion.patch: Int

/** Returns the string representation of this version */
fun KotlinVersion.toString(): String
