package kotlin.io.path

/** Creates a new directory in the default temp directory, using the given prefix to generate its name. */
fun createTempDirectory(prefix: String? = null, vararg attributes: FileAttribute<*>): Path

/** Creates a new directory in the specified directory, using the given prefix to generate its name. */
fun createTempDirectory(directory: Path?, prefix: String? = null, vararg attributes: FileAttribute<*>): Path

/** Creates an empty file in the default temp directory, using the given prefix and suffix to generate its name. */
fun createTempFile(prefix: String? = null, suffix: String? = null, vararg attributes: FileAttribute<*>): Path

/** Creates an empty file in the specified directory, using the given prefix and suffix to generate its name. */
fun createTempFile(directory: Path?, prefix: String? = null, suffix: String? = null, vararg attributes: FileAttribute<*>): Path

/** Builds a FileVisitor whose implementation is defined in builderAction. */
fun fileVisitor(builderAction: FileVisitorBuilder.() -> Unit): FileVisitor<Path>

/** Converts the provided path string to a Path object of the default filesystem. */
fun Path(path: String): Path

/** Converts the name sequence specified with the base path string and a number of subpaths additional names to a Path object of the default filesystem. */
fun Path(base: String, vararg subpaths: String): Path
